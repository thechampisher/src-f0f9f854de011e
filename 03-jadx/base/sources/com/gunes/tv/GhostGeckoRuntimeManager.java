package com.gunes.tv;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.util.Log;
import androidx.appcompat.app.AppCompatDelegate;
import androidx.compose.material3.ProgressIndicatorKt;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.File;
import java.lang.reflect.Field;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.IntUnaryOperator;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.geckoview.ContentBlocking;
import org.mozilla.geckoview.GeckoResult;
import org.mozilla.geckoview.GeckoRuntime;
import org.mozilla.geckoview.GeckoRuntimeSettings;
import org.mozilla.geckoview.GeckoSession;
import org.mozilla.geckoview.GeckoSessionSettings;
import org.mozilla.geckoview.WebExtension;

/* JADX INFO: compiled from: GhostGeckoExtractor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0092\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\t\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002TUB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\u0010J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u001a\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\rH\u0002J\u0016\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\rJ\u0010\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020$H\u0002J\u0006\u00105\u001a\u00020\u0017J\u0006\u00106\u001a\u00020\u0017J\u000e\u00107\u001a\u00020\u00172\u0006\u00108\u001a\u00020\u0005J\u0006\u00109\u001a\u00020\u0017J\u000e\u0010:\u001a\u00020\u00172\u0006\u0010;\u001a\u00020<J\u001a\u0010=\u001a\u00020\u00172\b\b\u0002\u0010>\u001a\u00020\u00052\b\b\u0002\u0010?\u001a\u00020\rJ\u0006\u0010@\u001a\u00020\u0017J\u001a\u0010A\u001a\u00020\u00172\u0012\u0010B\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"J\u001a\u0010C\u001a\u00020\u00172\u0012\u0010B\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"J\u0012\u0010D\u001a\u00020\u00172\b\u0010E\u001a\u0004\u0018\u00010\u0001H\u0002J\u000e\u0010F\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010J\u000e\u0010G\u001a\u00020\u00172\u0006\u0010\u000f\u001a\u00020\u0010J\b\u0010H\u001a\u0004\u0018\u00010\u001fJ\u0006\u0010I\u001a\u00020\u0017J\u0010\u0010J\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u000f\u001a\u00020\u0010J*\u0010K\u001a\u00020<2\u0006\u0010\u000f\u001a\u00020\u00102\u001a\u0010L\u001a\u0016\u0012\u0004\u0012\u00020\u001b\u0012\u0006\u0012\u0004\u0018\u00010\u001d\u0012\u0004\u0012\u00020\u00170MJ\u0010\u0010N\u001a\u00020\u00172\b\u0010O\u001a\u0004\u0018\u00010\u001dJ\u0010\u0010P\u001a\u00020\u00172\u0006\u0010Q\u001a\u00020\u001bH\u0002J\u0006\u0010R\u001a\u00020<J\u0006\u0010S\u001a\u00020<R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010 \u001a\u0016\u0012\u0012\u0012\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u001d\u0012\u0004\u0012\u00020\u00170\"0!X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010#\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020\u00170\"0!X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020(X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u00101\u001a\u000202¢\u0006\b\n\u0000\u001a\u0004\b3\u00104¨\u0006V"}, d2 = {"Lcom/gunes/tv/GhostGeckoRuntimeManager;", "", "<init>", "()V", "TAG", "", "EXTENSION_LOCATION", "EXTENSION_ID", "NATIVE_BRIDGE_NAME", "PREFS_BROWSER_ZOOM", "KEY_WEB_ZOOM_PERCENT", "GECKO_SCALE_CONFIG_FILENAME", "currentZoomPercent", "", "getSavedZoomPercent", "context", "Landroid/content/Context;", "computeEffectiveScaleParams", "Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;", "zoomPercent", "writeGeckoScaleConfigFile", "Ljava/io/File;", "applyNativeGeckoZoomLive", "", "setSavedZoomPercent", "percent", "runtime", "Lorg/mozilla/geckoview/GeckoRuntime;", "installedExtension", "Lorg/mozilla/geckoview/WebExtension;", "prewarmedHomeSession", "Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;", "pendingExtensionCallbacks", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lkotlin/Function1;", "activeListeners", "Lorg/json/JSONObject;", "activePort", "Lorg/mozilla/geckoview/WebExtension$Port;", "mainHandler", "Landroid/os/Handler;", "extensionEventScope", "Lkotlinx/coroutines/CoroutineScope;", "activeExtractorCount", "Ljava/util/concurrent/atomic/AtomicInteger;", "lastMediaSessionNotifyMs", "", "postToExtension", "payload", "sharedMessageDelegate", "Lorg/mozilla/geckoview/WebExtension$MessageDelegate;", "getSharedMessageDelegate", "()Lorg/mozilla/geckoview/WebExtension$MessageDelegate;", "pushRemoteConfigToExtension", "resetExtensionSession", "updateAdBlockLevel", FirebaseAnalytics.Param.LEVEL, "pauseAllWebMedia", "setAggressiveExtractorMode", "enabled", "", "notifyMediaSessionActive", "pageUrl", "durationSec", "triggerMediaScan", "registerListener", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "unregisterListener", "dispatchExtensionMessage", "message", "resolveLocalizedBrowserHomeUrl", "warmUpHomeSession", "consumePrewarmedHomeSession", "shutdown", "getOrCreateRuntime", "withExtensionReady", "onReady", "Lkotlin/Function2;", "attachSessionExtensionDelegate", "extension", "installBuiltInGhostExtension", "geckoRuntime", "isReady", "isExtensionReady", "GeckoScaleParams", "PrewarmedHomeSession", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GhostGeckoRuntimeManager {
    private static final String EXTENSION_ID = "ghost-sniffer@gunestv.internal";
    private static final String EXTENSION_LOCATION = "resource://android/assets/ghost_sniffer_ext/";
    private static final String GECKO_SCALE_CONFIG_FILENAME = "geckoview-scale-config.yaml";
    public static final String KEY_WEB_ZOOM_PERCENT = "web_zoom_percent";
    private static final String NATIVE_BRIDGE_NAME = "gunesGhostBridge";
    public static final String PREFS_BROWSER_ZOOM = "browser_zoom_prefs";
    private static final String TAG = "GhostGeckoEngine";
    private static volatile WebExtension.Port activePort;
    private static volatile WebExtension installedExtension;
    private static volatile long lastMediaSessionNotifyMs;
    private static volatile PrewarmedHomeSession prewarmedHomeSession;
    private static volatile GeckoRuntime runtime;
    public static final GhostGeckoRuntimeManager INSTANCE = new GhostGeckoRuntimeManager();
    private static volatile int currentZoomPercent = 80;
    private static final CopyOnWriteArrayList<Function1<WebExtension, Unit>> pendingExtensionCallbacks = new CopyOnWriteArrayList<>();
    private static final CopyOnWriteArrayList<Function1<JSONObject, Unit>> activeListeners = new CopyOnWriteArrayList<>();
    private static final Handler mainHandler = new Handler(Looper.getMainLooper());
    private static final CoroutineScope extensionEventScope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
    private static final AtomicInteger activeExtractorCount = new AtomicInteger(0);
    private static final WebExtension.MessageDelegate sharedMessageDelegate = new WebExtension.MessageDelegate() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$sharedMessageDelegate$1
        @Override // org.mozilla.geckoview.WebExtension.MessageDelegate
        public GeckoResult<Object> onMessage(String nativeApp, Object message, WebExtension.MessageSender sender) {
            Intrinsics.checkNotNullParameter(nativeApp, "nativeApp");
            Intrinsics.checkNotNullParameter(message, "message");
            Intrinsics.checkNotNullParameter(sender, "sender");
            GhostGeckoRuntimeManager.INSTANCE.dispatchExtensionMessage(message);
            return GeckoResult.fromValue("ok");
        }

        @Override // org.mozilla.geckoview.WebExtension.MessageDelegate
        public void onConnect(WebExtension.Port port) throws JSONException {
            Intrinsics.checkNotNullParameter(port, "port");
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
            GhostGeckoRuntimeManager.activePort = port;
            GhostGeckoRuntimeManager.INSTANCE.pushRemoteConfigToExtension();
            if (GhostGeckoRuntimeManager.activeExtractorCount.get() > 0) {
                GhostGeckoRuntimeManager ghostGeckoRuntimeManager2 = GhostGeckoRuntimeManager.INSTANCE;
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("type", "set_extractor_mode");
                jSONObject.put("aggressive", true);
                ghostGeckoRuntimeManager2.postToExtension(jSONObject);
            }
            port.setDelegate(new WebExtension.PortDelegate() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$sharedMessageDelegate$1$onConnect$2
                @Override // org.mozilla.geckoview.WebExtension.PortDelegate
                public void onPortMessage(Object message, WebExtension.Port port2) {
                    Intrinsics.checkNotNullParameter(message, "message");
                    Intrinsics.checkNotNullParameter(port2, "port");
                    GhostGeckoRuntimeManager.INSTANCE.dispatchExtensionMessage(message);
                }

                @Override // org.mozilla.geckoview.WebExtension.PortDelegate
                public void onDisconnect(WebExtension.Port port2) {
                    Intrinsics.checkNotNullParameter(port2, "port");
                    if (Intrinsics.areEqual(GhostGeckoRuntimeManager.activePort, port2)) {
                        GhostGeckoRuntimeManager ghostGeckoRuntimeManager3 = GhostGeckoRuntimeManager.INSTANCE;
                        GhostGeckoRuntimeManager.activePort = null;
                    }
                }
            });
        }
    };
    public static final int $stable = 8;

    private GhostGeckoRuntimeManager() {
    }

    /* JADX INFO: compiled from: GhostGeckoExtractor.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/GhostGeckoRuntimeManager$GeckoScaleParams;", "", "effDensity", "", "effDpi", "", "desktopWidth", "<init>", "(FII)V", "getEffDensity", "()F", "getEffDpi", "()I", "getDesktopWidth", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class GeckoScaleParams {
        private final int desktopWidth;
        private final float effDensity;
        private final int effDpi;

        public static /* synthetic */ GeckoScaleParams copy$default(GeckoScaleParams geckoScaleParams, float f, int i, int i2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                f = geckoScaleParams.effDensity;
            }
            if ((i3 & 2) != 0) {
                i = geckoScaleParams.effDpi;
            }
            if ((i3 & 4) != 0) {
                i2 = geckoScaleParams.desktopWidth;
            }
            return geckoScaleParams.copy(f, i, i2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final float getEffDensity() {
            return this.effDensity;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getEffDpi() {
            return this.effDpi;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getDesktopWidth() {
            return this.desktopWidth;
        }

        public final GeckoScaleParams copy(float effDensity, int effDpi, int desktopWidth) {
            return new GeckoScaleParams(effDensity, effDpi, desktopWidth);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof GeckoScaleParams)) {
                return false;
            }
            GeckoScaleParams geckoScaleParams = (GeckoScaleParams) other;
            return Float.compare(this.effDensity, geckoScaleParams.effDensity) == 0 && this.effDpi == geckoScaleParams.effDpi && this.desktopWidth == geckoScaleParams.desktopWidth;
        }

        public int hashCode() {
            return (((Float.hashCode(this.effDensity) * 31) + Integer.hashCode(this.effDpi)) * 31) + Integer.hashCode(this.desktopWidth);
        }

        public String toString() {
            return "GeckoScaleParams(effDensity=" + this.effDensity + ", effDpi=" + this.effDpi + ", desktopWidth=" + this.desktopWidth + ")";
        }

        public GeckoScaleParams(float f, int i, int i2) {
            this.effDensity = f;
            this.effDpi = i;
            this.desktopWidth = i2;
        }

        public final float getEffDensity() {
            return this.effDensity;
        }

        public final int getEffDpi() {
            return this.effDpi;
        }

        public final int getDesktopWidth() {
            return this.desktopWidth;
        }
    }

    public final int getSavedZoomPercent(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Intrinsics.checkNotNull(applicationContext);
        int iCoerceIn = RangesKt.coerceIn(applicationContext.getSharedPreferences(PREFS_BROWSER_ZOOM, 0).getInt(KEY_WEB_ZOOM_PERCENT, companion.isTvDevice(applicationContext) ? 80 : 100), 30, 150);
        currentZoomPercent = iCoerceIn;
        return iCoerceIn;
    }

    private final GeckoScaleParams computeEffectiveScaleParams(Context context, int zoomPercent) {
        int iCoerceIn;
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        Float fValueOf = Float.valueOf(displayMetrics.density);
        if (fValueOf.floatValue() <= 0.5f) {
            fValueOf = null;
        }
        float fFloatValue = fValueOf != null ? fValueOf.floatValue() : 2.0f;
        Integer numValueOf = Integer.valueOf(displayMetrics.densityDpi);
        Integer num = numValueOf.intValue() > 80 ? numValueOf : null;
        int iIntValue = num != null ? num.intValue() : 320;
        float fCoerceIn = RangesKt.coerceIn(zoomPercent, 30, 150) / 100.0f;
        float fCoerceIn2 = RangesKt.coerceIn(fFloatValue * fCoerceIn, 0.3f, 4.5f);
        int iCoerceIn2 = RangesKt.coerceIn((int) Math.rint(iIntValue * fCoerceIn), 48, 640);
        int iRint = (int) Math.rint(980.0f / fCoerceIn);
        if (MainActivity.INSTANCE.isTvDevice(context)) {
            iCoerceIn = RangesKt.coerceIn(Math.max(iRint, (int) Math.rint(RangesKt.coerceAtLeast(Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels), 980) / fCoerceIn2)), ProgressIndicatorKt.SecondLineHeadDelay, 3840);
        } else {
            iCoerceIn = RangesKt.coerceIn(iRint, ProgressIndicatorKt.SecondLineHeadDelay, 3400);
        }
        return new GeckoScaleParams(fCoerceIn2, iCoerceIn2, iCoerceIn);
    }

    private final File writeGeckoScaleConfigFile(Context context, int zoomPercent) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
            GeckoScaleParams geckoScaleParamsComputeEffectiveScaleParams = computeEffectiveScaleParams(context, zoomPercent);
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.2f", Arrays.copyOf(new Object[]{Float.valueOf(geckoScaleParamsComputeEffectiveScaleParams.getEffDensity())}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            File file = new File(context.getFilesDir(), GECKO_SCALE_CONFIG_FILENAME);
            StringBuilder sb = new StringBuilder("prefs:\n");
            sb.append("  layout.css.devPixelsPerPx: \"" + str + "\"\n");
            sb.append("  browser.viewport.desktopWidth: " + geckoScaleParamsComputeEffectiveScaleParams.getDesktopWidth() + "\n");
            FilesKt.writeText(file, sb.toString(), Charsets.UTF_8);
            objM11376constructorimpl = Result.m11376constructorimpl(file);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        return (File) objM11376constructorimpl;
    }

    private final void applyNativeGeckoZoomLive(Context context, int zoomPercent) {
        Object objM11376constructorimpl;
        GeckoScaleParams geckoScaleParamsComputeEffectiveScaleParams = computeEffectiveScaleParams(context, zoomPercent);
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.US, "%.2f", Arrays.copyOf(new Object[]{Float.valueOf(geckoScaleParamsComputeEffectiveScaleParams.getEffDensity())}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        writeGeckoScaleConfigFile(context, zoomPercent);
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
            Class<?> cls = Class.forName("org.mozilla.gecko.GeckoAppShell");
            try {
                Result.Companion companion2 = Result.INSTANCE;
                Field declaredField = cls.getDeclaredField("sDensity");
                declaredField.setAccessible(true);
                declaredField.set(null, Float.valueOf(geckoScaleParamsComputeEffectiveScaleParams.getEffDensity()));
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion3 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            try {
                Result.Companion companion4 = Result.INSTANCE;
                Field declaredField2 = cls.getDeclaredField("sDensityDpi");
                declaredField2.setAccessible(true);
                declaredField2.setInt(null, geckoScaleParamsComputeEffectiveScaleParams.getEffDpi());
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion5 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            Result.m11376constructorimpl(Result.m11375boximpl(objM11376constructorimpl));
        } catch (Throwable th3) {
            Result.Companion companion6 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        if (runtime != null) {
            try {
                Result.Companion companion7 = Result.INSTANCE;
                GhostGeckoRuntimeManager ghostGeckoRuntimeManager2 = this;
                GeckoBundle geckoBundle = new GeckoBundle(2);
                geckoBundle.putString("layout.css.devPixelsPerPx", str);
                geckoBundle.putInt("browser.viewport.desktopWidth", geckoScaleParamsComputeEffectiveScaleParams.getDesktopWidth());
                EventDispatcher.getInstance().dispatch("GeckoView:SetDefaultPrefs", geckoBundle);
                Result.m11376constructorimpl(Integer.valueOf(Log.i(TAG, "🔍 Gecko C++ motor ölçeği güncellendi: %" + zoomPercent + " (devPixelsPerPx=" + str + ", desktopWidth=" + geckoScaleParamsComputeEffectiveScaleParams.getDesktopWidth() + ", dpi=" + geckoScaleParamsComputeEffectiveScaleParams.getEffDpi() + ")")));
            } catch (Throwable th4) {
                Result.Companion companion8 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
        }
    }

    public final void setSavedZoomPercent(Context context, int percent) {
        Intrinsics.checkNotNullParameter(context, "context");
        int iCoerceIn = RangesKt.coerceIn(percent, 30, 150);
        currentZoomPercent = iCoerceIn;
        Context applicationContext = context.getApplicationContext();
        applicationContext.getSharedPreferences(PREFS_BROWSER_ZOOM, 0).edit().putInt(KEY_WEB_ZOOM_PERCENT, iCoerceIn).apply();
        Intrinsics.checkNotNull(applicationContext);
        applyNativeGeckoZoomLive(applicationContext, iCoerceIn);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "set_zoom_level");
        jSONObject.put("zoomPercent", iCoerceIn);
        postToExtension(jSONObject);
    }

    /* JADX INFO: compiled from: GhostGeckoExtractor.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0010\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0007HÆ\u0003J'\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00072\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u000e\"\u0004\b\u000f\u0010\u0010¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;", "", "session", "Lorg/mozilla/geckoview/GeckoSession;", "loadedUrl", "", "isLoaded", "", "<init>", "(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Z)V", "getSession", "()Lorg/mozilla/geckoview/GeckoSession;", "getLoadedUrl", "()Ljava/lang/String;", "()Z", "setLoaded", "(Z)V", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class PrewarmedHomeSession {
        public static final int $stable = 8;
        private volatile boolean isLoaded;
        private final String loadedUrl;
        private final GeckoSession session;

        public static /* synthetic */ PrewarmedHomeSession copy$default(PrewarmedHomeSession prewarmedHomeSession, GeckoSession geckoSession, String str, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                geckoSession = prewarmedHomeSession.session;
            }
            if ((i & 2) != 0) {
                str = prewarmedHomeSession.loadedUrl;
            }
            if ((i & 4) != 0) {
                z = prewarmedHomeSession.isLoaded;
            }
            return prewarmedHomeSession.copy(geckoSession, str, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final GeckoSession getSession() {
            return this.session;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLoadedUrl() {
            return this.loadedUrl;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getIsLoaded() {
            return this.isLoaded;
        }

        public final PrewarmedHomeSession copy(GeckoSession session, String loadedUrl, boolean isLoaded) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(loadedUrl, "loadedUrl");
            return new PrewarmedHomeSession(session, loadedUrl, isLoaded);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PrewarmedHomeSession)) {
                return false;
            }
            PrewarmedHomeSession prewarmedHomeSession = (PrewarmedHomeSession) other;
            return Intrinsics.areEqual(this.session, prewarmedHomeSession.session) && Intrinsics.areEqual(this.loadedUrl, prewarmedHomeSession.loadedUrl) && this.isLoaded == prewarmedHomeSession.isLoaded;
        }

        public int hashCode() {
            return (((this.session.hashCode() * 31) + this.loadedUrl.hashCode()) * 31) + Boolean.hashCode(this.isLoaded);
        }

        public String toString() {
            return "PrewarmedHomeSession(session=" + this.session + ", loadedUrl=" + this.loadedUrl + ", isLoaded=" + this.isLoaded + ")";
        }

        public PrewarmedHomeSession(GeckoSession session, String loadedUrl, boolean z) {
            Intrinsics.checkNotNullParameter(session, "session");
            Intrinsics.checkNotNullParameter(loadedUrl, "loadedUrl");
            this.session = session;
            this.loadedUrl = loadedUrl;
            this.isLoaded = z;
        }

        public /* synthetic */ PrewarmedHomeSession(GeckoSession geckoSession, String str, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(geckoSession, str, (i & 4) != 0 ? false : z);
        }

        public final GeckoSession getSession() {
            return this.session;
        }

        public final String getLoadedUrl() {
            return this.loadedUrl;
        }

        public final boolean isLoaded() {
            return this.isLoaded;
        }

        public final void setLoaded(boolean z) {
            this.isLoaded = z;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void postToExtension(final JSONObject payload) {
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GhostGeckoRuntimeManager.postToExtension$lambda$0(payload);
            }
        };
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            runnable.run();
        } else {
            mainHandler.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void postToExtension$lambda$0(JSONObject jSONObject) {
        Unit unit;
        try {
            Result.Companion companion = Result.INSTANCE;
            WebExtension.Port port = activePort;
            if (port != null) {
                port.postMessage(jSONObject);
                unit = Unit.INSTANCE;
            } else {
                unit = null;
            }
            Result.m11376constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final WebExtension.MessageDelegate getSharedMessageDelegate() {
        return sharedMessageDelegate;
    }

    public final void pushRemoteConfigToExtension() {
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
            JSONObject browserRulesJsonObject = RemoteResolverManager.INSTANCE.getBrowserRulesJsonObject();
            browserRulesJsonObject.put("browser_zoom_percent", currentZoomPercent);
            postToExtension(browserRulesJsonObject);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void resetExtensionSession() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "reset_session");
        jSONObject.put("action", "reset");
        postToExtension(jSONObject);
    }

    public final void updateAdBlockLevel(String level) {
        Intrinsics.checkNotNullParameter(level, "level");
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "set_adblock_level");
        jSONObject.put(FirebaseAnalytics.Param.LEVEL, level);
        postToExtension(jSONObject);
    }

    public final void pauseAllWebMedia() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "pause_all_media");
        postToExtension(jSONObject);
    }

    public final void setAggressiveExtractorMode(boolean enabled) {
        int iUpdateAndGet;
        if (enabled) {
            iUpdateAndGet = activeExtractorCount.incrementAndGet();
        } else {
            iUpdateAndGet = activeExtractorCount.updateAndGet(new IntUnaryOperator() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda1
                @Override // java.util.function.IntUnaryOperator
                public final int applyAsInt(int i) {
                    return GhostGeckoRuntimeManager.setAggressiveExtractorMode$lambda$0(i);
                }
            });
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "set_extractor_mode");
        jSONObject.put("aggressive", iUpdateAndGet > 0);
        postToExtension(jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int setAggressiveExtractorMode$lambda$0(int i) {
        return RangesKt.coerceAtLeast(i - 1, 0);
    }

    public static /* synthetic */ void notifyMediaSessionActive$default(GhostGeckoRuntimeManager ghostGeckoRuntimeManager, String str, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = "";
        }
        if ((i2 & 2) != 0) {
            i = 0;
        }
        ghostGeckoRuntimeManager.notifyMediaSessionActive(str, i);
    }

    public final void notifyMediaSessionActive(String pageUrl, int durationSec) {
        Intrinsics.checkNotNullParameter(pageUrl, "pageUrl");
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime - lastMediaSessionNotifyMs < 1500) {
            return;
        }
        lastMediaSessionNotifyMs = jElapsedRealtime;
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "media_session_active");
        jSONObject.put("pageUrl", pageUrl);
        jSONObject.put("durationSec", durationSec);
        postToExtension(jSONObject);
    }

    public final void triggerMediaScan() {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "trigger_media_scan");
        postToExtension(jSONObject);
    }

    public final void registerListener(Function1<? super JSONObject, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        CopyOnWriteArrayList<Function1<JSONObject, Unit>> copyOnWriteArrayList = activeListeners;
        if (copyOnWriteArrayList.contains(listener)) {
            return;
        }
        copyOnWriteArrayList.add(listener);
    }

    public final void unregisterListener(Function1<? super JSONObject, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        activeListeners.remove(listener);
    }

    /* JADX INFO: renamed from: com.gunes.tv.GhostGeckoRuntimeManager$dispatchExtensionMessage$1, reason: invalid class name */
    /* JADX INFO: compiled from: GhostGeckoExtractor.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.GhostGeckoRuntimeManager$dispatchExtensionMessage$1", f = "GhostGeckoExtractor.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Object $message;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Object obj, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$message = obj;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$message, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws JSONException {
            Object objM11376constructorimpl;
            JSONObject jSONObject;
            Object objM11376constructorimpl2;
            Object objM11376constructorimpl3;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Object obj2 = this.$message;
            if (obj2 instanceof JSONObject) {
                jSONObject = (JSONObject) obj2;
            } else {
                if (obj2 instanceof String) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(new JSONObject((String) obj2));
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    jSONObject = (JSONObject) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                } else {
                    try {
                        Result.Companion companion3 = Result.INSTANCE;
                        objM11376constructorimpl2 = Result.m11376constructorimpl(new JSONObject(String.valueOf(obj2)));
                    } catch (Throwable th2) {
                        Result.Companion companion4 = Result.INSTANCE;
                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                    }
                    jSONObject = (JSONObject) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? null : objM11376constructorimpl2);
                }
            }
            if (jSONObject == null) {
                return Unit.INSTANCE;
            }
            String strOptString = jSONObject.optString("type");
            if (Intrinsics.areEqual(strOptString, "ext_ready") || Intrinsics.areEqual(strOptString, "get_remote_config")) {
                GhostGeckoRuntimeManager.INSTANCE.pushRemoteConfigToExtension();
                if (GhostGeckoRuntimeManager.activeExtractorCount.get() > 0) {
                    GhostGeckoRuntimeManager ghostGeckoRuntimeManager = GhostGeckoRuntimeManager.INSTANCE;
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("type", "set_extractor_mode");
                    jSONObject2.put("aggressive", true);
                    ghostGeckoRuntimeManager.postToExtension(jSONObject2);
                }
            }
            Iterator it = GhostGeckoRuntimeManager.activeListeners.iterator();
            Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
            while (it.hasNext()) {
                Function1 function1 = (Function1) it.next();
                try {
                    Result.Companion companion5 = Result.INSTANCE;
                    function1.invoke(jSONObject);
                    objM11376constructorimpl3 = Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th3) {
                    Result.Companion companion6 = Result.INSTANCE;
                    objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                }
                Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl3);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.e(GhostGeckoRuntimeManager.TAG, "Extension listener hatası (type=" + strOptString + "): " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dispatchExtensionMessage(Object message) {
        BuildersKt__Builders_commonKt.launch$default(extensionEventScope, null, null, new AnonymousClass1(message, null), 3, null);
    }

    public final String resolveLocalizedBrowserHomeUrl(Context context) {
        String lowerCase;
        Intrinsics.checkNotNullParameter(context, "context");
        String savedLanguageTag = AppLanguageManager.INSTANCE.getSavedLanguageTag(context);
        if (Intrinsics.areEqual(savedLanguageTag, "system")) {
            Locale locale = AppCompatDelegate.getApplicationLocales().get(0);
            Locale locale2 = context.getResources().getConfiguration().getLocales().get(0);
            if (locale == null) {
                locale = locale2;
            }
            String language = locale.getLanguage();
            Intrinsics.checkNotNullExpressionValue(language, "getLanguage(...)");
            lowerCase = language.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = savedLanguageTag.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        }
        if (!SetsKt.setOf((Object[]) new String[]{"tr", "en", "fr", "de", "es", "it", "pt", "sv", "bg", "ro", "nl", "el", "ja", "ru", AppLanguageManager.LANGUAGE_AZERBAIJANI, "ka"}).contains(lowerCase)) {
            lowerCase = "tr";
        }
        return "resource://android/assets/browser_home.html#lang=" + lowerCase;
    }

    public final void warmUpHomeSession(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        final Context applicationContext = context.getApplicationContext();
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                GhostGeckoRuntimeManager.warmUpHomeSession$lambda$0(applicationContext);
            }
        };
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            runnable.run();
        } else {
            mainHandler.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void warmUpHomeSession$lambda$0(Context context) {
        Object objM11376constructorimpl;
        final GhostGeckoRuntimeManager ghostGeckoRuntimeManager = INSTANCE;
        try {
            Result.Companion companion = Result.INSTANCE;
            PrewarmedHomeSession prewarmedHomeSession2 = prewarmedHomeSession;
            if (prewarmedHomeSession2 == null || !prewarmedHomeSession2.getSession().isOpen()) {
                Intrinsics.checkNotNull(context);
                GeckoRuntime orCreateRuntime = ghostGeckoRuntimeManager.getOrCreateRuntime(context);
                if (orCreateRuntime != null) {
                    String strResolveLocalizedBrowserHomeUrl = ghostGeckoRuntimeManager.resolveLocalizedBrowserHomeUrl(context);
                    GeckoSessionSettings geckoSessionSettingsBuild = new GeckoSessionSettings.Builder().usePrivateMode(false).userAgentMode(1).viewportMode(1).build();
                    Intrinsics.checkNotNullExpressionValue(geckoSessionSettingsBuild, "build(...)");
                    GeckoSession geckoSession = new GeckoSession(geckoSessionSettingsBuild);
                    geckoSession.getSettings().setUseTrackingProtection(true);
                    final PrewarmedHomeSession prewarmedHomeSession3 = new PrewarmedHomeSession(geckoSession, strResolveLocalizedBrowserHomeUrl, false);
                    geckoSession.setProgressDelegate(new GeckoSession.ProgressDelegate() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1
                        @Override // org.mozilla.geckoview.GeckoSession.ProgressDelegate
                        public void onPageStop(GeckoSession s, boolean success) {
                            Intrinsics.checkNotNullParameter(s, "s");
                            if (success) {
                                prewarmedHomeSession3.setLoaded(true);
                            }
                            if (GhostGeckoRuntimeManager.prewarmedHomeSession == prewarmedHomeSession3) {
                                try {
                                    Result.Companion companion2 = Result.INSTANCE;
                                    GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1 ghostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1 = this;
                                    s.setActive(false);
                                    Result.m11376constructorimpl(Unit.INSTANCE);
                                } catch (Throwable th) {
                                    Result.Companion companion3 = Result.INSTANCE;
                                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                                }
                            }
                        }
                    });
                    geckoSession.setContentDelegate(new GeckoSession.ContentDelegate() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2
                        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
                        public void onCrash(GeckoSession s) {
                            Intrinsics.checkNotNullParameter(s, "s");
                            if (GhostGeckoRuntimeManager.prewarmedHomeSession == prewarmedHomeSession3) {
                                GhostGeckoRuntimeManager.prewarmedHomeSession = null;
                            }
                        }

                        @Override // org.mozilla.geckoview.GeckoSession.ContentDelegate
                        public void onKill(GeckoSession s) {
                            Intrinsics.checkNotNullParameter(s, "s");
                            if (GhostGeckoRuntimeManager.prewarmedHomeSession == prewarmedHomeSession3) {
                                GhostGeckoRuntimeManager.prewarmedHomeSession = null;
                            }
                        }
                    });
                    geckoSession.open(orCreateRuntime);
                    geckoSession.setActive(true);
                    geckoSession.loadUri(strResolveLocalizedBrowserHomeUrl);
                    prewarmedHomeSession = prewarmedHomeSession3;
                    Log.d(TAG, "⚡ Web başlangıç oturumu arka planda ısıtıldı: " + strResolveLocalizedBrowserHomeUrl);
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "Web başlangıç oturumu ısıtılamadı: " + thM11379exceptionOrNullimpl.getMessage());
        }
    }

    public final synchronized PrewarmedHomeSession consumePrewarmedHomeSession() {
        try {
            PrewarmedHomeSession prewarmedHomeSession2 = prewarmedHomeSession;
            if (prewarmedHomeSession2 == null) {
                return null;
            }
            prewarmedHomeSession = null;
            if (!prewarmedHomeSession2.getSession().isOpen()) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
                    prewarmedHomeSession2.getSession().close();
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                prewarmedHomeSession2 = null;
            }
            return prewarmedHomeSession2;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final void shutdown() {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
            PrewarmedHomeSession prewarmedHomeSession2 = prewarmedHomeSession;
            if (prewarmedHomeSession2 != null) {
                try {
                    Result.Companion companion2 = Result.INSTANCE;
                    prewarmedHomeSession2.getSession().close();
                    objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                Result.m11375boximpl(objM11376constructorimpl);
            }
            prewarmedHomeSession = null;
            activePort = null;
            installedExtension = null;
            GeckoRuntime geckoRuntime = runtime;
            if (geckoRuntime != null) {
                geckoRuntime.shutdown();
            }
            runtime = null;
            Result.m11376constructorimpl(Integer.valueOf(Log.i(TAG, "GeckoRuntime kapatıldı ve serbest bırakıldı.")));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
    }

    public final synchronized GeckoRuntime getOrCreateRuntime(Context context) {
        GeckoRuntime geckoRuntimeCreate;
        Intrinsics.checkNotNullParameter(context, "context");
        GeckoRuntime geckoRuntime = runtime;
        if (geckoRuntime != null) {
            return geckoRuntime;
        }
        try {
            Context applicationContext = context.getApplicationContext();
            MainActivity.Companion companion = MainActivity.INSTANCE;
            Intrinsics.checkNotNull(applicationContext);
            boolean zIsTvDevice = companion.isTvDevice(applicationContext);
            int savedZoomPercent = getSavedZoomPercent(applicationContext);
            GeckoScaleParams geckoScaleParamsComputeEffectiveScaleParams = computeEffectiveScaleParams(applicationContext, savedZoomPercent);
            File fileWriteGeckoScaleConfigFile = writeGeckoScaleConfigFile(applicationContext, savedZoomPercent);
            ContentBlocking.Settings settingsBuild = new ContentBlocking.Settings.Builder().antiTracking(46).enhancedTrackingProtectionLevel(1).cookieBehavior(4).build();
            Intrinsics.checkNotNullExpressionValue(settingsBuild, "build(...)");
            GeckoRuntimeSettings.Builder builderFontInflation = new GeckoRuntimeSettings.Builder().contentBlocking(settingsBuild).javaScriptEnabled(true).consoleOutput(false).preferredColorScheme(1).displayDensityOverride(geckoScaleParamsComputeEffectiveScaleParams.getEffDensity()).displayDpiOverride(geckoScaleParamsComputeEffectiveScaleParams.getEffDpi()).automaticFontSizeAdjustment(false).fontInflation(false);
            Intrinsics.checkNotNullExpressionValue(builderFontInflation, "fontInflation(...)");
            if (fileWriteGeckoScaleConfigFile != null && fileWriteGeckoScaleConfigFile.exists()) {
                builderFontInflation.configFilePath(fileWriteGeckoScaleConfigFile.getAbsolutePath());
            }
            if (zIsTvDevice) {
                builderFontInflation.useMaxScreenDepth(false);
            }
            GeckoRuntimeSettings geckoRuntimeSettingsBuild = builderFontInflation.build();
            Intrinsics.checkNotNullExpressionValue(geckoRuntimeSettingsBuild, "build(...)");
            geckoRuntimeCreate = GeckoRuntime.create(applicationContext, geckoRuntimeSettingsBuild);
            Intrinsics.checkNotNullExpressionValue(geckoRuntimeCreate, "create(...)");
            runtime = geckoRuntimeCreate;
            applyNativeGeckoZoomLive(applicationContext, savedZoomPercent);
            installBuiltInGhostExtension(geckoRuntimeCreate);
            Log.i(TAG, "🦊 GeckoRuntime başarıyla başlatıldı (Firefox Ghost Engine, isTv=" + zIsTvDevice + ")");
        } catch (Throwable th) {
            Log.e(TAG, "GeckoRuntime başlatılamadı: " + th.getMessage(), th);
            geckoRuntimeCreate = null;
        }
        return geckoRuntimeCreate;
    }

    public final boolean withExtensionReady(Context context, final Function2<? super GeckoRuntime, ? super WebExtension, Unit> onReady) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(onReady, "onReady");
        final GeckoRuntime orCreateRuntime = getOrCreateRuntime(context);
        if (orCreateRuntime == null) {
            return false;
        }
        WebExtension webExtension = installedExtension;
        if (webExtension != null) {
            onReady.invoke(orCreateRuntime, webExtension);
            return true;
        }
        pendingExtensionCallbacks.add(new Function1() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda3
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GhostGeckoRuntimeManager.withExtensionReady$lambda$0(onReady, orCreateRuntime, (WebExtension) obj);
            }
        });
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit withExtensionReady$lambda$0(Function2 function2, GeckoRuntime geckoRuntime, WebExtension webExtension) {
        function2.invoke(geckoRuntime, webExtension);
        return Unit.INSTANCE;
    }

    public final void attachSessionExtensionDelegate(WebExtension extension) {
        Object objM11376constructorimpl;
        if (extension == null && (extension = installedExtension) == null) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            GhostGeckoRuntimeManager ghostGeckoRuntimeManager = this;
            extension.setMessageDelegate(sharedMessageDelegate, NATIVE_BRIDGE_NAME);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "WebExtension delegate bağlanamadı: " + thM11379exceptionOrNullimpl.getMessage());
        }
    }

    private final void installBuiltInGhostExtension(GeckoRuntime geckoRuntime) {
        geckoRuntime.getWebExtensionController().ensureBuiltIn(EXTENSION_LOCATION, EXTENSION_ID).accept(new GeckoResult.Consumer() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda4
            @Override // org.mozilla.geckoview.GeckoResult.Consumer
            public final void accept(Object obj) {
                GhostGeckoRuntimeManager.installBuiltInGhostExtension$lambda$0((WebExtension) obj);
            }
        }, new GeckoResult.Consumer() { // from class: com.gunes.tv.GhostGeckoRuntimeManager$$ExternalSyntheticLambda5
            @Override // org.mozilla.geckoview.GeckoResult.Consumer
            public final void accept(Object obj) {
                GhostGeckoRuntimeManager.installBuiltInGhostExtension$lambda$1((Throwable) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void installBuiltInGhostExtension$lambda$0(WebExtension webExtension) {
        if (webExtension != null) {
            webExtension.setMessageDelegate(sharedMessageDelegate, NATIVE_BRIDGE_NAME);
            installedExtension = webExtension;
            Log.i(TAG, "🕵️ Dahili Hayalet WebExtension aktif: ghost-sniffer@gunestv.internal");
            CopyOnWriteArrayList<Function1<WebExtension, Unit>> copyOnWriteArrayList = pendingExtensionCallbacks;
            List<Function1> list = CollectionsKt.toList(copyOnWriteArrayList);
            copyOnWriteArrayList.clear();
            for (Function1 function1 : list) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    function1.invoke(webExtension);
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            }
            return;
        }
        CopyOnWriteArrayList<Function1<WebExtension, Unit>> copyOnWriteArrayList2 = pendingExtensionCallbacks;
        List<Function1> list2 = CollectionsKt.toList(copyOnWriteArrayList2);
        copyOnWriteArrayList2.clear();
        for (Function1 function2 : list2) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                function2.invoke(null);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void installBuiltInGhostExtension$lambda$1(Throwable th) {
        Log.e(TAG, "WebExtension kurulum hatası: " + (th != null ? th.getMessage() : null), th);
        CopyOnWriteArrayList<Function1<WebExtension, Unit>> copyOnWriteArrayList = pendingExtensionCallbacks;
        List<Function1> list = CollectionsKt.toList(copyOnWriteArrayList);
        copyOnWriteArrayList.clear();
        for (Function1 function1 : list) {
            try {
                Result.Companion companion = Result.INSTANCE;
                function1.invoke(null);
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
        }
    }

    public final boolean isReady() {
        return runtime != null;
    }

    public final boolean isExtensionReady() {
        return installedExtension != null;
    }
}
