package com.gunes.tv;

import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.webkit.ConsoleMessage;
import android.webkit.CookieManager;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SslErrorHandler;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import androidx.core.net.MailTo;
import androidx.webkit.ProxyConfig;
import androidx.webkit.WebViewCompat;
import androidx.webkit.WebViewFeature;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.messaging.Constants;
import com.sun.jna.Callback;
import fi.iki.elonen.NanoHTTPD;
import java.io.ByteArrayInputStream;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.sequences.Sequence;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: IframeVideoExtractorWebView.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000f\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\t\n\u0002\u0010 \n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\b\n\u0002\b\b\u001a\f\u0010\u0002\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010\u0005\u001a\u00020\u0003*\u00020\u0006H\u0000\u001a\f\u0010\u0007\u001a\u00020\u0003*\u00020\u0006H\u0000\u001a \u0010\b\u001a\u00020\u0003*\u00020\u00042\b\u0010\t\u001a\u0004\u0018\u00010\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0000\u001a\f\u0010\r\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010\u000e\u001a\u00020\u000f*\u00020\u0004H\u0000\u001a\f\u0010\u0010\u001a\u00020\u0011*\u00020\u0004H\u0000\u001a\u0016\u0010\u0012\u001a\u00020\u0003*\u00020\u00042\b\u0010\t\u001a\u0004\u0018\u00010\u0006H\u0000\u001a\u0014\u0010\u0013\u001a\u00020\u0014*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0016\u001a\u00020\u0017*\u00020\u0004H\u0000\u001a\u0014\u0010\u0018\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\"\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u001a*\u00020\u00042\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0000\u001a8\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u001a*\u00020\u00042\b\u0010\u001d\u001a\u0004\u0018\u00010\u00012\u0014\b\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u001aH\u0000\u001a\u0018\u0010\u001f\u001a\u00020\u00142\u0006\u0010 \u001a\u00020\u00012\u0006\u0010!\u001a\u00020\u0001H\u0002\u001a\u001e\u0010\"\u001a\u00020\u00142\u0006\u0010 \u001a\u00020\u00012\f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u00010$H\u0002\u001a\u0014\u0010%\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\u0014\u0010&\u001a\u00020\u0014*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\f\u0010'\u001a\u00020\u0014*\u00020\u0004H\u0000\u001a\u0014\u0010(\u001a\u00020\u0014*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\f\u0010)\u001a\u00020\u0014*\u00020\u0004H\u0000\u001a\u0014\u0010*\u001a\u00020\u0003*\u00020\u00042\u0006\u0010+\u001a\u00020\u0006H\u0001\u001a\f\u0010,\u001a\u00020\u0001*\u00020\u0004H\u0000\u001a\f\u0010-\u001a\u00020\u0001*\u00020\u0001H\u0002\u001a\u001e\u0010.\u001a\u00020\u0014*\u00020\u00042\b\u0010/\u001a\u0004\u0018\u0001002\u0006\u0010\u0015\u001a\u00020\u0001H\u0000\u001a\u0016\u00101\u001a\u0004\u0018\u00010\u0017*\u00020\u00042\u0006\u0010/\u001a\u000200H\u0000\u001a$\u00102\u001a\u00020\u0003*\u00020\u00042\u0006\u00103\u001a\u00020\u00012\u0006\u00104\u001a\u00020\u00012\u0006\u00105\u001a\u00020\u0001H\u0000\u001a$\u00106\u001a\u00020\u0003*\u00020\u00042\u0006\u00107\u001a\u00020\u00012\u0006\u00108\u001a\u00020\u00012\u0006\u00105\u001a\u00020\u0001H\u0000\u001a$\u00109\u001a\u00020\u0003*\u00020\u00042\u0006\u00103\u001a\u00020\u00012\u0006\u00104\u001a\u00020\u00012\u0006\u00105\u001a\u00020\u0001H\u0000\u001a\u0014\u0010:\u001a\u00020\u0003*\u00020\u00042\u0006\u0010;\u001a\u00020\u0001H\u0000\u001a\u0016\u0010<\u001a\u0004\u0018\u00010\u0001*\u00020\u00042\u0006\u0010=\u001a\u00020\u0001H\u0000\u001a,\u0010>\u001a\u00020\u0003*\u00020\u00042\u0006\u00107\u001a\u00020\u00012\u0006\u0010?\u001a\u00020@2\u0006\u00108\u001a\u00020\u00012\u0006\u00105\u001a\u00020\u0001H\u0000\u001a\u0016\u0010A\u001a\u00020\u0003*\u00020\u00042\b\u0010+\u001a\u0004\u0018\u00010\u0006H\u0000\u001a\f\u0010B\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0016\u0010C\u001a\u00020\u0003*\u00020\u00042\b\u0010D\u001a\u0004\u0018\u00010\u0006H\u0000\u001a\f\u0010E\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010F\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010G\u001a\u00020\u0003*\u00020\u0004H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006H"}, d2 = {"TAG", "", "setupWebView", "", "Lcom/gunes/tv/IframeVideoExtractor;", "applyDebugVisibleExtractorState", "Landroid/webkit/WebView;", "applyActiveHiddenExtractorState", "showCustomFullscreenView", "view", "Landroid/view/View;", Callback.METHOD_NAME, "Landroid/webkit/WebChromeClient$CustomViewCallback;", "hideCustomFullscreenView", "createWebViewClient", "Landroid/webkit/WebViewClient;", "createWebChromeClient", "Landroid/webkit/WebChromeClient;", "installNetworkHooks", "isAdUrl", "", ImagesContract.URL, "createEmptyResponse", "Landroid/webkit/WebResourceResponse;", "extractDomain", "buildHeaders", "", "referer", "buildNavigationHeaders", "refererUrl", "extraHeaders", "hostMatchesSuffix", "host", "suffix", "hostMatchesAnySuffix", "suffixes", "", "extractHost", "isRelaxedIframeHost", "isRelaxedIframeContext", "isRelaxedIframeSupportUrl", "shouldPreservePopupFlow", "installDocumentStartStealthScripts", "targetWebView", "effectiveIframeUserAgent", "toChromeLikeUserAgent", "shouldProxyBootstrapJsonRequest", "request", "Landroid/webkit/WebResourceRequest;", "interceptBootstrapJsonRequest", "inspectHtmlForVideoUrls", "pageUrl", "html", "cookieHeader", "inspectEmbedEconfigResponse", "requestUrl", "responseText", "inspectHtmlForPlayerBootstrap", "extractSubtitlesFromPlayerArgs", "rawArgs", "decodeEconfig", "encoded", "inspectBootstrapJsonResponse", "statusCode", "", "safeTeardownWebView", "destroyPopupWebViews", "destroyPopupWebView", "popup", "enterHeadlessSessionMode", "cleanupWebView", "destroyWebViewSync", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractorWebViewKt {
    private static final String TAG = "IframeExtractor";

    public static final boolean shouldPreservePopupFlow(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return true;
    }

    public static final void setupWebView(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        destroyWebViewSync(iframeVideoExtractor);
        boolean zShouldPreservePopupFlow = shouldPreservePopupFlow(iframeVideoExtractor);
        String strEffectiveIframeUserAgent = effectiveIframeUserAgent(iframeVideoExtractor);
        iframeVideoExtractor.setResolvedIframeUserAgent$app_release(strEffectiveIframeUserAgent);
        WebView webView = new WebView(iframeVideoExtractor.getContext());
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setAllowContentAccess(true);
        settings.setAllowFileAccess(false);
        settings.setLoadWithOverviewMode(true);
        settings.setUseWideViewPort(true);
        settings.setMixedContentMode(0);
        settings.setCacheMode(-1);
        settings.setLoadsImagesAutomatically(true);
        settings.setBlockNetworkImage(false);
        settings.setSafeBrowsingEnabled(false);
        settings.setOffscreenPreRaster(true);
        settings.setUserAgentString(strEffectiveIframeUserAgent);
        settings.setSupportMultipleWindows(true);
        settings.setJavaScriptCanOpenWindowsAutomatically(true);
        BrowserIdentityProfile.INSTANCE.applyStealthSettings(webView, strEffectiveIframeUserAgent);
        webView.setLayerType(2, null);
        installDocumentStartStealthScripts(iframeVideoExtractor, webView);
        webView.setWebViewClient(createWebViewClient(iframeVideoExtractor));
        webView.setWebChromeClient(createWebChromeClient(iframeVideoExtractor));
        applyActiveHiddenExtractorState(webView);
        iframeVideoExtractor.setWebView$app_release(webView);
        CookieManager cookieManager = CookieManager.getInstance();
        cookieManager.setAcceptCookie(true);
        cookieManager.setAcceptThirdPartyCookies(iframeVideoExtractor.getWebView(), true);
        cookieManager.flush();
        try {
            iframeVideoExtractor.getParentView().addView(iframeVideoExtractor.getWebView(), 0, new ViewGroup.LayoutParams(-1, -1));
            WebView webView2 = iframeVideoExtractor.getWebView();
            if (webView2 != null) {
                applyActiveHiddenExtractorState(webView2);
            }
            Log.d(TAG, "Iframe WebView aktif gizli modda calisiyor: visible/full-size/back-layer");
            Log.d(TAG, "✅ WebView optimize edildi → Cache kapalı, Resimler açık, Hardware Acceleration aktif");
            if (zShouldPreservePopupFlow) {
                Log.d(TAG, "Relaxed iframe host modu etkin: " + extractHost(iframeVideoExtractor, iframeVideoExtractor.getIframeUrl()));
            }
        } catch (Exception e) {
            Log.e(TAG, "⚠️ WebView eklenemedi: " + e.getMessage(), e);
        }
    }

    public static final void applyDebugVisibleExtractorState(WebView webView) {
        Intrinsics.checkNotNullParameter(webView, "<this>");
        webView.setVisibility(0);
        webView.setAlpha(1.0f);
        webView.setTranslationX(0.0f);
        webView.setTranslationY(0.0f);
        webView.setTranslationZ(100.0f);
        webView.setElevation(100.0f);
        webView.setBackgroundColor(-16777216);
        webView.setClickable(true);
        webView.setFocusable(true);
        webView.setFocusableInTouchMode(true);
        webView.setImportantForAccessibility(0);
    }

    public static final void applyActiveHiddenExtractorState(WebView webView) {
        Intrinsics.checkNotNullParameter(webView, "<this>");
        webView.setVisibility(0);
        webView.setAlpha(0.01f);
        webView.setTranslationX(0.0f);
        webView.setTranslationY(0.0f);
        webView.setTranslationZ(-1.0f);
        webView.setBackgroundColor(0);
        webView.setClickable(false);
        webView.setFocusable(false);
        webView.setFocusableInTouchMode(false);
        webView.setImportantForAccessibility(4);
    }

    public static final void showCustomFullscreenView(final IframeVideoExtractor iframeVideoExtractor, final View view, final WebChromeClient.CustomViewCallback customViewCallback) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (view == null) {
            if (customViewCallback != null) {
                customViewCallback.onCustomViewHidden();
                return;
            }
            return;
        }
        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorWebViewKt.showCustomFullscreenView(iframeVideoExtractor, view, customViewCallback);
                }
            });
            return;
        }
        if (iframeVideoExtractor.getCustomView() != null) {
            if (customViewCallback != null) {
                customViewCallback.onCustomViewHidden();
                return;
            }
            return;
        }
        try {
            FrameLayout frameLayout = new FrameLayout(iframeVideoExtractor.getContext());
            frameLayout.setVisibility(0);
            frameLayout.setAlpha(0.01f);
            frameLayout.setBackgroundColor(0);
            frameLayout.setClickable(false);
            frameLayout.setFocusable(false);
            frameLayout.setFocusableInTouchMode(false);
            frameLayout.setImportantForAccessibility(4);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            frameLayout.addView(view, layoutParams);
            iframeVideoExtractor.getParentView().addView(frameLayout, 0, layoutParams);
            iframeVideoExtractor.setCustomView$app_release(view);
            iframeVideoExtractor.setCustomViewContainer$app_release(frameLayout);
            iframeVideoExtractor.setCustomViewCallback$app_release(customViewCallback);
            WebView webView = iframeVideoExtractor.getWebView();
            if (webView != null) {
                applyActiveHiddenExtractorState(webView);
            }
            Log.d(TAG, "🎬 WebChrome tam ekran görünümü açıldı");
        } catch (Exception e) {
            Log.e(TAG, "⚠️ Custom fullscreen view açılamadı: " + e.getMessage(), e);
            if (customViewCallback != null) {
                customViewCallback.onCustomViewHidden();
            }
            iframeVideoExtractor.setCustomView$app_release(null);
            iframeVideoExtractor.setCustomViewContainer$app_release(null);
            iframeVideoExtractor.setCustomViewCallback$app_release(null);
        }
    }

    public static final void hideCustomFullscreenView(final IframeVideoExtractor iframeVideoExtractor) {
        ViewParent parent;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda17
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorWebViewKt.hideCustomFullscreenView(iframeVideoExtractor);
                }
            });
            return;
        }
        FrameLayout customViewContainer = iframeVideoExtractor.getCustomViewContainer();
        View customView = iframeVideoExtractor.getCustomView();
        WebChromeClient.CustomViewCallback customViewCallback = iframeVideoExtractor.getCustomViewCallback();
        iframeVideoExtractor.setCustomView$app_release(null);
        iframeVideoExtractor.setCustomViewContainer$app_release(null);
        iframeVideoExtractor.setCustomViewCallback$app_release(null);
        if (customView != null) {
            try {
                parent = customView.getParent();
            } catch (Exception e) {
                Log.e(TAG, "⚠️ Custom fullscreen view temizleme hatası: " + e.getMessage(), e);
            }
        } else {
            parent = null;
        }
        ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
        if (viewGroup != null) {
            viewGroup.removeView(customView);
        }
        if (customViewContainer != null) {
            customViewContainer.removeAllViews();
        }
        ViewParent parent2 = customViewContainer != null ? customViewContainer.getParent() : null;
        ViewGroup viewGroup2 = parent2 instanceof ViewGroup ? (ViewGroup) parent2 : null;
        if (viewGroup2 != null) {
            viewGroup2.removeView(customViewContainer);
        }
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView != null) {
            applyActiveHiddenExtractorState(webView);
        }
        if (customViewCallback != null) {
            try {
                customViewCallback.onCustomViewHidden();
            } catch (Exception e2) {
                Log.e(TAG, "⚠️ Custom fullscreen callback hatası: " + e2.getMessage(), e2);
            }
        }
        Log.d(TAG, "🧹 WebChrome tam ekran görünümü kapatıldı");
    }

    /* JADX INFO: renamed from: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebViewClient$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: IframeVideoExtractorWebView.kt */
    @Metadata(d1 = {"\u0000S\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J\u001e\u0010\b\u001a\u0004\u0018\u00010\t2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J&\u0010\f\u001a\u00020\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\n\u001a\u0004\u0018\u00010\u000b2\b\u0010\u000e\u001a\u0004\u0018\u00010\tH\u0016J&\u0010\u000f\u001a\u00020\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\n\u001a\u0004\u0018\u00010\u000b2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0016J&\u0010\u0012\u001a\u00020\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016J\u001c\u0010\u0017\u001a\u00020\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0016J&\u0010\u0018\u001a\u00020\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\b\u0010\u0010\u001a\u0004\u0018\u00010\u001bH\u0017J\u001c\u0010\u001c\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016¨\u0006\u001d"}, d2 = {"com/gunes/tv/IframeVideoExtractorWebViewKt$createWebViewClient$1", "Landroid/webkit/WebViewClient;", "onRenderProcessGone", "", "view", "Landroid/webkit/WebView;", "detail", "Landroid/webkit/RenderProcessGoneDetail;", "shouldInterceptRequest", "Landroid/webkit/WebResourceResponse;", "request", "Landroid/webkit/WebResourceRequest;", "onReceivedHttpError", "", "errorResponse", "onReceivedError", "error", "Landroid/webkit/WebResourceError;", "onPageStarted", ImagesContract.URL, "", "favicon", "Landroid/graphics/Bitmap;", "onPageFinished", "onReceivedSslError", "handler", "Landroid/webkit/SslErrorHandler;", "Landroid/net/http/SslError;", "shouldOverrideUrlLoading", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class C05871 extends WebViewClient {
        final /* synthetic */ IframeVideoExtractor $this_createWebViewClient;

        C05871(IframeVideoExtractor iframeVideoExtractor) {
            this.$this_createWebViewClient = iframeVideoExtractor;
        }

        @Override // android.webkit.WebViewClient
        public boolean onRenderProcessGone(WebView view, RenderProcessGoneDetail detail) {
            boolean zDidCrash = detail != null ? detail.didCrash() : false;
            int iRendererPriorityAtExit = -1;
            if (Build.VERSION.SDK_INT >= 29 && detail != null) {
                iRendererPriorityAtExit = detail.rendererPriorityAtExit();
            }
            Log.w(IframeVideoExtractorWebViewKt.TAG, "⚠️ Chromium Renderer Process sonlandı: didCrash=" + zDidCrash + ", priority=" + iRendererPriorityAtExit);
            IframeVideoExtractorWebViewKt.destroyWebViewSync(this.$this_createWebViewClient);
            return true;
        }

        /* JADX WARN: Code duplicated, block: B:52:0x0105  */
        /* JADX WARN: Code duplicated, block: B:57:0x0115  */
        /* JADX WARN: Code duplicated, block: B:59:0x0118  */
        /* JADX WARN: Code duplicated, block: B:64:0x012c  */
        /* JADX WARN: Code duplicated, block: B:66:0x012f  */
        @Override // android.webkit.WebViewClient
        public WebResourceResponse shouldInterceptRequest(WebView view, WebResourceRequest request) {
            Uri url;
            final String string;
            LinkedHashMap linkedHashMap;
            CharSequence charSequence;
            WebResourceResponse webResourceResponseInterceptBootstrapJsonRequest;
            if (request == null || (url = request.getUrl()) == null || (string = url.toString()) == null) {
                return null;
            }
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = string.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String str = lowerCase;
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "disable-devtool", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "theajack.github.io", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🛡️ disable-devtool isteği etkisizleştirildi: " + StringsKt.take(string, 100));
                byte[] bytes = "/* disable-devtool neutralized */".getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                return new WebResourceResponse("application/javascript", "UTF-8", new ByteArrayInputStream(bytes));
            }
            if (IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebViewClient, string)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🚫 Reklam engellendi: " + StringsKt.take(string, 100));
                return IframeVideoExtractorWebViewKt.createEmptyResponse(this.$this_createWebViewClient);
            }
            if (IframeVideoExtractorWebViewKt.shouldProxyBootstrapJsonRequest(this.$this_createWebViewClient, request, string) && (webResourceResponseInterceptBootstrapJsonRequest = IframeVideoExtractorWebViewKt.interceptBootstrapJsonRequest(this.$this_createWebViewClient, request)) != null) {
                return webResourceResponseInterceptBootstrapJsonRequest;
            }
            if (RapidVidResolver.INSTANCE.isRapidVidUrl(string)) {
                final String currentPageUrl = this.$this_createWebViewClient.getCurrentPageUrl();
                if (StringsKt.isBlank(currentPageUrl) || Intrinsics.areEqual(currentPageUrl, "about:blank")) {
                    currentPageUrl = null;
                }
                if (currentPageUrl == null) {
                    currentPageUrl = this.$this_createWebViewClient.getIframeUrl();
                }
                Log.d(IframeVideoExtractorWebViewKt.TAG, "⚡ Network intercept: RapidVid iframe tespit edildi, çözülüyor: " + StringsKt.take(string, 150));
                final IframeVideoExtractor iframeVideoExtractor = this.$this_createWebViewClient;
                new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebViewClient$1$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractorWebViewKt.C05871.shouldInterceptRequest$lambda$2(string, currentPageUrl, this, iframeVideoExtractor);
                    }
                }).start();
            }
            Map<String, String> requestHeaders = request.getRequestHeaders();
            if (requestHeaders == null || (linkedHashMap = MapsKt.toMutableMap(requestHeaders)) == null) {
                linkedHashMap = new LinkedHashMap();
            }
            IframeVideoExtractor iframeVideoExtractor2 = this.$this_createWebViewClient;
            if (!linkedHashMap.containsKey(HttpHeaders.REFERER) || (charSequence = (CharSequence) linkedHashMap.get(HttpHeaders.REFERER)) == null || StringsKt.isBlank(charSequence)) {
                String lastProxiedFrameUrl = iframeVideoExtractor2.getLastProxiedFrameUrl();
                if (lastProxiedFrameUrl == null) {
                    lastProxiedFrameUrl = iframeVideoExtractor2.getDetectedPlayerIframeUrl();
                    if (lastProxiedFrameUrl != null || StringsKt.isBlank(lastProxiedFrameUrl)) {
                        lastProxiedFrameUrl = null;
                    }
                    if (lastProxiedFrameUrl == null) {
                        lastProxiedFrameUrl = iframeVideoExtractor2.getCurrentPageUrl();
                        if (StringsKt.isBlank(lastProxiedFrameUrl) || Intrinsics.areEqual(lastProxiedFrameUrl, "about:blank")) {
                            lastProxiedFrameUrl = null;
                        }
                        if (lastProxiedFrameUrl == null) {
                            lastProxiedFrameUrl = iframeVideoExtractor2.getIframeUrl();
                        }
                    }
                } else {
                    if (StringsKt.isBlank(lastProxiedFrameUrl)) {
                        lastProxiedFrameUrl = null;
                    }
                    if (lastProxiedFrameUrl == null) {
                        lastProxiedFrameUrl = iframeVideoExtractor2.getDetectedPlayerIframeUrl();
                        if (lastProxiedFrameUrl != null) {
                            lastProxiedFrameUrl = null;
                        } else {
                            lastProxiedFrameUrl = null;
                        }
                        if (lastProxiedFrameUrl == null) {
                            lastProxiedFrameUrl = iframeVideoExtractor2.getCurrentPageUrl();
                            if (StringsKt.isBlank(lastProxiedFrameUrl)) {
                                lastProxiedFrameUrl = null;
                            } else {
                                lastProxiedFrameUrl = null;
                            }
                            if (lastProxiedFrameUrl == null) {
                                lastProxiedFrameUrl = iframeVideoExtractor2.getIframeUrl();
                            }
                        }
                    }
                }
                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                    linkedHashMap.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                }
            }
            if (!linkedHashMap.containsKey(HttpHeaders.ORIGIN)) {
                String str2 = (String) linkedHashMap.get(HttpHeaders.REFERER);
                String str3 = str2;
                if (str3 != null && !StringsKt.isBlank(str3)) {
                    String strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor2, str2);
                    if (!StringsKt.isBlank(strExtractDomain)) {
                        linkedHashMap.put(HttpHeaders.ORIGIN, strExtractDomain);
                    }
                }
            }
            IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebViewClient, string, "network", linkedHashMap);
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void shouldInterceptRequest$lambda$2(String str, String str2, C05871 c05871, IframeVideoExtractor iframeVideoExtractor) {
            Object objM11376constructorimpl;
            RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str, str2);
            if (resolvedMediaResolveSync != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Uri uri = Uri.parse(str);
                    objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                String str3 = (String) objM11376constructorimpl;
                if (str3 == null) {
                    str3 = "https://rapidvid.org";
                }
                iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str3 + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles()));
            }
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedHttpError(WebView view, WebResourceRequest request, WebResourceResponse errorResponse) {
            Uri url;
            String string;
            int statusCode;
            super.onReceivedHttpError(view, request, errorResponse);
            if (request == null || (url = request.getUrl()) == null || (string = url.toString()) == null || errorResponse == null || (statusCode = errorResponse.getStatusCode()) < 400) {
                return;
            }
            String lowerCase = string.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
            if (!(video_patterns instanceof Collection) || !video_patterns.isEmpty()) {
                for (String str : video_patterns) {
                    if (!StringsKt.contains$default((CharSequence) str, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) ".srt", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) str, false, 2, (Object) null)) {
                        IframeVideoExtractorResultKt.rejectVideoCandidate(this.$this_createWebViewClient, string, "http_" + statusCode);
                        break;
                    }
                }
            }
            if (request.isForMainFrame()) {
                Log.w(IframeVideoExtractorWebViewKt.TAG, "⚠️ Top-level HTTP hatasi (" + statusCode + "): " + StringsKt.take(string, 160));
                if (StringsKt.equals(string, this.$this_createWebViewClient.getIframeUrl(), true)) {
                    return;
                }
                String strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(this.$this_createWebViewClient, string);
                IframeVideoExtractor iframeVideoExtractor = this.$this_createWebViewClient;
                if (StringsKt.equals(strExtractDomain, IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, iframeVideoExtractor.getIframeUrl()), true)) {
                    return;
                }
                IframeVideoExtractorNavigationKt.recoverFromBlockedTopLevelPage(this.$this_createWebViewClient, string, "http_" + statusCode);
            }
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
            super.onReceivedError(view, request, error);
            if (request == null || !request.isForMainFrame()) {
                return;
            }
            Integer numValueOf = error != null ? Integer.valueOf(error.getErrorCode()) : null;
            CharSequence description = error != null ? error.getDescription() : null;
            Log.e(IframeVideoExtractorWebViewKt.TAG, "❌ WebView Hatası [" + numValueOf + "]: " + ((Object) description) + " URL: " + (request != null ? request.getUrl() : null));
        }

        @Override // android.webkit.WebViewClient
        public void onPageStarted(final WebView view, String url, Bitmap favicon) {
            super.onPageStarted(view, url, favicon);
            IframeVideoExtractorNavigationKt.cancelPendingPageNavigation(this.$this_createWebViewClient);
            String str = url;
            if (str != null && !StringsKt.isBlank(str) && ((StringsKt.startsWith(url, "http://", true) || StringsKt.startsWith(url, "https://", true)) && !IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebViewClient, url) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "chrome-error", false, 2, (Object) null))) {
                this.$this_createWebViewClient.setCurrentPageUrl$app_release(url);
            }
            if (url != null) {
                IframeVideoExtractor iframeVideoExtractor = this.$this_createWebViewClient;
                if (StringsKt.startsWith(url, "http://", true) || StringsKt.startsWith(url, "https://", true)) {
                    CopyOnWriteArrayList<String> visitedPageUrls$app_release = iframeVideoExtractor.getVisitedPageUrls$app_release();
                    if ((visitedPageUrls$app_release instanceof Collection) && visitedPageUrls$app_release.isEmpty()) {
                        iframeVideoExtractor.getVisitedPageUrls$app_release().add(url);
                        break;
                    }
                    Iterator<T> it = visitedPageUrls$app_release.iterator();
                    do {
                        if (!it.hasNext()) {
                            iframeVideoExtractor.getVisitedPageUrls$app_release().add(url);
                            break;
                        }
                    } while (!StringsKt.equals((String) it.next(), url, true));
                }
            }
            Log.d(IframeVideoExtractorWebViewKt.TAG, "📄 Sayfa yüklenmeye başladı: " + (url != null ? StringsKt.take(url, 100) : null));
            if (view != null) {
                final IframeVideoExtractor iframeVideoExtractor2 = this.$this_createWebViewClient;
                view.evaluateJavascript(IframeVideoExtractorJsKt.buildAntiPopUpShieldJs(), null);
                view.evaluateJavascript(IframeVideoExtractorJsKt.buildDeepMediaHooksJs(iframeVideoExtractor2), null);
                IframeVideoExtractorWebViewKt.installNetworkHooks(iframeVideoExtractor2, view);
                IframeVideoExtractorJsKt.startJavaScriptScanning(iframeVideoExtractor2);
                iframeVideoExtractor2.getMainHandler().postDelayed(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebViewClient$1$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractorWebViewKt.C05871.onPageStarted$lambda$6$0(iframeVideoExtractor2, view);
                    }
                }, 800L);
            }
            if (view != null) {
                view.evaluateJavascript("(function() {\n    if (!window.googletag) {\n        window.googletag = {\n            cmd: [],\n            apiReady: false,\n            pubadsReady: false,\n            defineSlot: function() { return { addService: function(s) { return this; } }; },\n            defineOutOfPageSlot: function() { return { addService: function(s) { return this; } }; },\n            pubads: function() {\n                return {\n                    addEventListener: function() {},\n                    enableLazyLoad: function() {},\n                    enableSingleRequest: function() {},\n                    collapseEmptyDivs: function() {},\n                    setTargeting: function() { return this; },\n                    refresh: function() {},\n                    disableInitialLoad: function() {}\n                };\n            },\n            companionAds: function() { return { enableSyncLoading: function() {} }; },\n            enableServices: function() {},\n            display: function() {},\n            destroySlots: function() {}\n        };\n        window.googletag.cmd.push = function(fn) {\n            try { fn(); } catch(e) {}\n        };\n        console.log(\"🛡️ googletag stub enjekte edildi (anti-adblocker bypass)\");\n    }\n})();", null);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPageStarted$lambda$6$0(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
            if (iframeVideoExtractor.getWebView() != webView || iframeVideoExtractor.getIsExtracted()) {
                return;
            }
            webView.evaluateJavascript(IframeVideoExtractorJsKt.buildAntiPopUpShieldJs(), null);
            webView.evaluateJavascript(IframeVideoExtractorJsKt.buildDeepMediaHooksJs(iframeVideoExtractor), null);
            IframeVideoExtractorWebViewKt.installNetworkHooks(iframeVideoExtractor, webView);
        }

        @Override // android.webkit.WebViewClient
        public void onPageFinished(WebView view, String url) {
            String str;
            String str2;
            super.onPageFinished(view, url);
            String str3 = url;
            if (str3 != null && !StringsKt.isBlank(str3) && ((StringsKt.startsWith(url, "http://", true) || StringsKt.startsWith(url, "https://", true)) && !IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebViewClient, url) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "chrome-error", false, 2, (Object) null))) {
                this.$this_createWebViewClient.setCurrentPageUrl$app_release(url);
            }
            if (url != null) {
                IframeVideoExtractor iframeVideoExtractor = this.$this_createWebViewClient;
                String lowerCase = url.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (IframeVideoExtractorNavigationKt.isLikelyBlockedPageUrl(iframeVideoExtractor, lowerCase)) {
                    Log.w(IframeVideoExtractorWebViewKt.TAG, "⚠️ Engelli/403 sayfa algilandi: " + StringsKt.take(url, 160));
                    IframeVideoExtractorNavigationKt.recoverFromBlockedTopLevelPage(this.$this_createWebViewClient, url, "blocked_page");
                    return;
                }
            }
            if (view != null) {
                view.evaluateJavascript(IframeVideoExtractorJsKt.buildAntiPopUpShieldJs(), null);
            }
            if (view != null) {
                view.evaluateJavascript(IframeVideoExtractorJsKt.buildDeepMediaHooksJs(this.$this_createWebViewClient), null);
            }
            if (view != null) {
                view.evaluateJavascript(IframeVideoExtractorJsKt.buildAutoPlayBypassJs(this.$this_createWebViewClient), null);
            }
            IframeVideoExtractorWebViewKt.installNetworkHooks(this.$this_createWebViewClient, view);
            Log.d(IframeVideoExtractorWebViewKt.TAG, "✅ Sayfa yüklendi: " + (url != null ? StringsKt.take(url, 100) : null));
            IframeVideoExtractorNavigationKt.resolveSubtitleHintsFromCurrentPage(this.$this_createWebViewClient, "page_finished");
            IframeVideoExtractorJsKt.inspectForSuspiciousScriptPage(this.$this_createWebViewClient, view);
            IframeVideoExtractorAutomationKt.runTargetedGateAutomation(this.$this_createWebViewClient, view, url);
            if (IframeVideoExtractorWebViewKt.shouldPreservePopupFlow(this.$this_createWebViewClient)) {
                str = "window.adbon = 0;\nwindow.open = function(url) {\n    try { console.log('popup_stub:' + (url || '')); } catch (e) {}\n    return {\n        closed: false,\n        close: function() { this.closed = true; },\n        focus: function() {},\n        location: { href: url || '' }\n    };\n};";
            } else {
                str = "window.open = function() { return null; };";
            }
            if (IframeVideoExtractorWebViewKt.shouldPreservePopupFlow(this.$this_createWebViewClient)) {
                str2 = "try {\n    var adBlockOverlay = document.getElementById('adbd');\n    if (adBlockOverlay) {\n        adBlockOverlay.style.display = 'none';\n        adBlockOverlay.remove();\n    }\n    document.querySelectorAll('.overdiv').forEach(function(el) {\n        if (!el.querySelector('video') && !el.querySelector('iframe[src*=\"embed\"]') &&\n            !el.querySelector('iframe[src*=\"player\"]')) {\n            el.style.display = 'none';\n            el.remove();\n        }\n    });\n    var limitBox = document.getElementById('play_limit_box');\n    if (limitBox) {\n        limitBox.style.display = 'none';\n    }\n} catch (hostCleanupError) {}";
            } else {
                str2 = "";
            }
            String strTrimIndent = StringsKt.trimIndent("\n    (function() {\n        console.log(\"🧹 DOM Temizleme başlatılıyor...\");\n\n        function cleanDom() {\n            if (false) return 0;\n            // 1. Bilinen reklam sınıflarını/ID'lerini kaldır\n            var adSelectors = [\n                '[id*=\"ad-\"]', '[id*=\"ads-\"]', '[id*=\"advert\"]', '[id*=\"Ad\"]',\n                '[class*=\"ad-banner\"]', '[class*=\"ad-overlay\"]', '[class*=\"ad_overlay\"]',\n                '[class*=\"popup\"]', '[class*=\"modal-backdrop\"]',\n                'iframe[src*=\"googlesyndication\"]', 'iframe[src*=\"doubleclick\"]',\n                'div[class*=\"reklam\"]', 'div[id*=\"reklam\"]',\n                '.adsbygoogle', '#player-ads', '.video-ad-overlay',\n                '[id*=\"pop-\"]', '[class*=\"pop-up\"]', '[class*=\"interstitial\"]',\n                '[class*=\"sticky-ad\"]', '[class*=\"floating-ad\"]',\n                // atv.com.tr anti-adblocker popup elemanları\n                '.detayPops', '.adPop', '.maskPop', '#adPop', '#detayPops'\n            ];\n            var removed = 0;\n            adSelectors.forEach(function(sel) {\n                try {\n                    document.querySelectorAll(sel).forEach(function(el) {\n                        if (!el.querySelector('video') && !el.querySelector('iframe') &&\n                            !el.getAttribute('data-video-extractor-expanded') &&\n                            !el.querySelector('[data-video-extractor-expanded]') &&\n                            !el.classList.contains('player') && el.id !== 'player') {\n                            el.remove();\n                            removed++;\n                        }\n                    });\n                } catch(e) {}\n            });\n\n            // 2. Tam ekran overlay div'leri kaldır (fixed/absolute, yüksek z-index)\n            try {\n                document.querySelectorAll('div, section, aside').forEach(function(el) {\n                    var style = window.getComputedStyle(el);\n                    var zIndex = parseInt(style.zIndex) || 0;\n                    var position = style.position;\n                    if ((position === 'fixed' || position === 'absolute') && zIndex > 999) {\n                        var rect = el.getBoundingClientRect();\n                        if (rect.width > window.innerWidth * 0.7 && rect.height > window.innerHeight * 0.7) {\n                            if (el.querySelector('video') || el.querySelector('iframe')) return;\n                            if (el.getAttribute('data-video-extractor-expanded') || el.querySelector('[data-video-extractor-expanded]')) return;\n                            if (el.hasAttribute('data-player') || el.querySelector('[data-player]')) return;\n                            if (el.id && /player|video|stream/i.test(el.id)) return;\n                            if (el.className && /player|video|stream|tb-box|tb-shell|tb-slot/i.test(el.className)) return;\n\n                            el.remove();\n                            removed++;\n                        }\n                    }\n                });\n            } catch(e) {}\n\n            // 3. window.open override (popup engelleme)\n            " + str + "\n\n            " + str2 + "\n\n            // 4. Cookie consent / yas dogrulama otomatik kapat\n            var consentBtnSelectors = [\n                'button[class*=\"accept\"]', 'button[class*=\"agree\"]', 'button[class*=\"kabul\"]',\n                'a[class*=\"accept\"]', 'a[class*=\"agree\"]',\n                'button[id*=\"accept\"]', 'button[id*=\"agree\"]',\n                '[class*=\"cookie\"] button', '[class*=\"consent\"] button',\n                '[id*=\"cookie\"] button', '[id*=\"consent\"] button'\n            ];\n            consentBtnSelectors.forEach(function(sel) {\n                try {\n                    document.querySelectorAll(sel).forEach(function(el) {\n                        if (el.offsetWidth > 0 && el.offsetHeight > 0) {\n                            el.click();\n                        }\n                    });\n                } catch(e) {}\n            });\n\n            // Consent banner'lari kaldir\n            ['[class*=\"cookie-banner\"]', '[class*=\"consent-banner\"]', '[class*=\"gdpr\"]',\n             '[id*=\"cookie-banner\"]', '[id*=\"cookie-notice\"]'].forEach(function(sel) {\n                try {\n                    document.querySelectorAll(sel).forEach(function(el) { el.remove(); removed++; });\n                } catch(e) {}\n            });\n\n            if (removed > 0) console.log(\"🧹 \" + removed + \" reklam/overlay elementi kaldırıldı\");\n            return removed;\n        }\n\n        // İlk temizlik hemen\n        cleanDom();\n\n        // Periyodik temizlik (lazy-load reklamlar için) — 10 saniye boyunca her 2 saniyede\n        var cleanAttempts = 0;\n        var cleanInterval = setInterval(function() {\n            cleanDom();\n            cleanAttempts++;\n            if (cleanAttempts >= 5) {\n                clearInterval(cleanInterval);\n                console.log(\"🧹 Periyodik DOM temizleme tamamlandı.\");\n            }\n        }, 2000);\n    })();\n");
            String strTrimIndent2 = StringsKt.trimIndent("\n    (function() {\n        console.log(\"🖱️ Gelişmiş otomatik play başlatılıyor...\");\n        " + IframeVideoExtractorJsKt.buildViewportExpansionHelpersJs(this.$this_createWebViewClient) + "\n\n        function findAndExpandVideoIframe() {\n            var bestMedia = pickLargestViewportMedia();\n            if (bestMedia && bestMedia.el) {\n                console.log(\"📺 Video surface bulundu: \" + bestMedia.reason);\n                expandElementTree(bestMedia.el, 'play-script:' + bestMedia.reason);\n                return true;\n            }\n\n            var iframes = document.querySelectorAll('iframe');\n            for (var i = 0; i < iframes.length; i++) {\n                var rawSrc = iframes[i].src || iframes[i].getAttribute('data-src') || iframes[i].getAttribute('data-lazy-src') || iframes[i].getAttribute('data-original') || '';\n                var src = rawSrc.toLowerCase();\n                if (src.includes('embed') || src.includes('player') || src.includes('video') ||\n                    src.includes('/e/') || src.includes('stream') || src.includes('rapidvid') || src.includes('/vod/')) {\n                    if ((!iframes[i].src || iframes[i].src.indexOf('http') !== 0) && rawSrc.indexOf('http') === 0 && rawSrc.indexOf('about:blank') === -1) {\n                        try { iframes[i].src = rawSrc; } catch(e) {}\n                    }\n                    console.log(\"📺 Video iframe bulundu: \" + src.substring(0, 100));\n                    expandElementTree(iframes[i], 'play-script:iframe');\n                    return true;\n                }\n            }\n            return false;\n        }\n\n        // B. Play butonları için genişletilmiş arama\n        function clickPlayButton() {\n            var playSelectors = [\n                '.play-button', '.btn-play',\n" + IframeVideoExtractorPlayerScenariosKt.buildKnownPlayerPlayButtonSelectorsJs(this.$this_createWebViewClient) + "\n                'button[aria-label*=\"play\" i]', 'button[aria-label*=\"Play\"]',\n                'button[aria-label*=\"Oynat\"]', 'button[title*=\"Play\" i]',\n                'div[class*=\"play-icon\"]', 'div[class*=\"play_icon\"]',\n                'div[class*=\"play-btn\"]', 'a[class*=\"play-btn\"]',\n                'svg[class*=\"play\"]', '.icon-play',\n                '[class*=\"video-play\"]', '[class*=\"player-play\"]'\n            ];\n\n            for (var s = 0; s < playSelectors.length; s++) {\n                try {\n                    var btns = document.querySelectorAll(playSelectors[s]);\n                    for (var b = 0; b < btns.length; b++) {\n                        var btn = btns[b];\n                        if (btn.offsetWidth > 0 && btn.offsetHeight > 0) {\n                            if (btn.getAttribute('data-play-button-clicked')) continue;\n                            btn.setAttribute('data-play-button-clicked', '1');\n                            console.log(\"▶️ Play butonu bulundu ve tıklanıyor: \" + playSelectors[s]);\n                            expandElementTree(btn, 'play-button:' + playSelectors[s]);\n                            btn.click();\n                            btn.dispatchEvent(new MouseEvent('click', {view: window, bubbles: true, cancelable: true}));\n                            var nestedMedia = findNestedMediaNode(btn);\n                            if (nestedMedia) {\n                                expandElementTree(nestedMedia, 'play-button-media:' + playSelectors[s]);\n                            }\n                            return true;\n                        }\n                    }\n                } catch(e) {}\n            }\n            return false;\n        }\n\n        // C. Video elementini bul ve oynat (ses açık)\n        function startVideoPlayback() {\n            var video = document.querySelector('video');\n            if (!video) return false;\n\n            console.log(\"✅ Video etiketi bulundu!\");\n            expandElementTree(video, 'video-tag');\n            video.muted = false;\n            video.volume = 1.0;\n            video.removeAttribute('muted');\n\n            var playPromise = video.play();\n            if (playPromise !== undefined) {\n                playPromise.then(function() {\n                    console.log(\"✅ Video başarıyla oynatıldı!\");\n                }).catch(function(error) {\n                    console.log(\"⚠️ Video play() hatası: \" + error.message);\n                    try {\n                        video.muted = true;\n                        var p2 = video.play();\n                        if (p2 && p2.then) {\n                            p2.then(function() {\n                                setTimeout(function() {\n                                    try { video.muted = false; video.volume = 1.0; video.removeAttribute('muted'); } catch(e){}\n                                }, 400);\n                            }).catch(function(){});\n                        }\n                    } catch(e) {}\n                    dispatchClickOnOverlay(video);\n                });\n            }\n\n            dispatchClickOnOverlay(video);\n            return true;\n        }\n\n        // D. Video üstündeki overlay'lere click dispatch et\n        function dispatchClickOnOverlay(video) {\n            var rect = video.getBoundingClientRect();\n            var cx = rect.left + rect.width / 2;\n            var cy = rect.top + rect.height / 2;\n            var overlayCandidates = document.elementsFromPoint(cx, cy);\n\n            overlayCandidates.forEach(function(el) {\n                if (el !== video && el.tagName !== 'BODY' && el.tagName !== 'HTML') {\n                    console.log(\"🔄 Overlay tespit edildi: \" + el.tagName + \".\" + el.className);\n                    el.dispatchEvent(new MouseEvent('click', {view: window, bubbles: true, cancelable: true}));\n                }\n            });\n        }\n\n        // ANA AKIŞ: Önce video dene, yoksa iframe bul, play buton tıkla\n        var videoFound = startVideoPlayback();\n        if (!videoFound) {\n            findAndExpandVideoIframe();\n            clickPlayButton();\n        }\n\n        // Periyodik deneme — 21 saniye boyunca her 700ms\n        var attempts = 0;\n        var maxAttempts = 30;\n        var interval = setInterval(function() {\n            attempts++;\n            var found = startVideoPlayback();\n            if (!found) {\n                findAndExpandVideoIframe();\n                clickPlayButton();\n            }\n            if (found || attempts >= maxAttempts) {\n                clearInterval(interval);\n                console.log(\"🛑 Otomatik play denemesi tamamlandı. (\" + attempts + \" deneme)\");\n            }\n        }, 700);\n    })();\n");
            if (IframeVideoExtractorAutomationKt.isTargetedGatePage(this.$this_createWebViewClient, url)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🎯 Gate / Non-destructive sayfa: DOM cleanup ve genel auto-play atlandı, sadece gate automation çalışacak: " + (url != null ? StringsKt.take(url, 80) : null));
            } else if (IframeVideoExtractorAutomationKt.isPassiveExtractionDomain(this.$this_createWebViewClient, url)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🎯 Pasif mod aktif — tıklama otomasyonu atlandı: " + (url != null ? StringsKt.take(url, 80) : null));
                if (view != null) {
                    view.evaluateJavascript(strTrimIndent, null);
                }
            } else {
                if (view != null) {
                    view.evaluateJavascript(strTrimIndent, null);
                }
                if (view != null) {
                    view.evaluateJavascript(strTrimIndent2, null);
                }
                IframeVideoExtractorAutomationKt.runAdAndPlayerAutomation(this.$this_createWebViewClient, view);
            }
            IframeVideoExtractorJsKt.startJavaScriptScanning(this.$this_createWebViewClient);
        }

        private static final void onPageFinished$lambda$7$0(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
            if (iframeVideoExtractor.getWebView() != webView || iframeVideoExtractor.getIsExtracted()) {
                return;
            }
            IframeVideoExtractorJsKt.logPageStructure(iframeVideoExtractor, webView, "page_finished_delayed");
        }

        @Override // android.webkit.WebViewClient
        public void onReceivedSslError(WebView view, SslErrorHandler handler, SslError error) {
            Log.w(IframeVideoExtractorWebViewKt.TAG, "⚠️ SSL Hatası: " + (error != null ? Integer.valueOf(error.getPrimaryError()) : null) + " — İstek sürdürülüyor");
            if (handler != null) {
                handler.proceed();
            }
        }

        @Override // android.webkit.WebViewClient
        public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
            Uri url;
            String string;
            if (request == null || (url = request.getUrl()) == null || (string = url.toString()) == null) {
                return false;
            }
            if (StringsKt.startsWith(string, "intent://", true) || StringsKt.startsWith(string, "market://", true) || StringsKt.startsWith(string, "android-app://", true) || StringsKt.startsWith(string, "tel:", true) || StringsKt.startsWith(string, MailTo.MAILTO_SCHEME, true) || StringsKt.startsWith(string, "whatsapp:", true) || StringsKt.startsWith(string, "tg:", true)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "External intent/app linki engellendi: " + StringsKt.take(string, 120));
                return true;
            }
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = string.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            String str = lowerCase;
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/404/check", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed/404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/video/embed/404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "disable-devtool", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "theajack.github.io", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🚫 Sahte 404 / devtools yönlendirmesi engellendi: " + StringsKt.take(string, 120));
                return true;
            }
            if (IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebViewClient, string) || IframeVideoExtractorJsKt.isSuspiciousTopLevelNavigation(this.$this_createWebViewClient, string)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🚫 Reklam / şüpheli navigasyon engellendi: " + StringsKt.take(string, 120));
                return true;
            }
            IframeVideoExtractor iframeVideoExtractor = this.$this_createWebViewClient;
            Map<String, String> requestHeaders = request.getRequestHeaders();
            if (requestHeaders == null) {
                requestHeaders = MapsKt.emptyMap();
            }
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string, "redirect", requestHeaders);
            return false;
        }
    }

    public static final WebViewClient createWebViewClient(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return new C05871(iframeVideoExtractor);
    }

    /* JADX INFO: renamed from: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebChromeClient$1, reason: invalid class name */
    /* JADX INFO: compiled from: IframeVideoExtractorWebView.kt */
    @Metadata(d1 = {"\u00009\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J\b\u0010\b\u001a\u00020\u0003H\u0016J,\u0010\t\u001a\u00020\n2\b\u0010\u0004\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\f\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\n2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0012\u0010\u0010\u001a\u00020\u00032\b\u0010\u0011\u001a\u0004\u0018\u00010\u000bH\u0016J\u0012\u0010\u0012\u001a\u00020\n2\b\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0016¨\u0006\u0015"}, d2 = {"com/gunes/tv/IframeVideoExtractorWebViewKt$createWebChromeClient$1", "Landroid/webkit/WebChromeClient;", "onShowCustomView", "", "view", "Landroid/view/View;", Callback.METHOD_NAME, "Landroid/webkit/WebChromeClient$CustomViewCallback;", "onHideCustomView", "onCreateWindow", "", "Landroid/webkit/WebView;", "isDialog", "isUserGesture", "resultMsg", "Landroid/os/Message;", "onCloseWindow", "window", "onConsoleMessage", "consoleMessage", "Landroid/webkit/ConsoleMessage;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 extends WebChromeClient {
        final /* synthetic */ IframeVideoExtractor $this_createWebChromeClient;

        AnonymousClass1(IframeVideoExtractor iframeVideoExtractor) {
            this.$this_createWebChromeClient = iframeVideoExtractor;
        }

        @Override // android.webkit.WebChromeClient
        public void onShowCustomView(View view, WebChromeClient.CustomViewCallback callback) {
            IframeVideoExtractorWebViewKt.showCustomFullscreenView(this.$this_createWebChromeClient, view, callback);
        }

        @Override // android.webkit.WebChromeClient
        public void onHideCustomView() {
            IframeVideoExtractorWebViewKt.hideCustomFullscreenView(this.$this_createWebChromeClient);
        }

        @Override // android.webkit.WebChromeClient
        public boolean onCreateWindow(WebView view, boolean isDialog, boolean isUserGesture, Message resultMsg) {
            if (resultMsg == null) {
                return false;
            }
            WebView webView = new WebView(this.$this_createWebChromeClient.getContext());
            final IframeVideoExtractor iframeVideoExtractor = this.$this_createWebChromeClient;
            WebSettings settings = webView.getSettings();
            settings.setJavaScriptEnabled(true);
            settings.setDomStorageEnabled(true);
            settings.setDatabaseEnabled(true);
            settings.setMediaPlaybackRequiresUserGesture(false);
            settings.setMixedContentMode(0);
            settings.setCacheMode(-1);
            settings.setLoadsImagesAutomatically(true);
            settings.setBlockNetworkImage(false);
            settings.setUserAgentString(iframeVideoExtractor.getResolvedIframeUserAgent());
            settings.setSupportMultipleWindows(false);
            settings.setJavaScriptCanOpenWindowsAutomatically(true);
            webView.setWebViewClient(new WebViewClient() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebChromeClient$1$onCreateWindow$popupView$1$2
                @Override // android.webkit.WebViewClient
                public boolean shouldOverrideUrlLoading(WebView popup, WebResourceRequest request) {
                    Uri url;
                    String string;
                    if (request == null || (url = request.getUrl()) == null || (string = url.toString()) == null) {
                        return false;
                    }
                    if (StringsKt.startsWith(string, "intent://", true) || StringsKt.startsWith(string, "market://", true) || StringsKt.startsWith(string, "android-app://", true) || StringsKt.startsWith(string, "tel:", true) || StringsKt.startsWith(string, MailTo.MAILTO_SCHEME, true) || StringsKt.startsWith(string, "whatsapp:", true) || StringsKt.startsWith(string, "tg:", true)) {
                        Log.d("IframeExtractor", "Popup external intent linki engellendi: " + StringsKt.take(string, 120));
                        IframeVideoExtractorWebViewKt.destroyPopupWebView(iframeVideoExtractor, popup);
                        return true;
                    }
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    String lowerCase = string.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str = lowerCase;
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/404/check", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed/404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/video/embed/404", false, 2, (Object) null)) {
                        Log.d("IframeExtractor", "🚫 Popup sahte 404 / devtools yönlendirmesi engellendi: " + StringsKt.take(string, 120));
                        IframeVideoExtractorWebViewKt.destroyPopupWebView(iframeVideoExtractor, popup);
                        return true;
                    }
                    if (IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, string) || IframeVideoExtractorJsKt.isSuspiciousTopLevelNavigation(iframeVideoExtractor, string)) {
                        Log.d("IframeExtractor", "🚫 Popup reklam engellendi ve yok edildi: " + StringsKt.take(string, 120));
                        IframeVideoExtractorWebViewKt.destroyPopupWebView(iframeVideoExtractor, popup);
                        return true;
                    }
                    IframeVideoExtractor iframeVideoExtractor2 = iframeVideoExtractor;
                    Map<String, String> requestHeaders = request.getRequestHeaders();
                    if (requestHeaders == null) {
                        requestHeaders = MapsKt.emptyMap();
                    }
                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "popup", requestHeaders);
                    return false;
                }

                @Override // android.webkit.WebViewClient
                public void onPageStarted(WebView popup, String popupUrl, Bitmap favicon) {
                    super.onPageStarted(popup, popupUrl, favicon);
                    String str = popupUrl;
                    if (str == null || StringsKt.isBlank(str)) {
                        return;
                    }
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    String lowerCase = popupUrl.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    String str2 = lowerCase;
                    if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/404/check", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/embed/404", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/video/embed/404", false, 2, (Object) null)) {
                        Log.d("IframeExtractor", "🚫 Popup sahte 404 / devtools yönlendirmesi durduruldu: " + StringsKt.take(popupUrl, 120));
                        if (popup != null) {
                            popup.stopLoading();
                        }
                        IframeVideoExtractorWebViewKt.destroyPopupWebView(iframeVideoExtractor, popup);
                        return;
                    }
                    if (IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, popupUrl) || IframeVideoExtractorJsKt.isSuspiciousTopLevelNavigation(iframeVideoExtractor, popupUrl)) {
                        Log.d("IframeExtractor", "🚫 Popup reklam sayfası durduruldu ve yok edildi: " + StringsKt.take(popupUrl, 120));
                        if (popup != null) {
                            popup.stopLoading();
                        }
                        IframeVideoExtractorWebViewKt.destroyPopupWebView(iframeVideoExtractor, popup);
                        return;
                    }
                    if (StringsKt.startsWith(popupUrl, "http://", true) || StringsKt.startsWith(popupUrl, "https://", true)) {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, popupUrl, "popup_page", MapsKt.emptyMap());
                    }
                }
            });
            this.$this_createWebChromeClient.getPopupWebViews$app_release().add(webView);
            CookieManager.getInstance().setAcceptThirdPartyCookies(webView, true);
            Object obj = resultMsg.obj;
            WebView.WebViewTransport webViewTransport = obj instanceof WebView.WebViewTransport ? (WebView.WebViewTransport) obj : null;
            if (webViewTransport == null) {
                return false;
            }
            webViewTransport.setWebView(webView);
            resultMsg.sendToTarget();
            Log.d(IframeVideoExtractorWebViewKt.TAG, "Chrome-like popup WebView olusturuldu: gesture=" + isUserGesture + " dialog=" + isDialog);
            return true;
        }

        @Override // android.webkit.WebChromeClient
        public void onCloseWindow(WebView window) {
            this.$this_createWebChromeClient.getPopupWebViews$app_release().remove(window);
            IframeVideoExtractorWebViewKt.destroyPopupWebView(this.$this_createWebChromeClient, window);
        }

        /* JADX WARN: Code duplicated, block: B:135:0x032c  */
        /* JADX WARN: Code duplicated, block: B:194:0x058b  */
        /* JADX WARN: Code duplicated, block: B:205:0x0633  */
        @Override // android.webkit.WebChromeClient
        public boolean onConsoleMessage(ConsoleMessage consoleMessage) {
            String strMessage;
            CharSequence charSequence;
            CharSequence charSequence2;
            CharSequence charSequence3;
            CharSequence charSequence4;
            CharSequence charSequence5;
            CharSequence charSequence6;
            String str;
            String str2;
            CharSequence charSequence7;
            String string;
            if (consoleMessage == null || (strMessage = consoleMessage.message()) == null) {
                return false;
            }
            if (!StringsKt.startsWith$default(strMessage, "dom_summary:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "tap_probe:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "gate_click:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "gate_state:", false, 2, (Object) null)) {
                StringsKt.startsWith$default(strMessage, "script_page:", false, 2, (Object) null);
            }
            if (StringsKt.startsWith$default(strMessage, "script_page:", false, 2, (Object) null)) {
                IframeVideoExtractorJsKt.handleSuspiciousScriptPage(this.$this_createWebChromeClient);
            }
            if (StringsKt.startsWith$default(strMessage, "gunes_trusted_tap:", false, 2, (Object) null)) {
                IframeVideoExtractorAutomationKt.dispatchTrustedNativeTap(this.$this_createWebChromeClient, StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "gunes_trusted_tap:")).toString());
                return true;
            }
            UnifiedMediaSniffer.SnifferEvent consoleMessage2 = UnifiedMediaSniffer.INSTANCE.parseConsoleMessage(strMessage);
            if (consoleMessage2 != null) {
                final IframeVideoExtractor iframeVideoExtractor = this.$this_createWebChromeClient;
                if (consoleMessage2 instanceof UnifiedMediaSniffer.SnifferEvent.MediaFound) {
                    UnifiedMediaSniffer.SnifferEvent.MediaFound mediaFound = (UnifiedMediaSniffer.SnifferEvent.MediaFound) consoleMessage2;
                    String url = mediaFound.getUrl();
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    String lowerCase = url.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (!IframeVideoExtractorNavigationKt.isMediaSegmentUrl(lowerCase)) {
                        String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                        if (StringsKt.isBlank(currentPageUrl) || Intrinsics.areEqual(currentPageUrl, "about:blank")) {
                            currentPageUrl = null;
                        }
                        if (currentPageUrl == null) {
                            currentPageUrl = iframeVideoExtractor.getIframeUrl();
                        }
                        Map mapBuildUniversalHeaders$default = UnifiedNetworkInterceptor.buildUniversalHeaders$default(UnifiedNetworkInterceptor.INSTANCE, mediaFound.getUrl(), currentPageUrl, null, !StringsKt.isBlank(iframeVideoExtractor.getResolvedIframeUserAgent()) ? MapsKt.mapOf(TuplesKt.to("User-Agent", iframeVideoExtractor.getResolvedIframeUserAgent())) : null, 4, null);
                        String str3 = lowerCase;
                        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/hls/", false, 2, (Object) null)) {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, mediaFound.getUrl(), mediaFound.getSource(), mapBuildUniversalHeaders$default);
                        } else if (StringsKt.contains$default((CharSequence) str3, (CharSequence) ".php?", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".php", false, 2, (Object) null) || IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, lowerCase)) {
                            IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, mediaFound.getUrl());
                        } else {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, mediaFound.getUrl(), mediaFound.getSource(), mapBuildUniversalHeaders$default);
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                } else if (consoleMessage2 instanceof UnifiedMediaSniffer.SnifferEvent.SubtitleFound) {
                    UnifiedMediaSniffer.SnifferEvent.SubtitleFound subtitleFound = (UnifiedMediaSniffer.SnifferEvent.SubtitleFound) consoleMessage2;
                    Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(subtitleFound.getUrl(), subtitleFound.getLabel(), subtitleFound.getLanguage());
                    Boolean.valueOf(IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, subtitleFound.getUrl(), pairGuessSubtitleLanguage.component2(), pairGuessSubtitleLanguage.component1(), "universal_sniffer"));
                } else {
                    if (!(consoleMessage2 instanceof UnifiedMediaSniffer.SnifferEvent.IframeDetected)) {
                        throw new NoWhenBranchMatchedException();
                    }
                    String url2 = ((UnifiedMediaSniffer.SnifferEvent.IframeDetected) consoleMessage2).getUrl();
                    if (!StringsKt.isBlank(url2)) {
                        if (StringsKt.startsWith$default(url2, "//", false, 2, (Object) null)) {
                            url2 = "https:" + url2;
                        }
                        final String str4 = url2;
                        String currentPageUrl2 = iframeVideoExtractor.getCurrentPageUrl();
                        String iframeUrl = (StringsKt.isBlank(currentPageUrl2) || Intrinsics.areEqual(currentPageUrl2, "about:blank")) ? null : currentPageUrl2;
                        if (iframeUrl == null) {
                            iframeUrl = iframeVideoExtractor.getIframeUrl();
                        }
                        final String str5 = iframeUrl;
                        if (RapidVidResolver.INSTANCE.isRapidVidUrl(str4)) {
                            new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebChromeClient$1$$ExternalSyntheticLambda0
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorWebViewKt.AnonymousClass1.onConsoleMessage$lambda$1$2(str4, str5, this, iframeVideoExtractor);
                                }
                            }).start();
                        } else {
                            IframeVideoExtractorNavigationKt.maybeQueueFollowUpPage(iframeVideoExtractor, str4, "sniffer_iframe", UnifiedNetworkInterceptor.buildUniversalHeaders$default(UnifiedNetworkInterceptor.INSTANCE, str4, str5, null, null, 12, null));
                        }
                    }
                    Unit unit2 = Unit.INSTANCE;
                }
                return true;
            }
            if (StringsKt.startsWith$default(strMessage, "xhr_response_video:", false, 2, (Object) null)) {
                String string2 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "xhr_response_video:")).toString();
                String lowerCase2 = string2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (StringsKt.isBlank(string2)) {
                    charSequence = ".php?";
                } else {
                    charSequence = ".php?";
                    if (!IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(this.$this_createWebChromeClient, string2) && !IframeVideoExtractorNavigationKt.isMediaSegmentUrl(lowerCase2)) {
                        charSequence2 = "/hls/";
                        charSequence3 = "stream.php";
                        Log.d(IframeVideoExtractorWebViewKt.TAG, "Xhr response video url: " + StringsKt.take(string2, 200));
                        String currentPageUrl3 = this.$this_createWebChromeClient.getCurrentPageUrl();
                        if (StringsKt.isBlank(currentPageUrl3) || Intrinsics.areEqual(currentPageUrl3, "about:blank")) {
                            currentPageUrl3 = null;
                        }
                        if (currentPageUrl3 == null) {
                            currentPageUrl3 = this.$this_createWebChromeClient.getIframeUrl();
                        }
                        LinkedHashMap linkedHashMap = new LinkedHashMap();
                        if (!StringsKt.isBlank(currentPageUrl3)) {
                            linkedHashMap.put(HttpHeaders.REFERER, currentPageUrl3);
                            String strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(this.$this_createWebChromeClient, currentPageUrl3);
                            if (!StringsKt.isBlank(strExtractDomain)) {
                                linkedHashMap.put(HttpHeaders.ORIGIN, strExtractDomain);
                            }
                        }
                        String str6 = lowerCase2;
                        charSequence4 = ".mp4";
                        charSequence5 = ".mpd";
                        charSequence6 = ".m3u8";
                        if (StringsKt.contains$default((CharSequence) str6, charSequence3, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, (CharSequence) "m.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, charSequence6, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, charSequence5, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, charSequence4, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str6, charSequence2, false, 2, (Object) null)) {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string2, "xhr_response_video", linkedHashMap);
                        } else if (StringsKt.contains$default((CharSequence) str6, charSequence, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase2, ".php", false, 2, (Object) null) || IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(this.$this_createWebChromeClient, lowerCase2)) {
                            IframeVideoExtractorResultKt.resolvePhpVideoUrl(this.$this_createWebChromeClient, string2);
                        } else {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string2, "xhr_response", linkedHashMap);
                        }
                    }
                }
                charSequence2 = "/hls/";
                charSequence3 = "stream.php";
                charSequence4 = ".mp4";
                charSequence5 = ".mpd";
                charSequence6 = ".m3u8";
            } else {
                charSequence = ".php?";
                charSequence2 = "/hls/";
                charSequence3 = "stream.php";
                charSequence4 = ".mp4";
                charSequence5 = ".mpd";
                charSequence6 = ".m3u8";
            }
            if (StringsKt.startsWith$default(strMessage, "browser_track_sub:", false, 2, (Object) null)) {
                List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "browser_track_sub:"), new String[]{"|"}, false, 0, 6, (Object) null);
                if (listSplit$default.size() >= 3) {
                    String string3 = StringsKt.trim((CharSequence) listSplit$default.get(0)).toString();
                    String string4 = StringsKt.trim((CharSequence) listSplit$default.get(1)).toString();
                    String string5 = StringsKt.trim((CharSequence) listSplit$default.get(2)).toString();
                    if (!StringsKt.isBlank(string5) && !IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(this.$this_createWebChromeClient, string5)) {
                        Pair<String, String> pairGuessSubtitleLanguage2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(string5, string4, string3);
                        IframeVideoExtractorNavigationKt.addSubtitleIfNew(this.$this_createWebChromeClient, string5, pairGuessSubtitleLanguage2.component2(), pairGuessSubtitleLanguage2.component1(), "browser_track_sub");
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "player_iframe_detected:", false, 2, (Object) null)) {
                final String string6 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "player_iframe_detected:")).toString();
                if (!StringsKt.isBlank(string6)) {
                    if (StringsKt.startsWith$default(string6, "//", false, 2, (Object) null)) {
                        string6 = "https:" + string6;
                    }
                    String lowerCase3 = string6.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    if (!StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) "/m.php", false, 2, (Object) null)) {
                        this.$this_createWebChromeClient.setDetectedPlayerIframeUrl$app_release(string6);
                        String lastProxiedFrameUrl = this.$this_createWebChromeClient.getLastProxiedFrameUrl();
                        if (lastProxiedFrameUrl == null || StringsKt.isBlank(lastProxiedFrameUrl)) {
                            this.$this_createWebChromeClient.setLastProxiedFrameUrl$app_release(string6);
                        }
                    }
                    final String currentPageUrl4 = this.$this_createWebChromeClient.getCurrentPageUrl();
                    if (StringsKt.isBlank(currentPageUrl4) || Intrinsics.areEqual(currentPageUrl4, "about:blank")) {
                        currentPageUrl4 = null;
                    }
                    if (currentPageUrl4 == null) {
                        currentPageUrl4 = this.$this_createWebChromeClient.getIframeUrl();
                    }
                    Log.d(IframeVideoExtractorWebViewKt.TAG, "🎯 Console message: player_iframe_detected: " + string6);
                    if (RapidVidResolver.INSTANCE.isRapidVidUrl(string6)) {
                        final IframeVideoExtractor iframeVideoExtractor2 = this.$this_createWebChromeClient;
                        new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebChromeClient$1$$ExternalSyntheticLambda1
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorWebViewKt.AnonymousClass1.onConsoleMessage$lambda$4(string6, currentPageUrl4, this, iframeVideoExtractor2);
                            }
                        }).start();
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "spa_url_change:", false, 2, (Object) null)) {
                String string7 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "spa_url_change:")).toString();
                if (!StringsKt.isBlank(string7) && !Intrinsics.areEqual(string7, this.$this_createWebChromeClient.getCurrentPageUrl())) {
                    Log.d(IframeVideoExtractorWebViewKt.TAG, "🔄 SPA URL değişti: " + string7 + " (Önceki: " + this.$this_createWebChromeClient.getCurrentPageUrl() + ")");
                    this.$this_createWebChromeClient.setCurrentPageUrl$app_release(string7);
                    Handler mainHandler = this.$this_createWebChromeClient.getMainHandler();
                    final IframeVideoExtractor iframeVideoExtractor3 = this.$this_createWebChromeClient;
                    mainHandler.post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$createWebChromeClient$1$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            IframeVideoExtractorNavigationKt.resolveSubtitleHintsFromCurrentPage(iframeVideoExtractor3, "spa_url_change");
                        }
                    });
                }
            }
            if (StringsKt.startsWith$default(strMessage, "xhr_response_subtitle:", false, 2, (Object) null)) {
                List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "xhr_response_subtitle:"), new String[]{"|"}, false, 2, 2, (Object) null);
                String strNormalizeCandidateUrl = IframeVideoExtractorNavigationKt.normalizeCandidateUrl(this.$this_createWebChromeClient, (String) listSplit$default2.get(0));
                String str7 = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
                if (str7 == null) {
                    str7 = "Unknown";
                }
                if (StringsKt.isBlank(strNormalizeCandidateUrl)) {
                    str = "|";
                } else {
                    Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strNormalizeCandidateUrl, str7, null, 4, null);
                    String str8 = (String) pairGuessSubtitleLanguage$default.component1();
                    String str9 = (String) pairGuessSubtitleLanguage$default.component2();
                    if (StringsKt.isBlank(str7) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(str7)) {
                        str7 = str9;
                    }
                    str = "|";
                    if (IframeVideoExtractorNavigationKt.addSubtitleIfNew(this.$this_createWebChromeClient, strNormalizeCandidateUrl, str7, str8, "XHR altyazı yakalandı")) {
                        Log.d(IframeVideoExtractorWebViewKt.TAG, "📝 XHR altyazı yakalandı: " + strNormalizeCandidateUrl + " (" + str7 + " / " + str8 + ")");
                    }
                }
            } else {
                str = "|";
            }
            if (!StringsKt.startsWith$default(strMessage, "xhr_response_subtitle_content:", false, 2, (Object) null)) {
                str2 = "browser_track_sub:";
                charSequence7 = "m.php";
            } else {
                List listSplit$default3 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "xhr_response_subtitle_content:"), new String[]{str}, false, 2, 2, (Object) null);
                String strNormalizeCandidateUrl2 = IframeVideoExtractorNavigationKt.normalizeCandidateUrl(this.$this_createWebChromeClient, (String) listSplit$default3.get(0));
                String str10 = (String) CollectionsKt.getOrNull(listSplit$default3, 1);
                if (str10 == null) {
                    str10 = "vtt";
                }
                if (StringsKt.isBlank(strNormalizeCandidateUrl2)) {
                    str2 = "browser_track_sub:";
                    charSequence7 = "m.php";
                } else {
                    Pair pairGuessSubtitleLanguage$default2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strNormalizeCandidateUrl2, null, null, 6, null);
                    String str11 = (String) pairGuessSubtitleLanguage$default2.component1();
                    String str12 = (String) pairGuessSubtitleLanguage$default2.component2();
                    charSequence7 = "m.php";
                    str2 = "browser_track_sub:";
                    if (IframeVideoExtractorNavigationKt.addSubtitleIfNew(this.$this_createWebChromeClient, strNormalizeCandidateUrl2, str12, str11, "XHR response body altyazı (" + str10 + ")")) {
                        Log.d(IframeVideoExtractorWebViewKt.TAG, "📝 XHR response body altyazı (" + str10 + "): " + strNormalizeCandidateUrl2 + " (" + str12 + " / " + str11 + ")");
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "fetch_subtitle_detected:", false, 2, (Object) null)) {
                String strNormalizeCandidateUrl3 = IframeVideoExtractorNavigationKt.normalizeCandidateUrl(this.$this_createWebChromeClient, (String) StringsKt.split$default((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "fetch_subtitle_detected:"), new String[]{str}, false, 2, 2, (Object) null).get(0));
                if (!StringsKt.isBlank(strNormalizeCandidateUrl3)) {
                    Pair pairGuessSubtitleLanguage$default3 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(strNormalizeCandidateUrl3, null, null, 6, null);
                    String str13 = (String) pairGuessSubtitleLanguage$default3.component1();
                    String str14 = (String) pairGuessSubtitleLanguage$default3.component2();
                    if (IframeVideoExtractorNavigationKt.addSubtitleIfNew(this.$this_createWebChromeClient, strNormalizeCandidateUrl3, str14, str13, "Fetch altyazı yakalandı")) {
                        Log.d(IframeVideoExtractorWebViewKt.TAG, "📝 Fetch altyazı yakalandı: " + strNormalizeCandidateUrl3 + " (" + str14 + " / " + str13 + ")");
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "jw_caption_available:", false, 2, (Object) null)) {
                List listSplit$default4 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "jw_caption_available:"), new String[]{str}, false, 2, 2, (Object) null);
                String str15 = (String) listSplit$default4.get(0);
                String str16 = (String) CollectionsKt.getOrNull(listSplit$default4, 1);
                if (str16 == null) {
                    str16 = "Unknown";
                }
                Log.d(IframeVideoExtractorWebViewKt.TAG, "📝 JWPlayer caption mevcut: id=" + str15 + " label=" + str16);
            }
            if (StringsKt.startsWith$default(strMessage, "jw_config_subtitle_hint:", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🔍 JW Config altyazı ipucu: " + StringsKt.take(StringsKt.removePrefix(strMessage, (CharSequence) "jw_config_subtitle_hint:"), 2000));
            }
            if (StringsKt.startsWith$default(strMessage, "openPlayer_args:", false, 2, (Object) null)) {
                String strRemovePrefix = StringsKt.removePrefix(strMessage, (CharSequence) "openPlayer_args:");
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🎬 openPlayer çağrıldı: " + StringsKt.take(strRemovePrefix, 300));
                IframeVideoExtractorWebViewKt.extractSubtitlesFromPlayerArgs(this.$this_createWebChromeClient, strRemovePrefix);
            }
            if (StringsKt.startsWith$default(strMessage, "xhr_response_body:", false, 2, (Object) null)) {
                String strRemovePrefix2 = StringsKt.removePrefix(strMessage, (CharSequence) "xhr_response_body:");
                Log.d(IframeVideoExtractorWebViewKt.TAG, "📦 XHR Response: " + StringsKt.take(strRemovePrefix2, 2000));
                String str17 = strRemovePrefix2;
                if (StringsKt.contains$default((CharSequence) str17, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str17, (CharSequence) "#EXT-X-", false, 2, (Object) null)) {
                    Sequence sequenceFindAll$default = Regex.findAll$default(new Regex("https?://[^\\s\"'<>\\\\,\\]]+"), str17, 0, 2, null);
                    IframeVideoExtractor iframeVideoExtractor4 = this.$this_createWebChromeClient;
                    Iterator it = sequenceFindAll$default.iterator();
                    while (it.hasNext()) {
                        String value = ((MatchResult) it.next()).getValue();
                        if (!IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor4, value)) {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor4, value, "xhr_manifest_body", MapsKt.emptyMap());
                        }
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "xhr_hook_error:", false, 2, (Object) null)) {
                Log.w(IframeVideoExtractorWebViewKt.TAG, "⚠️ XHR hook error: " + StringsKt.removePrefix(strMessage, (CharSequence) "xhr_hook_error:"));
            }
            if (StringsKt.startsWith$default(strMessage, "video_src_prop:", false, 2, (Object) null)) {
                String string8 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "video_src_prop:")).toString();
                if (!StringsKt.isBlank(string8) && !IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(this.$this_createWebChromeClient, string8) && !IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebChromeClient, string8)) {
                    Log.d(IframeVideoExtractorWebViewKt.TAG, "🎯 Media element .src hook yakalandı: " + StringsKt.take(string8, 200));
                    String lowerCase4 = string8.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                    String currentPageUrl5 = this.$this_createWebChromeClient.getCurrentPageUrl();
                    if (StringsKt.isBlank(currentPageUrl5) || Intrinsics.areEqual(currentPageUrl5, "about:blank")) {
                        currentPageUrl5 = null;
                    }
                    if (currentPageUrl5 == null) {
                        currentPageUrl5 = this.$this_createWebChromeClient.getIframeUrl();
                    }
                    LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                    if (!StringsKt.isBlank(currentPageUrl5)) {
                        linkedHashMap2.put(HttpHeaders.REFERER, currentPageUrl5);
                        String strExtractDomain2 = IframeVideoExtractorWebViewKt.extractDomain(this.$this_createWebChromeClient, currentPageUrl5);
                        if (!StringsKt.isBlank(strExtractDomain2)) {
                            linkedHashMap2.put(HttpHeaders.ORIGIN, strExtractDomain2);
                        }
                    }
                    String str18 = lowerCase4;
                    if (StringsKt.contains$default((CharSequence) str18, charSequence3, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str18, charSequence7, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str18, charSequence6, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str18, charSequence5, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str18, charSequence4, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str18, charSequence2, false, 2, (Object) null)) {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string8, "video_src_prop", linkedHashMap2);
                    } else if (StringsKt.contains$default((CharSequence) str18, charSequence, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase4, ".php", false, 2, (Object) null) || IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(this.$this_createWebChromeClient, lowerCase4)) {
                        IframeVideoExtractorResultKt.resolvePhpVideoUrl(this.$this_createWebChromeClient, string8);
                    } else {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string8, "video_src_prop", linkedHashMap2);
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "ws_url:", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🔌 WebSocket bağlantısı tespit edildi: " + StringsKt.take(StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "ws_url:")).toString(), 200));
            }
            if (StringsKt.startsWith$default(strMessage, "ws_payload:", false, 2, (Object) null)) {
                String string9 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "ws_payload:")).toString();
                Log.d(IframeVideoExtractorWebViewKt.TAG, "📦 WebSocket payload tespit edildi: " + StringsKt.take(string9, 200));
                IframeVideoExtractorJsKt.extractUrlsFromString(this.$this_createWebChromeClient, string9);
            }
            if (StringsKt.startsWith$default(strMessage, "eval_unpacked:", false, 2, (Object) null)) {
                String string10 = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "eval_unpacked:")).toString();
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🔓 window.eval unpacked kod yakalandı: " + StringsKt.take(string10, 200));
                IframeVideoExtractorJsKt.extractUrlsFromString(this.$this_createWebChromeClient, string10);
            }
            if (StringsKt.startsWith$default(strMessage, "hls_load_source:", false, 2, (Object) null) || StringsKt.startsWith$default(strMessage, "player_hook_src:", false, 2, (Object) null)) {
                if (StringsKt.startsWith$default(strMessage, "hls_load_source:", false, 2, (Object) null)) {
                    string = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "hls_load_source:")).toString();
                } else {
                    string = StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "player_hook_src:")).toString();
                }
                if (!StringsKt.isBlank(string) && !IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(this.$this_createWebChromeClient, string) && !IframeVideoExtractorWebViewKt.isAdUrl(this.$this_createWebChromeClient, string)) {
                    Log.d(IframeVideoExtractorWebViewKt.TAG, "🎮 Player API hook yakalandı: " + StringsKt.take(string, 200));
                    String lowerCase5 = string.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                    String currentPageUrl6 = this.$this_createWebChromeClient.getCurrentPageUrl();
                    if (StringsKt.isBlank(currentPageUrl6) || Intrinsics.areEqual(currentPageUrl6, "about:blank")) {
                        currentPageUrl6 = null;
                    }
                    if (currentPageUrl6 == null) {
                        currentPageUrl6 = this.$this_createWebChromeClient.getIframeUrl();
                    }
                    LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                    if (!StringsKt.isBlank(currentPageUrl6)) {
                        linkedHashMap3.put(HttpHeaders.REFERER, currentPageUrl6);
                        String strExtractDomain3 = IframeVideoExtractorWebViewKt.extractDomain(this.$this_createWebChromeClient, currentPageUrl6);
                        if (!StringsKt.isBlank(strExtractDomain3)) {
                            linkedHashMap3.put(HttpHeaders.ORIGIN, strExtractDomain3);
                        }
                    }
                    String str19 = lowerCase5;
                    if (StringsKt.contains$default((CharSequence) str19, charSequence3, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str19, charSequence7, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str19, charSequence6, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str19, charSequence5, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str19, charSequence4, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str19, charSequence2, false, 2, (Object) null)) {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string, "player_api_hook", linkedHashMap3);
                    } else if (StringsKt.contains$default((CharSequence) str19, charSequence, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase5, ".php", false, 2, (Object) null) || IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(this.$this_createWebChromeClient, lowerCase5)) {
                        IframeVideoExtractorResultKt.resolvePhpVideoUrl(this.$this_createWebChromeClient, string);
                    } else {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(this.$this_createWebChromeClient, string, "player_api_hook", linkedHashMap3);
                    }
                }
            }
            if (StringsKt.startsWith$default(strMessage, "popup_blocked:", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🛡️ Popup Shield: window.open engellendi: " + StringsKt.take(StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "popup_blocked:")).toString(), 120));
            }
            if (StringsKt.startsWith$default(strMessage, "blank_link_intercepted:", false, 2, (Object) null)) {
                Log.d(IframeVideoExtractorWebViewKt.TAG, "🛡️ Popup Shield: target=_blank link yakalandı: " + StringsKt.take(StringsKt.trim((CharSequence) StringsKt.removePrefix(strMessage, (CharSequence) "blank_link_intercepted:")).toString(), 120));
            }
            String str20 = strMessage;
            if (StringsKt.contains$default((CharSequence) str20, (CharSequence) ProxyConfig.MATCH_HTTP, false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "xhr_url:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "fetch_url:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "xhr_response_video:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "xhr_response_subtitle", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, str2, false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "video_src_prop:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "hls_load_source:", false, 2, (Object) null) && !StringsKt.startsWith$default(strMessage, "player_hook_src:", false, 2, (Object) null)) {
                IframeVideoExtractorJsKt.extractFollowUpPagesFromString(this.$this_createWebChromeClient, strMessage);
            }
            if (!StringsKt.contains$default((CharSequence) str20, charSequence6, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, charSequence4, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, charSequence5, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, (CharSequence) "m3u8-proxy", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, (CharSequence) ".srt", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str20, charSequence7, false, 2, (Object) null)) {
                return false;
            }
            Log.d(IframeVideoExtractorWebViewKt.TAG, "Konsolda potansiyel URL: " + StringsKt.take(strMessage, 200));
            IframeVideoExtractorJsKt.extractUrlsFromString(this.$this_createWebChromeClient, strMessage);
            return false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onConsoleMessage$lambda$1$2(String str, String str2, AnonymousClass1 anonymousClass1, IframeVideoExtractor iframeVideoExtractor) {
            Object objM11376constructorimpl;
            RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str, str2);
            if (resolvedMediaResolveSync != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Uri uri = Uri.parse(str);
                    objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                String str3 = (String) objM11376constructorimpl;
                if (str3 == null) {
                    str3 = "https://rapidvid.org";
                }
                iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str3 + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles()));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onConsoleMessage$lambda$4(String str, String str2, AnonymousClass1 anonymousClass1, IframeVideoExtractor iframeVideoExtractor) {
            Object objM11376constructorimpl;
            RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str, str2);
            if (resolvedMediaResolveSync != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Uri uri = Uri.parse(str);
                    objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                String str3 = (String) objM11376constructorimpl;
                if (str3 == null) {
                    str3 = "https://rapidvid.org";
                }
                iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str3 + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles()));
            }
        }
    }

    public static final WebChromeClient createWebChromeClient(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return new AnonymousClass1(iframeVideoExtractor);
    }

    public static final void installNetworkHooks(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (webView != null) {
            webView.evaluateJavascript(UnifiedMediaSniffer.INSTANCE.buildUniversalSnifferJs(), null);
        }
        if (webView != null) {
            webView.evaluateJavascript("(function() {\n    if (window.__videoExtractorHooksInstalled) return;\n    window.__videoExtractorHooksInstalled = true;\n\n    try {\n        var resolveHookUrl = function(raw, base) {\n            if (!raw || typeof raw !== 'string') return '';\n            try {\n                return new URL(raw, base || location.href).href;\n            } catch (re) {\n                if (raw.indexOf('//') === 0) return location.protocol + raw;\n                return raw;\n            }\n        };\n\n        var isAnalyticsUrl = function(raw) {\n            if (!raw || typeof raw !== 'string') return false;\n            var l = raw.toLowerCase();\n            return l.indexOf('/analytics') !== -1 ||\n                l.indexOf('/tracking') !== -1 ||\n                l.indexOf('/track') !== -1 ||\n                l.indexOf('google-analytics') !== -1 ||\n                l.indexOf('/telemetry') !== -1 ||\n                l.indexOf('/beacon') !== -1 ||\n                l.indexOf('/stats') !== -1 ||\n                l.indexOf('/feature-flags') !== -1 ||\n                l.indexOf('clarity.ms') !== -1 ||\n                l.indexOf('turnstile') !== -1 ||\n                l.indexOf('challenges.cloudflare') !== -1 ||\n                l.indexOf('court.fontaine.lol') !== -1 ||\n                (l.indexOf('/playback') !== -1 && (l.indexOf('fontaine') !== -1 || l.indexOf('analytics') !== -1));\n        };\n\n        var isSegmentOrStaticAsset = function(raw) {\n            if (!raw || typeof raw !== 'string') return false;\n            var clean = raw.split('?')[0].split('#')[0].toLowerCase();\n            var last = clean.substring(clean.lastIndexOf('/') + 1);\n            if (clean.endsWith('.jpg') || clean.endsWith('.jpeg') || clean.endsWith('.png') ||\n                clean.endsWith('.webp') || clean.endsWith('.gif') || clean.endsWith('.ts') ||\n                clean.endsWith('.m4s') || clean.endsWith('.key') || clean.endsWith('.vtt') ||\n                clean.endsWith('.srt') || clean.endsWith('.svg') || clean.endsWith('.woff') ||\n                clean.endsWith('.woff2') || clean.endsWith('.ttf') || clean.endsWith('.css') ||\n                clean.endsWith('.ico') || clean.endsWith('.otf') || clean.endsWith('.eot')) {\n                return true;\n            }\n            if (/^(?:seg|segment|chunk|frag|slice|part|image)[-_]?\\d+/i.test(last)) {\n                return true;\n            }\n            if (/^\\d{3,}\\.(txt|ts|m4s|mp4|bin|key|jpg)$/i.test(last)) {\n                return true;\n            }\n            return false;\n        };\n\n        var looksLikeHookVideoUrl = function(raw) {\n            if (!raw || typeof raw !== 'string' || isAnalyticsUrl(raw) || isSegmentOrStaticAsset(raw)) return false;\n            var lowerRaw = raw.toLowerCase();\n            return lowerRaw.indexOf('.m3u8') !== -1 ||\n                lowerRaw.indexOf('m3u8-proxy') !== -1 ||\n                lowerRaw.indexOf('/m3u8') !== -1 ||\n                lowerRaw.indexOf('.mp4') !== -1 ||\n                lowerRaw.indexOf('.mpd') !== -1 ||\n                lowerRaw.indexOf('.mkv') !== -1 ||\n                lowerRaw.indexOf('.webm') !== -1 ||\n                lowerRaw.indexOf('/hls/') !== -1 ||\n                lowerRaw.indexOf('/video/') !== -1 ||\n                lowerRaw.indexOf('/stream') !== -1 ||\n                lowerRaw.indexOf('/play/') !== -1 ||\n                lowerRaw.indexOf('/playback/') !== -1 ||\n                lowerRaw.indexOf('/list/') !== -1 ||\n                lowerRaw.indexOf('/m3u/') !== -1 ||\n                lowerRaw.indexOf('m.php') !== -1 ||\n                (lowerRaw.indexOf('.php?') !== -1 && (lowerRaw.indexOf('v=') !== -1 || lowerRaw.indexOf('id=') !== -1 || lowerRaw.indexOf('file=') !== -1));\n        };\n\n        var looksLikeHookSubtitleUrl = function(raw) {\n            if (!raw || typeof raw !== 'string') return false;\n            var lowerRaw = raw.toLowerCase();\n            return lowerRaw.indexOf('.vtt') !== -1 ||\n                lowerRaw.indexOf('.srt') !== -1 ||\n                lowerRaw.indexOf('.ass') !== -1 ||\n                lowerRaw.indexOf('.ssa') !== -1 ||\n                lowerRaw.indexOf('.ttml') !== -1 ||\n                lowerRaw.indexOf('.dfxp') !== -1 ||\n                lowerRaw.indexOf('opensubtitles') !== -1 ||\n                lowerRaw.indexOf('vdrk') !== -1 ||\n                lowerRaw.indexOf('/subs') !== -1 ||\n                lowerRaw.indexOf('/captions') !== -1 ||\n                lowerRaw.indexOf('/subtitle') !== -1;\n        };\n\n        var emitHookVideo = function(raw, base) {\n            var resolved = resolveHookUrl(raw, base);\n            if (resolved && looksLikeHookVideoUrl(resolved) && !isAnalyticsUrl(resolved)) {\n                console.log('xhr_response_video:' + resolved);\n            }\n        };\n\n        var emitHookSubtitle = function(raw, label, base) {\n            var resolved = resolveHookUrl(raw, base);\n            if (resolved && looksLikeHookSubtitleUrl(resolved)) {\n                console.log('xhr_response_subtitle:' + resolved + '|' + (label || 'Unknown'));\n            }\n        };\n\n        var inspectHookObject = function(obj, base, parentLabel) {\n            if (!obj) return;\n            if (typeof obj === 'string') {\n                if (looksLikeHookSubtitleUrl(obj)) emitHookSubtitle(obj, parentLabel, base);\n                else if (looksLikeHookVideoUrl(obj)) emitHookVideo(obj, base);\n                else {\n                    try {\n                        if (obj.length > 20 && /^[A-Za-z0-9+/=]+$/.test(obj)) {\n                            var decoded = atob(obj);\n                            if (looksLikeHookVideoUrl(decoded)) emitHookVideo(decoded, base);\n                            else if (looksLikeHookSubtitleUrl(decoded)) emitHookSubtitle(decoded, parentLabel, base);\n                        }\n                    } catch (e) {}\n                }\n                return;\n            }\n            if (typeof obj !== 'object') return;\n\n            if (Array.isArray(obj)) {\n                obj.forEach(function(item) { inspectHookObject(item, base, parentLabel); });\n                return;\n            }\n\n            var label = obj.display || obj.label || obj.language || obj.lang || obj.name || obj.title || parentLabel || 'Unknown';\n            ['url', 'file', 'src', 'uri', 'href', 'stream', 'playlist', 'hls', 'SubDownloadLink'].forEach(function(key) {\n                if (typeof obj[key] === 'string') {\n                    if (looksLikeHookSubtitleUrl(obj[key])) emitHookSubtitle(obj[key], label, base);\n                    else if (looksLikeHookVideoUrl(obj[key])) emitHookVideo(obj[key], base);\n                    else if (obj.type === 'hls' || obj.mimeType === 'application/vnd.apple.mpegurl') {\n                        emitHookVideo(obj[key], base);\n                    }\n                }\n            });\n\n            Object.keys(obj).forEach(function(key) {\n                var value = obj[key];\n                if (value && typeof value === 'object') inspectHookObject(value, base, label);\n            });\n        };\n\n        var originalFetch = window.fetch;\n        if (originalFetch) {\n            window.fetch = function(input, init) {\n                var fetchUrl = '';\n                try {\n                    fetchUrl = typeof input === 'string' ? input : (input && input.url ? input.url : '');\n                    if (fetchUrl) console.log('fetch_url:' + fetchUrl);\n                } catch (e) {}\n                var p = originalFetch.apply(this, arguments);\n                try {\n                    p.then(function(resp) {\n                        try {\n                            var respUrl = resp.url || '';\n                            var lowerRespUrl = String(respUrl || '').toLowerCase();\n                            var lowerFetchUrl = String(fetchUrl || '').toLowerCase();\n                            if (\n                                !isSegmentOrStaticAsset(respUrl) &&\n                                (lowerRespUrl.indexOf('.m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('m3u8-proxy') !== -1 ||\n                                lowerRespUrl.indexOf('/m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('.mp4') !== -1 ||\n                                lowerRespUrl.indexOf('.mpd') !== -1 ||\n                                lowerRespUrl.indexOf('/hls/') !== -1 ||\n                                lowerRespUrl.indexOf('/video/') !== -1 ||\n                                lowerRespUrl.indexOf('/stream') !== -1 ||\n                                lowerRespUrl.indexOf('/play/') !== -1 ||\n                                lowerRespUrl.indexOf('/playback/') !== -1 ||\n                                lowerRespUrl.indexOf('.php') !== -1 ||\n                                lowerRespUrl.indexOf('/list/') !== -1 ||\n                                lowerRespUrl.indexOf('/m3u/') !== -1) &&\n                                !isAnalyticsUrl(respUrl)\n                            ) {\n                                console.log('xhr_response_video:' + respUrl);\n                            }\n\n                            var shouldInspectBody =\n                                lowerRespUrl.indexOf('.m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('m3u8') !== -1 ||\n                                lowerFetchUrl.indexOf('m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('playlist') !== -1 ||\n                                lowerFetchUrl.indexOf('playlist') !== -1 ||\n                                lowerRespUrl.indexOf('dplayer') !== -1 ||\n                                lowerFetchUrl.indexOf('dplayer') !== -1 ||\n                                lowerRespUrl.indexOf('m.php') !== -1 ||\n                                lowerFetchUrl.indexOf('m.php') !== -1 ||\n                                lowerRespUrl.indexOf('/dl?') !== -1 ||\n                                lowerRespUrl.indexOf('op=get_stream') !== -1 ||\n                                lowerFetchUrl.indexOf('/dl?') !== -1 ||\n                                lowerFetchUrl.indexOf('op=get_stream') !== -1 ||\n                                lowerRespUrl.indexOf('securevideotoken') !== -1 ||\n                                lowerFetchUrl.indexOf('securevideotoken') !== -1 ||\n                                lowerRespUrl.indexOf('/webtv/secure') !== -1 ||\n                                lowerFetchUrl.indexOf('/webtv/secure') !== -1 ||\n                                lowerRespUrl.indexOf('/ajax/streaming') !== -1 ||\n                                lowerFetchUrl.indexOf('/ajax/streaming') !== -1 ||\n                                lowerRespUrl.indexOf('/getvideo/') !== -1 ||\n                                lowerFetchUrl.indexOf('/getvideo/') !== -1 ||\n                                lowerRespUrl.indexOf('/source') !== -1 ||\n                                lowerRespUrl.indexOf('/list/') !== -1 ||\n                                lowerRespUrl.indexOf('/m3u/') !== -1 ||\n                                lowerRespUrl.indexOf('febbox') !== -1 ||\n                                lowerRespUrl.indexOf('fontaine') !== -1 ||\n                                lowerRespUrl.indexOf('workers.dev') !== -1 ||\n                                lowerFetchUrl.indexOf('workers.dev') !== -1 ||\n                                lowerRespUrl.indexOf('/traffic') !== -1 ||\n                                lowerRespUrl.indexOf('/api/') !== -1 ||\n                                lowerRespUrl.indexOf('/media/') !== -1 ||\n                                lowerRespUrl.indexOf('tmdb') !== -1 ||\n                                lowerRespUrl.indexOf('vdrk') !== -1 ||\n                                lowerFetchUrl.indexOf('vdrk') !== -1 ||\n                                lowerRespUrl.indexOf('natsuki') !== -1 ||\n                                lowerFetchUrl.indexOf('natsuki') !== -1 ||\n                                lowerRespUrl.indexOf('opensubtitles') !== -1 ||\n                                lowerFetchUrl.indexOf('opensubtitles') !== -1 ||\n                                lowerRespUrl.indexOf('wyzie') !== -1 ||\n                                lowerFetchUrl.indexOf('wyzie') !== -1 ||\n                                lowerRespUrl.indexOf('granite') !== -1 ||\n                                lowerFetchUrl.indexOf('granite') !== -1 ||\n                                lowerRespUrl.indexOf('caption') !== -1 ||\n                                lowerFetchUrl.indexOf('caption') !== -1 ||\n                                lowerRespUrl.indexOf('subtitle') !== -1 ||\n                                lowerFetchUrl.indexOf('subtitle') !== -1 ||\n                                lowerRespUrl.indexOf('sub.') !== -1 ||\n                                lowerFetchUrl.indexOf('sub.') !== -1 ||\n                                lowerRespUrl.indexOf('server_lookup') !== -1 ||\n                                lowerFetchUrl.indexOf('server_lookup') !== -1 ||\n                                lowerRespUrl.indexOf('lookup') !== -1 ||\n                                lowerFetchUrl.indexOf('lookup') !== -1 ||\n                                lowerRespUrl.indexOf('stream_lookup') !== -1 ||\n                                lowerFetchUrl.indexOf('stream_lookup') !== -1 ||\n                                lowerRespUrl.indexOf('manifest') !== -1 ||\n                                lowerFetchUrl.indexOf('manifest') !== -1 ||\n                                lowerRespUrl.indexOf('auth') !== -1 ||\n                                lowerFetchUrl.indexOf('auth') !== -1 ||\n                                lowerRespUrl.indexOf('token') !== -1 ||\n                                lowerFetchUrl.indexOf('token') !== -1 ||\n                                lowerRespUrl.indexOf('key') !== -1 ||\n                                lowerFetchUrl.indexOf('key') !== -1;\n\n                            if (shouldInspectBody && resp.clone) {\n                                try {\n                                    resp.clone().text().then(function(text) {\n                                        try {\n                                            if (!text || text.length > 500000) return;\n                                            var base = respUrl || fetchUrl || location.href;\n                                            var cleaned = text.replace(/\\\\\\//g, '/');\n\n                                            if (text.indexOf('#EXTM3U') !== -1 || text.indexOf('#EXT-X-') !== -1) {\n                                                var m3u8Url = resolveHookUrl(respUrl || fetchUrl, base);\n                                                if (m3u8Url && !isAnalyticsUrl(m3u8Url) && !isSegmentOrStaticAsset(m3u8Url)) {\n                                                    console.log('xhr_response_video:' + m3u8Url);\n                                                }\n                                                if (text.indexOf('#EXT-X-STREAM-INF') !== -1) {\n                                                    var lines = text.split('\\n');\n                                                    for (var li = 0; li < lines.length; li++) {\n                                                        var line = lines[li].trim();\n                                                        if (li > 0 && lines[li - 1].trim().indexOf('#EXT-X-STREAM-INF') !== -1 && !line.startsWith('#')) {\n                                                            var streamUrl = resolveHookUrl(line, m3u8Url);\n                                                            if (streamUrl && !isAnalyticsUrl(streamUrl) && !isSegmentOrStaticAsset(streamUrl)) {\n                                                                console.log('xhr_response_video:' + streamUrl);\n                                                            }\n                                                        }\n                                                    }\n                                                }\n                                            }\n\n                                            try {\n                                                inspectHookObject(JSON.parse(text), base, '');\n                                            } catch (jsonError) {}\n\n                                            var fileJsonMatches = cleaned.match(/\"file\"\\s*:\\s*\"(https?:\\/\\/[^\"]+)\"/g);\n                                            if (fileJsonMatches) {\n                                                for (var fji = 0; fji < fileJsonMatches.length; fji++) {\n                                                    var fjUrl = fileJsonMatches[fji].replace(/\"file\"\\s*:\\s*\"/, '').replace(/\"$/, '');\n                                                    emitHookVideo(fjUrl, base);\n                                                }\n                                            }\n\n                                            var videoMatches = cleaned.match(/https?:\\/\\/[^\\s\"'<>\\\\,\\]]+(?:\\.(?:m3u8|mp4|mpd|mkv|webm)|m3u8-proxy|\\/hls\\/|\\/stream|\\/m3u\\/|\\/m\\.php\\?)(?:\\?[^\"'\\s<>\\\\,\\]]*)?/gi);\n                                            if (videoMatches) {\n                                                for (var vi = 0; vi < videoMatches.length; vi++) {\n                                                    if (!isAnalyticsUrl(videoMatches[vi])) {\n                                                        emitHookVideo(videoMatches[vi], base);\n                                                    }\n                                                }\n                                            }\n\n                                            var subtitleMatches = cleaned.match(/(?:https?:)?(?:\\/\\/|\\/)[^\\s\"'<>\\\\,\\]]+\\.(?:vtt|srt|ass|ssa|ttml|dfxp)(?:\\?[^\"'\\s<>\\\\,\\]]*)?/gi);\n                                            if (subtitleMatches) {\n                                                for (var si = 0; si < subtitleMatches.length; si++) emitHookSubtitle(subtitleMatches[si], 'Unknown', base);\n                                            }\n                                        } catch (bodyError) {}\n                                    });\n                                } catch (cloneError) {}\n                            }\n                        } catch (fe) {}\n                        return resp;\n                    });\n                } catch (e2) {}\n                return p;\n            };\n        }\n    } catch (e) {}\n\n    try {\n        var notifyUrlChange = function(newUrl) {\n            try {\n                if (newUrl && typeof newUrl === 'string') {\n                    console.log('spa_url_change:' + new URL(newUrl, location.href).href);\n                }\n            } catch (e) {}\n        };\n        var originalPushState = history.pushState;\n        if (originalPushState) {\n            history.pushState = function() {\n                var ret = originalPushState.apply(this, arguments);\n                if (arguments.length >= 3 && arguments[2]) notifyUrlChange(arguments[2]);\n                return ret;\n            };\n        }\n        var originalReplaceState = history.replaceState;\n        if (originalReplaceState) {\n            history.replaceState = function() {\n                var ret = originalReplaceState.apply(this, arguments);\n                if (arguments.length >= 3 && arguments[2]) notifyUrlChange(arguments[2]);\n                return ret;\n            };\n        }\n    } catch (e) {}\n\n    try {\n        var originalOpen = XMLHttpRequest.prototype.open;\n        var originalSend = XMLHttpRequest.prototype.send;\n\n        XMLHttpRequest.prototype.open = function(method, url) {\n            try {\n                this._hookedUrl = url || '';\n                if (url) console.log('xhr_url:' + url);\n            } catch (e) {}\n            return originalOpen.apply(this, arguments);\n        };\n\n        XMLHttpRequest.prototype.send = function(body) {\n            try {\n                var self = this;\n                var url = self._hookedUrl || '';\n                self.addEventListener('load', function() {\n                    try {\n                        if (self.responseType && self.responseType !== '' && self.responseType !== 'text') {\n                            var lowerRespUrl = String(url || '').toLowerCase();\n                            if (\n                                !isSegmentOrStaticAsset(url) &&\n                                (lowerRespUrl.indexOf('.m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('m3u8-proxy') !== -1 ||\n                                lowerRespUrl.indexOf('/m3u8') !== -1 ||\n                                lowerRespUrl.indexOf('.mp4') !== -1 ||\n                                lowerRespUrl.indexOf('.mpd') !== -1 ||\n                                lowerRespUrl.indexOf('/hls/') !== -1 ||\n                                lowerRespUrl.indexOf('/video/') !== -1 ||\n                                lowerRespUrl.indexOf('/stream') !== -1 ||\n                                lowerRespUrl.indexOf('/m3u/') !== -1 ||\n                                lowerRespUrl.indexOf('/list/') !== -1 ||\n                                lowerRespUrl.indexOf('m.php') !== -1) &&\n                                !isAnalyticsUrl(url)\n                            ) {\n                                console.log('xhr_response_video:' + url);\n                            }\n                            return;\n                        }\n                        var text = self.responseText || '';\n                        var ct = '';\n                        try { ct = self.getResponseHeader('content-type') || ''; } catch (ce) {}\n                        var lowerUrl = String(url || '').toLowerCase();\n                        var urlLooksRelevant =\n                            lowerUrl.indexOf('playlist') !== -1 ||\n                            lowerUrl.indexOf('dplayer') !== -1 ||\n                            lowerUrl.indexOf('m.php') !== -1 ||\n                            lowerUrl.indexOf('source') !== -1 ||\n                            lowerUrl.indexOf('player') !== -1 ||\n                            lowerUrl.indexOf('video') !== -1 ||\n                            lowerUrl.indexOf('embed') !== -1 ||\n                            lowerUrl.indexOf('subtitle') !== -1 ||\n                            lowerUrl.indexOf('caption') !== -1 ||\n                            lowerUrl.indexOf('sub') !== -1 ||\n                            lowerUrl.indexOf('altyazi') !== -1 ||\n                            lowerUrl.indexOf('.vtt') !== -1 ||\n                            lowerUrl.indexOf('.srt') !== -1 ||\n                            lowerUrl.indexOf('.php') !== -1 ||\n                            lowerUrl.indexOf('m3u8') !== -1 ||\n                            lowerUrl.indexOf('workers.dev') !== -1 ||\n                            lowerUrl.indexOf('proxy') !== -1 ||\n                            lowerUrl.indexOf('securevideotoken') !== -1 ||\n                            lowerUrl.indexOf('/webtv/secure') !== -1 ||\n                            lowerUrl.indexOf('/ajax/streaming') !== -1 ||\n                            lowerUrl.indexOf('/getvideo/') !== -1 ||\n                            lowerUrl.indexOf('track') !== -1 ||\n                            lowerUrl.indexOf('tt') !== -1 ||\n                            lowerUrl.indexOf('/list/') !== -1 ||\n                            lowerUrl.indexOf('/m3u/') !== -1 ||\n                            lowerUrl.indexOf('febbox') !== -1 ||\n                            lowerUrl.indexOf('fontaine') !== -1 ||\n                            lowerUrl.indexOf('/traffic') !== -1 ||\n                            lowerUrl.indexOf('/api/') !== -1 ||\n                            lowerUrl.indexOf('/media/') !== -1 ||\n                            lowerUrl.indexOf('tmdb') !== -1 ||\n                            lowerUrl.indexOf('vdrk') !== -1 ||\n                            lowerUrl.indexOf('natsuki') !== -1 ||\n                            lowerUrl.indexOf('opensubtitles') !== -1 ||\n                            lowerUrl.indexOf('wyzie') !== -1 ||\n                            lowerUrl.indexOf('granite') !== -1 ||\n                            lowerUrl.indexOf('server_lookup') !== -1 ||\n                            lowerUrl.indexOf('lookup') !== -1 ||\n                            lowerUrl.indexOf('stream_lookup') !== -1 ||\n                            lowerUrl.indexOf('manifest') !== -1 ||\n                            lowerUrl.indexOf('auth') !== -1 ||\n                            lowerUrl.indexOf('token') !== -1 ||\n                            lowerUrl.indexOf('key') !== -1;\n\n                        if (ct.indexOf('text/vtt') !== -1 || ct.indexOf('subrip') !== -1) {\n                            console.log('xhr_response_subtitle_content:' + url + '|' + (ct.indexOf('text/vtt') !== -1 ? 'vtt' : 'srt'));\n                        }\n\n                        // Check if response body is an HLS playlist (#EXTM3U)\n                        if (text && (text.indexOf('#EXTM3U') !== -1 || text.indexOf('#EXT-X-') !== -1)) {\n                            var resolvedPlaylistUrl = resolveHookUrl(url, location.href);\n                            if (resolvedPlaylistUrl && !isAnalyticsUrl(resolvedPlaylistUrl) && !isSegmentOrStaticAsset(resolvedPlaylistUrl)) {\n                                console.log('xhr_response_video:' + resolvedPlaylistUrl);\n                            }\n                            if (text.indexOf('#EXT-X-STREAM-INF') !== -1) {\n                                var m3u8Lines = text.split('\\n');\n                                for (var mli = 0; mli < m3u8Lines.length; mli++) {\n                                    var mLine = m3u8Lines[mli].trim();\n                                    if (mli > 0 && m3u8Lines[mli - 1].trim().indexOf('#EXT-X-STREAM-INF') !== -1 && !mLine.startsWith('#')) {\n                                        var subStream = resolveHookUrl(mLine, resolvedPlaylistUrl);\n                                        if (subStream && !isAnalyticsUrl(subStream) && !isSegmentOrStaticAsset(subStream)) {\n                                            console.log('xhr_response_video:' + subStream);\n                                        }\n                                    }\n                                }\n                            }\n                        }\n\n                        if (!text || text.length === 0 || text.length >= 500000 || !urlLooksRelevant) {\n                            return;\n                        }\n\n                        var baseXhr = resolveHookUrl(url, location.href);\n                        try {\n                            inspectHookObject(JSON.parse(text), baseXhr, '');\n                        } catch (jsonErr) {}\n\n                        var cleaned = text.replace(/\\\\\\//g, '/');\n                        var fileJsonMatches = cleaned.match(/\"file\"\\s*:\\s*\"(https?:\\/\\/[^\"]+)\"/g);\n                        if (fileJsonMatches) {\n                            for (var fji = 0; fji < fileJsonMatches.length; fji++) {\n                                var fjUrl = fileJsonMatches[fji].replace(/\"file\"\\s*:\\s*\"/, '').replace(/\"$/, '');\n                                emitHookVideo(fjUrl, baseXhr);\n                            }\n                        }\n\n                        var absUrls = cleaned.match(/https?:\\/\\/[^\\s\"'<>\\\\,\\]]+/gi);\n                        if (absUrls) {\n                            for (var i = 0; i < absUrls.length; i++) {\n                                var absUrl = absUrls[i];\n                                var lowerAbs = String(absUrl || '').toLowerCase();\n                                if (\n                                    lowerAbs.indexOf('.vtt') !== -1 ||\n                                    lowerAbs.indexOf('.srt') !== -1 ||\n                                    lowerAbs.indexOf('.ass') !== -1 ||\n                                    lowerAbs.indexOf('.ssa') !== -1 ||\n                                    lowerAbs.indexOf('.ttml') !== -1 ||\n                                    lowerAbs.indexOf('.dfxp') !== -1\n                                ) {\n                                    console.log('xhr_response_subtitle:' + absUrl + '|Unknown');\n                                } else if (\n                                    !isSegmentOrStaticAsset(absUrl) &&\n                                    (lowerAbs.indexOf('.m3u8') !== -1 ||\n                                    lowerAbs.indexOf('m3u8-proxy') !== -1 ||\n                                    lowerAbs.indexOf('/m3u8') !== -1 ||\n                                    lowerAbs.indexOf('.mp4') !== -1 ||\n                                    lowerAbs.indexOf('.mpd') !== -1 ||\n                                    lowerAbs.indexOf('.mkv') !== -1 ||\n                                    lowerAbs.indexOf('.webm') !== -1 ||\n                                    lowerAbs.indexOf('.php') !== -1 ||\n                                    lowerAbs.indexOf('/hls/') !== -1 ||\n                                    lowerAbs.indexOf('/video/') !== -1 ||\n                                    lowerAbs.indexOf('/stream') !== -1 ||\n                                    lowerAbs.indexOf('/play/') !== -1 ||\n                                    lowerAbs.indexOf('/playback/') !== -1 ||\n                                    lowerAbs.indexOf('/list/') !== -1 ||\n                                    lowerAbs.indexOf('/m3u/') !== -1 ||\n                                    lowerAbs.indexOf('m.php') !== -1) &&\n                                    !isAnalyticsUrl(absUrl)\n                                ) {\n                                    console.log('xhr_response_video:' + absUrl);\n                                }\n                            }\n                        }\n                    } catch (innerErr) {}\n                });\n            } catch (sendErr) {}\n            return originalSend.apply(this, arguments);\n        };\n    } catch (e) {}\n\n    try {\n        var hookPlayerMethod = function(methodName) {\n            var wrap = function(fn) {\n                return function() {\n                    try {\n                        console.log('openPlayer_args:' + JSON.stringify(Array.prototype.slice.call(arguments)));\n                        for (var a = 0; a < arguments.length; a++) {\n                            inspectHookObject(arguments[a], location.href, '');\n                        }\n                    } catch (he) {}\n                    return fn.apply(this, arguments);\n                };\n            };\n            if (typeof window[methodName] === 'function') {\n                window[methodName] = wrap(window[methodName]);\n            } else {\n                var _savedFn = undefined;\n                Object.defineProperty(window, methodName, {\n                    configurable: true,\n                    enumerable: true,\n                    get: function() { return _savedFn; },\n                    set: function(val) {\n                        _savedFn = (typeof val === 'function') ? wrap(val) : val;\n                    }\n                });\n            }\n        };\n        ['openPlayer', 'initPlayer', 'loadPlayer', 'setupPlayer'].forEach(hookPlayerMethod);\n    } catch (pe) {}\n})();", null);
        }
    }

    public static final boolean isAdUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List<String> player_essential_whitelist = IframeVideoExtractorConstantsKt.getPLAYER_ESSENTIAL_WHITELIST();
        if (!(player_essential_whitelist instanceof Collection) || !player_essential_whitelist.isEmpty()) {
            Iterator<T> it = player_essential_whitelist.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return false;
                }
            }
        }
        if (isRelaxedIframeSupportUrl(iframeVideoExtractor, url)) {
            return false;
        }
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) lowerCase, '?', 0, false, 6, (Object) null);
        if (iIndexOf$default >= 0) {
            lowerCase = lowerCase.substring(0, iIndexOf$default);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "substring(...)");
        }
        List<String> ad_blocklist = IframeVideoExtractorConstantsKt.getAD_BLOCKLIST();
        if (!(ad_blocklist instanceof Collection) || !ad_blocklist.isEmpty()) {
            Iterator<T> it2 = ad_blocklist.iterator();
            while (it2.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        List<String> ad_url_patterns = IframeVideoExtractorConstantsKt.getAD_URL_PATTERNS();
        if (!(ad_url_patterns instanceof Collection) || !ad_url_patterns.isEmpty()) {
            Iterator<T> it3 = ad_url_patterns.iterator();
            while (it3.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it3.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        return false;
    }

    public static final WebResourceResponse createEmptyResponse(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Map mapEmptyMap = MapsKt.emptyMap();
        byte[] bytes = "".getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        return new WebResourceResponse("text/plain", "UTF-8", 204, "No Content", mapEmptyMap, new ByteArrayInputStream(bytes));
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:44:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:46:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:49:0x00de  */
    /* JADX WARN: Code duplicated, block: B:57:? A[RETURN, SYNTHETIC] */
    public static final String extractDomain(IframeVideoExtractor iframeVideoExtractor, String url) {
        Object objM11376constructorimpl;
        Uri uri;
        String scheme;
        String lowerCase;
        String str;
        Object objM11376constructorimpl2;
        String str2 = ProxyConfig.MATCH_HTTPS;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        try {
            Uri uri2 = Uri.parse(url);
            String scheme2 = uri2.getScheme();
            if (scheme2 != null) {
                lowerCase = scheme2.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            String host = uri2.getHost();
            if ((Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTP) || Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTPS)) && (str = host) != null && !StringsKt.isBlank(str)) {
                return uri2.getScheme() + "://" + uri2.getHost();
            }
            try {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(Uri.parse(iframeVideoExtractor.getIframeUrl()));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = null;
                }
                Uri uri3 = (Uri) objM11376constructorimpl2;
                if ((uri3 != null ? uri3.getHost() : null) == null) {
                    return url;
                }
                String scheme3 = uri3.getScheme();
                if (scheme3 == null) {
                    scheme3 = ProxyConfig.MATCH_HTTPS;
                }
                return scheme3 + "://" + uri3.getHost();
            } catch (Throwable th2) {
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                uri = (Uri) objM11376constructorimpl;
                if ((uri != null ? uri.getHost() : null) != null) {
                    return url;
                }
                scheme = uri.getScheme();
                if (scheme != null) {
                    str2 = scheme;
                }
                return str2 + "://" + uri.getHost();
            }
        } catch (Exception unused) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(iframeVideoExtractor.getIframeUrl()));
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            uri = (Uri) objM11376constructorimpl;
            if ((uri != null ? uri.getHost() : null) != null) {
                return url;
            }
            scheme = uri.getScheme();
            if (scheme != null) {
                str2 = scheme;
            }
            return str2 + "://" + uri.getHost();
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002c  */
    public static final Map<String, String> buildHeaders(IframeVideoExtractor iframeVideoExtractor, String str) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
        if (str == null) {
            str = iframeVideoExtractor.getIframeUrl();
        } else {
            if (!StringsKt.startsWith(str, "http://", true) && !StringsKt.startsWith(str, "https://", true)) {
                str = null;
            }
            if (str == null) {
                str = iframeVideoExtractor.getIframeUrl();
            }
        }
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            linkedHashMap.put(HttpHeaders.REFERER, str);
            linkedHashMap.put(HttpHeaders.ORIGIN, extractDomain(iframeVideoExtractor, str));
        }
        return linkedHashMap;
    }

    public static /* synthetic */ Map buildNavigationHeaders$default(IframeVideoExtractor iframeVideoExtractor, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return buildNavigationHeaders(iframeVideoExtractor, str, map);
    }

    public static final Map<String, String> buildNavigationHeaders(IframeVideoExtractor iframeVideoExtractor, String str, Map<String, String> extraHeaders) {
        Object next;
        Object next2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(extraHeaders, "extraHeaders");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
        if (str == null) {
            String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
            if (StringsKt.isBlank(currentPageUrl)) {
                currentPageUrl = iframeVideoExtractor.getIframeUrl();
            }
            str = currentPageUrl;
        }
        String str2 = str;
        boolean z = true;
        if (str2 == null || StringsKt.isBlank(str2) || (!StringsKt.startsWith(str, "http://", true) && !StringsKt.startsWith(str, "https://", true))) {
            str = iframeVideoExtractor.getIframeUrl();
        }
        String str3 = str;
        if (str3 != null && !StringsKt.isBlank(str3) && (StringsKt.startsWith(str, "http://", true) || StringsKt.startsWith(str, "https://", true))) {
            String strExtractDomain = extractDomain(iframeVideoExtractor, str);
            String str4 = strExtractDomain;
            if (!StringsKt.isBlank(str4) && !StringsKt.endsWith$default(strExtractDomain, "/", false, 2, (Object) null)) {
                str = strExtractDomain + "/";
            }
            linkedHashMap.put(HttpHeaders.REFERER, str);
            if (!StringsKt.isBlank(str4)) {
                linkedHashMap.put(HttpHeaders.ORIGIN, strExtractDomain);
            }
        }
        String str5 = extraHeaders.get(HttpHeaders.ACCEPT_LANGUAGE);
        if (str5 != null) {
            if (StringsKt.isBlank(str5)) {
                str5 = null;
            }
            if (str5 != null) {
                linkedHashMap.put(HttpHeaders.ACCEPT_LANGUAGE, str5);
            }
        }
        String str6 = extraHeaders.get(HttpHeaders.COOKIE);
        if (str6 != null) {
            if (StringsKt.isBlank(str6)) {
                str6 = null;
            }
            if (str6 != null) {
                linkedHashMap.put(HttpHeaders.COOKIE, str6);
            }
        }
        for (Map.Entry<String, String> entry : extraHeaders.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            if (!StringsKt.equals(key, HttpHeaders.X_REQUESTED_WITH, true) && (!StringsKt.equals(key, "sec-ch-ua", true) || !StringsKt.contains((CharSequence) value, (CharSequence) "Android WebView", true))) {
                if (!StringsKt.isBlank(value)) {
                    Iterator it = linkedHashMap.keySet().iterator();
                    do {
                        if (!it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!StringsKt.equals((String) next2, key, true));
                    String str7 = (String) next2;
                    if (str7 != null) {
                    }
                    linkedHashMap.put(key, value);
                }
            }
        }
        Iterator it2 = linkedHashMap.entrySet().iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
        Map.Entry entry2 = (Map.Entry) next;
        String str8 = entry2 != null ? (String) entry2.getValue() : null;
        Set<String> setKeySet = extraHeaders.keySet();
        if (!(setKeySet instanceof Collection) || !setKeySet.isEmpty()) {
            Iterator<T> it3 = setKeySet.iterator();
            do {
                if (!it3.hasNext()) {
                    z = false;
                    break;
                }
            } while (!StringsKt.equals((String) it3.next(), HttpHeaders.ORIGIN, true));
        } else {
            z = false;
            break;
        }
        String str9 = str8;
        if (str9 != null && !StringsKt.isBlank(str9) && !z) {
            String strExtractDomain2 = extractDomain(iframeVideoExtractor, str8);
            if (!StringsKt.isBlank(strExtractDomain2)) {
                linkedHashMap.put(HttpHeaders.ORIGIN, strExtractDomain2);
            }
        }
        if (!linkedHashMap.containsKey("Accept")) {
            linkedHashMap.put("Accept", "*/*");
        }
        if (!linkedHashMap.containsKey(HttpHeaders.SEC_FETCH_SITE)) {
            linkedHashMap.put(HttpHeaders.SEC_FETCH_SITE, "cross-site");
        }
        if (!linkedHashMap.containsKey(HttpHeaders.SEC_FETCH_MODE)) {
            linkedHashMap.put(HttpHeaders.SEC_FETCH_MODE, "cors");
        }
        if (!linkedHashMap.containsKey(HttpHeaders.SEC_FETCH_DEST)) {
            linkedHashMap.put(HttpHeaders.SEC_FETCH_DEST, "empty");
        }
        return linkedHashMap;
    }

    private static final boolean hostMatchesSuffix(String str, String str2) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String lowerCase2 = str2.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (Intrinsics.areEqual(lowerCase, lowerCase2)) {
            return true;
        }
        StringBuilder sb = new StringBuilder(".");
        sb.append(lowerCase2);
        return StringsKt.endsWith$default(lowerCase, sb.toString(), false, 2, (Object) null);
    }

    private static final boolean hostMatchesAnySuffix(String str, List<String> list) {
        List<String> list2 = list;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            return false;
        }
        Iterator<T> it = list2.iterator();
        while (it.hasNext()) {
            if (hostMatchesSuffix(str, (String) it.next())) {
                return true;
            }
        }
        return false;
    }

    public static final String extractHost(IframeVideoExtractor iframeVideoExtractor, String url) {
        String lowerCase;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        try {
            String host = Uri.parse(url).getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            return lowerCase == null ? "" : lowerCase;
        } catch (Exception unused) {
            return "";
        }
    }

    public static final boolean isRelaxedIframeHost(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        return hostMatchesAnySuffix(extractHost(iframeVideoExtractor, url), IframeVideoExtractorConstantsKt.getRELAXED_IFRAME_HOST_SUFFIXES());
    }

    public static final boolean isRelaxedIframeContext(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
        if (StringsKt.isBlank(currentPageUrl)) {
            currentPageUrl = iframeVideoExtractor.getIframeUrl();
        }
        return isRelaxedIframeHost(iframeVideoExtractor, currentPageUrl) || isRelaxedIframeHost(iframeVideoExtractor, iframeVideoExtractor.getIframeUrl());
    }

    public static final boolean isRelaxedIframeSupportUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        if (!isRelaxedIframeContext(iframeVideoExtractor)) {
            return false;
        }
        String strExtractHost = extractHost(iframeVideoExtractor, url);
        return hostMatchesAnySuffix(strExtractHost, IframeVideoExtractorConstantsKt.getRELAXED_IFRAME_HOST_SUFFIXES()) || hostMatchesAnySuffix(strExtractHost, IframeVideoExtractorConstantsKt.getRELAXED_IFRAME_SUPPORT_HOST_SUFFIXES());
    }

    public static final void installDocumentStartStealthScripts(IframeVideoExtractor iframeVideoExtractor, WebView targetWebView) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(targetWebView, "targetWebView");
        try {
            Result.Companion companion = Result.INSTANCE;
            if (WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)) {
                Set of = SetsKt.setOf(ProxyConfig.MATCH_ALL_SCHEMES);
                WebViewCompat.addDocumentStartJavaScript(targetWebView, UnifiedMediaSniffer.INSTANCE.buildDocumentStartStealthAndBlobHookJs(), of);
                WebViewCompat.addDocumentStartJavaScript(targetWebView, UnifiedMediaSniffer.INSTANCE.buildUniversalSnifferJs(), of);
                WebViewCompat.addDocumentStartJavaScript(targetWebView, IframeVideoExtractorJsKt.buildAntiPopUpShieldJs(), of);
                WebViewCompat.addDocumentStartJavaScript(targetWebView, IframeVideoExtractorJsKt.buildDeepMediaHooksJs(iframeVideoExtractor), of);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
    }

    public static final String effectiveIframeUserAgent(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        String str = iframeVideoExtractor.getInitialRequestHeaders$app_release().get("User-Agent");
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            return BrowserIdentityProfile.INSTANCE.sanitizeWebViewUserAgent(str);
        }
        return BrowserIdentityProfile.INSTANCE.mobileUserAgent(iframeVideoExtractor.getContext());
    }

    private static final String toChromeLikeUserAgent(String str) {
        return BrowserIdentityProfile.INSTANCE.sanitizeWebViewUserAgent(str);
    }

    public static final boolean shouldProxyBootstrapJsonRequest(IframeVideoExtractor iframeVideoExtractor, WebResourceRequest webResourceRequest, String url) {
        Object objM11376constructorimpl;
        Object next;
        Object next2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        if (webResourceRequest != null && webResourceRequest.isForMainFrame()) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (!isAdUrl(iframeVideoExtractor, url) && !IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, url) && !StringsKt.endsWith$default(lowerCase, ".js", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".css", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".png", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".jpeg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".woff", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".woff2", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ttf", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".svg", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ico", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".ts", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".m3u8", false, 2, (Object) null)) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8?", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".mpd", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) ".mpd?", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase, ".mp4", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) ".mp4?", false, 2, (Object) null)) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(Uri.parse(url));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                Uri uri = (Uri) objM11376constructorimpl;
                String path = uri != null ? uri.getPath() : null;
                if (path == null) {
                    path = "";
                }
                Locale ROOT2 = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                String lowerCase2 = path.toLowerCase(ROOT2);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                String query = uri != null ? uri.getQuery() : null;
                if (query == null) {
                    query = "";
                }
                Locale ROOT3 = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                String lowerCase3 = query.toLowerCase(ROOT3);
                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                String str2 = lowerCase3;
                if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "op=get_stream", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "server_lookup", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "get_stream", false, 2, (Object) null)) {
                    String str3 = lowerCase2;
                    if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "playlist.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "playlist.json", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "source.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "source2.php", false, 2, (Object) null) && ((!StringsKt.contains$default((CharSequence) str3, (CharSequence) "source", false, 2, (Object) null) || !StringsKt.endsWith$default(lowerCase2, ".php", false, 2, (Object) null)) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "/api/stream", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "/api/source", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) "/getvideo/", false, 2, (Object) null))) {
                        boolean zIsForMainFrame = webResourceRequest != null ? webResourceRequest.isForMainFrame() : false;
                        Map<String, String> requestHeaders = webResourceRequest != null ? webResourceRequest.getRequestHeaders() : null;
                        if (requestHeaders == null) {
                            requestHeaders = MapsKt.emptyMap();
                        }
                        Iterator<T> it = requestHeaders.entrySet().iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.SEC_FETCH_DEST, true));
                        Map.Entry entry = (Map.Entry) next;
                        String str4 = entry != null ? (String) entry.getValue() : null;
                        if (str4 == null) {
                            str4 = "";
                        }
                        Locale ROOT4 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                        String lowerCase4 = str4.toLowerCase(ROOT4);
                        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                        Iterator<T> it2 = requestHeaders.entrySet().iterator();
                        do {
                            if (!it2.hasNext()) {
                                next2 = null;
                                break;
                            }
                            next2 = it2.next();
                        } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), "Accept", true));
                        Map.Entry entry2 = (Map.Entry) next2;
                        String str5 = entry2 != null ? (String) entry2.getValue() : null;
                        String str6 = str5 != null ? str5 : "";
                        Locale ROOT5 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                        String lowerCase5 = str6.toLowerCase(ROOT5);
                        Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                        boolean z = !zIsForMainFrame && (Intrinsics.areEqual(lowerCase4, "iframe") || StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) NanoHTTPD.MIME_HTML, false, 2, (Object) null));
                        boolean z2 = !zIsForMainFrame && (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/e/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/embed/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/embed-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/player/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "stream-", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "iframe.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "play.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "channel.php", false, 2, (Object) null));
                        if (!z && !z2) {
                            if (!zIsForMainFrame) {
                                CopyOnWriteArrayList<IframeVideoExtractor.FollowUpPage> queuedFollowUpPages$app_release = iframeVideoExtractor.getQueuedFollowUpPages$app_release();
                                if (!(queuedFollowUpPages$app_release instanceof Collection) || !queuedFollowUpPages$app_release.isEmpty()) {
                                    Iterator<T> it3 = queuedFollowUpPages$app_release.iterator();
                                    while (it3.hasNext()) {
                                        if (StringsKt.equals(((IframeVideoExtractor.FollowUpPage) it3.next()).getUrl(), url, true)) {
                                            return true;
                                        }
                                    }
                                }
                            }
                            return false;
                        }
                    }
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01c1 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:103:0x01ce A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:106:0x01d8 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:109:0x01e2 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:114:0x01f9 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:118:0x0208 A[Catch: Exception -> 0x06ca, TRY_ENTER, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:121:0x0212 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:124:0x021c A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:131:0x023f A[Catch: Exception -> 0x06ca, TRY_ENTER, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:134:0x024a A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:137:0x0254 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:140:0x026c A[LOOP:5: B:135:0x024e->B:140:0x026c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:145:0x0298 A[Catch: Exception -> 0x06ca, TRY_ENTER, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:151:0x02b3 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:158:0x02e0  */
    /* JADX WARN: Code duplicated, block: B:168:0x0318 A[Catch: all -> 0x030d, TRY_ENTER, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:169:0x031d  */
    /* JADX WARN: Code duplicated, block: B:171:0x0320 A[Catch: all -> 0x030d, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:173:0x0328 A[Catch: all -> 0x06bc, TRY_ENTER, TRY_LEAVE, TryCatch #9 {all -> 0x06bc, blocks: (B:153:0x02cd, B:166:0x0312, B:193:0x0378, B:204:0x03b1, B:237:0x0452, B:242:0x0474, B:270:0x05c6, B:271:0x05db, B:288:0x061b, B:289:0x063a, B:293:0x066f, B:296:0x0696, B:253:0x04b3, B:258:0x04c4, B:264:0x057a, B:269:0x05bd, B:268:0x05a9, B:241:0x046d, B:220:0x03ee, B:223:0x041e, B:226:0x042a, B:230:0x0438, B:236:0x0446, B:192:0x0375, B:183:0x035c, B:186:0x0367, B:173:0x0328), top: B:340:0x02cd }] */
    /* JADX WARN: Code duplicated, block: B:175:0x032c A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:177:0x034a  */
    /* JADX WARN: Code duplicated, block: B:181:0x0354  */
    /* JADX WARN: Code duplicated, block: B:185:0x0364  */
    /* JADX WARN: Code duplicated, block: B:187:0x036a A[PHI: r7
      0x036a: PHI (r7v13 java.lang.String) = (r7v11 java.lang.String), (r7v49 java.lang.String) binds: [B:186:0x0367, B:176:0x0348] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:189:0x036e A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:191:0x0374  */
    /* JADX WARN: Code duplicated, block: B:197:0x0391 A[Catch: all -> 0x030d, TRY_ENTER, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:203:0x03b0  */
    /* JADX WARN: Code duplicated, block: B:208:0x03c3 A[Catch: all -> 0x030d, TRY_ENTER, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:214:0x03e3  */
    /* JADX WARN: Code duplicated, block: B:216:0x03e6 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:219:0x03ec  */
    /* JADX WARN: Code duplicated, block: B:222:0x041b A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:225:0x0427 A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:228:0x0433  */
    /* JADX WARN: Code duplicated, block: B:232:0x043e  */
    /* JADX WARN: Code duplicated, block: B:235:0x0444  */
    /* JADX WARN: Code duplicated, block: B:239:0x0461 A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:241:0x046d A[Catch: all -> 0x06bc, TRY_ENTER, TryCatch #9 {all -> 0x06bc, blocks: (B:153:0x02cd, B:166:0x0312, B:193:0x0378, B:204:0x03b1, B:237:0x0452, B:242:0x0474, B:270:0x05c6, B:271:0x05db, B:288:0x061b, B:289:0x063a, B:293:0x066f, B:296:0x0696, B:253:0x04b3, B:258:0x04c4, B:264:0x057a, B:269:0x05bd, B:268:0x05a9, B:241:0x046d, B:220:0x03ee, B:223:0x041e, B:226:0x042a, B:230:0x0438, B:236:0x0446, B:192:0x0375, B:183:0x035c, B:186:0x0367, B:173:0x0328), top: B:340:0x02cd }] */
    /* JADX WARN: Code duplicated, block: B:245:0x0485 A[Catch: all -> 0x030d, TRY_ENTER, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:253:0x04b3 A[Catch: all -> 0x06bc, TRY_ENTER, TRY_LEAVE, TryCatch #9 {all -> 0x06bc, blocks: (B:153:0x02cd, B:166:0x0312, B:193:0x0378, B:204:0x03b1, B:237:0x0452, B:242:0x0474, B:270:0x05c6, B:271:0x05db, B:288:0x061b, B:289:0x063a, B:293:0x066f, B:296:0x0696, B:253:0x04b3, B:258:0x04c4, B:264:0x057a, B:269:0x05bd, B:268:0x05a9, B:241:0x046d, B:220:0x03ee, B:223:0x041e, B:226:0x042a, B:230:0x0438, B:236:0x0446, B:192:0x0375, B:183:0x035c, B:186:0x0367, B:173:0x0328), top: B:340:0x02cd }] */
    /* JADX WARN: Code duplicated, block: B:257:0x04c1 A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:262:0x053f A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:266:0x058a A[Catch: all -> 0x030d, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:268:0x05a9 A[Catch: all -> 0x06bc, TRY_ENTER, TryCatch #9 {all -> 0x06bc, blocks: (B:153:0x02cd, B:166:0x0312, B:193:0x0378, B:204:0x03b1, B:237:0x0452, B:242:0x0474, B:270:0x05c6, B:271:0x05db, B:288:0x061b, B:289:0x063a, B:293:0x066f, B:296:0x0696, B:253:0x04b3, B:258:0x04c4, B:264:0x057a, B:269:0x05bd, B:268:0x05a9, B:241:0x046d, B:220:0x03ee, B:223:0x041e, B:226:0x042a, B:230:0x0438, B:236:0x0446, B:192:0x0375, B:183:0x035c, B:186:0x0367, B:173:0x0328), top: B:340:0x02cd }] */
    /* JADX WARN: Code duplicated, block: B:273:0x05e1 A[Catch: all -> 0x030d, TRY_ENTER, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:275:0x05f1 A[Catch: all -> 0x030d, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:277:0x05f9 A[Catch: all -> 0x030d, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:286:0x0616  */
    /* JADX WARN: Code duplicated, block: B:291:0x0640 A[Catch: all -> 0x030d, LOOP:4: B:289:0x063a->B:291:0x0640, LOOP_END, TRY_ENTER, TRY_LEAVE, TryCatch #10 {all -> 0x030d, blocks: (B:156:0x02d8, B:160:0x02e4, B:168:0x0318, B:171:0x0320, B:175:0x032c, B:189:0x036e, B:197:0x0391, B:199:0x039e, B:208:0x03c3, B:210:0x03d1, B:239:0x0461, B:245:0x0485, B:247:0x0495, B:249:0x04a2, B:273:0x05e1, B:275:0x05f1, B:277:0x05f9, B:279:0x0601, B:281:0x0609, B:284:0x0612, B:291:0x0640, B:257:0x04c1, B:262:0x053f, B:266:0x058a, B:222:0x041b, B:225:0x0427, B:229:0x0435, B:233:0x0440), top: B:342:0x02d8 }] */
    /* JADX WARN: Code duplicated, block: B:295:0x0694  */
    /* JADX WARN: Code duplicated, block: B:342:0x02d8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:356:0x0618 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x0096 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:362:0x026f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:363:0x0265 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:364:0x022a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:367:0x01f0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:368:0x01ef A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:369:? A[LOOP:7: B:107:0x01dc->B:369:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:370:0x01b7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:371:0x01b8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:372:? A[LOOP:8: B:93:0x01a4->B:372:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:37:0x009c A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x00a8 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x00ef A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x01a0 A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:95:0x01aa A[Catch: Exception -> 0x06ca, TryCatch #5 {Exception -> 0x06ca, blocks: (B:3:0x0023, B:5:0x0029, B:14:0x004b, B:17:0x0052, B:18:0x005e, B:21:0x0067, B:25:0x007c, B:27:0x0080, B:29:0x0088, B:41:0x00ae, B:42:0x00b8, B:45:0x00c0, B:49:0x00d5, B:51:0x00d9, B:53:0x00e1, B:60:0x00f3, B:61:0x0108, B:64:0x0110, B:66:0x0131, B:68:0x0137, B:70:0x013f, B:72:0x014e, B:75:0x015e, B:84:0x0180, B:86:0x0189, B:87:0x018c, B:89:0x0196, B:98:0x01b8, B:100:0x01c1, B:101:0x01c4, B:103:0x01ce, B:112:0x01f0, B:114:0x01f9, B:115:0x01fc, B:118:0x0208, B:127:0x022a, B:128:0x0231, B:131:0x023f, B:141:0x026f, B:145:0x0298, B:147:0x02a0, B:150:0x02ad, B:152:0x02b9, B:162:0x0309, B:151:0x02b3, B:134:0x024a, B:135:0x024e, B:137:0x0254, B:121:0x0212, B:122:0x0216, B:124:0x021c, B:106:0x01d8, B:107:0x01dc, B:109:0x01e2, B:92:0x01a0, B:93:0x01a4, B:95:0x01aa, B:78:0x0168, B:79:0x016c, B:81:0x0172, B:59:0x00ef, B:35:0x0096, B:37:0x009c, B:39:0x00a8, B:40:0x00ac, B:13:0x0041, B:7:0x002e, B:10:0x003b), top: B:333:0x0023, inners: #1 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:175:0x032c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:266:0x058a, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:268:0x05a9, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    public static final WebResourceResponse interceptBootstrapJsonRequest(IframeVideoExtractor iframeVideoExtractor, WebResourceRequest request) {
        String strExtractDomain;
        Object objM11376constructorimpl;
        Object next;
        String lastProxiedFrameUrl;
        String currentPageUrl;
        Object next2;
        Set<String> setKeySet;
        Iterator<T> it;
        Set<String> setKeySet2;
        Iterator<T> it2;
        Set<String> setKeySet3;
        Iterator<T> it3;
        Set<String> setKeySet4;
        Iterator it4;
        Iterator it5;
        String str;
        String str2;
        Object obj;
        Response responseExecute;
        Throwable th;
        Response response;
        int iCode;
        ResponseBody responseBodyBody;
        MediaType mediaType;
        Charset charset;
        String strHeader$default;
        String strSubstringBefore$default;
        String str3;
        String str4;
        String str5;
        boolean z;
        boolean z2;
        boolean z3;
        Map mapCreateMapBuilder;
        final IframeVideoExtractor iframeVideoExtractor2;
        String strReplace;
        String str6;
        String strReplace2;
        byte[] bytes;
        ArrayList arrayList;
        LinkedHashMap linkedHashMap;
        String strMessage;
        String str7;
        String str8;
        String lowerCase;
        String str9;
        String str10;
        String str11 = "";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(request, "request");
        final String string = request.getUrl().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        try {
            Map<String, String> requestHeaders = request.getRequestHeaders();
            if (requestHeaders == null) {
                requestHeaders = MapsKt.emptyMap();
            }
            Map<String, String> map = requestHeaders;
            try {
                Result.Companion companion = Result.INSTANCE;
                String cookie = CookieManager.getInstance().getCookie(string);
                if (cookie == null) {
                    cookie = "";
                }
                objM11376constructorimpl = Result.m11376constructorimpl(cookie);
            } catch (Throwable th2) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = "";
            }
            String str12 = (String) objM11376constructorimpl;
            Iterator<T> it6 = map.entrySet().iterator();
            do {
                if (!it6.hasNext()) {
                    next = null;
                    break;
                }
                next = it6.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next).getKey(), HttpHeaders.REFERER, true));
            Map.Entry entry = (Map.Entry) next;
            if (entry != null && (lastProxiedFrameUrl = (String) entry.getValue()) != null) {
                if (StringsKt.isBlank(lastProxiedFrameUrl)) {
                    lastProxiedFrameUrl = null;
                }
                if (lastProxiedFrameUrl == null) {
                    lastProxiedFrameUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
                    if (lastProxiedFrameUrl == null) {
                        currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                        if (StringsKt.isBlank(currentPageUrl)) {
                            currentPageUrl = iframeVideoExtractor.getIframeUrl();
                        }
                        lastProxiedFrameUrl = currentPageUrl;
                    }
                }
            } else {
                lastProxiedFrameUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
                if (lastProxiedFrameUrl == null) {
                    currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                    if (StringsKt.isBlank(currentPageUrl)) {
                        currentPageUrl = iframeVideoExtractor.getIframeUrl();
                    }
                    lastProxiedFrameUrl = currentPageUrl;
                }
            }
            Iterator<T> it7 = map.entrySet().iterator();
            do {
                if (!it7.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it7.next();
            } while (!StringsKt.equals((String) ((Map.Entry) next2).getKey(), HttpHeaders.ORIGIN, true));
            Map.Entry entry2 = (Map.Entry) next2;
            if (entry2 != null && (strExtractDomain = (String) entry2.getValue()) != null) {
                if (StringsKt.isBlank(strExtractDomain)) {
                    strExtractDomain = null;
                }
                if (strExtractDomain == null) {
                    strExtractDomain = extractDomain(iframeVideoExtractor, lastProxiedFrameUrl);
                }
            } else {
                strExtractDomain = extractDomain(iframeVideoExtractor, lastProxiedFrameUrl);
            }
            Request.Builder builder = new Request.Builder().url(string).get();
            for (Map.Entry<String, String> entry3 : map.entrySet()) {
                String key = entry3.getKey();
                String value = entry3.getValue();
                String str13 = str11;
                Map<String, String> map2 = map;
                if (!StringsKt.equals(key, HttpHeaders.ACCEPT_ENCODING, true) && !StringsKt.equals(key, "Content-Length", true) && !StringsKt.equals(key, HttpHeaders.X_REQUESTED_WITH, true)) {
                    Intrinsics.checkNotNull(key);
                    Intrinsics.checkNotNull(value);
                    builder.header(key, value);
                }
                str11 = str13;
                map = map2;
            }
            String str14 = str11;
            Map<String, String> map3 = map;
            Set<String> setKeySet5 = map3.keySet();
            try {
                try {
                    try {
                        if (!(setKeySet5 instanceof Collection) || !setKeySet5.isEmpty()) {
                            Iterator<T> it8 = setKeySet5.iterator();
                            while (true) {
                                if (it8.hasNext()) {
                                    if (StringsKt.equals((String) it8.next(), HttpHeaders.COOKIE, true)) {
                                    }
                                }
                                setKeySet = map3.keySet();
                                if ((setKeySet instanceof Collection) || !setKeySet.isEmpty()) {
                                    it = setKeySet.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            if (StringsKt.equals((String) it.next(), HttpHeaders.REFERER, true)) {
                                            }
                                        }
                                        setKeySet2 = map3.keySet();
                                        if ((setKeySet2 instanceof Collection) || !setKeySet2.isEmpty()) {
                                            it2 = setKeySet2.iterator();
                                            while (true) {
                                                if (it2.hasNext()) {
                                                    if (StringsKt.equals((String) it2.next(), HttpHeaders.ORIGIN, true)) {
                                                    }
                                                }
                                                setKeySet3 = map3.keySet();
                                                if ((setKeySet3 instanceof Collection) || !setKeySet3.isEmpty()) {
                                                    it3 = setKeySet3.iterator();
                                                    do {
                                                        if (it3.hasNext()) {
                                                        }
                                                    } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
                                                    setKeySet4 = map3.keySet();
                                                    try {
                                                        if ((setKeySet4 instanceof Collection) || !setKeySet4.isEmpty()) {
                                                            it4 = setKeySet4.iterator();
                                                            while (true) {
                                                                if (it4.hasNext()) {
                                                                    it5 = it4;
                                                                    if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                                        str = "/* frame-busting bypassed */";
                                                                        str2 = "Content-Length";
                                                                        obj = HttpHeaders.COOKIE;
                                                                    } else {
                                                                        it4 = it5;
                                                                    }
                                                                }
                                                                responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
                                                                response = responseExecute;
                                                                if (!response.getIsSuccessful()) {
                                                                    try {
                                                                        iCode = response.code();
                                                                        if (400 <= iCode && iCode < 500) {
                                                                            Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                                                            CloseableKt.closeFinally(responseExecute, null);
                                                                            return null;
                                                                        }
                                                                    } catch (Throwable th3) {
                                                                        th = th3;
                                                                        strExtractDomain = null;
                                                                    }
                                                                }
                                                                responseBodyBody = response.body();
                                                                if (responseBodyBody != null) {
                                                                    mediaType = responseBodyBody.getMediaType();
                                                                } else {
                                                                    mediaType = null;
                                                                }
                                                                if (mediaType != null || (charset = mediaType.charset(Charsets.UTF_8)) == null) {
                                                                    charset = Charsets.UTF_8;
                                                                }
                                                                if (mediaType != null) {
                                                                    str3 = mediaType.type() + "/" + mediaType.subtype();
                                                                    if (str3 == null) {
                                                                        try {
                                                                            strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                                            if (strHeader$default == null) {
                                                                                strHeader$default = str14;
                                                                            }
                                                                            strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                                            if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                                                strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                                            }
                                                                            str3 = strSubstringBefore$default;
                                                                            str4 = str3;
                                                                            if (responseBodyBody != null || (bArrBytes = responseBodyBody.bytes()) == null) {
                                                                            }
                                                                            str5 = new String(bArrBytes, charset);
                                                                            byte[] bArr = bArrBytes;
                                                                            try {
                                                                                if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXT-X-", false, 2, (Object) null) || StringsKt.contains((CharSequence) str4, (CharSequence) "mpegurl", true)) {
                                                                                    z = true;
                                                                                } else {
                                                                                    z = false;
                                                                                }
                                                                                z2 = z;
                                                                                try {
                                                                                    if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "urn:mpeg:dash", false, 2, (Object) null) || StringsKt.contains((CharSequence) str4, (CharSequence) DownloadRequest.TYPE_DASH, true)) {
                                                                                        z3 = true;
                                                                                    } else {
                                                                                        z3 = false;
                                                                                    }
                                                                                    if (!z2 || z3) {
                                                                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                                                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                                        }
                                                                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                                        }
                                                                                        if (!StringsKt.isBlank(str12)) {
                                                                                            mapCreateMapBuilder.put(obj, str12);
                                                                                        }
                                                                                        final Map mapBuild = MapsKt.build(mapCreateMapBuilder);
                                                                                        if (z2) {
                                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                                        } else {
                                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                                        }
                                                                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                                            @Override // java.lang.Runnable
                                                                                            public final void run() {
                                                                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild);
                                                                                            }
                                                                                        });
                                                                                    } else {
                                                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                                                    }
                                                                                    if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true) || StringsKt.startsWith$default(str5, "{", false, 2, (Object) null)) {
                                                                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                                    }
                                                                                    if (!StringsKt.contains((CharSequence) str4, (CharSequence) "html", true) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "<html", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "<script", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                                        strExtractDomain = null;
                                                                                        try {
                                                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                                            }
                                                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                                            String str15 = str;
                                                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str15), str15), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                                            strExtractDomain = null;
                                                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                                            }
                                                                                            str6 = strReplace;
                                                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                                            } else {
                                                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                                            }
                                                                                            bytes = strReplace2.getBytes(charset);
                                                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                                        } catch (Throwable th4) {
                                                                                            th = th4;
                                                                                            th = th;
                                                                                            throw th;
                                                                                        }
                                                                                    } else {
                                                                                        bytes = bArr;
                                                                                    }
                                                                                    Set<String> setNames = response.headers().names();
                                                                                    arrayList = new ArrayList();
                                                                                    for (Object obj2 : setNames) {
                                                                                        str7 = (String) obj2;
                                                                                        if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                                            str8 = str2;
                                                                                        } else {
                                                                                            str8 = str2;
                                                                                            if (!StringsKt.equals(str7, str8, true) && !StringsKt.equals(str7, HttpHeaders.X_FRAME_OPTIONS, true) && !StringsKt.equals(str7, HttpHeaders.CONTENT_SECURITY_POLICY, true) && !StringsKt.equals(str7, HttpHeaders.CONTENT_SECURITY_POLICY_REPORT_ONLY, true)) {
                                                                                                arrayList.add(obj2);
                                                                                            }
                                                                                        }
                                                                                        str2 = str8;
                                                                                    }
                                                                                    ArrayList arrayList2 = arrayList;
                                                                                    linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList2, 10)), 16));
                                                                                    for (Object obj3 : arrayList2) {
                                                                                        linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                                                    }
                                                                                    Map mutableMap = MapsKt.toMutableMap(linkedHashMap);
                                                                                    mutableMap.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                                                    iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                                                    iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                                                    String strName = charset.name();
                                                                                    int iCode2 = response.code();
                                                                                    strMessage = response.message();
                                                                                    if (StringsKt.isBlank(strMessage)) {
                                                                                        strMessage = "OK";
                                                                                    }
                                                                                    WebResourceResponse webResourceResponse = new WebResourceResponse(str4, strName, iCode2, strMessage, mutableMap, new ByteArrayInputStream(bytes));
                                                                                    CloseableKt.closeFinally(responseExecute, null);
                                                                                    return webResourceResponse;
                                                                                } catch (Throwable th5) {
                                                                                    th = th5;
                                                                                    strExtractDomain = null;
                                                                                }
                                                                            } catch (Throwable th6) {
                                                                                th = th6;
                                                                                strExtractDomain = null;
                                                                            }
                                                                        } catch (Throwable th7) {
                                                                            th = th7;
                                                                            strExtractDomain = null;
                                                                            th = th;
                                                                            throw th;
                                                                        }
                                                                    } else {
                                                                        str4 = str3;
                                                                        byte[] bArrBytes = responseBodyBody != null ? new byte[0] : new byte[0];
                                                                        str5 = new String(bArrBytes, charset);
                                                                        byte[] bArr2 = bArrBytes;
                                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                                            z = true;
                                                                        } else {
                                                                            z = true;
                                                                        }
                                                                        z2 = z;
                                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                                            z3 = true;
                                                                        } else {
                                                                            z3 = true;
                                                                        }
                                                                        if (z2) {
                                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                            }
                                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                            }
                                                                            if (!StringsKt.isBlank(str12)) {
                                                                                mapCreateMapBuilder.put(obj, str12);
                                                                            }
                                                                            final Map mapBuild2 = MapsKt.build(mapCreateMapBuilder);
                                                                            if (z2) {
                                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                            } else {
                                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                            }
                                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                                @Override // java.lang.Runnable
                                                                                public final void run() {
                                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild2);
                                                                                }
                                                                            });
                                                                        } else {
                                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                            }
                                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                            }
                                                                            if (!StringsKt.isBlank(str12)) {
                                                                                mapCreateMapBuilder.put(obj, str12);
                                                                            }
                                                                            final Map mapBuild3 = MapsKt.build(mapCreateMapBuilder);
                                                                            if (z2) {
                                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                            } else {
                                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                            }
                                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                                @Override // java.lang.Runnable
                                                                                public final void run() {
                                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild3);
                                                                                }
                                                                            });
                                                                        }
                                                                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                        } else {
                                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                        }
                                                                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                                            strExtractDomain = null;
                                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                            }
                                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                            String str16 = str;
                                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str16), str16), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                            strExtractDomain = null;
                                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                            }
                                                                            str6 = strReplace;
                                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                            } else {
                                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                            }
                                                                            bytes = strReplace2.getBytes(charset);
                                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                        } else {
                                                                            strExtractDomain = null;
                                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                            }
                                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                            String str17 = str;
                                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str17), str17), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                            strExtractDomain = null;
                                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                            }
                                                                            str6 = strReplace;
                                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                            } else {
                                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                            }
                                                                            bytes = strReplace2.getBytes(charset);
                                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                        }
                                                                        Set<String> setNames2 = response.headers().names();
                                                                        arrayList = new ArrayList();
                                                                        while (r2.hasNext()) {
                                                                            str7 = (String) obj2;
                                                                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                                str8 = str2;
                                                                                if (!StringsKt.equals(str7, str8, true)) {
                                                                                    arrayList.add(obj2);
                                                                                }
                                                                            } else {
                                                                                str8 = str2;
                                                                            }
                                                                            str2 = str8;
                                                                        }
                                                                        ArrayList arrayList3 = arrayList;
                                                                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList3, 10)), 16));
                                                                        while (r5.hasNext()) {
                                                                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                                        }
                                                                        Map mutableMap2 = MapsKt.toMutableMap(linkedHashMap);
                                                                        mutableMap2.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                                        String strName2 = charset.name();
                                                                        int iCode3 = response.code();
                                                                        strMessage = response.message();
                                                                        if (StringsKt.isBlank(strMessage)) {
                                                                            strMessage = "OK";
                                                                        }
                                                                        WebResourceResponse webResourceResponse2 = new WebResourceResponse(str4, strName2, iCode3, strMessage, mutableMap2, new ByteArrayInputStream(bytes));
                                                                        CloseableKt.closeFinally(responseExecute, null);
                                                                        return webResourceResponse2;
                                                                    }
                                                                } else {
                                                                    strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                                    if (strHeader$default == null) {
                                                                        strHeader$default = str14;
                                                                    }
                                                                    strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                                    if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                                        strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                                    }
                                                                    str3 = strSubstringBefore$default;
                                                                    str4 = str3;
                                                                    if (responseBodyBody != null) {
                                                                    }
                                                                    str5 = new String(bArrBytes, charset);
                                                                    byte[] bArr3 = bArrBytes;
                                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                                        z = true;
                                                                    } else {
                                                                        z = true;
                                                                    }
                                                                    z2 = z;
                                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                                        z3 = true;
                                                                    } else {
                                                                        z3 = true;
                                                                    }
                                                                    if (z2) {
                                                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                        }
                                                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                        }
                                                                        if (!StringsKt.isBlank(str12)) {
                                                                            mapCreateMapBuilder.put(obj, str12);
                                                                        }
                                                                        final Map mapBuild4 = MapsKt.build(mapCreateMapBuilder);
                                                                        if (z2) {
                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                        } else {
                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                        }
                                                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                            @Override // java.lang.Runnable
                                                                            public final void run() {
                                                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild4);
                                                                            }
                                                                        });
                                                                    } else {
                                                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                        }
                                                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                        }
                                                                        if (!StringsKt.isBlank(str12)) {
                                                                            mapCreateMapBuilder.put(obj, str12);
                                                                        }
                                                                        final Map mapBuild5 = MapsKt.build(mapCreateMapBuilder);
                                                                        if (z2) {
                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                        } else {
                                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                                        }
                                                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                            @Override // java.lang.Runnable
                                                                            public final void run() {
                                                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild5);
                                                                            }
                                                                        });
                                                                    }
                                                                    if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                    } else {
                                                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                    }
                                                                    if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                                        strExtractDomain = null;
                                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                        }
                                                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                        String str18 = str;
                                                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str18), str18), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                        strExtractDomain = null;
                                                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                        }
                                                                        str6 = strReplace;
                                                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                        } else {
                                                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                        }
                                                                        bytes = strReplace2.getBytes(charset);
                                                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                    } else {
                                                                        strExtractDomain = null;
                                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                        }
                                                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                        String str19 = str;
                                                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str19), str19), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                        strExtractDomain = null;
                                                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                        }
                                                                        str6 = strReplace;
                                                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                        } else {
                                                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                        }
                                                                        bytes = strReplace2.getBytes(charset);
                                                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                    }
                                                                    Set<String> setNames3 = response.headers().names();
                                                                    arrayList = new ArrayList();
                                                                    while (r2.hasNext()) {
                                                                        str7 = (String) obj2;
                                                                        if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                            str8 = str2;
                                                                            if (!StringsKt.equals(str7, str8, true)) {
                                                                                arrayList.add(obj2);
                                                                            }
                                                                        } else {
                                                                            str8 = str2;
                                                                        }
                                                                        str2 = str8;
                                                                    }
                                                                    ArrayList arrayList4 = arrayList;
                                                                    linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList4, 10)), 16));
                                                                    while (r5.hasNext()) {
                                                                        linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                                    }
                                                                    Map mutableMap3 = MapsKt.toMutableMap(linkedHashMap);
                                                                    mutableMap3.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                                    iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                                    iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                                    String strName3 = charset.name();
                                                                    int iCode4 = response.code();
                                                                    strMessage = response.message();
                                                                    if (StringsKt.isBlank(strMessage)) {
                                                                        strMessage = "OK";
                                                                    }
                                                                    WebResourceResponse webResourceResponse3 = new WebResourceResponse(str4, strName3, iCode4, strMessage, mutableMap3, new ByteArrayInputStream(bytes));
                                                                    CloseableKt.closeFinally(responseExecute, null);
                                                                    return webResourceResponse3;
                                                                }
                                                                throw th;
                                                            }
                                                        }
                                                        if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".php?", false, 2, (Object) null)) {
                                                            builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                        } else {
                                                            builder.header("Accept", "application/json, text/plain, */*");
                                                        }
                                                        responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
                                                        response = responseExecute;
                                                        if (!response.getIsSuccessful()) {
                                                            iCode = response.code();
                                                            if (400 <= iCode) {
                                                                Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                                                CloseableKt.closeFinally(responseExecute, null);
                                                                return null;
                                                            }
                                                        }
                                                        responseBodyBody = response.body();
                                                        if (responseBodyBody != null) {
                                                            mediaType = responseBodyBody.getMediaType();
                                                        } else {
                                                            mediaType = null;
                                                        }
                                                        if (mediaType != null) {
                                                            charset = Charsets.UTF_8;
                                                        } else {
                                                            charset = Charsets.UTF_8;
                                                        }
                                                        if (mediaType != null) {
                                                            str3 = mediaType.type() + "/" + mediaType.subtype();
                                                            if (str3 == null) {
                                                                strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                                if (strHeader$default == null) {
                                                                    strHeader$default = str14;
                                                                }
                                                                strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                                if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                                    strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                                }
                                                                str3 = strSubstringBefore$default;
                                                                str4 = str3;
                                                                if (responseBodyBody != null) {
                                                                }
                                                                str5 = new String(bArrBytes, charset);
                                                                byte[] bArr4 = bArrBytes;
                                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                                    z = true;
                                                                } else {
                                                                    z = true;
                                                                }
                                                                z2 = z;
                                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                                    z3 = true;
                                                                } else {
                                                                    z3 = true;
                                                                }
                                                                if (z2) {
                                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                    }
                                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                    }
                                                                    if (!StringsKt.isBlank(str12)) {
                                                                        mapCreateMapBuilder.put(obj, str12);
                                                                    }
                                                                    final Map mapBuild6 = MapsKt.build(mapCreateMapBuilder);
                                                                    if (z2) {
                                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                    } else {
                                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                                    }
                                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                        @Override // java.lang.Runnable
                                                                        public final void run() {
                                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild6);
                                                                        }
                                                                    });
                                                                } else {
                                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                    }
                                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                    }
                                                                    if (!StringsKt.isBlank(str12)) {
                                                                        mapCreateMapBuilder.put(obj, str12);
                                                                    }
                                                                    final Map mapBuild7 = MapsKt.build(mapCreateMapBuilder);
                                                                    if (z2) {
                                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                    } else {
                                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                                    }
                                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                        @Override // java.lang.Runnable
                                                                        public final void run() {
                                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild7);
                                                                        }
                                                                    });
                                                                }
                                                                if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                } else {
                                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                                }
                                                                if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                                    strExtractDomain = null;
                                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                    }
                                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                    String str110 = str;
                                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str110), str110), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                    strExtractDomain = null;
                                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                    }
                                                                    str6 = strReplace;
                                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                    } else {
                                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                    }
                                                                    bytes = strReplace2.getBytes(charset);
                                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                } else {
                                                                    strExtractDomain = null;
                                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                    }
                                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                    String str111 = str;
                                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str111), str111), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                    strExtractDomain = null;
                                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                    }
                                                                    str6 = strReplace;
                                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                    } else {
                                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                    }
                                                                    bytes = strReplace2.getBytes(charset);
                                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                                }
                                                                Set<String> setNames4 = response.headers().names();
                                                                arrayList = new ArrayList();
                                                                while (r2.hasNext()) {
                                                                    str7 = (String) obj2;
                                                                    if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                        str8 = str2;
                                                                        if (!StringsKt.equals(str7, str8, true)) {
                                                                            arrayList.add(obj2);
                                                                        }
                                                                    } else {
                                                                        str8 = str2;
                                                                    }
                                                                    str2 = str8;
                                                                }
                                                                ArrayList arrayList5 = arrayList;
                                                                linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList5, 10)), 16));
                                                                while (r5.hasNext()) {
                                                                    linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                                }
                                                                Map mutableMap4 = MapsKt.toMutableMap(linkedHashMap);
                                                                mutableMap4.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                                iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                                iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                                String strName4 = charset.name();
                                                                int iCode5 = response.code();
                                                                strMessage = response.message();
                                                                if (StringsKt.isBlank(strMessage)) {
                                                                    strMessage = "OK";
                                                                }
                                                                WebResourceResponse webResourceResponse4 = new WebResourceResponse(str4, strName4, iCode5, strMessage, mutableMap4, new ByteArrayInputStream(bytes));
                                                                CloseableKt.closeFinally(responseExecute, null);
                                                                return webResourceResponse4;
                                                            }
                                                            str4 = str3;
                                                            if (responseBodyBody != null) {
                                                            }
                                                            str5 = new String(bArrBytes, charset);
                                                            byte[] bArr5 = bArrBytes;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                                z = true;
                                                            } else {
                                                                z = true;
                                                            }
                                                            z2 = z;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                                z3 = true;
                                                            } else {
                                                                z3 = true;
                                                            }
                                                            if (z2) {
                                                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                if (!StringsKt.isBlank(strExtractDomain)) {
                                                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                }
                                                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                }
                                                                if (!StringsKt.isBlank(str12)) {
                                                                    mapCreateMapBuilder.put(obj, str12);
                                                                }
                                                                final Map mapBuild8 = MapsKt.build(mapCreateMapBuilder);
                                                                if (z2) {
                                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                } else {
                                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                                }
                                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                    @Override // java.lang.Runnable
                                                                    public final void run() {
                                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild8);
                                                                    }
                                                                });
                                                            } else {
                                                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                                if (!StringsKt.isBlank(strExtractDomain)) {
                                                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                                }
                                                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                                }
                                                                if (!StringsKt.isBlank(str12)) {
                                                                    mapCreateMapBuilder.put(obj, str12);
                                                                }
                                                                final Map mapBuild9 = MapsKt.build(mapCreateMapBuilder);
                                                                if (z2) {
                                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                                } else {
                                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                                }
                                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                    @Override // java.lang.Runnable
                                                                    public final void run() {
                                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild9);
                                                                    }
                                                                });
                                                            }
                                                            if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                            } else {
                                                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                            }
                                                            if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                                strExtractDomain = null;
                                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                }
                                                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                String str112 = str;
                                                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str112), str112), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                strExtractDomain = null;
                                                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                }
                                                                str6 = strReplace;
                                                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                } else {
                                                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                }
                                                                bytes = strReplace2.getBytes(charset);
                                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                            } else {
                                                                strExtractDomain = null;
                                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                                }
                                                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                                String str113 = str;
                                                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str113), str113), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                                strExtractDomain = null;
                                                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                                }
                                                                str6 = strReplace;
                                                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                                } else {
                                                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                                }
                                                                bytes = strReplace2.getBytes(charset);
                                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                            }
                                                            Set<String> setNames5 = response.headers().names();
                                                            arrayList = new ArrayList();
                                                            while (r2.hasNext()) {
                                                                str7 = (String) obj2;
                                                                if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                    str8 = str2;
                                                                    if (!StringsKt.equals(str7, str8, true)) {
                                                                        arrayList.add(obj2);
                                                                    }
                                                                } else {
                                                                    str8 = str2;
                                                                }
                                                                str2 = str8;
                                                            }
                                                            ArrayList arrayList6 = arrayList;
                                                            linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList6, 10)), 16));
                                                            while (r5.hasNext()) {
                                                                linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                            }
                                                            Map mutableMap5 = MapsKt.toMutableMap(linkedHashMap);
                                                            mutableMap5.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                            iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                            iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                            String strName5 = charset.name();
                                                            int iCode6 = response.code();
                                                            strMessage = response.message();
                                                            if (StringsKt.isBlank(strMessage)) {
                                                                strMessage = "OK";
                                                            }
                                                            WebResourceResponse webResourceResponse5 = new WebResourceResponse(str4, strName5, iCode6, strMessage, mutableMap5, new ByteArrayInputStream(bytes));
                                                            CloseableKt.closeFinally(responseExecute, null);
                                                            return webResourceResponse5;
                                                        }
                                                        strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                        if (strHeader$default == null) {
                                                            strHeader$default = str14;
                                                        }
                                                        strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                        if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                            strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                        }
                                                        str3 = strSubstringBefore$default;
                                                        str4 = str3;
                                                        if (responseBodyBody != null) {
                                                        }
                                                        str5 = new String(bArrBytes, charset);
                                                        byte[] bArr6 = bArrBytes;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                            z = true;
                                                        } else {
                                                            z = true;
                                                        }
                                                        z2 = z;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                            z3 = true;
                                                        } else {
                                                            z3 = true;
                                                        }
                                                        if (z2) {
                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                            }
                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                            }
                                                            if (!StringsKt.isBlank(str12)) {
                                                                mapCreateMapBuilder.put(obj, str12);
                                                            }
                                                            final Map mapBuild10 = MapsKt.build(mapCreateMapBuilder);
                                                            if (z2) {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                            } else {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                            }
                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                @Override // java.lang.Runnable
                                                                public final void run() {
                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild10);
                                                                }
                                                            });
                                                        } else {
                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                            }
                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                            }
                                                            if (!StringsKt.isBlank(str12)) {
                                                                mapCreateMapBuilder.put(obj, str12);
                                                            }
                                                            final Map mapBuild11 = MapsKt.build(mapCreateMapBuilder);
                                                            if (z2) {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                            } else {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                            }
                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                @Override // java.lang.Runnable
                                                                public final void run() {
                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild11);
                                                                }
                                                            });
                                                        }
                                                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                        } else {
                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                        }
                                                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                            }
                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                            String str114 = str;
                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str114), str114), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                            }
                                                            str6 = strReplace;
                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                            } else {
                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                            }
                                                            bytes = strReplace2.getBytes(charset);
                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                        } else {
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                            }
                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                            String str115 = str;
                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str115), str115), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                            }
                                                            str6 = strReplace;
                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                            } else {
                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                            }
                                                            bytes = strReplace2.getBytes(charset);
                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                        }
                                                        Set<String> setNames6 = response.headers().names();
                                                        arrayList = new ArrayList();
                                                        while (r2.hasNext()) {
                                                            str7 = (String) obj2;
                                                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                str8 = str2;
                                                                if (!StringsKt.equals(str7, str8, true)) {
                                                                    arrayList.add(obj2);
                                                                }
                                                            } else {
                                                                str8 = str2;
                                                            }
                                                            str2 = str8;
                                                        }
                                                        ArrayList arrayList7 = arrayList;
                                                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList7, 10)), 16));
                                                        while (r5.hasNext()) {
                                                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                        }
                                                        Map mutableMap6 = MapsKt.toMutableMap(linkedHashMap);
                                                        mutableMap6.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                        String strName6 = charset.name();
                                                        int iCode7 = response.code();
                                                        strMessage = response.message();
                                                        if (StringsKt.isBlank(strMessage)) {
                                                            strMessage = "OK";
                                                        }
                                                        WebResourceResponse webResourceResponse6 = new WebResourceResponse(str4, strName6, iCode7, strMessage, mutableMap6, new ByteArrayInputStream(bytes));
                                                        CloseableKt.closeFinally(responseExecute, null);
                                                        return webResourceResponse6;
                                                        throw th;
                                                    } catch (Exception e) {
                                                        e = e;
                                                        strExtractDomain = null;
                                                        Log.w(TAG, "Bootstrap/Embed proxy hatasi: " + e.getMessage());
                                                        return strExtractDomain;
                                                    }
                                                    Locale ROOT = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                                    lowerCase = string.toLowerCase(ROOT);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                    str9 = lowerCase;
                                                    str2 = "Content-Length";
                                                    str = "/* frame-busting bypassed */";
                                                    obj = HttpHeaders.COOKIE;
                                                }
                                                builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                setKeySet4 = map3.keySet();
                                                if (setKeySet4 instanceof Collection) {
                                                    it4 = setKeySet4.iterator();
                                                    while (true) {
                                                        if (it4.hasNext()) {
                                                            it5 = it4;
                                                            if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                                str = "/* frame-busting bypassed */";
                                                                str2 = "Content-Length";
                                                                obj = HttpHeaders.COOKIE;
                                                            } else {
                                                                it4 = it5;
                                                            }
                                                        } else {
                                                            Locale ROOT2 = Locale.ROOT;
                                                            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                                                            lowerCase = string.toLowerCase(ROOT2);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                            str9 = lowerCase;
                                                            str2 = "Content-Length";
                                                            str = "/* frame-busting bypassed */";
                                                            obj = HttpHeaders.COOKIE;
                                                            if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                            } else {
                                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    it4 = setKeySet4.iterator();
                                                    while (true) {
                                                        if (it4.hasNext()) {
                                                            it5 = it4;
                                                            if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                                str = "/* frame-busting bypassed */";
                                                                str2 = "Content-Length";
                                                                obj = HttpHeaders.COOKIE;
                                                            } else {
                                                                it4 = it5;
                                                            }
                                                        } else {
                                                            Locale ROOT3 = Locale.ROOT;
                                                            Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                                                            lowerCase = string.toLowerCase(ROOT3);
                                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                            str9 = lowerCase;
                                                            str2 = "Content-Length";
                                                            str = "/* frame-busting bypassed */";
                                                            obj = HttpHeaders.COOKIE;
                                                            if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                            } else {
                                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                            }
                                                        }
                                                    }
                                                }
                                                responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
                                                response = responseExecute;
                                                if (!response.getIsSuccessful()) {
                                                    iCode = response.code();
                                                    if (400 <= iCode) {
                                                        Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                                        CloseableKt.closeFinally(responseExecute, null);
                                                        return null;
                                                    }
                                                }
                                                responseBodyBody = response.body();
                                                if (responseBodyBody != null) {
                                                    mediaType = responseBodyBody.getMediaType();
                                                } else {
                                                    mediaType = null;
                                                }
                                                if (mediaType != null) {
                                                    charset = Charsets.UTF_8;
                                                } else {
                                                    charset = Charsets.UTF_8;
                                                }
                                                if (mediaType != null) {
                                                    str3 = mediaType.type() + "/" + mediaType.subtype();
                                                    if (str3 == null) {
                                                        strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                        if (strHeader$default == null) {
                                                            strHeader$default = str14;
                                                        }
                                                        strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                        if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                            strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                        }
                                                        str3 = strSubstringBefore$default;
                                                        str4 = str3;
                                                        if (responseBodyBody != null) {
                                                        }
                                                        str5 = new String(bArrBytes, charset);
                                                        byte[] bArr7 = bArrBytes;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                            z = true;
                                                        } else {
                                                            z = true;
                                                        }
                                                        z2 = z;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                            z3 = true;
                                                        } else {
                                                            z3 = true;
                                                        }
                                                        if (z2) {
                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                            }
                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                            }
                                                            if (!StringsKt.isBlank(str12)) {
                                                                mapCreateMapBuilder.put(obj, str12);
                                                            }
                                                            final Map mapBuild12 = MapsKt.build(mapCreateMapBuilder);
                                                            if (z2) {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                            } else {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                            }
                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                @Override // java.lang.Runnable
                                                                public final void run() {
                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild12);
                                                                }
                                                            });
                                                        } else {
                                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                            }
                                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                            }
                                                            if (!StringsKt.isBlank(str12)) {
                                                                mapCreateMapBuilder.put(obj, str12);
                                                            }
                                                            final Map mapBuild13 = MapsKt.build(mapCreateMapBuilder);
                                                            if (z2) {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                            } else {
                                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                            }
                                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                                @Override // java.lang.Runnable
                                                                public final void run() {
                                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild13);
                                                                }
                                                            });
                                                        }
                                                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                        } else {
                                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                        }
                                                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                            }
                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                            String str116 = str;
                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str116), str116), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                            }
                                                            str6 = strReplace;
                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                            } else {
                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                            }
                                                            bytes = strReplace2.getBytes(charset);
                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                        } else {
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                            }
                                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                            String str117 = str;
                                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str117), str117), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                            strExtractDomain = null;
                                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                            }
                                                            str6 = strReplace;
                                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                            } else {
                                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                            }
                                                            bytes = strReplace2.getBytes(charset);
                                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                        }
                                                        Set<String> setNames7 = response.headers().names();
                                                        arrayList = new ArrayList();
                                                        while (r2.hasNext()) {
                                                            str7 = (String) obj2;
                                                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                                str8 = str2;
                                                                if (!StringsKt.equals(str7, str8, true)) {
                                                                    arrayList.add(obj2);
                                                                }
                                                            } else {
                                                                str8 = str2;
                                                            }
                                                            str2 = str8;
                                                        }
                                                        ArrayList arrayList8 = arrayList;
                                                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList8, 10)), 16));
                                                        while (r5.hasNext()) {
                                                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                        }
                                                        Map mutableMap7 = MapsKt.toMutableMap(linkedHashMap);
                                                        mutableMap7.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                        String strName7 = charset.name();
                                                        int iCode8 = response.code();
                                                        strMessage = response.message();
                                                        if (StringsKt.isBlank(strMessage)) {
                                                            strMessage = "OK";
                                                        }
                                                        WebResourceResponse webResourceResponse7 = new WebResourceResponse(str4, strName7, iCode8, strMessage, mutableMap7, new ByteArrayInputStream(bytes));
                                                        CloseableKt.closeFinally(responseExecute, null);
                                                        return webResourceResponse7;
                                                    }
                                                    str4 = str3;
                                                    if (responseBodyBody != null) {
                                                    }
                                                    str5 = new String(bArrBytes, charset);
                                                    byte[] bArr8 = bArrBytes;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                        z = true;
                                                    } else {
                                                        z = true;
                                                    }
                                                    z2 = z;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                        z3 = true;
                                                    } else {
                                                        z3 = true;
                                                    }
                                                    if (z2) {
                                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                        }
                                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                        }
                                                        if (!StringsKt.isBlank(str12)) {
                                                            mapCreateMapBuilder.put(obj, str12);
                                                        }
                                                        final Map mapBuild14 = MapsKt.build(mapCreateMapBuilder);
                                                        if (z2) {
                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                        } else {
                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                        }
                                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                            @Override // java.lang.Runnable
                                                            public final void run() {
                                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild14);
                                                            }
                                                        });
                                                    } else {
                                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                        }
                                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                        }
                                                        if (!StringsKt.isBlank(str12)) {
                                                            mapCreateMapBuilder.put(obj, str12);
                                                        }
                                                        final Map mapBuild15 = MapsKt.build(mapCreateMapBuilder);
                                                        if (z2) {
                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                        } else {
                                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                                        }
                                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                            @Override // java.lang.Runnable
                                                            public final void run() {
                                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild15);
                                                            }
                                                        });
                                                    }
                                                    if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                    } else {
                                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                    }
                                                    if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                        strExtractDomain = null;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                        }
                                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                        String str118 = str;
                                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str118), str118), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                        strExtractDomain = null;
                                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                        }
                                                        str6 = strReplace;
                                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                        } else {
                                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                        }
                                                        bytes = strReplace2.getBytes(charset);
                                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                    } else {
                                                        strExtractDomain = null;
                                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                        }
                                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                        String str119 = str;
                                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str119), str119), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                        strExtractDomain = null;
                                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                        }
                                                        str6 = strReplace;
                                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                        } else {
                                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                        }
                                                        bytes = strReplace2.getBytes(charset);
                                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                    }
                                                    Set<String> setNames8 = response.headers().names();
                                                    arrayList = new ArrayList();
                                                    while (r2.hasNext()) {
                                                        str7 = (String) obj2;
                                                        if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                            str8 = str2;
                                                            if (!StringsKt.equals(str7, str8, true)) {
                                                                arrayList.add(obj2);
                                                            }
                                                        } else {
                                                            str8 = str2;
                                                        }
                                                        str2 = str8;
                                                    }
                                                    ArrayList arrayList9 = arrayList;
                                                    linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList9, 10)), 16));
                                                    while (r5.hasNext()) {
                                                        linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                    }
                                                    Map mutableMap8 = MapsKt.toMutableMap(linkedHashMap);
                                                    mutableMap8.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                    iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                    iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                    String strName8 = charset.name();
                                                    int iCode9 = response.code();
                                                    strMessage = response.message();
                                                    if (StringsKt.isBlank(strMessage)) {
                                                        strMessage = "OK";
                                                    }
                                                    WebResourceResponse webResourceResponse8 = new WebResourceResponse(str4, strName8, iCode9, strMessage, mutableMap8, new ByteArrayInputStream(bytes));
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                    return webResourceResponse8;
                                                }
                                                strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                if (strHeader$default == null) {
                                                    strHeader$default = str14;
                                                }
                                                strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                    strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                }
                                                str3 = strSubstringBefore$default;
                                                str4 = str3;
                                                if (responseBodyBody != null) {
                                                }
                                                str5 = new String(bArrBytes, charset);
                                                byte[] bArr9 = bArrBytes;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                    z = true;
                                                } else {
                                                    z = true;
                                                }
                                                z2 = z;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                    z3 = true;
                                                } else {
                                                    z3 = true;
                                                }
                                                if (z2) {
                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                    }
                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                    }
                                                    if (!StringsKt.isBlank(str12)) {
                                                        mapCreateMapBuilder.put(obj, str12);
                                                    }
                                                    final Map mapBuild16 = MapsKt.build(mapCreateMapBuilder);
                                                    if (z2) {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                    } else {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                    }
                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                        @Override // java.lang.Runnable
                                                        public final void run() {
                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild16);
                                                        }
                                                    });
                                                } else {
                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                    }
                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                    }
                                                    if (!StringsKt.isBlank(str12)) {
                                                        mapCreateMapBuilder.put(obj, str12);
                                                    }
                                                    final Map mapBuild17 = MapsKt.build(mapCreateMapBuilder);
                                                    if (z2) {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                    } else {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                    }
                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                        @Override // java.lang.Runnable
                                                        public final void run() {
                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild17);
                                                        }
                                                    });
                                                }
                                                if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                } else {
                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                }
                                                if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                    }
                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                    String str1110 = str;
                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1110), str1110), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                    }
                                                    str6 = strReplace;
                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                    } else {
                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                    }
                                                    bytes = strReplace2.getBytes(charset);
                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                } else {
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                    }
                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                    String str1111 = str;
                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1111), str1111), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                    }
                                                    str6 = strReplace;
                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                    } else {
                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                    }
                                                    bytes = strReplace2.getBytes(charset);
                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                }
                                                Set<String> setNames9 = response.headers().names();
                                                arrayList = new ArrayList();
                                                while (r2.hasNext()) {
                                                    str7 = (String) obj2;
                                                    if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                        str8 = str2;
                                                        if (!StringsKt.equals(str7, str8, true)) {
                                                            arrayList.add(obj2);
                                                        }
                                                    } else {
                                                        str8 = str2;
                                                    }
                                                    str2 = str8;
                                                }
                                                ArrayList arrayList10 = arrayList;
                                                linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList10, 10)), 16));
                                                while (r5.hasNext()) {
                                                    linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                }
                                                Map mutableMap9 = MapsKt.toMutableMap(linkedHashMap);
                                                mutableMap9.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                String strName9 = charset.name();
                                                int iCode10 = response.code();
                                                strMessage = response.message();
                                                if (StringsKt.isBlank(strMessage)) {
                                                    strMessage = "OK";
                                                }
                                                WebResourceResponse webResourceResponse9 = new WebResourceResponse(str4, strName9, iCode10, strMessage, mutableMap9, new ByteArrayInputStream(bytes));
                                                CloseableKt.closeFinally(responseExecute, null);
                                                return webResourceResponse9;
                                                throw th;
                                            }
                                        }
                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                            builder.header(HttpHeaders.ORIGIN, strExtractDomain);
                                        }
                                        setKeySet3 = map3.keySet();
                                        if (setKeySet3 instanceof Collection) {
                                            it3 = setKeySet3.iterator();
                                            do {
                                                if (it3.hasNext()) {
                                                    builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    break;
                                                }
                                            } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
                                        } else {
                                            it3 = setKeySet3.iterator();
                                            do {
                                                if (it3.hasNext()) {
                                                    builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    break;
                                                }
                                            } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
                                        }
                                        setKeySet4 = map3.keySet();
                                        if (setKeySet4 instanceof Collection) {
                                            it4 = setKeySet4.iterator();
                                            while (true) {
                                                if (it4.hasNext()) {
                                                    it5 = it4;
                                                    if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                        str = "/* frame-busting bypassed */";
                                                        str2 = "Content-Length";
                                                        obj = HttpHeaders.COOKIE;
                                                    } else {
                                                        it4 = it5;
                                                    }
                                                } else {
                                                    Locale ROOT4 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                                                    lowerCase = string.toLowerCase(ROOT4);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                    str9 = lowerCase;
                                                    str2 = "Content-Length";
                                                    str = "/* frame-busting bypassed */";
                                                    obj = HttpHeaders.COOKIE;
                                                    if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                        builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                    } else {
                                                        builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                    }
                                                }
                                            }
                                        } else {
                                            it4 = setKeySet4.iterator();
                                            while (true) {
                                                if (it4.hasNext()) {
                                                    it5 = it4;
                                                    if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                        str = "/* frame-busting bypassed */";
                                                        str2 = "Content-Length";
                                                        obj = HttpHeaders.COOKIE;
                                                    } else {
                                                        it4 = it5;
                                                    }
                                                } else {
                                                    Locale ROOT5 = Locale.ROOT;
                                                    Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                                                    lowerCase = string.toLowerCase(ROOT5);
                                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                    str9 = lowerCase;
                                                    str2 = "Content-Length";
                                                    str = "/* frame-busting bypassed */";
                                                    obj = HttpHeaders.COOKIE;
                                                    if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                        builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                    } else {
                                                        builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                                    }
                                                }
                                            }
                                        }
                                        responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
                                        response = responseExecute;
                                        if (!response.getIsSuccessful()) {
                                            iCode = response.code();
                                            if (400 <= iCode) {
                                                Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                                CloseableKt.closeFinally(responseExecute, null);
                                                return null;
                                            }
                                        }
                                        responseBodyBody = response.body();
                                        if (responseBodyBody != null) {
                                            mediaType = responseBodyBody.getMediaType();
                                        } else {
                                            mediaType = null;
                                        }
                                        if (mediaType != null) {
                                            charset = Charsets.UTF_8;
                                        } else {
                                            charset = Charsets.UTF_8;
                                        }
                                        if (mediaType != null) {
                                            str3 = mediaType.type() + "/" + mediaType.subtype();
                                            if (str3 == null) {
                                                strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                                if (strHeader$default == null) {
                                                    strHeader$default = str14;
                                                }
                                                strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                                if (StringsKt.isBlank(strSubstringBefore$default)) {
                                                    strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                                }
                                                str3 = strSubstringBefore$default;
                                                str4 = str3;
                                                if (responseBodyBody != null) {
                                                }
                                                str5 = new String(bArrBytes, charset);
                                                byte[] bArr10 = bArrBytes;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                    z = true;
                                                } else {
                                                    z = true;
                                                }
                                                z2 = z;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                    z3 = true;
                                                } else {
                                                    z3 = true;
                                                }
                                                if (z2) {
                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                    }
                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                    }
                                                    if (!StringsKt.isBlank(str12)) {
                                                        mapCreateMapBuilder.put(obj, str12);
                                                    }
                                                    final Map mapBuild18 = MapsKt.build(mapCreateMapBuilder);
                                                    if (z2) {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                    } else {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                    }
                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                        @Override // java.lang.Runnable
                                                        public final void run() {
                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild18);
                                                        }
                                                    });
                                                } else {
                                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                    }
                                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                    }
                                                    if (!StringsKt.isBlank(str12)) {
                                                        mapCreateMapBuilder.put(obj, str12);
                                                    }
                                                    final Map mapBuild19 = MapsKt.build(mapCreateMapBuilder);
                                                    if (z2) {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                    } else {
                                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                                    }
                                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                        @Override // java.lang.Runnable
                                                        public final void run() {
                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild19);
                                                        }
                                                    });
                                                }
                                                if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                } else {
                                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                                }
                                                if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                    }
                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                    String str1112 = str;
                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1112), str1112), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                    }
                                                    str6 = strReplace;
                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                    } else {
                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                    }
                                                    bytes = strReplace2.getBytes(charset);
                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                } else {
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                    }
                                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                    String str1113 = str;
                                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1113), str1113), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                    strExtractDomain = null;
                                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                    }
                                                    str6 = strReplace;
                                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                    } else {
                                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                    }
                                                    bytes = strReplace2.getBytes(charset);
                                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                }
                                                Set<String> setNames10 = response.headers().names();
                                                arrayList = new ArrayList();
                                                while (r2.hasNext()) {
                                                    str7 = (String) obj2;
                                                    if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                        str8 = str2;
                                                        if (!StringsKt.equals(str7, str8, true)) {
                                                            arrayList.add(obj2);
                                                        }
                                                    } else {
                                                        str8 = str2;
                                                    }
                                                    str2 = str8;
                                                }
                                                ArrayList arrayList11 = arrayList;
                                                linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList11, 10)), 16));
                                                while (r5.hasNext()) {
                                                    linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                                }
                                                Map mutableMap10 = MapsKt.toMutableMap(linkedHashMap);
                                                mutableMap10.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                                iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                                iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                                String strName10 = charset.name();
                                                int iCode11 = response.code();
                                                strMessage = response.message();
                                                if (StringsKt.isBlank(strMessage)) {
                                                    strMessage = "OK";
                                                }
                                                WebResourceResponse webResourceResponse10 = new WebResourceResponse(str4, strName10, iCode11, strMessage, mutableMap10, new ByteArrayInputStream(bytes));
                                                CloseableKt.closeFinally(responseExecute, null);
                                                return webResourceResponse10;
                                            }
                                            str4 = str3;
                                            if (responseBodyBody != null) {
                                            }
                                            str5 = new String(bArrBytes, charset);
                                            byte[] bArr11 = bArrBytes;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                                z = true;
                                            } else {
                                                z = true;
                                            }
                                            z2 = z;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                                z3 = true;
                                            } else {
                                                z3 = true;
                                            }
                                            if (z2) {
                                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                if (!StringsKt.isBlank(strExtractDomain)) {
                                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                }
                                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                }
                                                if (!StringsKt.isBlank(str12)) {
                                                    mapCreateMapBuilder.put(obj, str12);
                                                }
                                                final Map mapBuild110 = MapsKt.build(mapCreateMapBuilder);
                                                if (z2) {
                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                } else {
                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                }
                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild110);
                                                    }
                                                });
                                            } else {
                                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                                if (!StringsKt.isBlank(strExtractDomain)) {
                                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                                }
                                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                                }
                                                if (!StringsKt.isBlank(str12)) {
                                                    mapCreateMapBuilder.put(obj, str12);
                                                }
                                                final Map mapBuild111 = MapsKt.build(mapCreateMapBuilder);
                                                if (z2) {
                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                                } else {
                                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                                }
                                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                    @Override // java.lang.Runnable
                                                    public final void run() {
                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild111);
                                                    }
                                                });
                                            }
                                            if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                            } else {
                                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                            }
                                            if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                                strExtractDomain = null;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                }
                                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                String str1114 = str;
                                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1114), str1114), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                strExtractDomain = null;
                                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                }
                                                str6 = strReplace;
                                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                } else {
                                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                }
                                                bytes = strReplace2.getBytes(charset);
                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            } else {
                                                strExtractDomain = null;
                                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                                }
                                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                                String str1115 = str;
                                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1115), str1115), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                                strExtractDomain = null;
                                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                                }
                                                str6 = strReplace;
                                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                                } else {
                                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                                }
                                                bytes = strReplace2.getBytes(charset);
                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            }
                                            Set<String> setNames11 = response.headers().names();
                                            arrayList = new ArrayList();
                                            while (r2.hasNext()) {
                                                str7 = (String) obj2;
                                                if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                    str8 = str2;
                                                    if (!StringsKt.equals(str7, str8, true)) {
                                                        arrayList.add(obj2);
                                                    }
                                                } else {
                                                    str8 = str2;
                                                }
                                                str2 = str8;
                                            }
                                            ArrayList arrayList12 = arrayList;
                                            linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList12, 10)), 16));
                                            while (r5.hasNext()) {
                                                linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                            }
                                            Map mutableMap11 = MapsKt.toMutableMap(linkedHashMap);
                                            mutableMap11.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                            iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                            iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                            String strName11 = charset.name();
                                            int iCode12 = response.code();
                                            strMessage = response.message();
                                            if (StringsKt.isBlank(strMessage)) {
                                                strMessage = "OK";
                                            }
                                            WebResourceResponse webResourceResponse11 = new WebResourceResponse(str4, strName11, iCode12, strMessage, mutableMap11, new ByteArrayInputStream(bytes));
                                            CloseableKt.closeFinally(responseExecute, null);
                                            return webResourceResponse11;
                                        }
                                        strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                        if (strHeader$default == null) {
                                            strHeader$default = str14;
                                        }
                                        strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                        if (StringsKt.isBlank(strSubstringBefore$default)) {
                                            strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                        }
                                        str3 = strSubstringBefore$default;
                                        str4 = str3;
                                        if (responseBodyBody != null) {
                                        }
                                        str5 = new String(bArrBytes, charset);
                                        byte[] bArr12 = bArrBytes;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                            z = true;
                                        } else {
                                            z = true;
                                        }
                                        z2 = z;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                            z3 = true;
                                        } else {
                                            z3 = true;
                                        }
                                        if (z2) {
                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                            }
                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                            }
                                            if (!StringsKt.isBlank(str12)) {
                                                mapCreateMapBuilder.put(obj, str12);
                                            }
                                            final Map mapBuild112 = MapsKt.build(mapCreateMapBuilder);
                                            if (z2) {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                            } else {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                            }
                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                @Override // java.lang.Runnable
                                                public final void run() {
                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild112);
                                                }
                                            });
                                        } else {
                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                            }
                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                            }
                                            if (!StringsKt.isBlank(str12)) {
                                                mapCreateMapBuilder.put(obj, str12);
                                            }
                                            final Map mapBuild113 = MapsKt.build(mapCreateMapBuilder);
                                            if (z2) {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                            } else {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                            }
                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                @Override // java.lang.Runnable
                                                public final void run() {
                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild113);
                                                }
                                            });
                                        }
                                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                        } else {
                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                        }
                                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                            }
                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                            String str1116 = str;
                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1116), str1116), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                            }
                                            str6 = strReplace;
                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                            } else {
                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                            }
                                            bytes = strReplace2.getBytes(charset);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        } else {
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                            }
                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                            String str1117 = str;
                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1117), str1117), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                            }
                                            str6 = strReplace;
                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                            } else {
                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                            }
                                            bytes = strReplace2.getBytes(charset);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        }
                                        Set<String> setNames12 = response.headers().names();
                                        arrayList = new ArrayList();
                                        while (r2.hasNext()) {
                                            str7 = (String) obj2;
                                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                str8 = str2;
                                                if (!StringsKt.equals(str7, str8, true)) {
                                                    arrayList.add(obj2);
                                                }
                                            } else {
                                                str8 = str2;
                                            }
                                            str2 = str8;
                                        }
                                        ArrayList arrayList13 = arrayList;
                                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList13, 10)), 16));
                                        while (r5.hasNext()) {
                                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                        }
                                        Map mutableMap12 = MapsKt.toMutableMap(linkedHashMap);
                                        mutableMap12.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                        String strName12 = charset.name();
                                        int iCode13 = response.code();
                                        strMessage = response.message();
                                        if (StringsKt.isBlank(strMessage)) {
                                            strMessage = "OK";
                                        }
                                        WebResourceResponse webResourceResponse12 = new WebResourceResponse(str4, strName12, iCode13, strMessage, mutableMap12, new ByteArrayInputStream(bytes));
                                        CloseableKt.closeFinally(responseExecute, null);
                                        return webResourceResponse12;
                                        throw th;
                                    }
                                }
                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                    builder.header(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                }
                                setKeySet2 = map3.keySet();
                                if (setKeySet2 instanceof Collection) {
                                    it2 = setKeySet2.iterator();
                                    while (true) {
                                        if (it2.hasNext()) {
                                            if (StringsKt.equals((String) it2.next(), HttpHeaders.ORIGIN, true)) {
                                            }
                                        } else if (!StringsKt.isBlank(strExtractDomain)) {
                                            builder.header(HttpHeaders.ORIGIN, strExtractDomain);
                                        }
                                    }
                                } else {
                                    it2 = setKeySet2.iterator();
                                    while (true) {
                                        if (it2.hasNext()) {
                                            if (StringsKt.equals((String) it2.next(), HttpHeaders.ORIGIN, true)) {
                                            }
                                        } else if (!StringsKt.isBlank(strExtractDomain)) {
                                            builder.header(HttpHeaders.ORIGIN, strExtractDomain);
                                        }
                                    }
                                }
                                setKeySet3 = map3.keySet();
                                if (setKeySet3 instanceof Collection) {
                                    it3 = setKeySet3.iterator();
                                    do {
                                        if (it3.hasNext()) {
                                            builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            break;
                                        }
                                    } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
                                } else {
                                    it3 = setKeySet3.iterator();
                                    do {
                                        if (it3.hasNext()) {
                                            builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            break;
                                        }
                                    } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
                                }
                                setKeySet4 = map3.keySet();
                                if (setKeySet4 instanceof Collection) {
                                    it4 = setKeySet4.iterator();
                                    while (true) {
                                        if (it4.hasNext()) {
                                            it5 = it4;
                                            if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                str = "/* frame-busting bypassed */";
                                                str2 = "Content-Length";
                                                obj = HttpHeaders.COOKIE;
                                            } else {
                                                it4 = it5;
                                            }
                                        } else {
                                            Locale ROOT6 = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT6, "ROOT");
                                            lowerCase = string.toLowerCase(ROOT6);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            str9 = lowerCase;
                                            str2 = "Content-Length";
                                            str = "/* frame-busting bypassed */";
                                            obj = HttpHeaders.COOKIE;
                                            if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                            } else {
                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                            }
                                        }
                                    }
                                } else {
                                    it4 = setKeySet4.iterator();
                                    while (true) {
                                        if (it4.hasNext()) {
                                            it5 = it4;
                                            if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                                                str = "/* frame-busting bypassed */";
                                                str2 = "Content-Length";
                                                obj = HttpHeaders.COOKIE;
                                            } else {
                                                it4 = it5;
                                            }
                                        } else {
                                            Locale ROOT7 = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                                            lowerCase = string.toLowerCase(ROOT7);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            str9 = lowerCase;
                                            str2 = "Content-Length";
                                            str = "/* frame-busting bypassed */";
                                            obj = HttpHeaders.COOKIE;
                                            if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                            } else {
                                                builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                                            }
                                        }
                                    }
                                }
                                responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
                                response = responseExecute;
                                if (!response.getIsSuccessful()) {
                                    iCode = response.code();
                                    if (400 <= iCode) {
                                        Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                        CloseableKt.closeFinally(responseExecute, null);
                                        return null;
                                    }
                                }
                                responseBodyBody = response.body();
                                if (responseBodyBody != null) {
                                    mediaType = responseBodyBody.getMediaType();
                                } else {
                                    mediaType = null;
                                }
                                if (mediaType != null) {
                                    charset = Charsets.UTF_8;
                                } else {
                                    charset = Charsets.UTF_8;
                                }
                                if (mediaType != null) {
                                    str3 = mediaType.type() + "/" + mediaType.subtype();
                                    if (str3 == null) {
                                        strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                        if (strHeader$default == null) {
                                            strHeader$default = str14;
                                        }
                                        strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                        if (StringsKt.isBlank(strSubstringBefore$default)) {
                                            strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                        }
                                        str3 = strSubstringBefore$default;
                                        str4 = str3;
                                        if (responseBodyBody != null) {
                                        }
                                        str5 = new String(bArrBytes, charset);
                                        byte[] bArr13 = bArrBytes;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                            z = true;
                                        } else {
                                            z = true;
                                        }
                                        z2 = z;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                            z3 = true;
                                        } else {
                                            z3 = true;
                                        }
                                        if (z2) {
                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                            }
                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                            }
                                            if (!StringsKt.isBlank(str12)) {
                                                mapCreateMapBuilder.put(obj, str12);
                                            }
                                            final Map mapBuild114 = MapsKt.build(mapCreateMapBuilder);
                                            if (z2) {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                            } else {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                            }
                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                @Override // java.lang.Runnable
                                                public final void run() {
                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild114);
                                                }
                                            });
                                        } else {
                                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                            if (!StringsKt.isBlank(strExtractDomain)) {
                                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                            }
                                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                            }
                                            if (!StringsKt.isBlank(str12)) {
                                                mapCreateMapBuilder.put(obj, str12);
                                            }
                                            final Map mapBuild115 = MapsKt.build(mapCreateMapBuilder);
                                            if (z2) {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                            } else {
                                                iframeVideoExtractor2 = iframeVideoExtractor;
                                            }
                                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                                @Override // java.lang.Runnable
                                                public final void run() {
                                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild115);
                                                }
                                            });
                                        }
                                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                        } else {
                                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                        }
                                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                            }
                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                            String str1118 = str;
                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1118), str1118), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                            }
                                            str6 = strReplace;
                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                            } else {
                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                            }
                                            bytes = strReplace2.getBytes(charset);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        } else {
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                            }
                                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                            String str1119 = str;
                                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str1119), str1119), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                            strExtractDomain = null;
                                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                            }
                                            str6 = strReplace;
                                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                            } else {
                                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                            }
                                            bytes = strReplace2.getBytes(charset);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        }
                                        Set<String> setNames13 = response.headers().names();
                                        arrayList = new ArrayList();
                                        while (r2.hasNext()) {
                                            str7 = (String) obj2;
                                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                                str8 = str2;
                                                if (!StringsKt.equals(str7, str8, true)) {
                                                    arrayList.add(obj2);
                                                }
                                            } else {
                                                str8 = str2;
                                            }
                                            str2 = str8;
                                        }
                                        ArrayList arrayList14 = arrayList;
                                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList14, 10)), 16));
                                        while (r5.hasNext()) {
                                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                        }
                                        Map mutableMap13 = MapsKt.toMutableMap(linkedHashMap);
                                        mutableMap13.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                        String strName13 = charset.name();
                                        int iCode14 = response.code();
                                        strMessage = response.message();
                                        if (StringsKt.isBlank(strMessage)) {
                                            strMessage = "OK";
                                        }
                                        WebResourceResponse webResourceResponse13 = new WebResourceResponse(str4, strName13, iCode14, strMessage, mutableMap13, new ByteArrayInputStream(bytes));
                                        CloseableKt.closeFinally(responseExecute, null);
                                        return webResourceResponse13;
                                    }
                                    str4 = str3;
                                    if (responseBodyBody != null) {
                                    }
                                    str5 = new String(bArrBytes, charset);
                                    byte[] bArr14 = bArrBytes;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                        z = true;
                                    } else {
                                        z = true;
                                    }
                                    z2 = z;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                        z3 = true;
                                    } else {
                                        z3 = true;
                                    }
                                    if (z2) {
                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                        }
                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                        }
                                        if (!StringsKt.isBlank(str12)) {
                                            mapCreateMapBuilder.put(obj, str12);
                                        }
                                        final Map mapBuild116 = MapsKt.build(mapCreateMapBuilder);
                                        if (z2) {
                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                        } else {
                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                        }
                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                            @Override // java.lang.Runnable
                                            public final void run() {
                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild116);
                                            }
                                        });
                                    } else {
                                        Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                        mapCreateMapBuilder = MapsKt.createMapBuilder();
                                        mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                        if (!StringsKt.isBlank(strExtractDomain)) {
                                            mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                        }
                                        if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                            mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                        }
                                        if (!StringsKt.isBlank(str12)) {
                                            mapCreateMapBuilder.put(obj, str12);
                                        }
                                        final Map mapBuild117 = MapsKt.build(mapCreateMapBuilder);
                                        if (z2) {
                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                            IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                        } else {
                                            iframeVideoExtractor2 = iframeVideoExtractor;
                                        }
                                        iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                            @Override // java.lang.Runnable
                                            public final void run() {
                                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild117);
                                            }
                                        });
                                    }
                                    if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                    } else {
                                        inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                    }
                                    if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                        strExtractDomain = null;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                        }
                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                        String str11110 = str;
                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11110), str11110), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                        strExtractDomain = null;
                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                        }
                                        str6 = strReplace;
                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                        } else {
                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                        }
                                        bytes = strReplace2.getBytes(charset);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    } else {
                                        strExtractDomain = null;
                                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                            inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                        }
                                        inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                        inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                        String str11111 = str;
                                        strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11111), str11111), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                        strExtractDomain = null;
                                        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                            strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                        }
                                        str6 = strReplace;
                                        if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                            strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                        } else {
                                            strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                        }
                                        bytes = strReplace2.getBytes(charset);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    }
                                    Set<String> setNames14 = response.headers().names();
                                    arrayList = new ArrayList();
                                    while (r2.hasNext()) {
                                        str7 = (String) obj2;
                                        if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                            str8 = str2;
                                            if (!StringsKt.equals(str7, str8, true)) {
                                                arrayList.add(obj2);
                                            }
                                        } else {
                                            str8 = str2;
                                        }
                                        str2 = str8;
                                    }
                                    ArrayList arrayList15 = arrayList;
                                    linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList15, 10)), 16));
                                    while (r5.hasNext()) {
                                        linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                    }
                                    Map mutableMap14 = MapsKt.toMutableMap(linkedHashMap);
                                    mutableMap14.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                    iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                    iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                    String strName14 = charset.name();
                                    int iCode15 = response.code();
                                    strMessage = response.message();
                                    if (StringsKt.isBlank(strMessage)) {
                                        strMessage = "OK";
                                    }
                                    WebResourceResponse webResourceResponse14 = new WebResourceResponse(str4, strName14, iCode15, strMessage, mutableMap14, new ByteArrayInputStream(bytes));
                                    CloseableKt.closeFinally(responseExecute, null);
                                    return webResourceResponse14;
                                }
                                strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                if (strHeader$default == null) {
                                    strHeader$default = str14;
                                }
                                strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                if (StringsKt.isBlank(strSubstringBefore$default)) {
                                    strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                }
                                str3 = strSubstringBefore$default;
                                str4 = str3;
                                if (responseBodyBody != null) {
                                }
                                str5 = new String(bArrBytes, charset);
                                byte[] bArr15 = bArrBytes;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                    z = true;
                                } else {
                                    z = true;
                                }
                                z2 = z;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                    z3 = true;
                                } else {
                                    z3 = true;
                                }
                                if (z2) {
                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                    }
                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                    }
                                    if (!StringsKt.isBlank(str12)) {
                                        mapCreateMapBuilder.put(obj, str12);
                                    }
                                    final Map mapBuild118 = MapsKt.build(mapCreateMapBuilder);
                                    if (z2) {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                    } else {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                    }
                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild118);
                                        }
                                    });
                                } else {
                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                    }
                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                    }
                                    if (!StringsKt.isBlank(str12)) {
                                        mapCreateMapBuilder.put(obj, str12);
                                    }
                                    final Map mapBuild119 = MapsKt.build(mapCreateMapBuilder);
                                    if (z2) {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                    } else {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                    }
                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild119);
                                        }
                                    });
                                }
                                if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                } else {
                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                }
                                if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                    }
                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                    String str11112 = str;
                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11112), str11112), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                    }
                                    str6 = strReplace;
                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                    } else {
                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                    }
                                    bytes = strReplace2.getBytes(charset);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                } else {
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                    }
                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                    String str11113 = str;
                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11113), str11113), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                    }
                                    str6 = strReplace;
                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                    } else {
                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                    }
                                    bytes = strReplace2.getBytes(charset);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                }
                                Set<String> setNames15 = response.headers().names();
                                arrayList = new ArrayList();
                                while (r2.hasNext()) {
                                    str7 = (String) obj2;
                                    if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                        str8 = str2;
                                        if (!StringsKt.equals(str7, str8, true)) {
                                            arrayList.add(obj2);
                                        }
                                    } else {
                                        str8 = str2;
                                    }
                                    str2 = str8;
                                }
                                ArrayList arrayList16 = arrayList;
                                linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList16, 10)), 16));
                                while (r5.hasNext()) {
                                    linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                }
                                Map mutableMap15 = MapsKt.toMutableMap(linkedHashMap);
                                mutableMap15.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                String strName15 = charset.name();
                                int iCode16 = response.code();
                                strMessage = response.message();
                                if (StringsKt.isBlank(strMessage)) {
                                    strMessage = "OK";
                                }
                                WebResourceResponse webResourceResponse15 = new WebResourceResponse(str4, strName15, iCode16, strMessage, mutableMap15, new ByteArrayInputStream(bytes));
                                CloseableKt.closeFinally(responseExecute, null);
                                return webResourceResponse15;
                                throw th;
                            }
                        }
                        response = responseExecute;
                        if (!response.getIsSuccessful()) {
                            iCode = response.code();
                            if (400 <= iCode) {
                                Log.w(TAG, "Proxy isteği başarısız (" + response.code() + "), yerel ağa bırakılıyor: " + StringsKt.take(string, 150));
                                CloseableKt.closeFinally(responseExecute, null);
                                return null;
                            }
                        }
                        responseBodyBody = response.body();
                        if (responseBodyBody != null) {
                            mediaType = responseBodyBody.getMediaType();
                        } else {
                            mediaType = null;
                        }
                        if (mediaType != null) {
                            charset = Charsets.UTF_8;
                        } else {
                            charset = Charsets.UTF_8;
                        }
                        if (mediaType != null) {
                            str3 = mediaType.type() + "/" + mediaType.subtype();
                            if (str3 == null) {
                                strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                if (strHeader$default == null) {
                                    strHeader$default = str14;
                                }
                                strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                                if (StringsKt.isBlank(strSubstringBefore$default)) {
                                    strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                                }
                                str3 = strSubstringBefore$default;
                                str4 = str3;
                                if (responseBodyBody != null) {
                                }
                                str5 = new String(bArrBytes, charset);
                                byte[] bArr16 = bArrBytes;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                    z = true;
                                } else {
                                    z = true;
                                }
                                z2 = z;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                    z3 = true;
                                } else {
                                    z3 = true;
                                }
                                if (z2) {
                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                    }
                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                    }
                                    if (!StringsKt.isBlank(str12)) {
                                        mapCreateMapBuilder.put(obj, str12);
                                    }
                                    final Map mapBuild1110 = MapsKt.build(mapCreateMapBuilder);
                                    if (z2) {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                    } else {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                    }
                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1110);
                                        }
                                    });
                                } else {
                                    Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                    mapCreateMapBuilder = MapsKt.createMapBuilder();
                                    mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                    if (!StringsKt.isBlank(strExtractDomain)) {
                                        mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                    }
                                    if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                        mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                    }
                                    if (!StringsKt.isBlank(str12)) {
                                        mapCreateMapBuilder.put(obj, str12);
                                    }
                                    final Map mapBuild1111 = MapsKt.build(mapCreateMapBuilder);
                                    if (z2) {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                        IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                    } else {
                                        iframeVideoExtractor2 = iframeVideoExtractor;
                                    }
                                    iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1111);
                                        }
                                    });
                                }
                                if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                } else {
                                    inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                                }
                                if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                    }
                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                    String str11114 = str;
                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11114), str11114), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                    }
                                    str6 = strReplace;
                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                    } else {
                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                    }
                                    bytes = strReplace2.getBytes(charset);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                } else {
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                        inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                    }
                                    inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                    inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                    String str11115 = str;
                                    strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11115), str11115), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                    strExtractDomain = null;
                                    if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                        strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                    }
                                    str6 = strReplace;
                                    if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                        strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                    } else {
                                        strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                    }
                                    bytes = strReplace2.getBytes(charset);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                }
                                Set<String> setNames16 = response.headers().names();
                                arrayList = new ArrayList();
                                while (r2.hasNext()) {
                                    str7 = (String) obj2;
                                    if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                        str8 = str2;
                                        if (!StringsKt.equals(str7, str8, true)) {
                                            arrayList.add(obj2);
                                        }
                                    } else {
                                        str8 = str2;
                                    }
                                    str2 = str8;
                                }
                                ArrayList arrayList17 = arrayList;
                                linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList17, 10)), 16));
                                while (r5.hasNext()) {
                                    linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                                }
                                Map mutableMap16 = MapsKt.toMutableMap(linkedHashMap);
                                mutableMap16.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                                iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                                iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                                String strName16 = charset.name();
                                int iCode17 = response.code();
                                strMessage = response.message();
                                if (StringsKt.isBlank(strMessage)) {
                                    strMessage = "OK";
                                }
                                WebResourceResponse webResourceResponse16 = new WebResourceResponse(str4, strName16, iCode17, strMessage, mutableMap16, new ByteArrayInputStream(bytes));
                                CloseableKt.closeFinally(responseExecute, null);
                                return webResourceResponse16;
                            }
                            str4 = str3;
                            if (responseBodyBody != null) {
                            }
                            str5 = new String(bArrBytes, charset);
                            byte[] bArr17 = bArrBytes;
                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                                z = true;
                            } else {
                                z = true;
                            }
                            z2 = z;
                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                                z3 = true;
                            } else {
                                z3 = true;
                            }
                            if (z2) {
                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                if (!StringsKt.isBlank(strExtractDomain)) {
                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                }
                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                }
                                if (!StringsKt.isBlank(str12)) {
                                    mapCreateMapBuilder.put(obj, str12);
                                }
                                final Map mapBuild1112 = MapsKt.build(mapCreateMapBuilder);
                                if (z2) {
                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                } else {
                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                }
                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1112);
                                    }
                                });
                            } else {
                                Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                                mapCreateMapBuilder = MapsKt.createMapBuilder();
                                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                                if (!StringsKt.isBlank(strExtractDomain)) {
                                    mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                                }
                                if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                    mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                                }
                                if (!StringsKt.isBlank(str12)) {
                                    mapCreateMapBuilder.put(obj, str12);
                                }
                                final Map mapBuild1113 = MapsKt.build(mapCreateMapBuilder);
                                if (z2) {
                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                    IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                                } else {
                                    iframeVideoExtractor2 = iframeVideoExtractor;
                                }
                                iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1113);
                                    }
                                });
                            }
                            if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                            } else {
                                inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                            }
                            if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                                strExtractDomain = null;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                }
                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                String str11116 = str;
                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11116), str11116), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                strExtractDomain = null;
                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                }
                                str6 = strReplace;
                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                } else {
                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                }
                                bytes = strReplace2.getBytes(charset);
                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                            } else {
                                strExtractDomain = null;
                                if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                    inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                                }
                                inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                                inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                                String str11117 = str;
                                strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11117), str11117), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                                strExtractDomain = null;
                                if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                    strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                                }
                                str6 = strReplace;
                                if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                    strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                                } else {
                                    strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                                }
                                bytes = strReplace2.getBytes(charset);
                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                            }
                            Set<String> setNames17 = response.headers().names();
                            arrayList = new ArrayList();
                            while (r2.hasNext()) {
                                str7 = (String) obj2;
                                if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                    str8 = str2;
                                    if (!StringsKt.equals(str7, str8, true)) {
                                        arrayList.add(obj2);
                                    }
                                } else {
                                    str8 = str2;
                                }
                                str2 = str8;
                            }
                            ArrayList arrayList18 = arrayList;
                            linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList18, 10)), 16));
                            while (r5.hasNext()) {
                                linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                            }
                            Map mutableMap17 = MapsKt.toMutableMap(linkedHashMap);
                            mutableMap17.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                            iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                            iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                            String strName17 = charset.name();
                            int iCode18 = response.code();
                            strMessage = response.message();
                            if (StringsKt.isBlank(strMessage)) {
                                strMessage = "OK";
                            }
                            WebResourceResponse webResourceResponse17 = new WebResourceResponse(str4, strName17, iCode18, strMessage, mutableMap17, new ByteArrayInputStream(bytes));
                            CloseableKt.closeFinally(responseExecute, null);
                            return webResourceResponse17;
                        }
                        strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                        if (strHeader$default == null) {
                            strHeader$default = str14;
                        }
                        strSubstringBefore$default = StringsKt.substringBefore$default(strHeader$default, ";", (String) null, 2, (Object) null);
                        if (StringsKt.isBlank(strSubstringBefore$default)) {
                            strSubstringBefore$default = NanoHTTPD.MIME_HTML;
                        }
                        str3 = strSubstringBefore$default;
                        str4 = str3;
                        if (responseBodyBody != null) {
                        }
                        str5 = new String(bArrBytes, charset);
                        byte[] bArr18 = bArrBytes;
                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                            z = true;
                        } else {
                            z = true;
                        }
                        z2 = z;
                        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "<MPD", false, 2, (Object) null)) {
                            z3 = true;
                        } else {
                            z3 = true;
                        }
                        if (z2) {
                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                            if (!StringsKt.isBlank(strExtractDomain)) {
                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                            }
                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                            }
                            if (!StringsKt.isBlank(str12)) {
                                mapCreateMapBuilder.put(obj, str12);
                            }
                            final Map mapBuild1114 = MapsKt.build(mapCreateMapBuilder);
                            if (z2) {
                                iframeVideoExtractor2 = iframeVideoExtractor;
                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                            } else {
                                iframeVideoExtractor2 = iframeVideoExtractor;
                            }
                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1114);
                                }
                            });
                        } else {
                            Log.d(TAG, "🎯 Proxy edilen istek HLS/DASH manifest döndürdü: " + StringsKt.take(string, 150));
                            mapCreateMapBuilder = MapsKt.createMapBuilder();
                            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                            if (!StringsKt.isBlank(strExtractDomain)) {
                                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                            }
                            if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                                mapCreateMapBuilder.put(HttpHeaders.REFERER, lastProxiedFrameUrl);
                            }
                            if (!StringsKt.isBlank(str12)) {
                                mapCreateMapBuilder.put(obj, str12);
                            }
                            final Map mapBuild1115 = MapsKt.build(mapCreateMapBuilder);
                            if (z2) {
                                iframeVideoExtractor2 = iframeVideoExtractor;
                                IframeVideoExtractorResultKt.parseSubtitlesFromHlsManifest(iframeVideoExtractor2, str5, string, lastProxiedFrameUrl, str12);
                            } else {
                                iframeVideoExtractor2 = iframeVideoExtractor;
                            }
                            iframeVideoExtractor2.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda7
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor2, string, "bootstrap_proxy_manifest", mapBuild1115);
                                }
                            });
                        }
                        if (!StringsKt.contains((CharSequence) str4, (CharSequence) "json", true)) {
                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                        } else {
                            inspectBootstrapJsonResponse(iframeVideoExtractor2, string, response.code(), str5, str12);
                        }
                        if (StringsKt.contains((CharSequence) str4, (CharSequence) "html", true)) {
                            strExtractDomain = null;
                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                            }
                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                            String str11118 = str;
                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11118), str11118), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                            strExtractDomain = null;
                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                            }
                            str6 = strReplace;
                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                            } else {
                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                            }
                            bytes = strReplace2.getBytes(charset);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        } else {
                            strExtractDomain = null;
                            if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "_econfig", false, 2, (Object) null)) {
                                inspectEmbedEconfigResponse(iframeVideoExtractor2, string, str5, str12);
                            }
                            inspectHtmlForVideoUrls(iframeVideoExtractor2, string, str5, str12);
                            inspectHtmlForPlayerBootstrap(iframeVideoExtractor2, string, str5, str12);
                            String str11119 = str;
                            strReplace = new Regex("(?<![a-zA-Z0-9_])(?:window\\.)?top\\.location\\s*=").replace(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(new Regex("if\\s*\\(\\s*(?:top|window\\.top)\\s*!==?\\s*(?:self|window\\.self)\\s*\\)\\s*\\{[^}]*\\}").replace(new Regex("if\\s*\\(\\s*window\\s*==\\s*window\\.top\\s*\\)\\s*\\{[^}]*\\}").replace(str5, str11119), str11119), "if(window==window.top){document.location=\"/\"}", "/* frame-busting bypassed */", false, 4, (Object) null), "if (window == window.top)", "if (false)", false, 4, (Object) null), "if(window==window.top)", "if (false)", false, 4, (Object) null), "if (false)"), "/* bypassed top.location */ void ");
                            strExtractDomain = null;
                            if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "initP", false, 2, (Object) null)) {
                                strReplace = new Regex("//\\s*initP\\(\\s*\\)").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strReplace, "//initP()", "initP();", false, 4, (Object) null), "/*initP()*/", "initP();", false, 4, (Object) null), "// initP()", "initP();", false, 4, (Object) null), "initP();");
                            }
                            str6 = strReplace;
                            if (StringsKt.contains((CharSequence) str6, (CharSequence) "</body>", true)) {
                                strReplace2 = new Regex("(?i)</body>").replace(str6, "<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>\n</body>");
                            } else {
                                strReplace2 = str6 + "\n<script>\n(function() {\n    if (window.__iframeGateDone) return;\n    window.__iframeGateDone = true;\n    function triggerIframeGate() {\n        try {\n            if (typeof initP === 'function') {\n                initP();\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (window.jQuery && typeof window.jQuery === 'function') {\n                window.jQuery('body').trigger('click');\n                return;\n            }\n        } catch(e) {}\n        try {\n            if (document.body) document.body.click();\n        } catch(e) {}\n    }\n    if (document.readyState === 'complete' || document.readyState === 'interactive') {\n        setTimeout(triggerIframeGate, 50);\n    } else {\n        window.addEventListener('DOMContentLoaded', function() { setTimeout(triggerIframeGate, 50); }, { once: true });\n    }\n})();\n</script>";
                            }
                            bytes = strReplace2.getBytes(charset);
                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        }
                        Set<String> setNames18 = response.headers().names();
                        arrayList = new ArrayList();
                        while (r2.hasNext()) {
                            str7 = (String) obj2;
                            if (StringsKt.equals(str7, "Content-Encoding", true)) {
                                str8 = str2;
                                if (!StringsKt.equals(str7, str8, true)) {
                                    arrayList.add(obj2);
                                }
                            } else {
                                str8 = str2;
                            }
                            str2 = str8;
                        }
                        ArrayList arrayList19 = arrayList;
                        linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(arrayList19, 10)), 16));
                        while (r5.hasNext()) {
                            linkedHashMap.put(obj3, CollectionsKt.joinToString$default(response.headers().values((String) obj3), "; ", null, null, 0, null, null, 62, null));
                        }
                        Map mutableMap18 = MapsKt.toMutableMap(linkedHashMap);
                        mutableMap18.put(HttpHeaders.ACCESS_CONTROL_ALLOW_ORIGIN, ProxyConfig.MATCH_ALL_SCHEMES);
                        iframeVideoExtractor2.setLastProxiedFrameUrl$app_release(string);
                        iframeVideoExtractor2.setDetectedPlayerIframeUrl$app_release(string);
                        String strName18 = charset.name();
                        int iCode19 = response.code();
                        strMessage = response.message();
                        if (StringsKt.isBlank(strMessage)) {
                            strMessage = "OK";
                        }
                        WebResourceResponse webResourceResponse18 = new WebResourceResponse(str4, strName18, iCode19, strMessage, mutableMap18, new ByteArrayInputStream(bytes));
                        CloseableKt.closeFinally(responseExecute, null);
                        return webResourceResponse18;
                    } catch (Throwable th8) {
                        th = th8;
                        strExtractDomain = null;
                    }
                    throw th;
                } catch (Throwable th9) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th9;
                }
                responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
            } catch (Exception e2) {
                e = e2;
                Log.w(TAG, "Bootstrap/Embed proxy hatasi: " + e.getMessage());
                return strExtractDomain;
            }
            if (!StringsKt.isBlank(str12)) {
                builder.header(HttpHeaders.COOKIE, str12);
            }
            setKeySet = map3.keySet();
            if (setKeySet instanceof Collection) {
                it = setKeySet.iterator();
                while (true) {
                    if (it.hasNext()) {
                        if (StringsKt.equals((String) it.next(), HttpHeaders.REFERER, true)) {
                        }
                    } else if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                        builder.header(HttpHeaders.REFERER, lastProxiedFrameUrl);
                    }
                }
            } else {
                it = setKeySet.iterator();
                while (true) {
                    if (it.hasNext()) {
                        if (StringsKt.equals((String) it.next(), HttpHeaders.REFERER, true)) {
                        }
                    } else if (!StringsKt.isBlank(lastProxiedFrameUrl)) {
                        builder.header(HttpHeaders.REFERER, lastProxiedFrameUrl);
                    }
                }
            }
            setKeySet2 = map3.keySet();
            if (setKeySet2 instanceof Collection) {
                it2 = setKeySet2.iterator();
                while (true) {
                    if (it2.hasNext()) {
                        if (StringsKt.equals((String) it2.next(), HttpHeaders.ORIGIN, true)) {
                        }
                    } else if (!StringsKt.isBlank(strExtractDomain)) {
                        builder.header(HttpHeaders.ORIGIN, strExtractDomain);
                    }
                }
            } else {
                it2 = setKeySet2.iterator();
                while (true) {
                    if (it2.hasNext()) {
                        if (StringsKt.equals((String) it2.next(), HttpHeaders.ORIGIN, true)) {
                        }
                    } else if (!StringsKt.isBlank(strExtractDomain)) {
                        builder.header(HttpHeaders.ORIGIN, strExtractDomain);
                    }
                }
            }
            setKeySet3 = map3.keySet();
            if (setKeySet3 instanceof Collection) {
                it3 = setKeySet3.iterator();
                do {
                    if (it3.hasNext()) {
                        builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                        break;
                    }
                } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
            } else {
                it3 = setKeySet3.iterator();
                do {
                    if (it3.hasNext()) {
                        builder.header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                        break;
                    }
                } while (!StringsKt.equals((String) it3.next(), "User-Agent", true));
            }
            setKeySet4 = map3.keySet();
            if (setKeySet4 instanceof Collection) {
                it4 = setKeySet4.iterator();
                while (true) {
                    if (it4.hasNext()) {
                        it5 = it4;
                        if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                            str = "/* frame-busting bypassed */";
                            str2 = "Content-Length";
                            obj = HttpHeaders.COOKIE;
                        } else {
                            it4 = it5;
                        }
                    } else {
                        Locale ROOT8 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                        lowerCase = string.toLowerCase(ROOT8);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        str9 = lowerCase;
                        str2 = "Content-Length";
                        str = "/* frame-busting bypassed */";
                        obj = HttpHeaders.COOKIE;
                        if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                            builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                        } else {
                            builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                        }
                    }
                }
            } else {
                it4 = setKeySet4.iterator();
                while (true) {
                    if (it4.hasNext()) {
                        it5 = it4;
                        if (StringsKt.equals((String) it4.next(), "Accept", true)) {
                            str = "/* frame-busting bypassed */";
                            str2 = "Content-Length";
                            obj = HttpHeaders.COOKIE;
                        } else {
                            it4 = it5;
                        }
                    } else {
                        Locale ROOT9 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT9, "ROOT");
                        lowerCase = string.toLowerCase(ROOT9);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        str9 = lowerCase;
                        str2 = "Content-Length";
                        str = "/* frame-busting bypassed */";
                        obj = HttpHeaders.COOKIE;
                        if (!StringsKt.contains$default((CharSequence) str9, (CharSequence) str10, false, 2, (Object) null)) {
                            builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                        } else {
                            builder.header("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8");
                        }
                    }
                }
            }
        } catch (Exception e3) {
            e = e3;
            strExtractDomain = null;
            Log.w(TAG, "Bootstrap/Embed proxy hatasi: " + e.getMessage());
            return strExtractDomain;
        }
    }

    public static final void inspectHtmlForVideoUrls(final IframeVideoExtractor iframeVideoExtractor, String pageUrl, String html, String cookieHeader) {
        int i;
        int i2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        Intrinsics.checkNotNullParameter(html, "html");
        Intrinsics.checkNotNullParameter(cookieHeader, "cookieHeader");
        if (StringsKt.isBlank(html)) {
            return;
        }
        try {
            String strExtractDomain = extractDomain(iframeVideoExtractor, pageUrl);
            Map mapCreateMapBuilder = MapsKt.createMapBuilder();
            mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
            if (!StringsKt.isBlank(strExtractDomain)) {
                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                mapCreateMapBuilder.put(HttpHeaders.REFERER, strExtractDomain + "/");
            }
            if (!StringsKt.isBlank(cookieHeader)) {
                mapCreateMapBuilder.put(HttpHeaders.COOKIE, cookieHeader);
            }
            final Map mapBuild = MapsKt.build(mapCreateMapBuilder);
            Iterator it = Regex.findAll$default(new Regex("https?://[^\"'\\s<>]+\\.(?:m3u8|mpd)(?:\\?[^\"'\\s<>]*)?", RegexOption.IGNORE_CASE), html, 0, 2, null).iterator();
            while (true) {
                i = 5;
                i2 = 150;
                if (!it.hasNext()) {
                    break;
                }
                final String string = StringsKt.trim((CharSequence) StringsKt.trimEnd(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(((MatchResult) it.next()).getValue(), "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null), AbstractJsonLexerKt.STRING_ESC, '\"', '\'', ';', AbstractJsonLexerKt.COMMA)).toString();
                Locale ROOT = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                String lowerCase = string.toLowerCase(ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (!isAdUrl(iframeVideoExtractor, string)) {
                    List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
                    if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
                        Iterator<T> it2 = ad_video_domains.iterator();
                        do {
                            if (it2.hasNext()) {
                            }
                        } while (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it2.next(), false, 2, (Object) null));
                    }
                    Log.d(TAG, "🎯 HTML içinden doğrudan akış bulundu: " + StringsKt.take(string, 150));
                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda13
                        @Override // java.lang.Runnable
                        public final void run() {
                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string, "html_embed_scan", mapBuild);
                        }
                    });
                    break;
                }
            }
            Iterator it3 = Regex.findAll$default(new Regex("https?://[^\"'\\s<>]+/(?:stream\\.php|m\\.php)\\?[^\"'\\s<>]*", RegexOption.IGNORE_CASE), html, 0, 2, null).iterator();
            while (it3.hasNext()) {
                char[] cArr = new char[i];
                // fill-array-data instruction
                cArr[0] = '\\';
                cArr[1] = '\"';
                cArr[2] = '\'';
                cArr[3] = ';';
                cArr[4] = ',';
                final String string2 = StringsKt.trim((CharSequence) StringsKt.trimEnd(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(((MatchResult) it3.next()).getValue(), "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null), cArr)).toString();
                Locale ROOT2 = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                String lowerCase2 = string2.toLowerCase(ROOT2);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                if (!isAdUrl(iframeVideoExtractor, string2)) {
                    List<String> ad_video_domains2 = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
                    if ((ad_video_domains2 instanceof Collection) && ad_video_domains2.isEmpty()) {
                        Log.d(TAG, "🎯 HTML içinden PHP video akışı bulundu: " + StringsKt.take(string2, i2));
                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda14
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string2, "html_embed_scan", mapBuild);
                            }
                        });
                    } else {
                        Iterator<T> it4 = ad_video_domains2.iterator();
                        while (true) {
                            if (it4.hasNext()) {
                                if (!StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) it4.next(), false, 2, (Object) null)) {
                                    i2 = 150;
                                }
                            } else {
                                Log.d(TAG, "🎯 HTML içinden PHP video akışı bulundu: " + StringsKt.take(string2, i2));
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda14
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string2, "html_embed_scan", mapBuild);
                                    }
                                });
                            }
                        }
                    }
                    i = 5;
                    i2 = 150;
                }
            }
            Iterator it5 = Regex.findAll$default(new Regex("[\"'](?:stream|file|source|url|videoUrl|playbackUrl)[\"']\\s*:\\s*[\"'](https?:[^\"']+)[\"']", RegexOption.IGNORE_CASE), html, 0, 2, null).iterator();
            while (it5.hasNext()) {
                final String string3 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(((MatchResult) it5.next()).getGroupValues().get(1), "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null)).toString();
                Locale ROOT3 = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                String lowerCase3 = string3.toLowerCase(ROOT3);
                Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                if (StringsKt.startsWith(string3, ProxyConfig.MATCH_HTTP, true) && !isAdUrl(iframeVideoExtractor, string3)) {
                    List<String> ad_video_domains3 = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
                    if (!(ad_video_domains3 instanceof Collection) || !ad_video_domains3.isEmpty()) {
                        Iterator<T> it6 = ad_video_domains3.iterator();
                        while (true) {
                            if (it6.hasNext()) {
                                if (StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) it6.next(), false, 2, (Object) null)) {
                                }
                            }
                        }
                    }
                    if (!IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, lowerCase3)) {
                        List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
                        if (!(video_patterns instanceof Collection) || !video_patterns.isEmpty()) {
                            Iterator<T> it7 = video_patterns.iterator();
                            while (true) {
                                if (it7.hasNext()) {
                                    String str = (String) it7.next();
                                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".srt", false, 2, (Object) null) || !StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) str, false, 2, (Object) null)) {
                                    }
                                }
                                Log.d(TAG, "🎯 HTML/JSON konfigürasyonundan akış adayı bulundu: " + StringsKt.take(string3, 150));
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda15
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string3, "html_json_config", mapBuild);
                                    }
                                });
                            }
                        }
                        if (IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, lowerCase3)) {
                            Log.d(TAG, "🎯 HTML/JSON konfigürasyonundan akış adayı bulundu: " + StringsKt.take(string3, 150));
                            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda15
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string3, "html_json_config", mapBuild);
                                }
                            });
                        }
                    }
                }
            }
            Iterator it8 = Regex.findAll$default(new Regex("[\"'](?:subs|subtitles|tracks)[\"']\\s*:\\s*(\\[[^\\]]+\\])", RegexOption.IGNORE_CASE), html, 0, 2, null).iterator();
            while (it8.hasNext()) {
                try {
                    JSONArray jSONArray = new JSONArray(((MatchResult) it8.next()).getGroupValues().get(1));
                    int length = jSONArray.length();
                    for (int i3 = 0; i3 < length; i3++) {
                        JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i3);
                        if (jSONObjectOptJSONObject != null) {
                            String strOptString = jSONObjectOptJSONObject.optString("src");
                            if (StringsKt.isBlank(strOptString)) {
                                strOptString = jSONObjectOptJSONObject.optString("file");
                            }
                            String strOptString2 = strOptString;
                            if (StringsKt.isBlank(strOptString2)) {
                                strOptString2 = jSONObjectOptJSONObject.optString(ImagesContract.URL);
                            }
                            Intrinsics.checkNotNullExpressionValue(strOptString2, "ifBlank(...)");
                            final String string4 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(strOptString2, "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null)).toString();
                            String strOptString3 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                            if (StringsKt.isBlank(strOptString3)) {
                                strOptString3 = jSONObjectOptJSONObject.optString("name");
                            }
                            Intrinsics.checkNotNullExpressionValue(strOptString3, "ifBlank(...)");
                            String string5 = StringsKt.trim((CharSequence) strOptString3).toString();
                            String strOptString4 = jSONObjectOptJSONObject.optString("lang");
                            if (StringsKt.isBlank(strOptString4)) {
                                strOptString4 = jSONObjectOptJSONObject.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                            }
                            Intrinsics.checkNotNullExpressionValue(strOptString4, "ifBlank(...)");
                            String string6 = StringsKt.trim((CharSequence) strOptString4).toString();
                            if (StringsKt.startsWith(string4, ProxyConfig.MATCH_HTTP, true) && !IframeVideoExtractorJsKt.isTelemetryOrAnalyticsUrl(iframeVideoExtractor, string4)) {
                                Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(string4, string5, string6);
                                final String strComponent1 = pairGuessSubtitleLanguage.component1();
                                final String strComponent2 = pairGuessSubtitleLanguage.component2();
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda16
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, string4, strComponent2, strComponent1, "HTML/JSON altyazı");
                                    }
                                });
                            }
                        }
                    }
                } catch (Exception unused) {
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "inspectHtmlForVideoUrls hatası: " + e.getMessage());
        }
    }

    public static final void inspectEmbedEconfigResponse(final IframeVideoExtractor iframeVideoExtractor, String requestUrl, String responseText, String cookieHeader) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(requestUrl, "requestUrl");
        Intrinsics.checkNotNullParameter(responseText, "responseText");
        Intrinsics.checkNotNullParameter(cookieHeader, "cookieHeader");
        if (StringsKt.isBlank(responseText)) {
            return;
        }
        try {
            MatchResult matchResultFind$default = Regex.find$default(new Regex("(?:window\\.)?(?:var\\s+|let\\s+|const\\s+)?_econfig\\s*=\\s*['\"`]([^'\"`]+)['\"`]"), responseText, 0, 2, null);
            if (matchResultFind$default == null) {
                return;
            }
            final String strDecodeEconfig = decodeEconfig(iframeVideoExtractor, matchResultFind$default.getGroupValues().get(1));
            String str = strDecodeEconfig;
            if (str != null && !StringsKt.isBlank(str)) {
                String strExtractDomain = extractDomain(iframeVideoExtractor, requestUrl);
                Map mapCreateMapBuilder = MapsKt.createMapBuilder();
                mapCreateMapBuilder.put("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor));
                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
                mapCreateMapBuilder.put(HttpHeaders.REFERER, strExtractDomain + "/");
                if (!StringsKt.isBlank(cookieHeader)) {
                    mapCreateMapBuilder.put(HttpHeaders.COOKIE, cookieHeader);
                }
                final Map mapBuild = MapsKt.build(mapCreateMapBuilder);
                Log.d(TAG, "🎯 _econfig üzerinden canlı akış tespit edildi! URL: " + StringsKt.take(strDecodeEconfig, 200));
                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strDecodeEconfig, "embed_econfig", mapBuild);
                    }
                });
                return;
            }
            Log.w(TAG, "⚠️ _econfig bulundu ancak çözülemedi: " + StringsKt.take(requestUrl, 150));
        } catch (Exception e) {
            Log.w(TAG, "inspectEmbedEconfigResponse hatası: " + e.getMessage());
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r2v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
        	at jadx.core.dex.visitors.ModVisitor.anonymousCallArgMod(ModVisitor.java:535)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.ModVisitor.processAnonymousConstructor(ModVisitor.java:528)
        	at jadx.core.dex.visitors.ModVisitor.replaceStep(ModVisitor.java:111)
        	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:96)
        */
    public static final void inspectHtmlForPlayerBootstrap(final com.gunes.tv.IframeVideoExtractor r16, final java.lang.String r17, java.lang.String r18, final java.lang.String r19) {
        /*
            Method dump skipped, instruction units count: 565
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.IframeVideoExtractorWebViewKt.inspectHtmlForPlayerBootstrap(com.gunes.tv.IframeVideoExtractor, java.lang.String, java.lang.String, java.lang.String):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void inspectHtmlForPlayerBootstrap$lambda$0(String str, IframeVideoExtractor iframeVideoExtractor, String str2, String str3, String str4) {
        try {
            Request.Builder builderHeader = new Request.Builder().url(str).get().header("User-Agent", effectiveIframeUserAgent(iframeVideoExtractor)).header(HttpHeaders.REFERER, str2).header(HttpHeaders.ORIGIN, str3).header(HttpHeaders.X_REQUESTED_WITH, "XMLHttpRequest").header("Accept", "application/json, text/javascript, */*; q=0.01");
            if (!StringsKt.isBlank(str4)) {
                builderHeader.header(HttpHeaders.COOKIE, str4);
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderHeader.build()).execute();
            try {
                Response response = responseExecute;
                ResponseBody responseBodyBody = response.body();
                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                if (strString == null) {
                    strString = "";
                }
                if (!response.getIsSuccessful() || StringsKt.isBlank(strString)) {
                    Integer.valueOf(Log.w(TAG, "⚠️ Player bootstrap API çağrısı başarısız [" + response.code() + "]: " + StringsKt.take(str, 150)));
                } else {
                    Log.d(TAG, "🎯 Player bootstrap API yanıtı alındı (" + response.code() + "): " + StringsKt.take(str, 150));
                    inspectBootstrapJsonResponse(iframeVideoExtractor, str, response.code(), strString, str4);
                    Unit unit = Unit.INSTANCE;
                }
                CloseableKt.closeFinally(responseExecute, null);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "Player bootstrap API hatası: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void inspectHtmlForPlayerBootstrap$lambda$2$0(String str, IframeVideoExtractor iframeVideoExtractor) {
        Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str, null, null, 6, null);
        IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, str, (String) pairGuessSubtitleLanguage$default.component2(), (String) pairGuessSubtitleLanguage$default.component1(), "HTML içi altyazı");
    }

    public static final void extractSubtitlesFromPlayerArgs(final IframeVideoExtractor iframeVideoExtractor, String rawArgs) {
        List<String> groupValues;
        String str;
        List<String> groupValues2;
        String str2;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(rawArgs, "rawArgs");
        if (StringsKt.isBlank(rawArgs)) {
            return;
        }
        try {
            String strReplace$default = StringsKt.replace$default(rawArgs, "\\/", "/", false, 4, (Object) null);
            for (MatchResult matchResult : Regex.findAll$default(new Regex("\\{[^{}]*?\"file\"\\s*:\\s*\"([^\"]+\\.(?:vtt|srt)(?:\\?[^\"]*)?)\"[^{}]*?\\}", RegexOption.IGNORE_CASE), strReplace$default, 0, 2, null)) {
                String value = matchResult.getValue();
                final String str3 = matchResult.getGroupValues().get(1);
                if (!StringsKt.isBlank(str3) && !isAdUrl(iframeVideoExtractor, str3)) {
                    MatchResult matchResultFind$default = Regex.find$default(new Regex("\"(?:label|display|name|title)\"\\s*:\\s*\"([^\"]+)\"", RegexOption.IGNORE_CASE), value, 0, 2, null);
                    MatchResult matchResultFind$default2 = Regex.find$default(new Regex("\"(?:lang|language)\"\\s*:\\s*\"([^\"]+)\"", RegexOption.IGNORE_CASE), value, 0, 2, null);
                    Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(str3, (matchResultFind$default == null || (groupValues2 = matchResultFind$default.getGroupValues()) == null || (str2 = groupValues2.get(1)) == null) ? null : StringsKt.trim((CharSequence) str2).toString(), (matchResultFind$default2 == null || (groupValues = matchResultFind$default2.getGroupValues()) == null || (str = groupValues.get(1)) == null) ? null : StringsKt.trim((CharSequence) str).toString());
                    final String strComponent1 = pairGuessSubtitleLanguage.component1();
                    final String strComponent2 = pairGuessSubtitleLanguage.component2();
                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda11
                        @Override // java.lang.Runnable
                        public final void run() {
                            IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, str3, strComponent2, strComponent1, "openPlayer_args JSON");
                        }
                    });
                }
            }
            Iterator it = Regex.findAll$default(new Regex("https?://[^\"'\\s<>]+\\.(?:vtt|srt)(?:\\?[^\"'\\s<>]*)?", RegexOption.IGNORE_CASE), strReplace$default, 0, 2, null).iterator();
            while (it.hasNext()) {
                final String value2 = ((MatchResult) it.next()).getValue();
                if (!isAdUrl(iframeVideoExtractor, value2)) {
                    Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(value2, null, null, 6, null);
                    final String str4 = (String) pairGuessSubtitleLanguage$default.component1();
                    final String str5 = (String) pairGuessSubtitleLanguage$default.component2();
                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda12
                        @Override // java.lang.Runnable
                        public final void run() {
                            IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, value2, str5, str4, "openPlayer_args URL");
                        }
                    });
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "extractSubtitlesFromPlayerArgs hatası: " + e.getMessage());
        }
    }

    public static final String decodeEconfig(IframeVideoExtractor iframeVideoExtractor, String encoded) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(encoded, "encoded");
        try {
            int[] iArr = {2, 0, 3, 1};
            byte[] bArrDecode = Base64.decode(StringsKt.trim((CharSequence) encoded).toString(), 0);
            Intrinsics.checkNotNull(bArrDecode);
            String str = new String(bArrDecode, Charsets.ISO_8859_1);
            int length = str.length() / 4;
            if (length <= 3) {
                return null;
            }
            String[] strArr = new String[4];
            int i = 0;
            while (i < 4) {
                int i2 = i + 1;
                String strSubstring = str.substring(i * length, i2 * length);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                strArr[i] = strSubstring;
                i = i2;
            }
            String[] strArr2 = new String[4];
            for (int i3 = 0; i3 < 4; i3++) {
                String str2 = strArr[i3];
                String strSubstring2 = str2.substring(0, 3);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                String strSubstring3 = str2.substring(4);
                Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                byte[] bArrDecode2 = Base64.decode(strSubstring2 + strSubstring3, 0);
                int i4 = iArr[i3];
                Intrinsics.checkNotNull(bArrDecode2);
                strArr2[i4] = new String(bArrDecode2, Charsets.ISO_8859_1);
            }
            byte[] bArrDecode3 = Base64.decode(CollectionsKt.joinToString$default(ArraysKt.filterNotNull(strArr2), "", null, null, 0, null, null, 62, null), 0);
            Intrinsics.checkNotNull(bArrDecode3);
            JSONObject jSONObject = new JSONObject(new String(bArrDecode3, Charsets.UTF_8));
            String strOptString = jSONObject.optString("stream_url");
            Intrinsics.checkNotNull(strOptString);
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = jSONObject.optString("stream_url_nop2p");
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    strOptString = jSONObject.optString(ImagesContract.URL);
                    Intrinsics.checkNotNull(strOptString);
                    if (StringsKt.isBlank(strOptString)) {
                        strOptString = null;
                    }
                    if (strOptString == null) {
                        strOptString = jSONObject.optString("file");
                        Intrinsics.checkNotNull(strOptString);
                        if (StringsKt.isBlank(strOptString)) {
                            strOptString = null;
                        }
                        if (strOptString == null) {
                            String strOptString2 = jSONObject.optString("source");
                            Intrinsics.checkNotNull(strOptString2);
                            if (StringsKt.isBlank(strOptString2)) {
                                return null;
                            }
                            return strOptString2;
                        }
                    }
                }
            }
            return strOptString;
        } catch (Exception e) {
            Log.w(TAG, "decodeEconfig çözme hatası: " + e.getMessage());
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0293 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:102:0x02b0 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:108:0x02dc A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:109:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:73:0x0221 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:75:0x022b A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x0233 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:80:0x023d A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:81:0x0248  */
    /* JADX WARN: Code duplicated, block: B:84:0x024d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0250 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:88:0x025a A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x0262 A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x026c A[Catch: Exception -> 0x0571, TryCatch #0 {Exception -> 0x0571, blocks: (B:5:0x0032, B:8:0x0057, B:9:0x0068, B:11:0x0070, B:12:0x0084, B:14:0x008c, B:15:0x00a0, B:17:0x00ab, B:18:0x00ae, B:20:0x00b6, B:22:0x00bd, B:24:0x00c3, B:26:0x00cc, B:28:0x00d5, B:34:0x00fc, B:31:0x00de, B:33:0x00f9, B:36:0x0103, B:38:0x011d, B:42:0x0140, B:39:0x0121, B:41:0x013d, B:43:0x0148, B:44:0x0160, B:46:0x0166, B:47:0x0182, B:49:0x018b, B:52:0x019b, B:54:0x01a2, B:56:0x01aa, B:58:0x01b5, B:60:0x01bd, B:61:0x01c1, B:63:0x01c5, B:65:0x01cd, B:66:0x01d1, B:71:0x01e9, B:73:0x0221, B:75:0x022b, B:77:0x0233, B:78:0x0239, B:80:0x023d, B:86:0x0250, B:88:0x025a, B:90:0x0262, B:91:0x0268, B:93:0x026c, B:98:0x027d, B:100:0x0293, B:102:0x02b0, B:104:0x02be, B:106:0x02cd, B:110:0x02f1, B:108:0x02dc, B:70:0x01d8, B:111:0x0303, B:113:0x030f, B:115:0x032b, B:117:0x0356, B:119:0x0360, B:121:0x036b, B:136:0x03bb, B:140:0x03c9, B:142:0x03d6, B:143:0x03db, B:145:0x03e4, B:146:0x03e9, B:148:0x03f2, B:149:0x03f7, B:150:0x0404, B:152:0x040a, B:154:0x042c, B:156:0x0436, B:165:0x0460, B:167:0x0472, B:169:0x047f, B:170:0x04b3, B:172:0x04be, B:182:0x04ef, B:184:0x04ff, B:186:0x0507, B:189:0x050e, B:191:0x052a, B:175:0x04c8, B:176:0x04cc, B:178:0x04d2, B:159:0x0440, B:160:0x0444, B:162:0x044a, B:192:0x0550, B:139:0x03c5, B:124:0x0374, B:126:0x037d, B:129:0x038e, B:131:0x0397, B:132:0x03a9, B:134:0x03b5, B:135:0x03b9), top: B:198:0x0032 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x0277  */
    /* JADX WARN: Code duplicated, block: B:97:0x027c  */
    public static final void inspectBootstrapJsonResponse(final IframeVideoExtractor iframeVideoExtractor, String str, int i, String responseText, String cookieHeader) {
        int i2;
        int i3;
        String string;
        final String string2;
        JSONArray jSONArray;
        final String string3;
        String str2;
        final String string4;
        String lowerCase;
        String str3;
        String str4;
        int i4;
        String str5;
        String strOptString;
        String strOptString2;
        String strOptString3;
        String strOptString4;
        String requestUrl = str;
        String str6 = ImagesContract.URL;
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(requestUrl, "requestUrl");
        Intrinsics.checkNotNullParameter(responseText, "responseText");
        Intrinsics.checkNotNullParameter(cookieHeader, "cookieHeader");
        if (StringsKt.isBlank(responseText)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(responseText);
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            String strOptString5 = jSONObject.optString(ImagesContract.URL);
            Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
            String string5 = StringsKt.trim((CharSequence) strOptString5).toString();
            String str7 = "file";
            if (StringsKt.isBlank(string5)) {
                String strOptString6 = jSONObject.optString("file");
                Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                string5 = StringsKt.trim((CharSequence) strOptString6).toString();
            }
            String string6 = string5;
            if (StringsKt.isBlank(string6)) {
                String strOptString7 = jSONObject.optString("stream");
                Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                string6 = StringsKt.trim((CharSequence) strOptString7).toString();
            }
            String string7 = string6;
            if (StringsKt.isBlank(string7)) {
                String strOptString8 = jSONObject.optString("source");
                Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                string7 = StringsKt.trim((CharSequence) strOptString8).toString();
            }
            String str8 = string7;
            if (!StringsKt.isBlank(str8)) {
                linkedHashSet.add(str8);
            }
            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("playlist");
            if (jSONArrayOptJSONArray != null) {
                int length = jSONArrayOptJSONArray.length();
                int i5 = 0;
                while (i5 < length) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i5);
                    if (jSONObjectOptJSONObject != null) {
                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("sources");
                        if (jSONArrayOptJSONArray2 != null) {
                            int length2 = jSONArrayOptJSONArray2.length();
                            int i6 = 0;
                            while (i6 < length2) {
                                int i7 = length2;
                                JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i6);
                                if (jSONObjectOptJSONObject2 != null) {
                                    String strOptString9 = jSONObjectOptJSONObject2.optString("file");
                                    Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                                    String string8 = StringsKt.trim((CharSequence) strOptString9).toString();
                                    if (!StringsKt.isBlank(string8)) {
                                        linkedHashSet.add(string8);
                                    }
                                }
                                i6++;
                                length2 = i7;
                            }
                        }
                        String strOptString10 = jSONObjectOptJSONObject.optString("file");
                        Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
                        String string9 = StringsKt.trim((CharSequence) strOptString10).toString();
                        if (!StringsKt.isBlank(string9)) {
                            linkedHashSet.add(string9);
                        }
                    } else {
                        length = length;
                        String strOptString11 = jSONArrayOptJSONArray.optString(i5);
                        Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
                        String string10 = StringsKt.trim((CharSequence) strOptString11).toString();
                        if (!StringsKt.isBlank(string10)) {
                            linkedHashSet.add(string10);
                        }
                    }
                    i5++;
                    length = length;
                }
            }
            Iterator it = Regex.findAll$default(new Regex("https?://[^\"'\\s<>\\\\]+\\.(?:m3u8|mpd)(?:\\?[^\"'\\s<>\\\\]*)?", RegexOption.IGNORE_CASE), responseText, 0, 2, null).iterator();
            while (it.hasNext()) {
                linkedHashSet.add(StringsKt.replace$default(((MatchResult) it.next()).getValue(), "\\/", "/", false, 4, (Object) null));
            }
            JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("subtitles");
            if (jSONArrayOptJSONArray3 == null) {
                jSONArrayOptJSONArray3 = jSONObject.optJSONArray("subs");
            }
            String str9 = "toLowerCase(...)";
            String str10 = "";
            if (jSONArrayOptJSONArray3 != null) {
                int length3 = jSONArrayOptJSONArray3.length();
                int i8 = 0;
                while (i8 < length3) {
                    LinkedHashSet linkedHashSet2 = linkedHashSet;
                    JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray3.optJSONObject(i8);
                    if (jSONObjectOptJSONObject3 != null) {
                        i3 = length3;
                        String strOptString12 = jSONObjectOptJSONObject3.optString("src");
                        if (strOptString12 != null) {
                            String strOptString13 = strOptString12;
                            if (StringsKt.isBlank(strOptString13)) {
                                strOptString13 = jSONObjectOptJSONObject3.optString(str7);
                            }
                            String str11 = strOptString13;
                            if (str11 != null) {
                                String strOptString14 = str11;
                                if (StringsKt.isBlank(strOptString14)) {
                                    strOptString14 = jSONObjectOptJSONObject3.optString(str6);
                                }
                                string = strOptString14;
                                if (string == null) {
                                }
                            }
                        }
                        string2 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(string, "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null)).toString();
                        if (jSONObjectOptJSONObject3 != null) {
                            jSONArray = jSONArrayOptJSONArray3;
                            strOptString3 = jSONObjectOptJSONObject3.optString(Constants.ScionAnalytics.PARAM_LABEL);
                            if (strOptString3 != null) {
                                strOptString4 = strOptString3;
                                if (StringsKt.isBlank(strOptString4)) {
                                    strOptString4 = jSONObjectOptJSONObject3.optString("name");
                                }
                                String str12 = strOptString4;
                                string3 = str12 != null ? StringsKt.trim((CharSequence) str12).toString() : null;
                            }
                            if (string3 == null) {
                                string3 = str10;
                            }
                            if (jSONObjectOptJSONObject3 != null) {
                                str2 = str6;
                                strOptString = jSONObjectOptJSONObject3.optString("lang");
                                if (strOptString != null) {
                                    strOptString2 = strOptString;
                                    if (StringsKt.isBlank(strOptString2)) {
                                        strOptString2 = jSONObjectOptJSONObject3.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                    }
                                    String str13 = strOptString2;
                                    string4 = str13 != null ? StringsKt.trim((CharSequence) str13).toString() : null;
                                }
                                if (string4 == null) {
                                    string4 = str10;
                                }
                                Locale ROOT = Locale.ROOT;
                                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                lowerCase = string2.toLowerCase(ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                                if (StringsKt.isBlank(string2)) {
                                    str3 = str9;
                                    str4 = str7;
                                    i4 = i8;
                                    str5 = str10;
                                } else {
                                    str4 = str7;
                                    str3 = str9;
                                    i4 = i8;
                                    str5 = str10;
                                    if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".srt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "sub.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) MediaTrack.ROLE_SUBTITLE, false, 2, (Object) null)) {
                                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                            @Override // java.lang.Runnable
                                            public final void run() {
                                                IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                            }
                                        });
                                    }
                                }
                                i8 = i4 + 1;
                                linkedHashSet = linkedHashSet2;
                                length3 = i3;
                                jSONArrayOptJSONArray3 = jSONArray;
                                str6 = str2;
                                str7 = str4;
                                str10 = str5;
                                str9 = str3;
                            } else {
                                str2 = str6;
                            }
                            if (string4 == null) {
                                string4 = str10;
                            }
                            Locale ROOT2 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                            lowerCase = string2.toLowerCase(ROOT2);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                            if (StringsKt.isBlank(string2)) {
                                str4 = str7;
                                str3 = str9;
                                i4 = i8;
                                str5 = str10;
                                if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                } else {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                }
                            } else {
                                str3 = str9;
                                str4 = str7;
                                i4 = i8;
                                str5 = str10;
                            }
                            i8 = i4 + 1;
                            linkedHashSet = linkedHashSet2;
                            length3 = i3;
                            jSONArrayOptJSONArray3 = jSONArray;
                            str6 = str2;
                            str7 = str4;
                            str10 = str5;
                            str9 = str3;
                        } else {
                            jSONArray = jSONArrayOptJSONArray3;
                        }
                        if (string3 == null) {
                            string3 = str10;
                        }
                        if (jSONObjectOptJSONObject3 != null) {
                            str2 = str6;
                            strOptString = jSONObjectOptJSONObject3.optString("lang");
                            if (strOptString != null) {
                                strOptString2 = strOptString;
                                if (StringsKt.isBlank(strOptString2)) {
                                    strOptString2 = jSONObjectOptJSONObject3.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                }
                                String str14 = strOptString2;
                                if (str14 != null) {
                                }
                            }
                            if (string4 == null) {
                                string4 = str10;
                            }
                            Locale ROOT3 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                            lowerCase = string2.toLowerCase(ROOT3);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                            if (StringsKt.isBlank(string2)) {
                                str4 = str7;
                                str3 = str9;
                                i4 = i8;
                                str5 = str10;
                                if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                } else {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                }
                            } else {
                                str3 = str9;
                                str4 = str7;
                                i4 = i8;
                                str5 = str10;
                            }
                            i8 = i4 + 1;
                            linkedHashSet = linkedHashSet2;
                            length3 = i3;
                            jSONArrayOptJSONArray3 = jSONArray;
                            str6 = str2;
                            str7 = str4;
                            str10 = str5;
                            str9 = str3;
                        } else {
                            str2 = str6;
                        }
                        if (string4 == null) {
                            string4 = str10;
                        }
                        Locale ROOT4 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                        lowerCase = string2.toLowerCase(ROOT4);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                        if (StringsKt.isBlank(string2)) {
                            str4 = str7;
                            str3 = str9;
                            i4 = i8;
                            str5 = str10;
                            if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            } else {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            }
                        } else {
                            str3 = str9;
                            str4 = str7;
                            i4 = i8;
                            str5 = str10;
                        }
                        i8 = i4 + 1;
                        linkedHashSet = linkedHashSet2;
                        length3 = i3;
                        jSONArrayOptJSONArray3 = jSONArray;
                        str6 = str2;
                        str7 = str4;
                        str10 = str5;
                        str9 = str3;
                    } else {
                        i3 = length3;
                    }
                    String strOptString15 = jSONArrayOptJSONArray3.optString(i8);
                    Intrinsics.checkNotNullExpressionValue(strOptString15, "optString(...)");
                    string = StringsKt.trim((CharSequence) strOptString15).toString();
                    string2 = StringsKt.trim((CharSequence) StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(string, "\\/", "/", false, 4, (Object) null), "&amp;", "&", false, 4, (Object) null), "\\u0026", "&", false, 4, (Object) null)).toString();
                    if (jSONObjectOptJSONObject3 != null) {
                        jSONArray = jSONArrayOptJSONArray3;
                        strOptString3 = jSONObjectOptJSONObject3.optString(Constants.ScionAnalytics.PARAM_LABEL);
                        if (strOptString3 != null) {
                            strOptString4 = strOptString3;
                            if (StringsKt.isBlank(strOptString4)) {
                                strOptString4 = jSONObjectOptJSONObject3.optString("name");
                            }
                            String str15 = strOptString4;
                            if (str15 != null) {
                            }
                        }
                        if (string3 == null) {
                            string3 = str10;
                        }
                        if (jSONObjectOptJSONObject3 != null) {
                            str2 = str6;
                            strOptString = jSONObjectOptJSONObject3.optString("lang");
                            if (strOptString != null) {
                                strOptString2 = strOptString;
                                if (StringsKt.isBlank(strOptString2)) {
                                    strOptString2 = jSONObjectOptJSONObject3.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                                }
                                String str16 = strOptString2;
                                if (str16 != null) {
                                }
                            }
                            if (string4 == null) {
                                string4 = str10;
                            }
                            Locale ROOT5 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                            lowerCase = string2.toLowerCase(ROOT5);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                            if (StringsKt.isBlank(string2)) {
                                str4 = str7;
                                str3 = str9;
                                i4 = i8;
                                str5 = str10;
                                if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                } else {
                                    iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                        }
                                    });
                                }
                            } else {
                                str3 = str9;
                                str4 = str7;
                                i4 = i8;
                                str5 = str10;
                            }
                            i8 = i4 + 1;
                            linkedHashSet = linkedHashSet2;
                            length3 = i3;
                            jSONArrayOptJSONArray3 = jSONArray;
                            str6 = str2;
                            str7 = str4;
                            str10 = str5;
                            str9 = str3;
                        } else {
                            str2 = str6;
                        }
                        if (string4 == null) {
                            string4 = str10;
                        }
                        Locale ROOT6 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT6, "ROOT");
                        lowerCase = string2.toLowerCase(ROOT6);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                        if (StringsKt.isBlank(string2)) {
                            str4 = str7;
                            str3 = str9;
                            i4 = i8;
                            str5 = str10;
                            if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            } else {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            }
                        } else {
                            str3 = str9;
                            str4 = str7;
                            i4 = i8;
                            str5 = str10;
                        }
                        i8 = i4 + 1;
                        linkedHashSet = linkedHashSet2;
                        length3 = i3;
                        jSONArrayOptJSONArray3 = jSONArray;
                        str6 = str2;
                        str7 = str4;
                        str10 = str5;
                        str9 = str3;
                    } else {
                        jSONArray = jSONArrayOptJSONArray3;
                    }
                    if (string3 == null) {
                        string3 = str10;
                    }
                    if (jSONObjectOptJSONObject3 != null) {
                        str2 = str6;
                        strOptString = jSONObjectOptJSONObject3.optString("lang");
                        if (strOptString != null) {
                            strOptString2 = strOptString;
                            if (StringsKt.isBlank(strOptString2)) {
                                strOptString2 = jSONObjectOptJSONObject3.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                            }
                            String str17 = strOptString2;
                            if (str17 != null) {
                            }
                        }
                        if (string4 == null) {
                            string4 = str10;
                        }
                        Locale ROOT7 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                        lowerCase = string2.toLowerCase(ROOT7);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                        if (StringsKt.isBlank(string2)) {
                            str4 = str7;
                            str3 = str9;
                            i4 = i8;
                            str5 = str10;
                            if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            } else {
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                    }
                                });
                            }
                        } else {
                            str3 = str9;
                            str4 = str7;
                            i4 = i8;
                            str5 = str10;
                        }
                        i8 = i4 + 1;
                        linkedHashSet = linkedHashSet2;
                        length3 = i3;
                        jSONArrayOptJSONArray3 = jSONArray;
                        str6 = str2;
                        str7 = str4;
                        str10 = str5;
                        str9 = str3;
                    } else {
                        str2 = str6;
                    }
                    if (string4 == null) {
                        string4 = str10;
                    }
                    Locale ROOT8 = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                    lowerCase = string2.toLowerCase(ROOT8);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, str9);
                    if (StringsKt.isBlank(string2)) {
                        str4 = str7;
                        str3 = str9;
                        i4 = i8;
                        str5 = str10;
                        if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) DefaultHlsExtractorFactory.VTT_FILE_EXTENSION, false, 2, (Object) null)) {
                            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                }
                            });
                        } else {
                            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda18
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$8(string2, string3, string4, iframeVideoExtractor);
                                }
                            });
                        }
                    } else {
                        str3 = str9;
                        str4 = str7;
                        i4 = i8;
                        str5 = str10;
                    }
                    i8 = i4 + 1;
                    linkedHashSet = linkedHashSet2;
                    length3 = i3;
                    jSONArrayOptJSONArray3 = jSONArray;
                    str6 = str2;
                    str7 = str4;
                    str10 = str5;
                    str9 = str3;
                }
            }
            LinkedHashSet linkedHashSet3 = linkedHashSet;
            String str18 = str9;
            String str19 = str10;
            if (linkedHashSet3.isEmpty()) {
                String strOptString16 = jSONObject.optString("error");
                Intrinsics.checkNotNullExpressionValue(strOptString16, "optString(...)");
                String string11 = StringsKt.trim((CharSequence) strOptString16).toString();
                if (StringsKt.isBlank(string11)) {
                    return;
                }
                Log.w(TAG, "Bootstrap JSON yanıtı boş/hatalı [" + i + "]: error=" + string11 + " url=" + StringsKt.take(requestUrl, 160));
                return;
            }
            String strExtractDomain = extractDomain(iframeVideoExtractor, str);
            String lastProxiedFrameUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
            if (lastProxiedFrameUrl != null && StringsKt.equals(extractDomain(iframeVideoExtractor, lastProxiedFrameUrl), strExtractDomain, true)) {
                requestUrl = iframeVideoExtractor.getLastProxiedFrameUrl();
                if (requestUrl == null) {
                    requestUrl = str19;
                }
            } else if (StringsKt.isBlank(requestUrl) || StringsKt.contains$default((CharSequence) requestUrl, (CharSequence) "format=json", false, 2, (Object) null)) {
                if (StringsKt.isBlank(strExtractDomain)) {
                    String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                    if (StringsKt.isBlank(currentPageUrl)) {
                        currentPageUrl = iframeVideoExtractor.getIframeUrl();
                    }
                    requestUrl = currentPageUrl;
                } else {
                    requestUrl = strExtractDomain + "/";
                }
            }
            if (StringsKt.isBlank(strExtractDomain)) {
                strExtractDomain = extractDomain(iframeVideoExtractor, requestUrl);
            }
            Map mapCreateMapBuilder = MapsKt.createMapBuilder();
            if (!StringsKt.isBlank(requestUrl)) {
                mapCreateMapBuilder.put(HttpHeaders.REFERER, requestUrl);
            }
            if (!StringsKt.isBlank(strExtractDomain)) {
                mapCreateMapBuilder.put(HttpHeaders.ORIGIN, strExtractDomain);
            }
            if (!StringsKt.isBlank(cookieHeader)) {
                mapCreateMapBuilder.put(HttpHeaders.COOKIE, cookieHeader);
            }
            final Map mapBuild = MapsKt.build(mapCreateMapBuilder);
            Iterator it2 = linkedHashSet3.iterator();
            Intrinsics.checkNotNullExpressionValue(it2, "iterator(...)");
            while (it2.hasNext()) {
                Object next = it2.next();
                Intrinsics.checkNotNullExpressionValue(next, "next(...)");
                final String str20 = (String) next;
                Locale ROOT9 = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT9, "ROOT");
                final String lowerCase2 = str20.toLowerCase(ROOT9);
                String str21 = str18;
                Intrinsics.checkNotNullExpressionValue(lowerCase2, str21);
                if (isAdUrl(iframeVideoExtractor, str20)) {
                    Log.d(TAG, "🚫 Bootstrap JSON içindeki URL reklam olarak engellendi: " + StringsKt.take(str20, 150));
                } else {
                    List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
                    if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
                        Iterator<T> it3 = ad_video_domains.iterator();
                        while (true) {
                            if (it3.hasNext()) {
                                if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) it3.next(), false, 2, (Object) null)) {
                                    Log.d(TAG, "🚫 Bootstrap JSON içindeki URL reklam olarak engellendi: " + StringsKt.take(str20, 150));
                                }
                            }
                        }
                    }
                    if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "m.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) "master.m3u8", false, 2, (Object) null)) {
                        final String strReplace$default = StringsKt.replace$default(str20, "m.php", "master.m3u8", false, 4, (Object) null);
                        Log.d(TAG, "🎯 Bootstrap JSON m.php -> master.m3u8 türetildi: " + StringsKt.take(strReplace$default, 200));
                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda1
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strReplace$default, "bootstrap_json_m3u8", mapBuild);
                            }
                        });
                    } else {
                        List<String> video_patterns = IframeVideoExtractorConstantsKt.getVIDEO_PATTERNS();
                        if (!(video_patterns instanceof Collection) || !video_patterns.isEmpty()) {
                            Iterator<T> it4 = video_patterns.iterator();
                            while (true) {
                                if (it4.hasNext()) {
                                    if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) it4.next(), false, 2, (Object) null)) {
                                        i2 = 200;
                                    }
                                }
                                Log.d(TAG, "🎯 Bootstrap JSON yanıtından video bulundu: " + StringsKt.take(str20, i2));
                                iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda2
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$15(lowerCase2, iframeVideoExtractor, str20, mapBuild);
                                    }
                                });
                            }
                        }
                        if (!StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) ".php?", false, 2, (Object) null) && !StringsKt.endsWith$default(lowerCase2, ".php", false, 2, (Object) null) && !IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, lowerCase2)) {
                            Log.d(TAG, "⚠️ Bootstrap JSON içindeki URL video formatına uymuyor: " + StringsKt.take(str20, 150));
                        } else {
                            i2 = 200;
                            Log.d(TAG, "🎯 Bootstrap JSON yanıtından video bulundu: " + StringsKt.take(str20, i2));
                            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda2
                                @Override // java.lang.Runnable
                                public final void run() {
                                    IframeVideoExtractorWebViewKt.inspectBootstrapJsonResponse$lambda$15(lowerCase2, iframeVideoExtractor, str20, mapBuild);
                                }
                            });
                        }
                    }
                }
                str18 = str21;
            }
        } catch (Exception e) {
            Log.d(TAG, "Bootstrap JSON parse atlandi [" + i + "]: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void inspectBootstrapJsonResponse$lambda$8(String str, String str2, String str3, IframeVideoExtractor iframeVideoExtractor) {
        Pair<String, String> pairGuessSubtitleLanguage = IframeVideoExtractorNavigationKt.guessSubtitleLanguage(str, str2, str3);
        IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, str, pairGuessSubtitleLanguage.component2(), pairGuessSubtitleLanguage.component1(), "JSON altyazı");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void inspectBootstrapJsonResponse$lambda$15(String str, IframeVideoExtractor iframeVideoExtractor, String str2, Map map) {
        String str3 = str;
        if ((StringsKt.contains$default((CharSequence) str3, (CharSequence) ".php?", false, 2, (Object) null) || StringsKt.endsWith$default(str, ".php", false, 2, (Object) null) || IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, str)) && !StringsKt.contains$default((CharSequence) str3, (CharSequence) ".m3u8", false, 2, (Object) null)) {
            IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, str2);
        } else {
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str2, "bootstrap_json", map);
        }
    }

    public static final void safeTeardownWebView(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (webView == null) {
            return;
        }
        try {
            webView.stopLoading();
            webView.getSettings().setJavaScriptEnabled(false);
            webView.loadDataWithBaseURL(null, "<html><head></head><body></body></html>", NanoHTTPD.MIME_HTML, "utf-8", null);
            webView.onPause();
            webView.setWebViewClient(new WebViewClient());
            webView.setWebChromeClient(new WebChromeClient());
            webView.removeJavascriptInterface("VideoExtractor");
            webView.setOnTouchListener(null);
            ViewParent parent = webView.getParent();
            ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
            if (viewGroup != null) {
                viewGroup.removeView(webView);
            }
            webView.removeAllViews();
            webView.clearHistory();
            webView.clearCache(true);
            webView.destroy();
        } catch (Exception e) {
            Log.w(TAG, "WebView teardown hatası: " + e.getMessage());
        }
    }

    public static final void destroyPopupWebViews(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Iterator<T> it = iframeVideoExtractor.getPopupWebViews$app_release().iterator();
        while (it.hasNext()) {
            safeTeardownWebView(iframeVideoExtractor, (WebView) it.next());
        }
        iframeVideoExtractor.getPopupWebViews$app_release().clear();
    }

    public static final void destroyPopupWebView(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        safeTeardownWebView(iframeVideoExtractor, webView);
    }

    public static final void enterHeadlessSessionMode(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorWebViewKt.enterHeadlessSessionMode(iframeVideoExtractor);
                }
            });
            return;
        }
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView == null) {
            return;
        }
        try {
            webView.setVisibility(4);
            webView.setAlpha(0.0f);
            webView.setClickable(false);
            webView.setFocusable(false);
            webView.setOnTouchListener(null);
            webView.evaluateJavascript("(function() {\n    try {\n        function freezeInDoc(doc) {\n            if (!doc) return;\n            var mediaElements = doc.querySelectorAll('video, audio');\n            for (var i = 0; i < mediaElements.length; i++) {\n                var m = mediaElements[i];\n                try {\n                    m.pause();\n                    m.muted = true;\n                    m.volume = 0;\n                    m.removeAttribute('autoplay');\n                } catch(e) {}\n            }\n            var iframes = doc.querySelectorAll('iframe');\n            for (var j = 0; j < iframes.length; j++) {\n                try {\n                    freezeInDoc(iframes[j].contentDocument || iframes[j].contentWindow.document);\n                } catch(e) {}\n            }\n        }\n        freezeInDoc(document);\n        try { if (window.playerjs && typeof window.playerjs.api === 'function') window.playerjs.api('pause'); } catch(e) {}\n        try { if (window.jwplayer && typeof window.jwplayer === 'function') window.jwplayer().pause(); } catch(e) {}\n        try { if (window.dp && typeof window.dp.pause === 'function') window.dp.pause(); } catch(e) {}\n        try { if (window.art && typeof window.art.pause === 'function') window.art.pause(); } catch(e) {}\n        try { if (window.videojs && window.videojs.players) { Object.keys(window.videojs.players).forEach(function(k) { try { window.videojs.players[k].pause(); } catch(e) {} }); } } catch(e) {}\n    } catch(e) {}\n})();", null);
            Log.d(TAG, "🔒 WebView Canlı Oturum (Headless Session) Moduna alındı: Video donduruldu, oturum/çerezler canlı tutuluyor.");
        } catch (Exception e) {
            Log.w(TAG, "Headless oturum moduna geçiş hatası: " + e.getMessage());
        }
    }

    public static final void cleanupWebView(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorWebViewKt$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    IframeVideoExtractorWebViewKt.cleanupWebView(iframeVideoExtractor);
                }
            });
            return;
        }
        hideCustomFullscreenView(iframeVideoExtractor);
        destroyPopupWebViews(iframeVideoExtractor);
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView == null) {
            return;
        }
        iframeVideoExtractor.setWebView$app_release(null);
        safeTeardownWebView(iframeVideoExtractor, webView);
        Log.d(TAG, "🧹 WebView tamamen durduruldu, JS motoru öldürüldü ve parent'tan kaldırıldı");
    }

    public static final void destroyWebViewSync(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        hideCustomFullscreenView(iframeVideoExtractor);
        destroyPopupWebViews(iframeVideoExtractor);
        safeTeardownWebView(iframeVideoExtractor, iframeVideoExtractor.getWebView());
        iframeVideoExtractor.setWebView$app_release(null);
    }
}
