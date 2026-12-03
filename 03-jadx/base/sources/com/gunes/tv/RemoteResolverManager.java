package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Pattern;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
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
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: RemoteResolverManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¨\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\t\bÇ\u0002\u0018\u00002\u00020\u0001:\u0007[\\]^_`aB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u00109\u001a\u00020:2\u0006\u0010;\u001a\u00020<J\u0010\u0010=\u001a\u00020:2\u0006\u0010;\u001a\u00020<H\u0002J\u0018\u0010>\u001a\u00020:2\u0006\u0010;\u001a\u00020<2\b\b\u0002\u0010?\u001a\u00020@J\u0018\u0010A\u001a\u00020@2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0002Jf\u0010D\u001a\u00020$2\f\u0010E\u001a\b\u0012\u0004\u0012\u00020\u0005042\f\u0010F\u001a\b\u0012\u0004\u0012\u00020\u0005042\b\u0010G\u001a\u0004\u0018\u00010\u00052\b\u0010H\u001a\u0004\u0018\u00010\u00052\u0006\u0010I\u001a\u00020\u00142\u0006\u0010J\u001a\u00020\u00142\f\u0010K\u001a\b\u0012\u0004\u0012\u00020L042\u0006\u0010M\u001a\u00020@2\u0006\u0010N\u001a\u00020$H\u0002J\u001f\u0010O\u001a\u00020$2\u0006\u0010P\u001a\u00020Q2\b\b\u0002\u0010N\u001a\u00020$H\u0000¢\u0006\u0002\bRJ\u001f\u0010S\u001a\u00020$2\u0006\u0010B\u001a\u00020\u00052\b\b\u0002\u0010N\u001a\u00020$H\u0000¢\u0006\u0002\bTJ\u001b\u0010U\u001a\b\u0012\u0004\u0012\u000205042\u0006\u0010B\u001a\u00020\u0005H\u0000¢\u0006\u0002\bVJ\u0018\u0010W\u001a\b\u0012\u0004\u0012\u00020\u0005042\b\u0010X\u001a\u0004\u0018\u00010YH\u0002J\u0006\u0010Z\u001a\u00020QR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010\u0015\u001a\u00020\u00142\u0006\u0010\u0013\u001a\u00020\u0014@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u001e\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0018@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u001e\u0010\u001d\u001a\u00020\u001c2\u0006\u0010\u0013\u001a\u00020\u001c@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u001e\u0010!\u001a\u00020 2\u0006\u0010\u0013\u001a\u00020 @BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R\u001e\u0010%\u001a\u00020$2\u0006\u0010\u0013\u001a\u00020$@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b&\u0010'R6\u0010)\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140(2\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00140(@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b*\u0010+R\u001e\u0010-\u001a\u00020,2\u0006\u0010\u0013\u001a\u00020,@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b.\u0010/R\u001e\u00101\u001a\u0002002\u0006\u0010\u0013\u001a\u000200@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b2\u00103R*\u00106\u001a\b\u0012\u0004\u0012\u000205042\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020504@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b7\u00108¨\u0006b"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager;", "", "<init>", "()V", "TAG", "", "PREFS_NAME", "KEY_CONFIG_JSON", "KEY_LAST_FETCH_TIME", "ASSET_FILE", "FETCH_MIN_INTERVAL_MS", "", "REMOTE_CONFIG_URL", "scope", "Lkotlinx/coroutines/CoroutineScope;", "isInitialized", "Ljava/util/concurrent/atomic/AtomicBoolean;", "prefs", "Landroid/content/SharedPreferences;", "value", "", "configVersion", "getConfigVersion", "()I", "Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;", "dizipalConfig", "getDizipalConfig", "()Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;", "Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;", "rapidVidConfig", "getRapidVidConfig", "()Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;", "Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;", "pilavyerConfig", "getPilavyerConfig", "()Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;", "Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;", "closeLoadConfig", "getCloseLoadConfig", "()Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;", "", "domainSeeds", "getDomainSeeds", "()Ljava/util/Map;", "Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;", "browserRules", "getBrowserRules", "()Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;", "Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;", "subtitleRules", "getSubtitleRules", "()Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;", "", "Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;", "dynamicSites", "getDynamicSites", "()Ljava/util/List;", "init", "", "context", "Landroid/content/Context;", "loadBaselineFromAssets", "fetchRemoteConfigAsync", "force", "", "applyConfigJson", "rawJson", "source", "buildCloseLoadConfig", "embedHostKeywords", "pageDomains", "pageIframeRegex", "dcHelloRegex", "shiftMod", "shiftOffset", "pipelines", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;", "hasPipelinesField", "fallback", "parseCloseLoadConfig", "cObj", "Lorg/json/JSONObject;", "parseCloseLoadConfig$app_release", "parseCloseLoadConfigFromJson", "parseCloseLoadConfigFromJson$app_release", "parseDynamicSitesFromJson", "parseDynamicSitesFromJson$app_release", "jsonArrayToStringList", "arr", "Lorg/json/JSONArray;", "getBrowserRulesJsonObject", "DizipalConfig", "RapidVidConfig", "PilavyerConfig", "CloseLoadConfig", "BrowserRulesConfig", "SubtitleRulesConfig", "DynamicSiteRecipe", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RemoteResolverManager {
    public static final int $stable;
    private static final String ASSET_FILE = "vod_resolver_config.json";
    private static final long FETCH_MIN_INTERVAL_MS = 900000;
    private static final String KEY_CONFIG_JSON = "key_resolver_config_json";
    private static final String KEY_LAST_FETCH_TIME = "key_last_fetch_time";
    private static final String PREFS_NAME = "remote_resolver_config_prefs";
    public static final String REMOTE_CONFIG_URL = "https://raw.githubusercontent.com/Oktay2617/gunestv/refs/heads/main/vod_resolver_config.json";
    private static final String TAG = "RemoteResolverManager";
    private static volatile BrowserRulesConfig browserRules;
    private static volatile CloseLoadConfig closeLoadConfig;
    private static volatile DizipalConfig dizipalConfig;
    private static volatile Map<String, Integer> domainSeeds;
    private static volatile List<DynamicSiteRecipe> dynamicSites;
    private static volatile PilavyerConfig pilavyerConfig;
    private static SharedPreferences prefs;
    private static volatile RapidVidConfig rapidVidConfig;
    private static volatile SubtitleRulesConfig subtitleRules;
    public static final RemoteResolverManager INSTANCE = new RemoteResolverManager();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
    private static final AtomicBoolean isInitialized = new AtomicBoolean(false);
    private static volatile int configVersion = 1;

    private RemoteResolverManager() {
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0017\n\u0002\u0018\u0002\n\u0002\b\u001f\b\u0087\b\u0018\u00002\u00020\u0001B\u007f\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\t\u001a\u00020\u0005\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003\u0012\b\b\u0002\u0010\r\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000e\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u000f\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u0005¢\u0006\u0004\b\u0011\u0010\u0012J\t\u00101\u001a\u00020\u0003HÆ\u0003J\t\u00102\u001a\u00020\u0005HÆ\u0003J\t\u00103\u001a\u00020\u0003HÆ\u0003J\t\u00104\u001a\u00020\u0003HÆ\u0003J\t\u00105\u001a\u00020\u0003HÆ\u0003J\t\u00106\u001a\u00020\u0005HÆ\u0003J\t\u00107\u001a\u00020\u000bHÆ\u0003J\t\u00108\u001a\u00020\u0003HÆ\u0003J\t\u00109\u001a\u00020\u0003HÆ\u0003J\t\u0010:\u001a\u00020\u0005HÆ\u0003J\t\u0010;\u001a\u00020\u0005HÆ\u0003J\t\u0010<\u001a\u00020\u0005HÆ\u0003J\u0081\u0001\u0010=\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00052\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u00052\b\b\u0002\u0010\u000f\u001a\u00020\u00052\b\b\u0002\u0010\u0010\u001a\u00020\u0005HÆ\u0001J\u0013\u0010>\u001a\u00020\u000b2\b\u0010?\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010@\u001a\u00020\u0005HÖ\u0001J\t\u0010A\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0014R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0014R\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0016R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0014R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0014R\u0011\u0010\u000e\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u0016R\u0011\u0010\u000f\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u0016R\u0011\u0010\u0010\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u0016R\u001b\u0010\"\u001a\u00020#8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b&\u0010'\u001a\u0004\b$\u0010%R\u001b\u0010(\u001a\u00020#8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b*\u0010'\u001a\u0004\b)\u0010%R\u001b\u0010+\u001a\u00020#8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b-\u0010'\u001a\u0004\b,\u0010%R\u001b\u0010.\u001a\u00020#8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b0\u0010'\u001a\u0004\b/\u0010%¨\u0006B"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$DizipalConfig;", "", "aesKey", "", "pbkdf2Iterations", "", "encRegex", "dataRmKRegex", "openPlayerRegex", "domainSeed", "dplayerNativeEnabled", "", "npGateSaltRegex", "npGateFormat", "npGateRadix", "npGateBits", "npGateWordIndex", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;III)V", "getAesKey", "()Ljava/lang/String;", "getPbkdf2Iterations", "()I", "getEncRegex", "getDataRmKRegex", "getOpenPlayerRegex", "getDomainSeed", "getDplayerNativeEnabled", "()Z", "getNpGateSaltRegex", "getNpGateFormat", "getNpGateRadix", "getNpGateBits", "getNpGateWordIndex", "encPattern", "Ljava/util/regex/Pattern;", "getEncPattern", "()Ljava/util/regex/Pattern;", "encPattern$delegate", "Lkotlin/Lazy;", "dataRmKPattern", "getDataRmKPattern", "dataRmKPattern$delegate", "openPlayerPattern", "getOpenPlayerPattern", "openPlayerPattern$delegate", "npGateSaltPattern", "getNpGateSaltPattern", "npGateSaltPattern$delegate", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class DizipalConfig {
        public static final int $stable = 8;
        private final String aesKey;

        /* JADX INFO: renamed from: dataRmKPattern$delegate, reason: from kotlin metadata */
        private final Lazy dataRmKPattern;
        private final String dataRmKRegex;
        private final int domainSeed;
        private final boolean dplayerNativeEnabled;

        /* JADX INFO: renamed from: encPattern$delegate, reason: from kotlin metadata */
        private final Lazy encPattern;
        private final String encRegex;
        private final int npGateBits;
        private final String npGateFormat;
        private final int npGateRadix;

        /* JADX INFO: renamed from: npGateSaltPattern$delegate, reason: from kotlin metadata */
        private final Lazy npGateSaltPattern;
        private final String npGateSaltRegex;
        private final int npGateWordIndex;

        /* JADX INFO: renamed from: openPlayerPattern$delegate, reason: from kotlin metadata */
        private final Lazy openPlayerPattern;
        private final String openPlayerRegex;
        private final int pbkdf2Iterations;

        public DizipalConfig() {
            this(null, 0, null, null, null, 0, false, null, null, 0, 0, 0, 4095, null);
        }

        public static /* synthetic */ DizipalConfig copy$default(DizipalConfig dizipalConfig, String str, int i, String str2, String str3, String str4, int i2, boolean z, String str5, String str6, int i3, int i4, int i5, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = dizipalConfig.aesKey;
            }
            if ((i6 & 2) != 0) {
                i = dizipalConfig.pbkdf2Iterations;
            }
            if ((i6 & 4) != 0) {
                str2 = dizipalConfig.encRegex;
            }
            if ((i6 & 8) != 0) {
                str3 = dizipalConfig.dataRmKRegex;
            }
            if ((i6 & 16) != 0) {
                str4 = dizipalConfig.openPlayerRegex;
            }
            if ((i6 & 32) != 0) {
                i2 = dizipalConfig.domainSeed;
            }
            if ((i6 & 64) != 0) {
                z = dizipalConfig.dplayerNativeEnabled;
            }
            if ((i6 & 128) != 0) {
                str5 = dizipalConfig.npGateSaltRegex;
            }
            if ((i6 & 256) != 0) {
                str6 = dizipalConfig.npGateFormat;
            }
            if ((i6 & 512) != 0) {
                i3 = dizipalConfig.npGateRadix;
            }
            if ((i6 & 1024) != 0) {
                i4 = dizipalConfig.npGateBits;
            }
            if ((i6 & 2048) != 0) {
                i5 = dizipalConfig.npGateWordIndex;
            }
            int i7 = i4;
            int i8 = i5;
            String str7 = str6;
            int i9 = i3;
            boolean z2 = z;
            String str8 = str5;
            String str9 = str4;
            int i10 = i2;
            return dizipalConfig.copy(str, i, str2, str3, str9, i10, z2, str8, str7, i9, i7, i8);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getAesKey() {
            return this.aesKey;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final int getNpGateRadix() {
            return this.npGateRadix;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final int getNpGateBits() {
            return this.npGateBits;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final int getNpGateWordIndex() {
            return this.npGateWordIndex;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getPbkdf2Iterations() {
            return this.pbkdf2Iterations;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getEncRegex() {
            return this.encRegex;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDataRmKRegex() {
            return this.dataRmKRegex;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getOpenPlayerRegex() {
            return this.openPlayerRegex;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getDomainSeed() {
            return this.domainSeed;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final boolean getDplayerNativeEnabled() {
            return this.dplayerNativeEnabled;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getNpGateSaltRegex() {
            return this.npGateSaltRegex;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getNpGateFormat() {
            return this.npGateFormat;
        }

        public final DizipalConfig copy(String aesKey, int pbkdf2Iterations, String encRegex, String dataRmKRegex, String openPlayerRegex, int domainSeed, boolean dplayerNativeEnabled, String npGateSaltRegex, String npGateFormat, int npGateRadix, int npGateBits, int npGateWordIndex) {
            Intrinsics.checkNotNullParameter(aesKey, "aesKey");
            Intrinsics.checkNotNullParameter(encRegex, "encRegex");
            Intrinsics.checkNotNullParameter(dataRmKRegex, "dataRmKRegex");
            Intrinsics.checkNotNullParameter(openPlayerRegex, "openPlayerRegex");
            Intrinsics.checkNotNullParameter(npGateSaltRegex, "npGateSaltRegex");
            Intrinsics.checkNotNullParameter(npGateFormat, "npGateFormat");
            return new DizipalConfig(aesKey, pbkdf2Iterations, encRegex, dataRmKRegex, openPlayerRegex, domainSeed, dplayerNativeEnabled, npGateSaltRegex, npGateFormat, npGateRadix, npGateBits, npGateWordIndex);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DizipalConfig)) {
                return false;
            }
            DizipalConfig dizipalConfig = (DizipalConfig) other;
            return Intrinsics.areEqual(this.aesKey, dizipalConfig.aesKey) && this.pbkdf2Iterations == dizipalConfig.pbkdf2Iterations && Intrinsics.areEqual(this.encRegex, dizipalConfig.encRegex) && Intrinsics.areEqual(this.dataRmKRegex, dizipalConfig.dataRmKRegex) && Intrinsics.areEqual(this.openPlayerRegex, dizipalConfig.openPlayerRegex) && this.domainSeed == dizipalConfig.domainSeed && this.dplayerNativeEnabled == dizipalConfig.dplayerNativeEnabled && Intrinsics.areEqual(this.npGateSaltRegex, dizipalConfig.npGateSaltRegex) && Intrinsics.areEqual(this.npGateFormat, dizipalConfig.npGateFormat) && this.npGateRadix == dizipalConfig.npGateRadix && this.npGateBits == dizipalConfig.npGateBits && this.npGateWordIndex == dizipalConfig.npGateWordIndex;
        }

        public int hashCode() {
            return (((((((((((((((((((((this.aesKey.hashCode() * 31) + Integer.hashCode(this.pbkdf2Iterations)) * 31) + this.encRegex.hashCode()) * 31) + this.dataRmKRegex.hashCode()) * 31) + this.openPlayerRegex.hashCode()) * 31) + Integer.hashCode(this.domainSeed)) * 31) + Boolean.hashCode(this.dplayerNativeEnabled)) * 31) + this.npGateSaltRegex.hashCode()) * 31) + this.npGateFormat.hashCode()) * 31) + Integer.hashCode(this.npGateRadix)) * 31) + Integer.hashCode(this.npGateBits)) * 31) + Integer.hashCode(this.npGateWordIndex);
        }

        public String toString() {
            return "DizipalConfig(aesKey=" + this.aesKey + ", pbkdf2Iterations=" + this.pbkdf2Iterations + ", encRegex=" + this.encRegex + ", dataRmKRegex=" + this.dataRmKRegex + ", openPlayerRegex=" + this.openPlayerRegex + ", domainSeed=" + this.domainSeed + ", dplayerNativeEnabled=" + this.dplayerNativeEnabled + ", npGateSaltRegex=" + this.npGateSaltRegex + ", npGateFormat=" + this.npGateFormat + ", npGateRadix=" + this.npGateRadix + ", npGateBits=" + this.npGateBits + ", npGateWordIndex=" + this.npGateWordIndex + ")";
        }

        public DizipalConfig(String aesKey, int i, String encRegex, String dataRmKRegex, String openPlayerRegex, int i2, boolean z, String npGateSaltRegex, String npGateFormat, int i3, int i4, int i5) {
            Intrinsics.checkNotNullParameter(aesKey, "aesKey");
            Intrinsics.checkNotNullParameter(encRegex, "encRegex");
            Intrinsics.checkNotNullParameter(dataRmKRegex, "dataRmKRegex");
            Intrinsics.checkNotNullParameter(openPlayerRegex, "openPlayerRegex");
            Intrinsics.checkNotNullParameter(npGateSaltRegex, "npGateSaltRegex");
            Intrinsics.checkNotNullParameter(npGateFormat, "npGateFormat");
            this.aesKey = aesKey;
            this.pbkdf2Iterations = i;
            this.encRegex = encRegex;
            this.dataRmKRegex = dataRmKRegex;
            this.openPlayerRegex = openPlayerRegex;
            this.domainSeed = i2;
            this.dplayerNativeEnabled = z;
            this.npGateSaltRegex = npGateSaltRegex;
            this.npGateFormat = npGateFormat;
            this.npGateRadix = i3;
            this.npGateBits = i4;
            this.npGateWordIndex = i5;
            this.encPattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DizipalConfig$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DizipalConfig.encPattern_delegate$lambda$0(this.f$0);
                }
            });
            this.dataRmKPattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DizipalConfig$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DizipalConfig.dataRmKPattern_delegate$lambda$0(this.f$0);
                }
            });
            this.openPlayerPattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DizipalConfig$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DizipalConfig.openPlayerPattern_delegate$lambda$0(this.f$0);
                }
            });
            this.npGateSaltPattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DizipalConfig$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DizipalConfig.npGateSaltPattern_delegate$lambda$0(this.f$0);
                }
            });
        }

        public /* synthetic */ DizipalConfig(String str, int i, String str2, String str3, String str4, int i2, boolean z, String str5, String str6, int i3, int i4, int i5, int i6, DefaultConstructorMarker defaultConstructorMarker) {
            this((i6 & 1) != 0 ? DizipalResolver.HARDCODED_AES_KEY : str, (i6 & 2) != 0 ? 999 : i, (i6 & 4) != 0 ? "\\\\?[\"']?enc\\\\?[\"']?\\s*[:=]\\s*(\\{[^}]*?\\\\?[\"']ciphertext\\\\?[\"'][^}]+?\\})" : str2, (i6 & 8) != 0 ? "data-rm-k[^>]*>([^<]+)</div>" : str3, (i6 & 16) != 0 ? "openPlayer\\s*\\(\\s*[\"']([A-Za-z0-9+/=_-]{20,})[\"']" : str4, (i6 & 32) != 0 ? 1595 : i2, (i6 & 64) != 0 ? true : z, (i6 & 128) != 0 ? "String\\.fromCharCode\\(([\\d,\\s]+)\\)" : str5, (i6 & 256) != 0 ? "{n}{salt}{clt}{salt}" : str6, (i6 & 512) != 0 ? 10 : i3, (i6 & 1024) != 0 ? 12 : i4, (i6 & 2048) != 0 ? 4 : i5);
        }

        public final String getAesKey() {
            return this.aesKey;
        }

        public final int getPbkdf2Iterations() {
            return this.pbkdf2Iterations;
        }

        public final String getEncRegex() {
            return this.encRegex;
        }

        public final String getDataRmKRegex() {
            return this.dataRmKRegex;
        }

        public final String getOpenPlayerRegex() {
            return this.openPlayerRegex;
        }

        public final int getDomainSeed() {
            return this.domainSeed;
        }

        public final boolean getDplayerNativeEnabled() {
            return this.dplayerNativeEnabled;
        }

        public final String getNpGateSaltRegex() {
            return this.npGateSaltRegex;
        }

        public final String getNpGateFormat() {
            return this.npGateFormat;
        }

        public final int getNpGateRadix() {
            return this.npGateRadix;
        }

        public final int getNpGateBits() {
            return this.npGateBits;
        }

        public final int getNpGateWordIndex() {
            return this.npGateWordIndex;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern encPattern_delegate$lambda$0(DizipalConfig dizipalConfig) {
            return Pattern.compile(dizipalConfig.encRegex);
        }

        public final Pattern getEncPattern() {
            Object value = this.encPattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern dataRmKPattern_delegate$lambda$0(DizipalConfig dizipalConfig) {
            return Pattern.compile(dizipalConfig.dataRmKRegex);
        }

        public final Pattern getDataRmKPattern() {
            Object value = this.dataRmKPattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern openPlayerPattern_delegate$lambda$0(DizipalConfig dizipalConfig) {
            return Pattern.compile(dizipalConfig.openPlayerRegex);
        }

        public final Pattern getOpenPlayerPattern() {
            Object value = this.openPlayerPattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern npGateSaltPattern_delegate$lambda$0(DizipalConfig dizipalConfig) {
            return Pattern.compile(dizipalConfig.npGateSaltRegex);
        }

        public final Pattern getNpGateSaltPattern() {
            Object value = this.npGateSaltPattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J'\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u001b\u0010\f\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u0011\u001a\u0004\b\u000e\u0010\u000fR\u001b\u0010\u0012\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u0011\u001a\u0004\b\u0013\u0010\u000f¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$RapidVidConfig;", "", "p8ShiftKey", "", "p8Regex", "scxRegex", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getP8ShiftKey", "()Ljava/lang/String;", "getP8Regex", "getScxRegex", "p8Pattern", "Ljava/util/regex/Pattern;", "getP8Pattern", "()Ljava/util/regex/Pattern;", "p8Pattern$delegate", "Lkotlin/Lazy;", "scxPattern", "getScxPattern", "scxPattern$delegate", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class RapidVidConfig {
        public static final int $stable = 8;

        /* JADX INFO: renamed from: p8Pattern$delegate, reason: from kotlin metadata */
        private final Lazy p8Pattern;
        private final String p8Regex;
        private final String p8ShiftKey;

        /* JADX INFO: renamed from: scxPattern$delegate, reason: from kotlin metadata */
        private final Lazy scxPattern;
        private final String scxRegex;

        public RapidVidConfig() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ RapidVidConfig copy$default(RapidVidConfig rapidVidConfig, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = rapidVidConfig.p8ShiftKey;
            }
            if ((i & 2) != 0) {
                str2 = rapidVidConfig.p8Regex;
            }
            if ((i & 4) != 0) {
                str3 = rapidVidConfig.scxRegex;
            }
            return rapidVidConfig.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getP8ShiftKey() {
            return this.p8ShiftKey;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getP8Regex() {
            return this.p8Regex;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getScxRegex() {
            return this.scxRegex;
        }

        public final RapidVidConfig copy(String p8ShiftKey, String p8Regex, String scxRegex) {
            Intrinsics.checkNotNullParameter(p8ShiftKey, "p8ShiftKey");
            Intrinsics.checkNotNullParameter(p8Regex, "p8Regex");
            Intrinsics.checkNotNullParameter(scxRegex, "scxRegex");
            return new RapidVidConfig(p8ShiftKey, p8Regex, scxRegex);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RapidVidConfig)) {
                return false;
            }
            RapidVidConfig rapidVidConfig = (RapidVidConfig) other;
            return Intrinsics.areEqual(this.p8ShiftKey, rapidVidConfig.p8ShiftKey) && Intrinsics.areEqual(this.p8Regex, rapidVidConfig.p8Regex) && Intrinsics.areEqual(this.scxRegex, rapidVidConfig.scxRegex);
        }

        public int hashCode() {
            return (((this.p8ShiftKey.hashCode() * 31) + this.p8Regex.hashCode()) * 31) + this.scxRegex.hashCode();
        }

        public String toString() {
            return "RapidVidConfig(p8ShiftKey=" + this.p8ShiftKey + ", p8Regex=" + this.p8Regex + ", scxRegex=" + this.scxRegex + ")";
        }

        public RapidVidConfig(String p8ShiftKey, String p8Regex, String scxRegex) {
            Intrinsics.checkNotNullParameter(p8ShiftKey, "p8ShiftKey");
            Intrinsics.checkNotNullParameter(p8Regex, "p8Regex");
            Intrinsics.checkNotNullParameter(scxRegex, "scxRegex");
            this.p8ShiftKey = p8ShiftKey;
            this.p8Regex = p8Regex;
            this.scxRegex = scxRegex;
            this.p8Pattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$RapidVidConfig$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.RapidVidConfig.p8Pattern_delegate$lambda$0(this.f$0);
                }
            });
            this.scxPattern = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$RapidVidConfig$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.RapidVidConfig.scxPattern_delegate$lambda$0(this.f$0);
                }
            });
        }

        public /* synthetic */ RapidVidConfig(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? "K9L" : str, (i & 2) != 0 ? "(?:window\\.)?_p8\\s*=\\s*['\"]([^'\"]+)['\"]" : str2, (i & 4) != 0 ? "\"t\"\\s*:\\s*\\[\\s*\"([^\"]{16,})" : str3);
        }

        public final String getP8ShiftKey() {
            return this.p8ShiftKey;
        }

        public final String getP8Regex() {
            return this.p8Regex;
        }

        public final String getScxRegex() {
            return this.scxRegex;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern p8Pattern_delegate$lambda$0(RapidVidConfig rapidVidConfig) {
            return Pattern.compile(rapidVidConfig.p8Regex);
        }

        public final Pattern getP8Pattern() {
            Object value = this.p8Pattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Pattern scxPattern_delegate$lambda$0(RapidVidConfig rapidVidConfig) {
            return Pattern.compile(rapidVidConfig.scxRegex);
        }

        public final Pattern getScxPattern() {
            Object value = this.scxPattern.getValue();
            Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
            return (Pattern) value;
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J'\u0010\u001b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020 HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\tR\u001b\u0010\f\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u0011\u001a\u0004\b\u000e\u0010\u000fR\u001b\u0010\u0012\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u0011\u001a\u0004\b\u0013\u0010\u000fR\u001b\u0010\u0015\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u0017\u0010\u0011\u001a\u0004\b\u0016\u0010\u000f¨\u0006\""}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$PilavyerConfig;", "", "dataPvRegex", "", "scriptSrcRegex", "playerJsonRegex", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getDataPvRegex", "()Ljava/lang/String;", "getScriptSrcRegex", "getPlayerJsonRegex", "dataPvRegexObj", "Lkotlin/text/Regex;", "getDataPvRegexObj", "()Lkotlin/text/Regex;", "dataPvRegexObj$delegate", "Lkotlin/Lazy;", "scriptSrcRegexObj", "getScriptSrcRegexObj", "scriptSrcRegexObj$delegate", "playerJsonRegexObj", "getPlayerJsonRegexObj", "playerJsonRegexObj$delegate", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class PilavyerConfig {
        public static final int $stable = 8;
        private final String dataPvRegex;

        /* JADX INFO: renamed from: dataPvRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy dataPvRegexObj;
        private final String playerJsonRegex;

        /* JADX INFO: renamed from: playerJsonRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy playerJsonRegexObj;
        private final String scriptSrcRegex;

        /* JADX INFO: renamed from: scriptSrcRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy scriptSrcRegexObj;

        public PilavyerConfig() {
            this(null, null, null, 7, null);
        }

        public static /* synthetic */ PilavyerConfig copy$default(PilavyerConfig pilavyerConfig, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = pilavyerConfig.dataPvRegex;
            }
            if ((i & 2) != 0) {
                str2 = pilavyerConfig.scriptSrcRegex;
            }
            if ((i & 4) != 0) {
                str3 = pilavyerConfig.playerJsonRegex;
            }
            return pilavyerConfig.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getDataPvRegex() {
            return this.dataPvRegex;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getScriptSrcRegex() {
            return this.scriptSrcRegex;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPlayerJsonRegex() {
            return this.playerJsonRegex;
        }

        public final PilavyerConfig copy(String dataPvRegex, String scriptSrcRegex, String playerJsonRegex) {
            Intrinsics.checkNotNullParameter(dataPvRegex, "dataPvRegex");
            Intrinsics.checkNotNullParameter(scriptSrcRegex, "scriptSrcRegex");
            Intrinsics.checkNotNullParameter(playerJsonRegex, "playerJsonRegex");
            return new PilavyerConfig(dataPvRegex, scriptSrcRegex, playerJsonRegex);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PilavyerConfig)) {
                return false;
            }
            PilavyerConfig pilavyerConfig = (PilavyerConfig) other;
            return Intrinsics.areEqual(this.dataPvRegex, pilavyerConfig.dataPvRegex) && Intrinsics.areEqual(this.scriptSrcRegex, pilavyerConfig.scriptSrcRegex) && Intrinsics.areEqual(this.playerJsonRegex, pilavyerConfig.playerJsonRegex);
        }

        public int hashCode() {
            return (((this.dataPvRegex.hashCode() * 31) + this.scriptSrcRegex.hashCode()) * 31) + this.playerJsonRegex.hashCode();
        }

        public String toString() {
            return "PilavyerConfig(dataPvRegex=" + this.dataPvRegex + ", scriptSrcRegex=" + this.scriptSrcRegex + ", playerJsonRegex=" + this.playerJsonRegex + ")";
        }

        public PilavyerConfig(String dataPvRegex, String scriptSrcRegex, String playerJsonRegex) {
            Intrinsics.checkNotNullParameter(dataPvRegex, "dataPvRegex");
            Intrinsics.checkNotNullParameter(scriptSrcRegex, "scriptSrcRegex");
            Intrinsics.checkNotNullParameter(playerJsonRegex, "playerJsonRegex");
            this.dataPvRegex = dataPvRegex;
            this.scriptSrcRegex = scriptSrcRegex;
            this.playerJsonRegex = playerJsonRegex;
            this.dataPvRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$PilavyerConfig$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.PilavyerConfig.dataPvRegexObj_delegate$lambda$0(this.f$0);
                }
            });
            this.scriptSrcRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$PilavyerConfig$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.PilavyerConfig.scriptSrcRegexObj_delegate$lambda$0(this.f$0);
                }
            });
            this.playerJsonRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$PilavyerConfig$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.PilavyerConfig.playerJsonRegexObj_delegate$lambda$0(this.f$0);
                }
            });
        }

        public /* synthetic */ PilavyerConfig(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? "data-pv\\s*=\\s*[\"']([^\"']+)[\"']" : str, (i & 2) != 0 ? "<script[^>]+src\\s*=\\s*[\"']([^\"']*(?:assets/js/core\\.js|assets/js/s\\.php|e/c\\.js)[^\"']*)[\"']" : str2, (i & 4) != 0 ? "window\\.__PLAYER__\\s*=\\s*(\\{.+?\\});" : str3);
        }

        public final String getDataPvRegex() {
            return this.dataPvRegex;
        }

        public final String getScriptSrcRegex() {
            return this.scriptSrcRegex;
        }

        public final String getPlayerJsonRegex() {
            return this.playerJsonRegex;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex dataPvRegexObj_delegate$lambda$0(PilavyerConfig pilavyerConfig) {
            return new Regex(pilavyerConfig.dataPvRegex, RegexOption.IGNORE_CASE);
        }

        public final Regex getDataPvRegexObj() {
            return (Regex) this.dataPvRegexObj.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex scriptSrcRegexObj_delegate$lambda$0(PilavyerConfig pilavyerConfig) {
            return new Regex(pilavyerConfig.scriptSrcRegex, RegexOption.IGNORE_CASE);
        }

        public final Regex getScriptSrcRegexObj() {
            return (Regex) this.scriptSrcRegexObj.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex playerJsonRegexObj_delegate$lambda$0(PilavyerConfig pilavyerConfig) {
            return new Regex(pilavyerConfig.playerJsonRegex, RegexOption.DOT_MATCHES_ALL);
        }

        public final Regex getPlayerJsonRegexObj() {
            return (Regex) this.playerJsonRegexObj.getValue();
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B_\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0004\u0012\b\b\u0002\u0010\b\u001a\u00020\t\u0012\b\b\u0002\u0010\n\u001a\u00020\t\u0012\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0003¢\u0006\u0004\b\r\u0010\u000eJ\u000f\u0010\"\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010#\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0004HÆ\u0003J\t\u0010%\u001a\u00020\u0004HÆ\u0003J\t\u0010&\u001a\u00020\tHÆ\u0003J\t\u0010'\u001a\u00020\tHÆ\u0003J\u000f\u0010(\u001a\b\u0012\u0004\u0012\u00020\f0\u0003HÆ\u0003Ja\u0010)\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00042\b\b\u0002\u0010\u0007\u001a\u00020\u00042\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\t2\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0003HÆ\u0001J\u0013\u0010*\u001a\u00020+2\b\u0010,\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010-\u001a\u00020\tHÖ\u0001J\t\u0010.\u001a\u00020\u0004HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0013R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0016R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u001b\u0010\u0019\u001a\u00020\u001a8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u001d\u0010\u001e\u001a\u0004\b\u001b\u0010\u001cR\u001b\u0010\u001f\u001a\u00020\u001a8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b!\u0010\u001e\u001a\u0004\b \u0010\u001c¨\u0006/"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$CloseLoadConfig;", "", "embedHostKeywords", "", "", "pageDomains", "pageIframeRegex", "dcHelloRegex", "shiftMod", "", "shiftOffset", "pipelines", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;", "<init>", "(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)V", "getEmbedHostKeywords", "()Ljava/util/List;", "getPageDomains", "getPageIframeRegex", "()Ljava/lang/String;", "getDcHelloRegex", "getShiftMod", "()I", "getShiftOffset", "getPipelines", "pageIframeRegexObj", "Lkotlin/text/Regex;", "getPageIframeRegexObj", "()Lkotlin/text/Regex;", "pageIframeRegexObj$delegate", "Lkotlin/Lazy;", "dcHelloRegexObj", "getDcHelloRegexObj", "dcHelloRegexObj$delegate", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class CloseLoadConfig {
        public static final int $stable = 8;
        private final String dcHelloRegex;

        /* JADX INFO: renamed from: dcHelloRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy dcHelloRegexObj;
        private final List<String> embedHostKeywords;
        private final List<String> pageDomains;
        private final String pageIframeRegex;

        /* JADX INFO: renamed from: pageIframeRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy pageIframeRegexObj;
        private final List<DeclarativeRecipeEngine.RecipePipeline> pipelines;
        private final int shiftMod;
        private final int shiftOffset;

        public CloseLoadConfig() {
            this(null, null, null, null, 0, 0, null, 127, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ CloseLoadConfig copy$default(CloseLoadConfig closeLoadConfig, List list, List list2, String str, String str2, int i, int i2, List list3, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                list = closeLoadConfig.embedHostKeywords;
            }
            if ((i3 & 2) != 0) {
                list2 = closeLoadConfig.pageDomains;
            }
            if ((i3 & 4) != 0) {
                str = closeLoadConfig.pageIframeRegex;
            }
            if ((i3 & 8) != 0) {
                str2 = closeLoadConfig.dcHelloRegex;
            }
            if ((i3 & 16) != 0) {
                i = closeLoadConfig.shiftMod;
            }
            if ((i3 & 32) != 0) {
                i2 = closeLoadConfig.shiftOffset;
            }
            if ((i3 & 64) != 0) {
                list3 = closeLoadConfig.pipelines;
            }
            int i4 = i2;
            List list4 = list3;
            int i5 = i;
            String str3 = str;
            return closeLoadConfig.copy(list, list2, str3, str2, i5, i4, list4);
        }

        public final List<String> component1() {
            return this.embedHostKeywords;
        }

        public final List<String> component2() {
            return this.pageDomains;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPageIframeRegex() {
            return this.pageIframeRegex;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDcHelloRegex() {
            return this.dcHelloRegex;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getShiftMod() {
            return this.shiftMod;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final int getShiftOffset() {
            return this.shiftOffset;
        }

        public final List<DeclarativeRecipeEngine.RecipePipeline> component7() {
            return this.pipelines;
        }

        public final CloseLoadConfig copy(List<String> embedHostKeywords, List<String> pageDomains, String pageIframeRegex, String dcHelloRegex, int shiftMod, int shiftOffset, List<DeclarativeRecipeEngine.RecipePipeline> pipelines) {
            Intrinsics.checkNotNullParameter(embedHostKeywords, "embedHostKeywords");
            Intrinsics.checkNotNullParameter(pageDomains, "pageDomains");
            Intrinsics.checkNotNullParameter(pageIframeRegex, "pageIframeRegex");
            Intrinsics.checkNotNullParameter(dcHelloRegex, "dcHelloRegex");
            Intrinsics.checkNotNullParameter(pipelines, "pipelines");
            return new CloseLoadConfig(embedHostKeywords, pageDomains, pageIframeRegex, dcHelloRegex, shiftMod, shiftOffset, pipelines);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CloseLoadConfig)) {
                return false;
            }
            CloseLoadConfig closeLoadConfig = (CloseLoadConfig) other;
            return Intrinsics.areEqual(this.embedHostKeywords, closeLoadConfig.embedHostKeywords) && Intrinsics.areEqual(this.pageDomains, closeLoadConfig.pageDomains) && Intrinsics.areEqual(this.pageIframeRegex, closeLoadConfig.pageIframeRegex) && Intrinsics.areEqual(this.dcHelloRegex, closeLoadConfig.dcHelloRegex) && this.shiftMod == closeLoadConfig.shiftMod && this.shiftOffset == closeLoadConfig.shiftOffset && Intrinsics.areEqual(this.pipelines, closeLoadConfig.pipelines);
        }

        public int hashCode() {
            return (((((((((((this.embedHostKeywords.hashCode() * 31) + this.pageDomains.hashCode()) * 31) + this.pageIframeRegex.hashCode()) * 31) + this.dcHelloRegex.hashCode()) * 31) + Integer.hashCode(this.shiftMod)) * 31) + Integer.hashCode(this.shiftOffset)) * 31) + this.pipelines.hashCode();
        }

        public String toString() {
            return "CloseLoadConfig(embedHostKeywords=" + this.embedHostKeywords + ", pageDomains=" + this.pageDomains + ", pageIframeRegex=" + this.pageIframeRegex + ", dcHelloRegex=" + this.dcHelloRegex + ", shiftMod=" + this.shiftMod + ", shiftOffset=" + this.shiftOffset + ", pipelines=" + this.pipelines + ")";
        }

        public CloseLoadConfig(List<String> embedHostKeywords, List<String> pageDomains, String pageIframeRegex, String dcHelloRegex, int i, int i2, List<DeclarativeRecipeEngine.RecipePipeline> pipelines) {
            Intrinsics.checkNotNullParameter(embedHostKeywords, "embedHostKeywords");
            Intrinsics.checkNotNullParameter(pageDomains, "pageDomains");
            Intrinsics.checkNotNullParameter(pageIframeRegex, "pageIframeRegex");
            Intrinsics.checkNotNullParameter(dcHelloRegex, "dcHelloRegex");
            Intrinsics.checkNotNullParameter(pipelines, "pipelines");
            this.embedHostKeywords = embedHostKeywords;
            this.pageDomains = pageDomains;
            this.pageIframeRegex = pageIframeRegex;
            this.dcHelloRegex = dcHelloRegex;
            this.shiftMod = i;
            this.shiftOffset = i2;
            this.pipelines = pipelines;
            this.pageIframeRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.CloseLoadConfig.pageIframeRegexObj_delegate$lambda$0(this.f$0);
                }
            });
            this.dcHelloRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$CloseLoadConfig$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.CloseLoadConfig.dcHelloRegexObj_delegate$lambda$0(this.f$0);
                }
            });
        }

        public /* synthetic */ CloseLoadConfig(List list, List list2, String str, String str2, int i, int i2, List list3, int i3, DefaultConstructorMarker defaultConstructorMarker) {
            this((i3 & 1) != 0 ? CollectionsKt.listOf((Object[]) new String[]{"closeload.", "closeload.filmmakinesi."}) : list, (i3 & 2) != 0 ? CollectionsKt.listOf("filmmakinesi.") : list2, (i3 & 4) != 0 ? "(?:data-src|data-embed|data-url|src)\\s*=\\s*[\"']((?:https?:)?//[^\"']*(?:closeload|/video/embed/)[^\"']*)[\"']" : str, (i3 & 8) != 0 ? "(?:dc_hello|getSC|atob)\\s*\\(\\s*[\"']([A-Za-z0-9+/=_-]{20,})[\"']\\s*\\)" : str2, (i3 & 16) != 0 ? 3997569 : i, (i3 & 32) != 0 ? 5 : i2, (i3 & 64) != 0 ? CollectionsKt.emptyList() : list3);
        }

        public final List<String> getEmbedHostKeywords() {
            return this.embedHostKeywords;
        }

        public final List<String> getPageDomains() {
            return this.pageDomains;
        }

        public final String getPageIframeRegex() {
            return this.pageIframeRegex;
        }

        public final String getDcHelloRegex() {
            return this.dcHelloRegex;
        }

        public final int getShiftMod() {
            return this.shiftMod;
        }

        public final int getShiftOffset() {
            return this.shiftOffset;
        }

        public final List<DeclarativeRecipeEngine.RecipePipeline> getPipelines() {
            return this.pipelines;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex pageIframeRegexObj_delegate$lambda$0(CloseLoadConfig closeLoadConfig) {
            return new Regex(closeLoadConfig.pageIframeRegex, RegexOption.IGNORE_CASE);
        }

        public final Regex getPageIframeRegexObj() {
            return (Regex) this.pageIframeRegexObj.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex dcHelloRegexObj_delegate$lambda$0(CloseLoadConfig closeLoadConfig) {
            return new Regex(closeLoadConfig.dcHelloRegex, RegexOption.IGNORE_CASE);
        }

        public final Regex getDcHelloRegexObj() {
            return (Regex) this.dcHelloRegexObj.getValue();
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BG\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\b\u0010\tJ\u000f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003JI\u0010\u0013\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0004HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000b¨\u0006\u001a"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$BrowserRulesConfig;", "", "extraAdSkipSelectors", "", "", "extraTopFrameGateSelectors", "extraBlockedHosts", "autoActivateIframeHosts", "<init>", "(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V", "getExtraAdSkipSelectors", "()Ljava/util/List;", "getExtraTopFrameGateSelectors", "getExtraBlockedHosts", "getAutoActivateIframeHosts", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class BrowserRulesConfig {
        public static final int $stable = 8;
        private final List<String> autoActivateIframeHosts;
        private final List<String> extraAdSkipSelectors;
        private final List<String> extraBlockedHosts;
        private final List<String> extraTopFrameGateSelectors;

        public BrowserRulesConfig() {
            this(null, null, null, null, 15, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ BrowserRulesConfig copy$default(BrowserRulesConfig browserRulesConfig, List list, List list2, List list3, List list4, int i, Object obj) {
            if ((i & 1) != 0) {
                list = browserRulesConfig.extraAdSkipSelectors;
            }
            if ((i & 2) != 0) {
                list2 = browserRulesConfig.extraTopFrameGateSelectors;
            }
            if ((i & 4) != 0) {
                list3 = browserRulesConfig.extraBlockedHosts;
            }
            if ((i & 8) != 0) {
                list4 = browserRulesConfig.autoActivateIframeHosts;
            }
            return browserRulesConfig.copy(list, list2, list3, list4);
        }

        public final List<String> component1() {
            return this.extraAdSkipSelectors;
        }

        public final List<String> component2() {
            return this.extraTopFrameGateSelectors;
        }

        public final List<String> component3() {
            return this.extraBlockedHosts;
        }

        public final List<String> component4() {
            return this.autoActivateIframeHosts;
        }

        public final BrowserRulesConfig copy(List<String> extraAdSkipSelectors, List<String> extraTopFrameGateSelectors, List<String> extraBlockedHosts, List<String> autoActivateIframeHosts) {
            Intrinsics.checkNotNullParameter(extraAdSkipSelectors, "extraAdSkipSelectors");
            Intrinsics.checkNotNullParameter(extraTopFrameGateSelectors, "extraTopFrameGateSelectors");
            Intrinsics.checkNotNullParameter(extraBlockedHosts, "extraBlockedHosts");
            Intrinsics.checkNotNullParameter(autoActivateIframeHosts, "autoActivateIframeHosts");
            return new BrowserRulesConfig(extraAdSkipSelectors, extraTopFrameGateSelectors, extraBlockedHosts, autoActivateIframeHosts);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof BrowserRulesConfig)) {
                return false;
            }
            BrowserRulesConfig browserRulesConfig = (BrowserRulesConfig) other;
            return Intrinsics.areEqual(this.extraAdSkipSelectors, browserRulesConfig.extraAdSkipSelectors) && Intrinsics.areEqual(this.extraTopFrameGateSelectors, browserRulesConfig.extraTopFrameGateSelectors) && Intrinsics.areEqual(this.extraBlockedHosts, browserRulesConfig.extraBlockedHosts) && Intrinsics.areEqual(this.autoActivateIframeHosts, browserRulesConfig.autoActivateIframeHosts);
        }

        public int hashCode() {
            return (((((this.extraAdSkipSelectors.hashCode() * 31) + this.extraTopFrameGateSelectors.hashCode()) * 31) + this.extraBlockedHosts.hashCode()) * 31) + this.autoActivateIframeHosts.hashCode();
        }

        public String toString() {
            return "BrowserRulesConfig(extraAdSkipSelectors=" + this.extraAdSkipSelectors + ", extraTopFrameGateSelectors=" + this.extraTopFrameGateSelectors + ", extraBlockedHosts=" + this.extraBlockedHosts + ", autoActivateIframeHosts=" + this.autoActivateIframeHosts + ")";
        }

        public BrowserRulesConfig(List<String> extraAdSkipSelectors, List<String> extraTopFrameGateSelectors, List<String> extraBlockedHosts, List<String> autoActivateIframeHosts) {
            Intrinsics.checkNotNullParameter(extraAdSkipSelectors, "extraAdSkipSelectors");
            Intrinsics.checkNotNullParameter(extraTopFrameGateSelectors, "extraTopFrameGateSelectors");
            Intrinsics.checkNotNullParameter(extraBlockedHosts, "extraBlockedHosts");
            Intrinsics.checkNotNullParameter(autoActivateIframeHosts, "autoActivateIframeHosts");
            this.extraAdSkipSelectors = extraAdSkipSelectors;
            this.extraTopFrameGateSelectors = extraTopFrameGateSelectors;
            this.extraBlockedHosts = extraBlockedHosts;
            this.autoActivateIframeHosts = autoActivateIframeHosts;
        }

        public /* synthetic */ BrowserRulesConfig(List list, List list2, List list3, List list4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? CollectionsKt.emptyList() : list, (i & 2) != 0 ? CollectionsKt.emptyList() : list2, (i & 4) != 0 ? CollectionsKt.emptyList() : list3, (i & 8) != 0 ? CollectionsKt.listOf("closeload.filmmakinesi.") : list4);
        }

        public final List<String> getExtraAdSkipSelectors() {
            return this.extraAdSkipSelectors;
        }

        public final List<String> getExtraTopFrameGateSelectors() {
            return this.extraTopFrameGateSelectors;
        }

        public final List<String> getExtraBlockedHosts() {
            return this.extraBlockedHosts;
        }

        public final List<String> getAutoActivateIframeHosts() {
            return this.autoActivateIframeHosts;
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u000e\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0004¢\u0006\u0004\b\u0007\u0010\bJ\u000f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0004HÆ\u0003J3\u0010\u0011\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0004HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0004HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;", "", "gateParamKeys", "", "", "extraSubtitleKeywords", "refererStrategy", "<init>", "(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V", "getGateParamKeys", "()Ljava/util/List;", "getExtraSubtitleKeywords", "getRefererStrategy", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SubtitleRulesConfig {
        public static final int $stable = 8;
        private final List<String> extraSubtitleKeywords;
        private final List<String> gateParamKeys;
        private final String refererStrategy;

        public SubtitleRulesConfig() {
            this(null, null, null, 7, null);
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SubtitleRulesConfig copy$default(SubtitleRulesConfig subtitleRulesConfig, List list, List list2, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                list = subtitleRulesConfig.gateParamKeys;
            }
            if ((i & 2) != 0) {
                list2 = subtitleRulesConfig.extraSubtitleKeywords;
            }
            if ((i & 4) != 0) {
                str = subtitleRulesConfig.refererStrategy;
            }
            return subtitleRulesConfig.copy(list, list2, str);
        }

        public final List<String> component1() {
            return this.gateParamKeys;
        }

        public final List<String> component2() {
            return this.extraSubtitleKeywords;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getRefererStrategy() {
            return this.refererStrategy;
        }

        public final SubtitleRulesConfig copy(List<String> gateParamKeys, List<String> extraSubtitleKeywords, String refererStrategy) {
            Intrinsics.checkNotNullParameter(gateParamKeys, "gateParamKeys");
            Intrinsics.checkNotNullParameter(extraSubtitleKeywords, "extraSubtitleKeywords");
            Intrinsics.checkNotNullParameter(refererStrategy, "refererStrategy");
            return new SubtitleRulesConfig(gateParamKeys, extraSubtitleKeywords, refererStrategy);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SubtitleRulesConfig)) {
                return false;
            }
            SubtitleRulesConfig subtitleRulesConfig = (SubtitleRulesConfig) other;
            return Intrinsics.areEqual(this.gateParamKeys, subtitleRulesConfig.gateParamKeys) && Intrinsics.areEqual(this.extraSubtitleKeywords, subtitleRulesConfig.extraSubtitleKeywords) && Intrinsics.areEqual(this.refererStrategy, subtitleRulesConfig.refererStrategy);
        }

        public int hashCode() {
            return (((this.gateParamKeys.hashCode() * 31) + this.extraSubtitleKeywords.hashCode()) * 31) + this.refererStrategy.hashCode();
        }

        public String toString() {
            return "SubtitleRulesConfig(gateParamKeys=" + this.gateParamKeys + ", extraSubtitleKeywords=" + this.extraSubtitleKeywords + ", refererStrategy=" + this.refererStrategy + ")";
        }

        public SubtitleRulesConfig(List<String> gateParamKeys, List<String> extraSubtitleKeywords, String refererStrategy) {
            Intrinsics.checkNotNullParameter(gateParamKeys, "gateParamKeys");
            Intrinsics.checkNotNullParameter(extraSubtitleKeywords, "extraSubtitleKeywords");
            Intrinsics.checkNotNullParameter(refererStrategy, "refererStrategy");
            this.gateParamKeys = gateParamKeys;
            this.extraSubtitleKeywords = extraSubtitleKeywords;
            this.refererStrategy = refererStrategy;
        }

        public /* synthetic */ SubtitleRulesConfig(List list, List list2, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? CollectionsKt.listOf((Object[]) new String[]{"p", "token", "gate", "sig", "key", "auth", "t"}) : list, (i & 2) != 0 ? CollectionsKt.listOf((Object[]) new String[]{"nsub.php", "sub.php", "subtitle.php", "captions.php", "/subtitles/", "/subtitle/"}) : list2, (i & 4) != 0 ? "origin_first" : str);
        }

        public final List<String> getGateParamKeys() {
            return this.gateParamKeys;
        }

        public final List<String> getExtraSubtitleKeywords() {
            return this.extraSubtitleKeywords;
        }

        public final String getRefererStrategy() {
            return this.refererStrategy;
        }
    }

    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\b\u0003\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\r\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Bq\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t\u0012\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0005\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000e\u0010\u000fJ\u0010\u0010$\u001a\u00020%2\b\u0010&\u001a\u0004\u0018\u00010\u0003J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\u000f\u0010(\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003J\u000f\u0010,\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0005HÆ\u0003J\t\u0010-\u001a\u00020\u0003HÆ\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jw\u0010/\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t2\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\u00052\b\b\u0002\u0010\f\u001a\u00020\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u00100\u001a\u00020%2\b\u00101\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00102\u001a\u000203HÖ\u0001J\t\u00104\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0011R\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0017\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0013R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0011R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0011R\u001d\u0010\u001b\u001a\u0004\u0018\u00010\u001c8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u001f\u0010 \u001a\u0004\b\u001d\u0010\u001eR\u001d\u0010!\u001a\u0004\u0018\u00010\u001c8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b#\u0010 \u001a\u0004\b\"\u0010\u001e¨\u00065"}, d2 = {"Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;", "", "id", "", "domains", "", "iframeRegex", "streamRegex", "headers", "", "steps", "Lcom/gunes/tv/DeclarativeRecipeEngine$RecipeStep;", "resultVar", "refererVar", "<init>", "(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getDomains", "()Ljava/util/List;", "getIframeRegex", "getStreamRegex", "getHeaders", "()Ljava/util/Map;", "getSteps", "getResultVar", "getRefererVar", "iframeRegexObj", "Lkotlin/text/Regex;", "getIframeRegexObj", "()Lkotlin/text/Regex;", "iframeRegexObj$delegate", "Lkotlin/Lazy;", "streamRegexObj", "getStreamRegexObj", "streamRegexObj$delegate", "matches", "", ImagesContract.URL, "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class DynamicSiteRecipe {
        public static final int $stable = 8;
        private final List<String> domains;
        private final Map<String, String> headers;
        private final String id;
        private final String iframeRegex;

        /* JADX INFO: renamed from: iframeRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy iframeRegexObj;
        private final String refererVar;
        private final String resultVar;
        private final List<DeclarativeRecipeEngine.RecipeStep> steps;
        private final String streamRegex;

        /* JADX INFO: renamed from: streamRegexObj$delegate, reason: from kotlin metadata */
        private final Lazy streamRegexObj;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ DynamicSiteRecipe copy$default(DynamicSiteRecipe dynamicSiteRecipe, String str, List list, String str2, String str3, Map map, List list2, String str4, String str5, int i, Object obj) {
            if ((i & 1) != 0) {
                str = dynamicSiteRecipe.id;
            }
            if ((i & 2) != 0) {
                list = dynamicSiteRecipe.domains;
            }
            if ((i & 4) != 0) {
                str2 = dynamicSiteRecipe.iframeRegex;
            }
            if ((i & 8) != 0) {
                str3 = dynamicSiteRecipe.streamRegex;
            }
            if ((i & 16) != 0) {
                map = dynamicSiteRecipe.headers;
            }
            if ((i & 32) != 0) {
                list2 = dynamicSiteRecipe.steps;
            }
            if ((i & 64) != 0) {
                str4 = dynamicSiteRecipe.resultVar;
            }
            if ((i & 128) != 0) {
                str5 = dynamicSiteRecipe.refererVar;
            }
            String str6 = str4;
            String str7 = str5;
            Map map2 = map;
            List list3 = list2;
            return dynamicSiteRecipe.copy(str, list, str2, str3, map2, list3, str6, str7);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        public final List<String> component2() {
            return this.domains;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getIframeRegex() {
            return this.iframeRegex;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getStreamRegex() {
            return this.streamRegex;
        }

        public final Map<String, String> component5() {
            return this.headers;
        }

        public final List<DeclarativeRecipeEngine.RecipeStep> component6() {
            return this.steps;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getResultVar() {
            return this.resultVar;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getRefererVar() {
            return this.refererVar;
        }

        public final DynamicSiteRecipe copy(String id, List<String> domains, String iframeRegex, String streamRegex, Map<String, String> headers, List<DeclarativeRecipeEngine.RecipeStep> steps, String resultVar, String refererVar) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(domains, "domains");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(steps, "steps");
            Intrinsics.checkNotNullParameter(resultVar, "resultVar");
            return new DynamicSiteRecipe(id, domains, iframeRegex, streamRegex, headers, steps, resultVar, refererVar);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DynamicSiteRecipe)) {
                return false;
            }
            DynamicSiteRecipe dynamicSiteRecipe = (DynamicSiteRecipe) other;
            return Intrinsics.areEqual(this.id, dynamicSiteRecipe.id) && Intrinsics.areEqual(this.domains, dynamicSiteRecipe.domains) && Intrinsics.areEqual(this.iframeRegex, dynamicSiteRecipe.iframeRegex) && Intrinsics.areEqual(this.streamRegex, dynamicSiteRecipe.streamRegex) && Intrinsics.areEqual(this.headers, dynamicSiteRecipe.headers) && Intrinsics.areEqual(this.steps, dynamicSiteRecipe.steps) && Intrinsics.areEqual(this.resultVar, dynamicSiteRecipe.resultVar) && Intrinsics.areEqual(this.refererVar, dynamicSiteRecipe.refererVar);
        }

        public int hashCode() {
            int iHashCode = ((this.id.hashCode() * 31) + this.domains.hashCode()) * 31;
            String str = this.iframeRegex;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.streamRegex;
            int iHashCode3 = (((((((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + this.headers.hashCode()) * 31) + this.steps.hashCode()) * 31) + this.resultVar.hashCode()) * 31;
            String str3 = this.refererVar;
            return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
        }

        public String toString() {
            return "DynamicSiteRecipe(id=" + this.id + ", domains=" + this.domains + ", iframeRegex=" + this.iframeRegex + ", streamRegex=" + this.streamRegex + ", headers=" + this.headers + ", steps=" + this.steps + ", resultVar=" + this.resultVar + ", refererVar=" + this.refererVar + ")";
        }

        public DynamicSiteRecipe(String id, List<String> domains, String str, String str2, Map<String, String> headers, List<DeclarativeRecipeEngine.RecipeStep> steps, String resultVar, String str3) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(domains, "domains");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(steps, "steps");
            Intrinsics.checkNotNullParameter(resultVar, "resultVar");
            this.id = id;
            this.domains = domains;
            this.iframeRegex = str;
            this.streamRegex = str2;
            this.headers = headers;
            this.steps = steps;
            this.resultVar = resultVar;
            this.refererVar = str3;
            this.iframeRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DynamicSiteRecipe.iframeRegexObj_delegate$lambda$0(this.f$0);
                }
            });
            this.streamRegexObj = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.RemoteResolverManager$DynamicSiteRecipe$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return RemoteResolverManager.DynamicSiteRecipe.streamRegexObj_delegate$lambda$0(this.f$0);
                }
            });
        }

        public final String getId() {
            return this.id;
        }

        public final List<String> getDomains() {
            return this.domains;
        }

        public final String getIframeRegex() {
            return this.iframeRegex;
        }

        public final String getStreamRegex() {
            return this.streamRegex;
        }

        public /* synthetic */ DynamicSiteRecipe(String str, List list, String str2, String str3, Map map, List list2, String str4, String str5, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, list, (i & 4) != 0 ? null : str2, (i & 8) != 0 ? null : str3, (i & 16) != 0 ? MapsKt.emptyMap() : map, (i & 32) != 0 ? CollectionsKt.emptyList() : list2, (i & 64) != 0 ? "stream_url" : str4, (i & 128) != 0 ? null : str5);
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final List<DeclarativeRecipeEngine.RecipeStep> getSteps() {
            return this.steps;
        }

        public final String getResultVar() {
            return this.resultVar;
        }

        public final String getRefererVar() {
            return this.refererVar;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex iframeRegexObj_delegate$lambda$0(DynamicSiteRecipe dynamicSiteRecipe) {
            String str = dynamicSiteRecipe.iframeRegex;
            if (str != null) {
                return new Regex(str, RegexOption.IGNORE_CASE);
            }
            return null;
        }

        public final Regex getIframeRegexObj() {
            return (Regex) this.iframeRegexObj.getValue();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Regex streamRegexObj_delegate$lambda$0(DynamicSiteRecipe dynamicSiteRecipe) {
            String str = dynamicSiteRecipe.streamRegex;
            if (str != null) {
                return new Regex(str, RegexOption.IGNORE_CASE);
            }
            return null;
        }

        public final Regex getStreamRegexObj() {
            return (Regex) this.streamRegexObj.getValue();
        }

        public final boolean matches(String url) {
            String str = url;
            if (str != null && !StringsKt.isBlank(str)) {
                String lowerCase = url.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                List<String> list = this.domains;
                if ((list instanceof Collection) && list.isEmpty()) {
                    return false;
                }
                Iterator<T> it = list.iterator();
                while (it.hasNext()) {
                    String lowerCase2 = ((String) it.next()).toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) lowerCase2, false, 2, (Object) null)) {
                        return true;
                    }
                }
            }
            return false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static {
        String str = null;
        dizipalConfig = new DizipalConfig(null, 0, str, null, null, 0, false, null, null, 0, 0, 0, 4095, null);
        rapidVidConfig = new RapidVidConfig(null, str, null == true ? 1 : 0, 7, null);
        pilavyerConfig = new PilavyerConfig(str, null == true ? 1 : 0, null, 7, null);
        Object[] objArr = null == true ? 1 : 0;
        Object[] objArr2 = null == true ? 1 : 0;
        closeLoadConfig = new CloseLoadConfig(objArr, null == true ? 1 : 0, null, objArr2, 0, 0, null, 127, null);
        domainSeeds = MapsKt.mapOf(TuplesKt.to("dizipal.com", 1595));
        List list = null;
        List list2 = null;
        browserRules = new BrowserRulesConfig(null, list, list2, null, 15, null == true ? 1 : 0);
        subtitleRules = new SubtitleRulesConfig(list, list2, null == true ? 1 : 0, 7, null == true ? 1 : 0);
        dynamicSites = CollectionsKt.emptyList();
        $stable = 8;
    }

    public final int getConfigVersion() {
        return configVersion;
    }

    public final DizipalConfig getDizipalConfig() {
        return dizipalConfig;
    }

    public final RapidVidConfig getRapidVidConfig() {
        return rapidVidConfig;
    }

    public final PilavyerConfig getPilavyerConfig() {
        return pilavyerConfig;
    }

    public final CloseLoadConfig getCloseLoadConfig() {
        return closeLoadConfig;
    }

    public final Map<String, Integer> getDomainSeeds() {
        return domainSeeds;
    }

    public final BrowserRulesConfig getBrowserRules() {
        return browserRules;
    }

    public final SubtitleRulesConfig getSubtitleRules() {
        return subtitleRules;
    }

    public final List<DynamicSiteRecipe> getDynamicSites() {
        return dynamicSites;
    }

    public final void init(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (isInitialized.compareAndSet(false, true)) {
            Context applicationContext = context.getApplicationContext();
            SharedPreferences sharedPreferences = applicationContext.getSharedPreferences(PREFS_NAME, 0);
            prefs = sharedPreferences;
            String string = sharedPreferences != null ? sharedPreferences.getString(KEY_CONFIG_JSON, null) : null;
            String str = string;
            if (str != null && !StringsKt.isBlank(str)) {
                applyConfigJson(string, "Cached_Prefs");
            } else {
                Intrinsics.checkNotNull(applicationContext);
                loadBaselineFromAssets(applicationContext);
            }
            Intrinsics.checkNotNull(applicationContext);
            fetchRemoteConfigAsync(applicationContext, false);
        }
    }

    private final void loadBaselineFromAssets(Context context) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            RemoteResolverManager remoteResolverManager = this;
            InputStream inputStreamOpen = context.getAssets().open(ASSET_FILE);
            try {
                InputStreamReader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
                try {
                    boolean zApplyConfigJson = applyConfigJson(TextStreamsKt.readText(inputStreamReader), "Assets_Baseline");
                    CloseableKt.closeFinally(inputStreamReader, null);
                    CloseableKt.closeFinally(inputStreamOpen, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(zApplyConfigJson));
                    Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl != null) {
                        Log.w(TAG, "Dahili assets config okunamadı, varsayılanlar devrede: " + thM11379exceptionOrNullimpl.getMessage());
                    }
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(inputStreamReader, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                try {
                    throw th3;
                } catch (Throwable th4) {
                    CloseableKt.closeFinally(inputStreamOpen, th3);
                    throw th4;
                }
            }
        } catch (Throwable th5) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th5));
        }
    }

    public static /* synthetic */ void fetchRemoteConfigAsync$default(RemoteResolverManager remoteResolverManager, Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        remoteResolverManager.fetchRemoteConfigAsync(context, z);
    }

    /* JADX INFO: renamed from: com.gunes.tv.RemoteResolverManager$fetchRemoteConfigAsync$1, reason: invalid class name */
    /* JADX INFO: compiled from: RemoteResolverManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.RemoteResolverManager$fetchRemoteConfigAsync$1", f = "RemoteResolverManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $force;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(boolean z, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$force = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$force, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            SharedPreferences.Editor editorEdit;
            SharedPreferences.Editor editorPutString;
            SharedPreferences.Editor editorPutLong;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            try {
                long jCurrentTimeMillis = System.currentTimeMillis();
                SharedPreferences sharedPreferences = RemoteResolverManager.prefs;
                long j = sharedPreferences != null ? sharedPreferences.getLong(RemoteResolverManager.KEY_LAST_FETCH_TIME, 0L) : 0L;
                if (!this.$force && jCurrentTimeMillis - j < 900000) {
                    return Unit.INSTANCE;
                }
                Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url(RemoteResolverManager.REMOTE_CONFIG_URL).header("Cache-Control", "no-cache").header(HttpHeaders.PRAGMA, "no-cache").build()).execute();
                try {
                    Response response = responseExecute;
                    if (!response.getIsSuccessful()) {
                        Log.w(RemoteResolverManager.TAG, "GitHub resolver config HTTP başarısız: " + response.code());
                    } else {
                        ResponseBody responseBodyBody = response.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString == null) {
                            strString = "";
                        }
                        if (!StringsKt.isBlank(strString) && StringsKt.startsWith$default(StringsKt.trimStart((CharSequence) strString).toString(), "{", false, 2, (Object) null)) {
                            if (RemoteResolverManager.INSTANCE.applyConfigJson(strString, "Remote_GitHub")) {
                                SharedPreferences sharedPreferences2 = RemoteResolverManager.prefs;
                                if (sharedPreferences2 != null && (editorEdit = sharedPreferences2.edit()) != null && (editorPutString = editorEdit.putString(RemoteResolverManager.KEY_CONFIG_JSON, strString)) != null && (editorPutLong = editorPutString.putLong(RemoteResolverManager.KEY_LAST_FETCH_TIME, jCurrentTimeMillis)) != null) {
                                    editorPutLong.apply();
                                }
                                Log.i(RemoteResolverManager.TAG, "✅ [RemoteResolverHub] GitHub konfigürasyonu başarıyla güncellendi (v" + RemoteResolverManager.INSTANCE.getConfigVersion() + ")");
                                GhostGeckoRuntimeManager.INSTANCE.pushRemoteConfigToExtension();
                            }
                        } else {
                            Log.w(RemoteResolverManager.TAG, "GitHub resolver config geçersiz JSON gövdesi.");
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(responseExecute, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                Log.w(RemoteResolverManager.TAG, "Remote resolver config çekilemedi (yerel önbellek devrede): " + th3.getMessage());
            }
            return Unit.INSTANCE;
        }
    }

    public final void fetchRemoteConfigAsync(Context context, boolean force) {
        Intrinsics.checkNotNullParameter(context, "context");
        context.getApplicationContext();
        BuildersKt__Builders_commonKt.launch$default(scope, null, null, new AnonymousClass1(force, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v16, types: [org.json.JSONArray] */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4, types: [int] */
    /* JADX WARN: Type inference failed for: r6v91 */
    /* JADX WARN: Type inference failed for: r8v5, types: [java.lang.StringBuilder] */
    public final synchronized boolean applyConfigJson(String rawJson, String source) {
        boolean z;
        Object objM11376constructorimpl;
        List<String> autoActivateIframeHosts;
        try {
            Result.Companion companion = Result.INSTANCE;
            RemoteResolverManager remoteResolverManager = this;
            JSONObject jSONObject = new JSONObject(rawJson);
            configVersion = jSONObject.optInt("version", configVersion);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("dizipal");
            if (jSONObjectOptJSONObject != null) {
                String strOptString = jSONObjectOptJSONObject.optString("aes_key", dizipalConfig.getAesKey());
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    strOptString = dizipalConfig.getAesKey();
                }
                String str = strOptString;
                int iOptInt = jSONObjectOptJSONObject.optInt("pbkdf2_iterations", dizipalConfig.getPbkdf2Iterations());
                String strOptString2 = jSONObjectOptJSONObject.optString("enc_regex", dizipalConfig.getEncRegex());
                Intrinsics.checkNotNull(strOptString2);
                if (StringsKt.isBlank(strOptString2)) {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString2 = dizipalConfig.getEncRegex();
                }
                String str2 = strOptString2;
                String strOptString3 = jSONObjectOptJSONObject.optString("data_rm_k_regex", dizipalConfig.getDataRmKRegex());
                Intrinsics.checkNotNull(strOptString3);
                if (StringsKt.isBlank(strOptString3)) {
                    strOptString3 = null;
                }
                if (strOptString3 == null) {
                    strOptString3 = dizipalConfig.getDataRmKRegex();
                }
                String str3 = strOptString3;
                String strOptString4 = jSONObjectOptJSONObject.optString("open_player_regex", dizipalConfig.getOpenPlayerRegex());
                Intrinsics.checkNotNull(strOptString4);
                if (StringsKt.isBlank(strOptString4)) {
                    strOptString4 = null;
                }
                if (strOptString4 == null) {
                    strOptString4 = dizipalConfig.getOpenPlayerRegex();
                }
                String str4 = strOptString4;
                int iOptInt2 = jSONObjectOptJSONObject.optInt("domain_seed", dizipalConfig.getDomainSeed());
                boolean zOptBoolean = jSONObjectOptJSONObject.optBoolean("dplayer_native_enabled", dizipalConfig.getDplayerNativeEnabled());
                String strOptString5 = jSONObjectOptJSONObject.optString("np_gate_salt_regex", dizipalConfig.getNpGateSaltRegex());
                Intrinsics.checkNotNull(strOptString5);
                if (StringsKt.isBlank(strOptString5)) {
                    strOptString5 = null;
                }
                if (strOptString5 == null) {
                    strOptString5 = dizipalConfig.getNpGateSaltRegex();
                }
                String str5 = strOptString5;
                String strOptString6 = jSONObjectOptJSONObject.optString("np_gate_format", dizipalConfig.getNpGateFormat());
                Intrinsics.checkNotNull(strOptString6);
                if (StringsKt.isBlank(strOptString6)) {
                    strOptString6 = null;
                }
                if (strOptString6 == null) {
                    strOptString6 = dizipalConfig.getNpGateFormat();
                }
                z = false;
                try {
                    dizipalConfig = new DizipalConfig(str, iOptInt, str2, str3, str4, iOptInt2, zOptBoolean, str5, strOptString6, jSONObjectOptJSONObject.optInt("np_gate_radix", dizipalConfig.getNpGateRadix()), jSONObjectOptJSONObject.optInt("np_gate_bits", dizipalConfig.getNpGateBits()), jSONObjectOptJSONObject.optInt("np_gate_word_index", dizipalConfig.getNpGateWordIndex()));
                    Unit unit = Unit.INSTANCE;
                    Unit unit2 = Unit.INSTANCE;
                } catch (Throwable th) {
                    th = th;
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            } else {
                z = false;
            }
            JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("rapidvid");
            if (jSONObjectOptJSONObject2 != null) {
                String strOptString7 = jSONObjectOptJSONObject2.optString("p8_shift_key", rapidVidConfig.getP8ShiftKey());
                Intrinsics.checkNotNull(strOptString7);
                if (StringsKt.isBlank(strOptString7)) {
                    strOptString7 = null;
                }
                if (strOptString7 == null) {
                    strOptString7 = rapidVidConfig.getP8ShiftKey();
                }
                String strOptString8 = jSONObjectOptJSONObject2.optString("p8_regex", rapidVidConfig.getP8Regex());
                Intrinsics.checkNotNull(strOptString8);
                if (StringsKt.isBlank(strOptString8)) {
                    strOptString8 = null;
                }
                if (strOptString8 == null) {
                    strOptString8 = rapidVidConfig.getP8Regex();
                }
                String strOptString9 = jSONObjectOptJSONObject2.optString("scx_regex", rapidVidConfig.getScxRegex());
                Intrinsics.checkNotNull(strOptString9);
                if (StringsKt.isBlank(strOptString9)) {
                    strOptString9 = null;
                }
                if (strOptString9 == null) {
                    strOptString9 = rapidVidConfig.getScxRegex();
                }
                rapidVidConfig = new RapidVidConfig(strOptString7, strOptString8, strOptString9);
                Unit unit3 = Unit.INSTANCE;
                Unit unit4 = Unit.INSTANCE;
            }
            JSONObject jSONObjectOptJSONObject3 = jSONObject.optJSONObject("pilavyer");
            if (jSONObjectOptJSONObject3 != null) {
                String strOptString10 = jSONObjectOptJSONObject3.optString("data_pv_regex", pilavyerConfig.getDataPvRegex());
                Intrinsics.checkNotNull(strOptString10);
                if (StringsKt.isBlank(strOptString10)) {
                    strOptString10 = null;
                }
                if (strOptString10 == null) {
                    strOptString10 = pilavyerConfig.getDataPvRegex();
                }
                String strOptString11 = jSONObjectOptJSONObject3.optString("script_src_regex", pilavyerConfig.getScriptSrcRegex());
                Intrinsics.checkNotNull(strOptString11);
                if (StringsKt.isBlank(strOptString11)) {
                    strOptString11 = null;
                }
                if (strOptString11 == null) {
                    strOptString11 = pilavyerConfig.getScriptSrcRegex();
                }
                String strOptString12 = jSONObjectOptJSONObject3.optString("player_json_regex", pilavyerConfig.getPlayerJsonRegex());
                Intrinsics.checkNotNull(strOptString12);
                if (StringsKt.isBlank(strOptString12)) {
                    strOptString12 = null;
                }
                if (strOptString12 == null) {
                    strOptString12 = pilavyerConfig.getPlayerJsonRegex();
                }
                pilavyerConfig = new PilavyerConfig(strOptString10, strOptString11, strOptString12);
                Unit unit5 = Unit.INSTANCE;
                Unit unit6 = Unit.INSTANCE;
            }
            JSONObject jSONObjectOptJSONObject4 = jSONObject.optJSONObject("closeload");
            if (jSONObjectOptJSONObject4 != null) {
                closeLoadConfig = parseCloseLoadConfig$app_release(jSONObjectOptJSONObject4, closeLoadConfig);
                Unit unit7 = Unit.INSTANCE;
                Unit unit8 = Unit.INSTANCE;
            }
            JSONObject jSONObjectOptJSONObject5 = jSONObject.optJSONObject("domain_seeds");
            if (jSONObjectOptJSONObject5 != null) {
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                Iterator<String> itKeys = jSONObjectOptJSONObject5.keys();
                while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    int iOptInt3 = jSONObjectOptJSONObject5.optInt(next, -1);
                    if (iOptInt3 > 0) {
                        linkedHashMap.put(next, Integer.valueOf(iOptInt3));
                    }
                }
                if (!linkedHashMap.isEmpty()) {
                    domainSeeds = linkedHashMap;
                }
                Unit unit9 = Unit.INSTANCE;
                Unit unit10 = Unit.INSTANCE;
            }
            JSONObject jSONObjectOptJSONObject6 = jSONObject.optJSONObject("browser_rules");
            if (jSONObjectOptJSONObject6 != null) {
                List<String> listJsonArrayToStringList = jsonArrayToStringList(jSONObjectOptJSONObject6.optJSONArray("extra_ad_skip_selectors"));
                List<String> listJsonArrayToStringList2 = jsonArrayToStringList(jSONObjectOptJSONObject6.optJSONArray("extra_top_frame_gate_selectors"));
                List<String> listJsonArrayToStringList3 = jsonArrayToStringList(jSONObjectOptJSONObject6.optJSONArray("extra_blocked_hosts"));
                if (jSONObjectOptJSONObject6.has("auto_activate_iframe_hosts")) {
                    autoActivateIframeHosts = jsonArrayToStringList(jSONObjectOptJSONObject6.optJSONArray("auto_activate_iframe_hosts"));
                } else {
                    autoActivateIframeHosts = browserRules.getAutoActivateIframeHosts();
                }
                browserRules = new BrowserRulesConfig(listJsonArrayToStringList, listJsonArrayToStringList2, listJsonArrayToStringList3, autoActivateIframeHosts);
                Unit unit11 = Unit.INSTANCE;
                Unit unit12 = Unit.INSTANCE;
            }
            JSONObject jSONObjectOptJSONObject7 = jSONObject.optJSONObject("subtitle_rules");
            if (jSONObjectOptJSONObject7 != null) {
                List<String> listJsonArrayToStringList4 = jsonArrayToStringList(jSONObjectOptJSONObject7.optJSONArray("gate_param_keys"));
                List<String> listJsonArrayToStringList5 = jsonArrayToStringList(jSONObjectOptJSONObject7.optJSONArray("extra_subtitle_keywords"));
                String strOptString13 = jSONObjectOptJSONObject7.optString("referer_strategy", "origin_first");
                Intrinsics.checkNotNullExpressionValue(strOptString13, "optString(...)");
                String string = StringsKt.trim((CharSequence) strOptString13).toString();
                if (listJsonArrayToStringList4.isEmpty()) {
                    listJsonArrayToStringList4 = CollectionsKt.listOf((Object[]) new String[]{"p", "token", "gate", "sig", "key", "auth", "t"});
                }
                if (listJsonArrayToStringList5.isEmpty()) {
                    listJsonArrayToStringList5 = CollectionsKt.listOf((Object[]) new String[]{"nsub.php", "sub.php", "subtitle.php", "captions.php", "/subtitles/", "/subtitle/"});
                }
                if (StringsKt.isBlank(string)) {
                    string = "origin_first";
                }
                subtitleRules = new SubtitleRulesConfig(listJsonArrayToStringList4, listJsonArrayToStringList5, string);
                Unit unit13 = Unit.INSTANCE;
                Unit unit14 = Unit.INSTANCE;
            }
            ?? OptJSONArray = jSONObject.optJSONArray("dynamic_sites");
            if (OptJSONArray != 0) {
                ArrayList arrayList = new ArrayList();
                int length = OptJSONArray.length();
                for (?? r6 = z; r6 < length; r6++) {
                    JSONObject jSONObjectOptJSONObject8 = OptJSONArray.optJSONObject(r6);
                    if (jSONObjectOptJSONObject8 != null) {
                        String strOptString14 = jSONObjectOptJSONObject8.optString("id");
                        Intrinsics.checkNotNull(strOptString14);
                        if (StringsKt.isBlank(strOptString14)) {
                            strOptString14 = null;
                        }
                        if (strOptString14 == null) {
                            strOptString14 = "dyn_" + r6;
                        }
                        List<String> listJsonArrayToStringList6 = jsonArrayToStringList(jSONObjectOptJSONObject8.optJSONArray("domains"));
                        if (!listJsonArrayToStringList6.isEmpty()) {
                            String strOptString15 = jSONObjectOptJSONObject8.optString("iframe_regex");
                            Intrinsics.checkNotNull(strOptString15);
                            if (StringsKt.isBlank(strOptString15)) {
                                strOptString15 = null;
                            }
                            String strOptString16 = jSONObjectOptJSONObject8.optString("stream_regex");
                            Intrinsics.checkNotNull(strOptString16);
                            if (StringsKt.isBlank(strOptString16)) {
                                strOptString16 = null;
                            }
                            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
                            JSONObject jSONObjectOptJSONObject9 = jSONObjectOptJSONObject8.optJSONObject("headers");
                            if (jSONObjectOptJSONObject9 != null) {
                                Iterator<String> itKeys2 = jSONObjectOptJSONObject9.keys();
                                while (itKeys2.hasNext()) {
                                    String next2 = itKeys2.next();
                                    String strOptString17 = jSONObjectOptJSONObject9.optString(next2);
                                    Intrinsics.checkNotNull(strOptString17);
                                    if (!StringsKt.isBlank(strOptString17)) {
                                        linkedHashMap2.put(next2, strOptString17);
                                    }
                                }
                                Unit unit15 = Unit.INSTANCE;
                                Unit unit16 = Unit.INSTANCE;
                            }
                            DeclarativeRecipeEngine declarativeRecipeEngine = DeclarativeRecipeEngine.INSTANCE;
                            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject8.optJSONArray("steps");
                            List<DeclarativeRecipeEngine.RecipeStep> stepsFromJsonArray = declarativeRecipeEngine.parseStepsFromJsonArray(jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.toString() : null);
                            String strOptString18 = jSONObjectOptJSONObject8.optString("result_var");
                            Intrinsics.checkNotNull(strOptString18);
                            if (StringsKt.isBlank(strOptString18)) {
                                strOptString18 = null;
                            }
                            if (strOptString18 == null) {
                                strOptString18 = "stream_url";
                            }
                            String str6 = strOptString18;
                            String strOptString19 = jSONObjectOptJSONObject8.optString("referer_var");
                            Intrinsics.checkNotNull(strOptString19);
                            arrayList.add(new DynamicSiteRecipe(strOptString14, listJsonArrayToStringList6, strOptString15, strOptString16, linkedHashMap2, stepsFromJsonArray, str6, !StringsKt.isBlank(strOptString19) ? strOptString19 : null));
                        }
                    }
                }
                dynamicSites = arrayList;
                Unit unit17 = Unit.INSTANCE;
                Unit unit18 = Unit.INSTANCE;
            }
            Log.d(TAG, "🔧 Resolver kuralları güncellendi [" + source + "]: v" + configVersion + " (Dinamik Site: " + dynamicSites.size() + ")");
            objM11376constructorimpl = Result.m11376constructorimpl(true);
        } catch (Throwable th2) {
            th = th2;
            z = false;
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.e(TAG, "Resolver JSON ayrıştırma hatası (" + source + "): " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            objM11376constructorimpl = Boolean.valueOf(z);
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002c  */
    /* JADX WARN: Code duplicated, block: B:22:0x003f  */
    private final CloseLoadConfig buildCloseLoadConfig(List<String> embedHostKeywords, List<String> pageDomains, String pageIframeRegex, String dcHelloRegex, int shiftMod, int shiftOffset, List<DeclarativeRecipeEngine.RecipePipeline> pipelines, boolean hasPipelinesField, CloseLoadConfig fallback) {
        List<String> embedHostKeywords2 = embedHostKeywords;
        if (embedHostKeywords2.isEmpty()) {
            embedHostKeywords2 = fallback.getEmbedHostKeywords();
        }
        List<String> list = embedHostKeywords2;
        List<String> pageDomains2 = pageDomains;
        if (pageDomains2.isEmpty()) {
            pageDomains2 = fallback.getPageDomains();
        }
        List<String> list2 = pageDomains2;
        if (pageIframeRegex == null) {
            pageIframeRegex = fallback.getPageIframeRegex();
        } else {
            if (StringsKt.isBlank(pageIframeRegex)) {
                pageIframeRegex = null;
            }
            if (pageIframeRegex == null) {
                pageIframeRegex = fallback.getPageIframeRegex();
            }
        }
        if (dcHelloRegex == null) {
            dcHelloRegex = fallback.getDcHelloRegex();
        } else {
            if (StringsKt.isBlank(dcHelloRegex)) {
                dcHelloRegex = null;
            }
            if (dcHelloRegex == null) {
                dcHelloRegex = fallback.getDcHelloRegex();
            }
        }
        if (shiftMod <= 0) {
            shiftMod = fallback.getShiftMod();
        }
        if (shiftOffset <= 0) {
            shiftOffset = fallback.getShiftOffset();
        }
        if (!hasPipelinesField) {
            pipelines = fallback.getPipelines();
        }
        List<DeclarativeRecipeEngine.RecipePipeline> list3 = pipelines;
        return new CloseLoadConfig(list, list2, pageIframeRegex, dcHelloRegex, shiftMod, shiftOffset, list3);
    }

    public static /* synthetic */ CloseLoadConfig parseCloseLoadConfig$app_release$default(RemoteResolverManager remoteResolverManager, JSONObject jSONObject, CloseLoadConfig closeLoadConfig2, int i, Object obj) {
        if ((i & 2) != 0) {
            closeLoadConfig2 = new CloseLoadConfig(null, null, null, null, 0, 0, null, 127, null);
        }
        return remoteResolverManager.parseCloseLoadConfig$app_release(jSONObject, closeLoadConfig2);
    }

    public final CloseLoadConfig parseCloseLoadConfig$app_release(JSONObject cObj, CloseLoadConfig fallback) {
        Intrinsics.checkNotNullParameter(cObj, "cObj");
        Intrinsics.checkNotNullParameter(fallback, "fallback");
        JSONArray jSONArrayOptJSONArray = cObj.optJSONArray("pipelines");
        return buildCloseLoadConfig(jsonArrayToStringList(cObj.optJSONArray("embed_host_keywords")), jsonArrayToStringList(cObj.optJSONArray("page_domains")), cObj.optString("page_iframe_regex", fallback.getPageIframeRegex()), cObj.optString("dc_hello_regex", fallback.getDcHelloRegex()), cObj.optInt("shift_mod", fallback.getShiftMod()), cObj.optInt("shift_offset", fallback.getShiftOffset()), DeclarativeRecipeEngine.INSTANCE.parsePipelinesFromJsonArray(jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.toString() : null), jSONArrayOptJSONArray != null, fallback);
    }

    public static /* synthetic */ CloseLoadConfig parseCloseLoadConfigFromJson$app_release$default(RemoteResolverManager remoteResolverManager, String str, CloseLoadConfig closeLoadConfig2, int i, Object obj) {
        if ((i & 2) != 0) {
            closeLoadConfig2 = new CloseLoadConfig(null, null, null, null, 0, 0, null, 127, null);
        }
        return remoteResolverManager.parseCloseLoadConfigFromJson$app_release(str, closeLoadConfig2);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0056  */
    public final CloseLoadConfig parseCloseLoadConfigFromJson$app_release(String rawJson, CloseLoadConfig fallback) {
        CloseLoadConfig closeLoadConfig2;
        Throwable th;
        Object objM11376constructorimpl;
        JsonArray asJsonArray;
        CloseLoadConfig closeLoadConfigBuildCloseLoadConfig;
        Intrinsics.checkNotNullParameter(rawJson, "rawJson");
        Intrinsics.checkNotNullParameter(fallback, "fallback");
        try {
            Result.Companion companion = Result.INSTANCE;
            RemoteResolverManager remoteResolverManager = this;
            JsonElement string = JsonParser.parseString(rawJson);
            if (string.isJsonObject()) {
                JsonObject asJsonObject = string.getAsJsonObject();
                if (asJsonObject.has("closeload")) {
                    try {
                        if (asJsonObject.get("closeload").isJsonObject()) {
                            asJsonObject = asJsonObject.getAsJsonObject("closeload");
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        closeLoadConfig2 = fallback;
                        Result.Companion companion2 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                }
                JsonElement jsonElement = asJsonObject.get("pipelines");
                if (jsonElement == null) {
                    asJsonArray = null;
                } else {
                    if (!jsonElement.isJsonArray()) {
                        jsonElement = null;
                    }
                    if (jsonElement != null) {
                        asJsonArray = jsonElement.getAsJsonArray();
                    } else {
                        asJsonArray = null;
                    }
                }
                List<DeclarativeRecipeEngine.RecipePipeline> pipelines$app_release = asJsonArray != null ? DeclarativeRecipeEngine.INSTANCE.parsePipelines$app_release(asJsonArray) : null;
                if (pipelines$app_release == null) {
                    pipelines$app_release = CollectionsKt.emptyList();
                }
                closeLoadConfig2 = fallback;
                try {
                    closeLoadConfigBuildCloseLoadConfig = buildCloseLoadConfig(parseCloseLoadConfigFromJson$lambda$0$readStrList(asJsonObject, "embed_host_keywords"), parseCloseLoadConfigFromJson$lambda$0$readStrList(asJsonObject, "page_domains"), parseCloseLoadConfigFromJson$lambda$0$readStr(asJsonObject, "page_iframe_regex"), parseCloseLoadConfigFromJson$lambda$0$readStr(asJsonObject, "dc_hello_regex"), parseCloseLoadConfigFromJson$lambda$0$readInt(this, asJsonObject, "shift_mod", fallback.getShiftMod()), parseCloseLoadConfigFromJson$lambda$0$readInt(this, asJsonObject, "shift_offset", fallback.getShiftOffset()), pipelines$app_release, asJsonArray != null, closeLoadConfig2);
                } catch (Throwable th3) {
                    th = th3;
                    th = th;
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            } else {
                closeLoadConfigBuildCloseLoadConfig = fallback;
                closeLoadConfig2 = closeLoadConfigBuildCloseLoadConfig;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(closeLoadConfigBuildCloseLoadConfig);
        } catch (Throwable th4) {
            th = th4;
            closeLoadConfig2 = fallback;
        }
        return (CloseLoadConfig) (Result.m11382isFailureimpl(objM11376constructorimpl) ? closeLoadConfig2 : objM11376constructorimpl);
    }

    private static final List<String> parseCloseLoadConfigFromJson$lambda$0$readStrList(JsonObject jsonObject, String str) {
        JsonArray asJsonArray;
        JsonElement jsonElement = jsonObject.get(str);
        if (jsonElement != null) {
            if (!jsonElement.isJsonArray()) {
                jsonElement = null;
            }
            if (jsonElement != null && (asJsonArray = jsonElement.getAsJsonArray()) != null) {
                ArrayList arrayList = new ArrayList();
                Iterator<JsonElement> it = asJsonArray.iterator();
                Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
                while (it.hasNext()) {
                    JsonElement next = it.next();
                    if (next.isJsonPrimitive()) {
                        String asString = next.getAsString();
                        Intrinsics.checkNotNullExpressionValue(asString, "getAsString(...)");
                        String string = StringsKt.trim((CharSequence) asString).toString();
                        if (!StringsKt.isBlank(string) && !arrayList.contains(string)) {
                            arrayList.add(string);
                        }
                    }
                }
                return arrayList;
            }
        }
        return CollectionsKt.emptyList();
    }

    private static final String parseCloseLoadConfigFromJson$lambda$0$readStr(JsonObject jsonObject, String str) {
        JsonElement jsonElement = jsonObject.get(str);
        if (jsonElement != null) {
            if (!jsonElement.isJsonPrimitive()) {
                jsonElement = null;
            }
            if (jsonElement != null) {
                return jsonElement.getAsString();
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0017  */
    private static final int parseCloseLoadConfigFromJson$lambda$0$readInt(RemoteResolverManager remoteResolverManager, JsonObject jsonObject, String str, int i) {
        Object objM11376constructorimpl;
        int asInt;
        try {
            Result.Companion companion = Result.INSTANCE;
            JsonElement jsonElement = jsonObject.get(str);
            if (jsonElement == null) {
                asInt = i;
            } else {
                if (!jsonElement.isJsonPrimitive()) {
                    jsonElement = null;
                }
                if (jsonElement != null) {
                    asInt = jsonElement.getAsInt();
                } else {
                    asInt = i;
                }
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Integer.valueOf(asInt));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Integer numValueOf = Integer.valueOf(i);
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = numValueOf;
        }
        return ((Number) objM11376constructorimpl).intValue();
    }

    /* JADX WARN: Code duplicated, block: B:124:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:141:0x0213  */
    /* JADX WARN: Code duplicated, block: B:154:0x023b  */
    /* JADX WARN: Code duplicated, block: B:158:0x024c A[Catch: all -> 0x0255, TryCatch #0 {all -> 0x0255, blocks: (B:3:0x0008, B:5:0x0018, B:159:0x0250, B:6:0x001e, B:8:0x002a, B:13:0x0035, B:16:0x003d, B:17:0x004b, B:19:0x0051, B:21:0x005f, B:23:0x006b, B:28:0x0075, B:30:0x007b, B:36:0x0099, B:38:0x00a2, B:43:0x00ac, B:45:0x00b2, B:46:0x00bf, B:48:0x00c5, B:53:0x00d5, B:55:0x00db, B:57:0x00e7, B:62:0x00f4, B:63:0x00f8, B:66:0x0104, B:67:0x0108, B:69:0x010f, B:71:0x0117, B:76:0x0121, B:78:0x0127, B:82:0x0133, B:84:0x013c, B:89:0x0146, B:91:0x014c, B:95:0x0158, B:97:0x0165, B:102:0x016f, B:104:0x0175, B:106:0x017b, B:107:0x0181, B:109:0x0187, B:111:0x01a2, B:113:0x01be, B:114:0x01c5, B:116:0x01ce, B:121:0x01d8, B:123:0x01de, B:126:0x01e8, B:127:0x01ec, B:129:0x01f6, B:134:0x0200, B:136:0x0206, B:142:0x0216, B:144:0x0220, B:149:0x022a, B:151:0x0230, B:155:0x023c, B:35:0x0088, B:158:0x024c), top: B:168:0x0008 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x0088 A[Catch: all -> 0x0255, TryCatch #0 {all -> 0x0255, blocks: (B:3:0x0008, B:5:0x0018, B:159:0x0250, B:6:0x001e, B:8:0x002a, B:13:0x0035, B:16:0x003d, B:17:0x004b, B:19:0x0051, B:21:0x005f, B:23:0x006b, B:28:0x0075, B:30:0x007b, B:36:0x0099, B:38:0x00a2, B:43:0x00ac, B:45:0x00b2, B:46:0x00bf, B:48:0x00c5, B:53:0x00d5, B:55:0x00db, B:57:0x00e7, B:62:0x00f4, B:63:0x00f8, B:66:0x0104, B:67:0x0108, B:69:0x010f, B:71:0x0117, B:76:0x0121, B:78:0x0127, B:82:0x0133, B:84:0x013c, B:89:0x0146, B:91:0x014c, B:95:0x0158, B:97:0x0165, B:102:0x016f, B:104:0x0175, B:106:0x017b, B:107:0x0181, B:109:0x0187, B:111:0x01a2, B:113:0x01be, B:114:0x01c5, B:116:0x01ce, B:121:0x01d8, B:123:0x01de, B:126:0x01e8, B:127:0x01ec, B:129:0x01f6, B:134:0x0200, B:136:0x0206, B:142:0x0216, B:144:0x0220, B:149:0x022a, B:151:0x0230, B:155:0x023c, B:35:0x0088, B:158:0x024c), top: B:168:0x0008 }] */
    /* JADX WARN: Code duplicated, block: B:64:0x0101  */
    /* JADX WARN: Code duplicated, block: B:81:0x0132  */
    /* JADX WARN: Code duplicated, block: B:94:0x0157  */
    /* JADX WARN: Instruction removed from duplicated block: B:35:0x0088, please report this as an issue */
    public final List<DynamicSiteRecipe> parseDynamicSitesFromJson$app_release(String rawJson) {
        Object objM11376constructorimpl;
        JsonElement jsonElement;
        List listEmptyList;
        JsonArray asJsonArray;
        String asString;
        List listEmptyList2;
        String str;
        String str2;
        List<DeclarativeRecipeEngine.RecipeStep> listEmptyList3;
        String asString2;
        String str3;
        String asString3;
        JsonArray asJsonArray2;
        JsonObject asJsonObject;
        Set<Map.Entry<String, JsonElement>> setEntrySet;
        String asString4;
        String asString5;
        JsonArray asJsonArray3;
        String string;
        String asString6;
        Intrinsics.checkNotNullParameter(rawJson, "rawJson");
        try {
            Result.Companion companion = Result.INSTANCE;
            RemoteResolverManager remoteResolverManager = this;
            JsonElement string2 = JsonParser.parseString(rawJson);
            if (string2.isJsonObject() && (jsonElement = string2.getAsJsonObject().get("dynamic_sites")) != null) {
                if (!jsonElement.isJsonArray()) {
                    jsonElement = null;
                }
                if (jsonElement == null || (asJsonArray = jsonElement.getAsJsonArray()) == null) {
                    listEmptyList = CollectionsKt.emptyList();
                } else {
                    ArrayList arrayList = new ArrayList();
                    int i = 0;
                    for (JsonElement jsonElement2 : asJsonArray) {
                        int i2 = i + 1;
                        if (jsonElement2.isJsonObject()) {
                            JsonObject asJsonObject2 = jsonElement2.getAsJsonObject();
                            JsonElement jsonElement3 = asJsonObject2.get("id");
                            if (jsonElement3 == null) {
                                asString = "dyn_" + i;
                            } else {
                                if (!jsonElement3.isJsonPrimitive()) {
                                    jsonElement3 = null;
                                }
                                if (jsonElement3 == null || (asString = jsonElement3.getAsString()) == null) {
                                    asString = "dyn_" + i;
                                } else {
                                    if (StringsKt.isBlank(asString)) {
                                        asString = null;
                                    }
                                    if (asString == null) {
                                        asString = "dyn_" + i;
                                    }
                                }
                            }
                            String str4 = asString;
                            JsonElement jsonElement4 = asJsonObject2.get("domains");
                            if (jsonElement4 == null) {
                                listEmptyList2 = null;
                            } else {
                                if (!jsonElement4.isJsonArray()) {
                                    jsonElement4 = null;
                                }
                                if (jsonElement4 == null || (asJsonArray3 = jsonElement4.getAsJsonArray()) == null) {
                                    listEmptyList2 = null;
                                } else {
                                    ArrayList arrayList2 = new ArrayList();
                                    for (JsonElement jsonElement5 : asJsonArray3) {
                                        if (!jsonElement5.isJsonPrimitive()) {
                                            jsonElement5 = null;
                                        }
                                        if (jsonElement5 == null || (asString6 = jsonElement5.getAsString()) == null || (string = StringsKt.trim((CharSequence) asString6).toString()) == null || StringsKt.isBlank(string)) {
                                            string = null;
                                        }
                                        if (string != null) {
                                            arrayList2.add(string);
                                        }
                                    }
                                    listEmptyList2 = CollectionsKt.distinct(arrayList2);
                                }
                            }
                            if (listEmptyList2 == null) {
                                listEmptyList2 = CollectionsKt.emptyList();
                            }
                            List list = listEmptyList2;
                            if (!list.isEmpty()) {
                                JsonElement jsonElement6 = asJsonObject2.get("iframe_regex");
                                if (jsonElement6 == null) {
                                    str = null;
                                } else {
                                    if (!jsonElement6.isJsonPrimitive()) {
                                        jsonElement6 = null;
                                    }
                                    if (jsonElement6 == null || (asString5 = jsonElement6.getAsString()) == null || StringsKt.isBlank(asString5)) {
                                        str = null;
                                    } else {
                                        str = asString5;
                                    }
                                }
                                JsonElement jsonElement7 = asJsonObject2.get("stream_regex");
                                if (jsonElement7 == null) {
                                    str2 = null;
                                } else {
                                    if (!jsonElement7.isJsonPrimitive()) {
                                        jsonElement7 = null;
                                    }
                                    if (jsonElement7 == null || (asString4 = jsonElement7.getAsString()) == null || StringsKt.isBlank(asString4)) {
                                        str2 = null;
                                    } else {
                                        str2 = asString4;
                                    }
                                }
                                LinkedHashMap linkedHashMap = new LinkedHashMap();
                                JsonElement jsonElement8 = asJsonObject2.get("headers");
                                if (jsonElement8 != null) {
                                    if (!jsonElement8.isJsonObject()) {
                                        jsonElement8 = null;
                                    }
                                    if (jsonElement8 != null && (asJsonObject = jsonElement8.getAsJsonObject()) != null && (setEntrySet = asJsonObject.entrySet()) != null) {
                                        Iterator<T> it = setEntrySet.iterator();
                                        while (it.hasNext()) {
                                            Map.Entry entry = (Map.Entry) it.next();
                                            Intrinsics.checkNotNull(entry);
                                            String str5 = (String) entry.getKey();
                                            JsonElement jsonElement9 = (JsonElement) entry.getValue();
                                            if (jsonElement9.isJsonPrimitive()) {
                                                String asString7 = jsonElement9.getAsString();
                                                Intrinsics.checkNotNullExpressionValue(asString7, "getAsString(...)");
                                                String string3 = StringsKt.trim((CharSequence) asString7).toString();
                                                if (!StringsKt.isBlank(string3)) {
                                                    linkedHashMap.put(str5, string3);
                                                }
                                            }
                                        }
                                    }
                                }
                                JsonElement jsonElement10 = asJsonObject2.get("steps");
                                if (jsonElement10 == null) {
                                    listEmptyList3 = null;
                                } else {
                                    if (!jsonElement10.isJsonArray()) {
                                        jsonElement10 = null;
                                    }
                                    if (jsonElement10 == null || (asJsonArray2 = jsonElement10.getAsJsonArray()) == null) {
                                        listEmptyList3 = null;
                                    } else {
                                        listEmptyList3 = DeclarativeRecipeEngine.INSTANCE.parseSteps$app_release(asJsonArray2);
                                    }
                                }
                                if (listEmptyList3 == null) {
                                    listEmptyList3 = CollectionsKt.emptyList();
                                }
                                List<DeclarativeRecipeEngine.RecipeStep> list2 = listEmptyList3;
                                JsonElement jsonElement11 = asJsonObject2.get("result_var");
                                if (jsonElement11 == null) {
                                    asString2 = "stream_url";
                                } else {
                                    if (!jsonElement11.isJsonPrimitive()) {
                                        jsonElement11 = null;
                                    }
                                    if (jsonElement11 == null || (asString2 = jsonElement11.getAsString()) == null) {
                                        asString2 = "stream_url";
                                    } else {
                                        if (StringsKt.isBlank(asString2)) {
                                            asString2 = null;
                                        }
                                        if (asString2 == null) {
                                            asString2 = "stream_url";
                                        }
                                    }
                                }
                                String str6 = asString2;
                                JsonElement jsonElement12 = asJsonObject2.get("referer_var");
                                if (jsonElement12 == null) {
                                    str3 = null;
                                } else {
                                    if (!jsonElement12.isJsonPrimitive()) {
                                        jsonElement12 = null;
                                    }
                                    if (jsonElement12 == null || (asString3 = jsonElement12.getAsString()) == null || StringsKt.isBlank(asString3)) {
                                        str3 = null;
                                    } else {
                                        str3 = asString3;
                                    }
                                }
                                arrayList.add(new DynamicSiteRecipe(str4, list, str, str2, linkedHashMap, list2, str6, str3));
                            }
                        }
                        i = i2;
                    }
                    listEmptyList = arrayList;
                }
            } else {
                listEmptyList = CollectionsKt.emptyList();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(listEmptyList);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        List listEmptyList4 = CollectionsKt.emptyList();
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = listEmptyList4;
        }
        return (List) objM11376constructorimpl;
    }

    private final List<String> jsonArrayToStringList(JSONArray arr) {
        if (arr == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        int length = arr.length();
        for (int i = 0; i < length; i++) {
            String strOptString = arr.optString(i, "");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            String string = StringsKt.trim((CharSequence) strOptString).toString();
            if (!StringsKt.isBlank(string) && !arrayList.contains(string)) {
                arrayList.add(string);
            }
        }
        return arrayList;
    }

    public final JSONObject getBrowserRulesJsonObject() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", "set_remote_config");
        jSONObject.put("version", configVersion);
        jSONObject.put("extra_ad_skip_selectors", new JSONArray((Collection) browserRules.getExtraAdSkipSelectors()));
        jSONObject.put("extra_top_frame_gate_selectors", new JSONArray((Collection) browserRules.getExtraTopFrameGateSelectors()));
        jSONObject.put("extra_blocked_hosts", new JSONArray((Collection) browserRules.getExtraBlockedHosts()));
        jSONObject.put("auto_activate_iframe_hosts", new JSONArray((Collection) browserRules.getAutoActivateIframeHosts()));
        jSONObject.put("subtitle_gate_param_keys", new JSONArray((Collection) subtitleRules.getGateParamKeys()));
        jSONObject.put("extra_subtitle_keywords", new JSONArray((Collection) subtitleRules.getExtraSubtitleKeywords()));
        jSONObject.put("subtitle_referer_strategy", subtitleRules.getRefererStrategy());
        return jSONObject;
    }
}
