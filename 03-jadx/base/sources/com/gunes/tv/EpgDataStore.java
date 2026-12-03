package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import android.util.Log;
import androidx.autofill.HintConstants;
import androidx.browser.trusted.sharing.ShareTarget;
import androidx.compose.material3.internal.CalendarModelKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.exoplayer.MediaPeriodQueue;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okio.Utf8;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: EpgParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u008a\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010$\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0006\n\u0002\b\u0004\bÁ\u0002\u0018\u00002\u00020\u0001:\u0001WB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010 \u001a\u00020\u00192\f\u0010!\u001a\b\u0012\u0004\u0012\u00020\u00190\u0018J\u0014\u0010\"\u001a\u00020\u00192\f\u0010!\u001a\b\u0012\u0004\u0012\u00020\u00190\u0018J\b\u0010#\u001a\u00020\u0019H\u0002J$\u0010$\u001a\u00020\u00192\b\u0010%\u001a\u0004\u0018\u00010&2\b\u0010'\u001a\u0004\u0018\u00010\u00052\b\u0010(\u001a\u0004\u0018\u00010\u0005J\u001c\u0010)\u001a\u0004\u0018\u00010\u00052\b\u0010%\u001a\u0004\u0018\u00010&2\b\u0010'\u001a\u0004\u0018\u00010\u0005J8\u0010*\u001a\u00020+2\b\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010(\u001a\u00020\u00052\u0016\b\u0002\u0010,\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010-H\u0086@¢\u0006\u0002\u0010.J\u000e\u0010/\u001a\u00020\u00192\u0006\u00100\u001a\u00020\u001bJ\u001e\u00101\u001a\u00020\u00192\u0006\u00102\u001a\u0002032\u000e\u00104\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\rJ\u0016\u00105\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\b\u00102\u001a\u0004\u0018\u000103J\u0010\u00106\u001a\u00020+2\b\u00102\u001a\u0004\u0018\u000103J$\u00107\u001a\u00020+2\u0006\u00102\u001a\u0002032\f\u00108\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u00109\u001a\u00020\u0007J\u001a\u0010:\u001a\u0004\u0018\u00010;2\u0006\u00102\u001a\u0002032\b\u0010<\u001a\u0004\u0018\u00010=J\u0012\u0010>\u001a\u0004\u0018\u00010\u00052\u0006\u00102\u001a\u000203H\u0002J<\u0010?\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u00102\u001a\u0002032\u0006\u0010@\u001a\u00020;2\u0016\b\u0002\u0010,\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010-H\u0086@¢\u0006\u0002\u0010AJ,\u0010B\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010C\u001a\u00020\u00052\u0014\u0010,\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010-H\u0002J\u0016\u0010D\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010E\u001a\u00020\u0005H\u0002J \u0010F\u001a\u00020\u00072\u0006\u0010G\u001a\u00020\u00052\u0006\u0010H\u001a\u00020\u00052\u0006\u0010I\u001a\u00020JH\u0002J\u0012\u0010K\u001a\u0004\u0018\u00010\u00052\u0006\u0010L\u001a\u00020\u0005H\u0002J\u001e\u0010M\u001a\u0004\u0018\u00010\u00052\f\u00104\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u00109\u001a\u00020\u0007J \u0010N\u001a\u0004\u0018\u00010\u00052\u000e\u00104\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\r2\u0006\u00109\u001a\u00020\u0007J\u0010\u0010O\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u0007H\u0002J\u0010\u0010Q\u001a\u00020\u00052\b\u0010R\u001a\u0004\u0018\u00010\u0005J\u0018\u0010S\u001a\u00020T2\u0006\u0010U\u001a\u00020\u00052\u0006\u0010V\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R \u0010\u000b\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\u0010\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00070\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00070\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00190\u00180\u0017X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006X"}, d2 = {"Lcom/gunes/tv/EpgDataStore;", "", "<init>", "()V", "TAG", "", "XTREAM_EPG_CACHE_TTL_MS", "", "XMLTV_FETCH_TTL_MS", "PREFS_EPG_URLS", "KEY_LAST_EPG_URL", "slotsByChannelId", "Ljava/util/concurrent/ConcurrentHashMap;", "", "Lcom/gunes/tv/EpgParser$ProgramSlot;", "slotsByTvgId", "slotsByNormalizedName", "xtreamFetchedAtByChannelKey", "rememberedEpgUrlByProviderId", "xmltvFetchedAtByUrl", "xmltvFetchMutex", "Lkotlinx/coroutines/sync/Mutex;", "updateListeners", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lkotlin/Function0;", "", "lastXmltvResult", "Lcom/gunes/tv/EpgParser$EpgResult;", "lastKnownEpgUrl", "xtreamUrlPattern", "Ljava/util/regex/Pattern;", "kotlin.jvm.PlatformType", "addOnEpgUpdatedListener", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "removeOnEpgUpdatedListener", "notifyEpgUpdated", "rememberProviderEpgUrl", "context", "Landroid/content/Context;", "providerId", "epgUrl", "getRememberedProviderEpgUrl", "ensureXmltvLoaded", "", "headers", "", "(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "putXmltvResult", "result", "putChannelEpg", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "slots", "getSlotsForChannel", "hasAnyEpgForChannel", "shouldFetchXtreamExtendedEpg", "existingSlots", "nowMillis", "extractXtreamTarget", "Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;", "provider", "Lcom/gunes/tv/Provider;", "extractXtreamStreamId", "fetchXtreamChannelSchedule", TypedValues.AttributesType.S_TARGET, "(Lcom/gunes/tv/Channel;Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchAndParseXtreamEpgEndpoint", ImagesContract.URL, "parseXtreamEpgJson", "jsonText", "parseXtreamTimestamp", "timestampSec", "dateTimeStr", "sqlDateFormat", "Ljava/text/SimpleDateFormat;", "decodeBase64OrPlain", "raw", "formatNowNextFromSlots", "formatFullScheduleFromSlots", "dayKey", "millis", "normalizeForMatch", TvContractCompat.PARAM_INPUT, "similarityDice", "", CmcdData.OBJECT_TYPE_AUDIO_ONLY, "b", "XtreamEpgTarget", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class EpgDataStore {
    private static final String KEY_LAST_EPG_URL = "__last_epg_url__";
    private static final String PREFS_EPG_URLS = "epg_provider_urls";
    private static final String TAG = "EpgDataStore";
    private static final long XMLTV_FETCH_TTL_MS = 900000;
    private static final long XTREAM_EPG_CACHE_TTL_MS = 600000;
    private static volatile String lastKnownEpgUrl;
    private static volatile EpgParser.EpgResult lastXmltvResult;
    public static final EpgDataStore INSTANCE = new EpgDataStore();
    private static final ConcurrentHashMap<String, List<EpgParser.ProgramSlot>> slotsByChannelId = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, List<EpgParser.ProgramSlot>> slotsByTvgId = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, List<EpgParser.ProgramSlot>> slotsByNormalizedName = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Long> xtreamFetchedAtByChannelKey = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, String> rememberedEpgUrlByProviderId = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Long> xmltvFetchedAtByUrl = new ConcurrentHashMap<>();
    private static final Mutex xmltvFetchMutex = MutexKt.Mutex$default(false, 1, null);
    private static final CopyOnWriteArrayList<Function0<Unit>> updateListeners = new CopyOnWriteArrayList<>();
    private static final Pattern xtreamUrlPattern = Pattern.compile("^(https?://[^/]+)/(?:live/)?([^/]+)/([^/]+)/(\\d+)(?:\\.[a-zA-Z0-9]+)?(?:\\?.*)?$", 2);
    public static final int $stable = 8;

    private EpgDataStore() {
    }

    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J1\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;", "", "serverUrl", "", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "streamId", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getServerUrl", "()Ljava/lang/String;", "getUsername", "getPassword", "getStreamId", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class XtreamEpgTarget {
        public static final int $stable = 0;
        private final String password;
        private final String serverUrl;
        private final String streamId;
        private final String username;

        public static /* synthetic */ XtreamEpgTarget copy$default(XtreamEpgTarget xtreamEpgTarget, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = xtreamEpgTarget.serverUrl;
            }
            if ((i & 2) != 0) {
                str2 = xtreamEpgTarget.username;
            }
            if ((i & 4) != 0) {
                str3 = xtreamEpgTarget.password;
            }
            if ((i & 8) != 0) {
                str4 = xtreamEpgTarget.streamId;
            }
            return xtreamEpgTarget.copy(str, str2, str3, str4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getServerUrl() {
            return this.serverUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getUsername() {
            return this.username;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getPassword() {
            return this.password;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getStreamId() {
            return this.streamId;
        }

        public final XtreamEpgTarget copy(String serverUrl, String username, String password, String streamId) {
            Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
            Intrinsics.checkNotNullParameter(username, "username");
            Intrinsics.checkNotNullParameter(password, "password");
            Intrinsics.checkNotNullParameter(streamId, "streamId");
            return new XtreamEpgTarget(serverUrl, username, password, streamId);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof XtreamEpgTarget)) {
                return false;
            }
            XtreamEpgTarget xtreamEpgTarget = (XtreamEpgTarget) other;
            return Intrinsics.areEqual(this.serverUrl, xtreamEpgTarget.serverUrl) && Intrinsics.areEqual(this.username, xtreamEpgTarget.username) && Intrinsics.areEqual(this.password, xtreamEpgTarget.password) && Intrinsics.areEqual(this.streamId, xtreamEpgTarget.streamId);
        }

        public int hashCode() {
            return (((((this.serverUrl.hashCode() * 31) + this.username.hashCode()) * 31) + this.password.hashCode()) * 31) + this.streamId.hashCode();
        }

        public String toString() {
            return "XtreamEpgTarget(serverUrl=" + this.serverUrl + ", username=" + this.username + ", password=" + this.password + ", streamId=" + this.streamId + ")";
        }

        public XtreamEpgTarget(String serverUrl, String username, String password, String streamId) {
            Intrinsics.checkNotNullParameter(serverUrl, "serverUrl");
            Intrinsics.checkNotNullParameter(username, "username");
            Intrinsics.checkNotNullParameter(password, "password");
            Intrinsics.checkNotNullParameter(streamId, "streamId");
            this.serverUrl = serverUrl;
            this.username = username;
            this.password = password;
            this.streamId = streamId;
        }

        public final String getServerUrl() {
            return this.serverUrl;
        }

        public final String getUsername() {
            return this.username;
        }

        public final String getPassword() {
            return this.password;
        }

        public final String getStreamId() {
            return this.streamId;
        }
    }

    public final void addOnEpgUpdatedListener(Function0<Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        updateListeners.addIfAbsent(listener);
    }

    public final void removeOnEpgUpdatedListener(Function0<Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        updateListeners.remove(listener);
    }

    private final void notifyEpgUpdated() {
        Iterator<Function0<Unit>> it = updateListeners.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        while (it.hasNext()) {
            Function0<Unit> next = it.next();
            try {
                Result.Companion companion = Result.INSTANCE;
                EpgDataStore epgDataStore = this;
                next.invoke();
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
    }

    public final void rememberProviderEpgUrl(Context context, String providerId, String epgUrl) {
        String string;
        Context applicationContext;
        SharedPreferences sharedPreferences;
        String string2;
        if (epgUrl == null || (string = StringsKt.trim((CharSequence) epgUrl).toString()) == null) {
            return;
        }
        String str = null;
        if (string.length() <= 0) {
            string = null;
        }
        if (string == null) {
            return;
        }
        lastKnownEpgUrl = string;
        if (providerId != null && (string2 = StringsKt.trim((CharSequence) providerId).toString()) != null && string2.length() > 0) {
            str = string2;
        }
        if (str != null) {
            rememberedEpgUrlByProviderId.put(str, string);
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            EpgDataStore epgDataStore = this;
            if (context != null && (applicationContext = context.getApplicationContext()) != null && (sharedPreferences = applicationContext.getSharedPreferences(PREFS_EPG_URLS, 0)) != null) {
                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                editorEdit.putString(KEY_LAST_EPG_URL, string);
                if (str != null) {
                    editorEdit.putString("p_" + str, string);
                }
                editorEdit.apply();
                Result.m11376constructorimpl(editorEdit);
            }
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0074  */
    public final String getRememberedProviderEpgUrl(Context context, String providerId) {
        String string;
        Object objM11376constructorimpl;
        String string2;
        Context applicationContext;
        SharedPreferences sharedPreferences;
        String string3;
        Object objM11376constructorimpl2;
        String string4;
        Context applicationContext2;
        SharedPreferences sharedPreferences2;
        if (providerId == null || (string = StringsKt.trim((CharSequence) providerId).toString()) == null || string.length() <= 0) {
            string = null;
        }
        if (string != null) {
            String str = rememberedEpgUrlByProviderId.get(string);
            if (str != null) {
                if (StringsKt.isBlank(str)) {
                    str = null;
                }
                if (str != null) {
                    return str;
                }
            }
            try {
                Result.Companion companion = Result.INSTANCE;
                EpgDataStore epgDataStore = this;
                if (context == null || (applicationContext2 = context.getApplicationContext()) == null || (sharedPreferences2 = applicationContext2.getSharedPreferences(PREFS_EPG_URLS, 0)) == null) {
                    string4 = null;
                } else {
                    String string5 = sharedPreferences2.getString("p_" + string, null);
                    if (string5 == null || (string4 = StringsKt.trim((CharSequence) string5).toString()) == null || string4.length() <= 0) {
                        string4 = null;
                    }
                }
                objM11376constructorimpl2 = Result.m11376constructorimpl(string4);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            String str2 = (String) objM11376constructorimpl2;
            if (str2 != null) {
                rememberedEpgUrlByProviderId.put(string, str2);
                return str2;
            }
        }
        String str3 = lastKnownEpgUrl;
        if (str3 != null) {
            if (StringsKt.isBlank(str3)) {
                str3 = null;
            }
            if (str3 != null) {
                return str3;
            }
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            EpgDataStore epgDataStore2 = this;
            if (context == null || (applicationContext = context.getApplicationContext()) == null || (sharedPreferences = applicationContext.getSharedPreferences(PREFS_EPG_URLS, 0)) == null || (string3 = sharedPreferences.getString(KEY_LAST_EPG_URL, null)) == null || (string2 = StringsKt.trim((CharSequence) string3).toString()) == null || string2.length() <= 0) {
                string2 = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string2);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        String str4 = (String) objM11376constructorimpl;
        if (str4 == null) {
            return null;
        }
        lastKnownEpgUrl = str4;
        return str4;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object ensureXmltvLoaded$default(EpgDataStore epgDataStore, Context context, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        return epgDataStore.ensureXmltvLoaded(context, str, map, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.EpgDataStore$ensureXmltvLoaded$2, reason: invalid class name */
    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.EpgDataStore$ensureXmltvLoaded$2", f = "EpgParser.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {847, 434}, m = "invokeSuspend", n = {"cleanUrl", "$this$withLock_u24default$iv", "now", "lastAt", "$i$f$withLock", "cleanUrl", "$this$withLock_u24default$iv", "parser", "now", "lastAt", "$i$f$withLock", "$i$a$-withLock$default-EpgDataStore$ensureXmltvLoaded$2$1", "recheckNow", "recheckLast"}, s = {"L$0", "L$1", "J$0", "J$1", "I$0", "L$0", "L$1", "L$2", "J$0", "J$1", "I$0", "I$1", "J$2", "J$3"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ String $epgUrl;
        final /* synthetic */ Map<String, String> $headers;
        int I$0;
        int I$1;
        long J$0;
        long J$1;
        long J$2;
        long J$3;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Context context, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$epgUrl = str;
            this.$headers = map;
            this.$context = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$epgUrl, this.$headers, this.$context, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v0, types: [int] */
        /* JADX WARN: Type inference failed for: r2v1, types: [kotlinx.coroutines.sync.Mutex] */
        /* JADX WARN: Type inference failed for: r2v20 */
        /* JADX WARN: Type inference failed for: r2v21 */
        /* JADX WARN: Type inference failed for: r2v8, types: [kotlinx.coroutines.sync.Mutex] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            long j;
            long jCurrentTimeMillis;
            long jLongValue;
            Map<String, String> map;
            Context context;
            String str;
            Mutex mutex;
            int i;
            boolean z;
            Object objFetchXmlText;
            EpgParser epgParser;
            boolean z2;
            Mutex mutex2;
            Mutex mutex3;
            String str2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            ?? r2 = this.label;
            try {
                if (r2 != 0) {
                    if (r2 == 1) {
                        int i2 = this.I$0;
                        jLongValue = this.J$1;
                        jCurrentTimeMillis = this.J$0;
                        context = (Context) this.L$3;
                        j = 900000;
                        Map<String, String> map2 = (Map) this.L$2;
                        Mutex mutex4 = (Mutex) this.L$1;
                        str = (String) this.L$0;
                        ResultKt.throwOnFailure(obj);
                        i = i2;
                        mutex = mutex4;
                        map = map2;
                    } else {
                        if (r2 != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        epgParser = (EpgParser) this.L$2;
                        Mutex mutex5 = (Mutex) this.L$1;
                        String str3 = (String) this.L$0;
                        ResultKt.throwOnFailure(obj);
                        objFetchXmlText = obj;
                        str = str3;
                        z = false;
                        mutex3 = mutex5;
                    }
                    String str4 = (String) objFetchXmlText;
                    str2 = str4;
                    if (str2 != null || StringsKt.isBlank(str2)) {
                        z2 = z;
                        r2 = mutex3;
                    } else {
                        EpgParser.EpgResult nowNext = epgParser.parseNowNext(str4, System.currentTimeMillis());
                        EpgDataStore.xmltvFetchedAtByUrl.put(str, Boxing.boxLong(System.currentTimeMillis()));
                        EpgDataStore.INSTANCE.putXmltvResult(nowNext);
                        mutex2 = mutex3;
                        z2 = true;
                        r2 = mutex2;
                    }
                    Boolean boolBoxBoolean = Boxing.boxBoolean(z2);
                    r2.unlock(null);
                    return boolBoxBoolean;
                }
                j = 900000;
                ResultKt.throwOnFailure(obj);
                String string = StringsKt.trim((CharSequence) this.$epgUrl).toString();
                if (string.length() == 0) {
                    return Boxing.boxBoolean(false);
                }
                jCurrentTimeMillis = System.currentTimeMillis();
                Long l = (Long) EpgDataStore.xmltvFetchedAtByUrl.get(string);
                jLongValue = l != null ? l.longValue() : 0L;
                if (EpgDataStore.lastXmltvResult == null || jCurrentTimeMillis - jLongValue >= 900000) {
                    Mutex mutex6 = EpgDataStore.xmltvFetchMutex;
                    map = this.$headers;
                    context = this.$context;
                    this.L$0 = string;
                    this.L$1 = mutex6;
                    this.L$2 = map;
                    this.L$3 = context;
                    this.J$0 = jCurrentTimeMillis;
                    this.J$1 = jLongValue;
                    this.I$0 = 0;
                    this.label = 1;
                    if (mutex6.lock(null, this) != coroutine_suspended) {
                        str = string;
                        mutex = mutex6;
                        i = 0;
                    }
                    return coroutine_suspended;
                }
                return Boxing.boxBoolean(true);
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                Long l2 = (Long) EpgDataStore.xmltvFetchedAtByUrl.get(str);
                long jLongValue2 = l2 != null ? l2.longValue() : 0L;
                if (EpgDataStore.lastXmltvResult != null) {
                    mutex2 = mutex;
                    if (jCurrentTimeMillis2 - jLongValue2 < j) {
                        z2 = true;
                        r2 = mutex2;
                    }
                    Boolean boolBoxBoolean2 = Boxing.boxBoolean(z2);
                    r2.unlock(null);
                    return boolBoxBoolean2;
                }
                EpgParser epgParser2 = new EpgParser();
                this.L$0 = str;
                this.L$1 = mutex;
                this.L$2 = epgParser2;
                this.L$3 = null;
                this.J$0 = jCurrentTimeMillis;
                this.J$1 = jLongValue;
                this.I$0 = i;
                z = false;
                this.I$1 = 0;
                this.J$2 = jCurrentTimeMillis2;
                this.J$3 = jLongValue2;
                this.label = 2;
                objFetchXmlText = epgParser2.fetchXmlText(str, map, context, this);
                if (objFetchXmlText != coroutine_suspended) {
                    epgParser = epgParser2;
                    mutex3 = mutex;
                    String str5 = (String) objFetchXmlText;
                    str2 = str5;
                    if (str2 != null) {
                    }
                    z2 = z;
                    r2 = mutex3;
                    Boolean boolBoxBoolean3 = Boxing.boxBoolean(z2);
                    r2.unlock(null);
                    return boolBoxBoolean3;
                }
                return coroutine_suspended;
            } catch (Throwable th) {
                r2.unlock(null);
                throw th;
            }
        }
    }

    public final Object ensureXmltvLoaded(Context context, String str, Map<String, String> map, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, context, null), continuation);
    }

    public final void putXmltvResult(EpgParser.EpgResult result) {
        Intrinsics.checkNotNullParameter(result, "result");
        lastXmltvResult = result;
        notifyEpgUpdated();
    }

    public final void putChannelEpg(Channel channel, List<EpgParser.ProgramSlot> slots) {
        String string;
        Intrinsics.checkNotNullParameter(channel, "channel");
        List<EpgParser.ProgramSlot> list = slots;
        if (list == null || list.isEmpty()) {
            return;
        }
        slotsByChannelId.put(channel.getId(), slots);
        String tvgId = channel.getTvgId();
        if (tvgId != null && (string = StringsKt.trim((CharSequence) tvgId).toString()) != null) {
            if (string.length() <= 0) {
                string = null;
            }
            if (string != null) {
                slotsByTvgId.put(string, slots);
            }
        }
        String strNormalizeForMatch = normalizeForMatch(channel.getName());
        if (strNormalizeForMatch.length() > 0) {
            slotsByNormalizedName.put(strNormalizeForMatch, slots);
        }
    }

    public final List<EpgParser.ProgramSlot> getSlotsForChannel(Channel channel) {
        String string;
        List<EpgParser.ProgramSlot> list;
        List<EpgParser.ProgramSlot> list2;
        Map<String, List<EpgParser.ProgramSlot>> scheduleByChannelId;
        List<EpgParser.ProgramSlot> list3;
        Map<String, List<EpgParser.ProgramSlot>> scheduleByChannelId2;
        List<EpgParser.ProgramSlot> list4;
        if (channel == null) {
            return CollectionsKt.emptyList();
        }
        ConcurrentHashMap<String, List<EpgParser.ProgramSlot>> concurrentHashMap = slotsByChannelId;
        List<EpgParser.ProgramSlot> list5 = concurrentHashMap.get(channel.getId());
        if (list5 != null) {
            if (list5.isEmpty()) {
                list5 = null;
            }
            if (list5 != null) {
                return list5;
            }
        }
        EpgParser.EpgResult epgResult = lastXmltvResult;
        if (epgResult != null && (scheduleByChannelId2 = epgResult.getScheduleByChannelId()) != null && (list4 = scheduleByChannelId2.get(channel.getId())) != null) {
            if (list4.isEmpty()) {
                list4 = null;
            }
            if (list4 != null) {
                concurrentHashMap.put(channel.getId(), list4);
                return list4;
            }
        }
        String tvgId = channel.getTvgId();
        if (tvgId == null || (string = StringsKt.trim((CharSequence) tvgId).toString()) == null || string.length() <= 0) {
            string = null;
        }
        if (string != null) {
            List<EpgParser.ProgramSlot> list6 = slotsByTvgId.get(string);
            if (list6 != null) {
                if (list6.isEmpty()) {
                    list6 = null;
                }
                if (list6 != null) {
                    return list6;
                }
            }
            EpgParser.EpgResult epgResult2 = lastXmltvResult;
            if (epgResult2 != null && (scheduleByChannelId = epgResult2.getScheduleByChannelId()) != null && (list3 = scheduleByChannelId.get(string)) != null) {
                if (list3.isEmpty()) {
                    list3 = null;
                }
                if (list3 != null) {
                    concurrentHashMap.put(channel.getId(), list3);
                    return list3;
                }
            }
        }
        String strNormalizeForMatch = normalizeForMatch(channel.getName());
        if (strNormalizeForMatch.length() > 0) {
            ConcurrentHashMap<String, List<EpgParser.ProgramSlot>> concurrentHashMap2 = slotsByNormalizedName;
            List<EpgParser.ProgramSlot> list7 = concurrentHashMap2.get(strNormalizeForMatch);
            if (list7 != null) {
                if (list7.isEmpty()) {
                    list7 = null;
                }
                if (list7 != null) {
                    return list7;
                }
            }
            EpgParser.EpgResult epgResult3 = lastXmltvResult;
            if (epgResult3 != null) {
                String str = epgResult3.getDisplayNameToChannelIdNormalized().get(strNormalizeForMatch);
                String str2 = str;
                if (str2 != null && !StringsKt.isBlank(str2) && (list2 = epgResult3.getScheduleByChannelId().get(str)) != null) {
                    if (list2.isEmpty()) {
                        list2 = null;
                    }
                    if (list2 != null) {
                        concurrentHashMap.put(channel.getId(), list2);
                        concurrentHashMap2.put(strNormalizeForMatch, list2);
                        return list2;
                    }
                }
                double d = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
                String str3 = null;
                for (Map.Entry<String, String> entry : epgResult3.getDisplayNameToChannelIdNormalized().entrySet()) {
                    String key = entry.getKey();
                    String value = entry.getValue();
                    double dSimilarityDice = similarityDice(strNormalizeForMatch, key);
                    if (dSimilarityDice > d) {
                        str3 = value;
                        d = dSimilarityDice;
                    }
                }
                if (str3 != null && d >= 0.78d && (list = epgResult3.getScheduleByChannelId().get(str3)) != null) {
                    List<EpgParser.ProgramSlot> list8 = list.isEmpty() ? null : list;
                    if (list8 != null) {
                        slotsByChannelId.put(channel.getId(), list8);
                        slotsByNormalizedName.put(strNormalizeForMatch, list8);
                        return list8;
                    }
                }
            }
        }
        return CollectionsKt.emptyList();
    }

    public final boolean hasAnyEpgForChannel(Channel channel) {
        String currentEpgFull;
        if (channel == null) {
            return false;
        }
        String currentEpg = channel.getCurrentEpg();
        if ((currentEpg == null || StringsKt.isBlank(currentEpg)) && ((currentEpgFull = channel.getCurrentEpgFull()) == null || StringsKt.isBlank(currentEpgFull))) {
            return !getSlotsForChannel(channel).isEmpty();
        }
        return true;
    }

    public final boolean shouldFetchXtreamExtendedEpg(Channel channel, List<EpgParser.ProgramSlot> existingSlots, long nowMillis) {
        int i;
        String description;
        boolean z;
        Intrinsics.checkNotNullParameter(channel, "channel");
        Intrinsics.checkNotNullParameter(existingSlots, "existingSlots");
        Long l = xtreamFetchedAtByChannelKey.get(channel.getId() + "|" + channel.getUrl());
        if (nowMillis - (l != null ? l.longValue() : 0L) < 600000) {
            return false;
        }
        if (existingSlots.isEmpty()) {
            return true;
        }
        List<EpgParser.ProgramSlot> list = existingSlots;
        boolean z2 = list instanceof Collection;
        if (z2 && list.isEmpty()) {
            i = 0;
        } else {
            Iterator<T> it = list.iterator();
            i = 0;
            while (it.hasNext()) {
                if (((EpgParser.ProgramSlot) it.next()).getEndMillis() > nowMillis && (i = i + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        if (!z2 || !list.isEmpty()) {
            Iterator<T> it2 = list.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    z = false;
                    break;
                }
                EpgParser.ProgramSlot programSlot = (EpgParser.ProgramSlot) it2.next();
                if (programSlot.getEndMillis() > nowMillis && (description = programSlot.getDescription()) != null && !StringsKt.isBlank(description)) {
                    z = true;
                    break;
                }
            }
        } else {
            z = false;
            break;
        }
        return i <= 2 || !z;
    }

    public final XtreamEpgTarget extractXtreamTarget(Channel channel, Provider provider) {
        String str;
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (provider instanceof Provider.Xtream) {
            Provider.Xtream xtream = (Provider.Xtream) provider;
            String strTrimEnd = StringsKt.trimEnd(StringsKt.trim((CharSequence) xtream.getXtreamProvider().getServerUrl()).toString(), '/');
            String string = StringsKt.trim((CharSequence) xtream.getXtreamProvider().getUsername()).toString();
            String string2 = StringsKt.trim((CharSequence) xtream.getXtreamProvider().getPassword()).toString();
            String strExtractXtreamStreamId = extractXtreamStreamId(channel);
            if (strTrimEnd.length() > 0 && string.length() > 0 && string2.length() > 0 && (str = strExtractXtreamStreamId) != null && !StringsKt.isBlank(str)) {
                return new XtreamEpgTarget(strTrimEnd, string, string2, strExtractXtreamStreamId);
            }
        }
        Matcher matcher = xtreamUrlPattern.matcher(StringsKt.trim((CharSequence) channel.getUrl()).toString());
        if (matcher.matches()) {
            String strGroup = matcher.group(1);
            String strTrimEnd2 = strGroup != null ? StringsKt.trimEnd(strGroup, '/') : null;
            if (strTrimEnd2 == null) {
                strTrimEnd2 = "";
            }
            String strGroup2 = matcher.group(2);
            if (strGroup2 == null) {
                strGroup2 = "";
            }
            String strGroup3 = matcher.group(3);
            if (strGroup3 == null) {
                strGroup3 = "";
            }
            String strGroup4 = matcher.group(4);
            String str2 = strGroup4 != null ? strGroup4 : "";
            if (strTrimEnd2.length() > 0 && strGroup2.length() > 0 && strGroup3.length() > 0 && str2.length() > 0) {
                return new XtreamEpgTarget(strTrimEnd2, strGroup2, strGroup3, str2);
            }
        }
        return null;
    }

    private final String extractXtreamStreamId(Channel channel) {
        String strGroup;
        int i = 0;
        if (StringsKt.startsWith$default(channel.getId(), "L_", false, 2, (Object) null)) {
            String string = StringsKt.trim((CharSequence) StringsKt.removePrefix(channel.getId(), (CharSequence) "L_")).toString();
            String str = string;
            while (true) {
                if (i >= str.length()) {
                    if (str.length() <= 0) {
                        break;
                    }
                    return string;
                }
                if (!Character.isDigit(str.charAt(i))) {
                    break;
                }
                i++;
            }
        }
        Matcher matcher = xtreamUrlPattern.matcher(StringsKt.trim((CharSequence) channel.getUrl()).toString());
        if (!matcher.matches() || (strGroup = matcher.group(4)) == null || strGroup.length() <= 0) {
            return null;
        }
        return strGroup;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object fetchXtreamChannelSchedule$default(EpgDataStore epgDataStore, Channel channel, XtreamEpgTarget xtreamEpgTarget, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        return epgDataStore.fetchXtreamChannelSchedule(channel, xtreamEpgTarget, map, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.EpgDataStore$fetchXtreamChannelSchedule$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/EpgParser$ProgramSlot;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.EpgDataStore$fetchXtreamChannelSchedule$2", f = "EpgParser.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05782 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends EpgParser.ProgramSlot>>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ XtreamEpgTarget $target;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05782(Channel channel, XtreamEpgTarget xtreamEpgTarget, Map<String, String> map, Continuation<? super C05782> continuation) {
            super(2, continuation);
            this.$channel = channel;
            this.$target = xtreamEpgTarget;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05782(this.$channel, this.$target, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends EpgParser.ProgramSlot>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<EpgParser.ProgramSlot>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<EpgParser.ProgramSlot>> continuation) {
            return ((C05782) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            long jCurrentTimeMillis = System.currentTimeMillis();
            EpgDataStore.xtreamFetchedAtByChannelKey.put(this.$channel.getId() + "|" + this.$channel.getUrl(), Boxing.boxLong(jCurrentTimeMillis));
            String strEncode = URLEncoder.encode(this.$target.getUsername(), "UTF-8");
            String strEncode2 = URLEncoder.encode(this.$target.getPassword(), "UTF-8");
            String strEncode3 = URLEncoder.encode(this.$target.getStreamId(), "UTF-8");
            List<EpgParser.ProgramSlot> listFetchAndParseXtreamEpgEndpoint = EpgDataStore.INSTANCE.fetchAndParseXtreamEpgEndpoint(this.$target.getServerUrl() + "/player_api.php?username=" + strEncode + "&password=" + strEncode2 + "&action=get_simple_data_table&stream_id=" + strEncode3, this.$headers);
            if (listFetchAndParseXtreamEpgEndpoint.size() <= 2) {
                List<EpgParser.ProgramSlot> listFetchAndParseXtreamEpgEndpoint2 = EpgDataStore.INSTANCE.fetchAndParseXtreamEpgEndpoint(this.$target.getServerUrl() + "/player_api.php?username=" + strEncode + "&password=" + strEncode2 + "&action=get_short_epg&stream_id=" + strEncode3 + "&limit=40", this.$headers);
                if (listFetchAndParseXtreamEpgEndpoint2.size() > listFetchAndParseXtreamEpgEndpoint.size()) {
                    listFetchAndParseXtreamEpgEndpoint = listFetchAndParseXtreamEpgEndpoint2;
                }
            }
            if (!listFetchAndParseXtreamEpgEndpoint.isEmpty()) {
                EpgDataStore.INSTANCE.putChannelEpg(this.$channel, listFetchAndParseXtreamEpgEndpoint);
            }
            return listFetchAndParseXtreamEpgEndpoint;
        }
    }

    public final Object fetchXtreamChannelSchedule(Channel channel, XtreamEpgTarget xtreamEpgTarget, Map<String, String> map, Continuation<? super List<EpgParser.ProgramSlot>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05782(channel, xtreamEpgTarget, map, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:13:0x003d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [java.util.Map, java.util.Map<java.lang.String, java.lang.String>] */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v2, types: [java.util.List<com.gunes.tv.EpgParser$ProgramSlot>] */
    /* JADX WARN: Type inference failed for: r8v22 */
    /* JADX WARN: Type inference failed for: r8v23 */
    /* JADX WARN: Type inference failed for: r8v4, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r8v5 */
    public final List<EpgParser.ProgramSlot> fetchAndParseXtreamEpgEndpoint(String url, Map<String, String> headers) throws Throwable {
        String str;
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                try {
                    URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
                    Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                    HttpURLConnection httpURLConnection2 = (HttpURLConnection) uRLConnectionOpenConnection;
                    httpURLConnection2.setConnectTimeout(8000);
                    httpURLConnection2.setReadTimeout(10000);
                    httpURLConnection2.setInstanceFollowRedirects(true);
                    httpURLConnection2.setRequestMethod(ShareTarget.METHOD_GET);
                    if (headers == 0 || (str = (String) headers.get("User-Agent")) == null) {
                        str = "IPTVSmartersPlayer";
                    } else {
                        if (StringsKt.isBlank(str)) {
                            str = null;
                        }
                        if (str == null) {
                            str = "IPTVSmartersPlayer";
                        }
                    }
                    httpURLConnection2.setRequestProperty("User-Agent", str);
                    if (headers != 0) {
                        for (Map.Entry entry : headers.entrySet()) {
                            String str2 = (String) entry.getKey();
                            String str3 = (String) entry.getValue();
                            if (!StringsKt.equals(str2, "User-Agent", true) && !StringsKt.isBlank(str2) && !StringsKt.isBlank(str3)) {
                                httpURLConnection2.setRequestProperty(str2, str3);
                            }
                        }
                    }
                    try {
                        int responseCode = httpURLConnection2.getResponseCode();
                        if (200 > responseCode || responseCode >= 300) {
                            List<EpgParser.ProgramSlot> listEmptyList = CollectionsKt.emptyList();
                            try {
                                httpURLConnection2.disconnect();
                            } catch (Exception unused) {
                            }
                            return listEmptyList;
                        }
                        InputStream inputStream = httpURLConnection2.getInputStream();
                        Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                        Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
                        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                        try {
                            String text = TextStreamsKt.readText(bufferedReader);
                            CloseableKt.closeFinally(bufferedReader, null);
                            if (StringsKt.isBlank(text)) {
                                List<EpgParser.ProgramSlot> listEmptyList2 = CollectionsKt.emptyList();
                                try {
                                    httpURLConnection2.disconnect();
                                } catch (Exception unused2) {
                                }
                                return listEmptyList2;
                            }
                            List<EpgParser.ProgramSlot> xtreamEpgJson = parseXtreamEpgJson(text);
                            httpURLConnection2.disconnect();
                            headers = xtreamEpgJson;
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(bufferedReader, th);
                                throw th2;
                            }
                        }
                    } catch (Exception e) {
                        httpURLConnection = httpURLConnection2;
                        e = e;
                        Log.w(TAG, "Xtream EPG isteği başarısız: " + e.getMessage());
                        headers = CollectionsKt.emptyList();
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                            headers = headers;
                        }
                        return headers;
                    } catch (Throwable th3) {
                        httpURLConnection = httpURLConnection2;
                        th = th3;
                        if (httpURLConnection != null) {
                            try {
                                httpURLConnection.disconnect();
                            } catch (Exception unused3) {
                            }
                        }
                        throw th;
                    }
                } catch (Exception e2) {
                    e = e2;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Exception unused4) {
        }
        return headers;
    }

    private final List<EpgParser.ProgramSlot> parseXtreamEpgJson(String jsonText) {
        String string;
        String string2;
        try {
            JSONArray jSONArrayOptJSONArray = new JSONObject(jsonText).optJSONArray("epg_listings");
            if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() != 0) {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US);
                simpleDateFormat.setTimeZone(TimeZone.getDefault());
                ArrayList arrayList = new ArrayList(jSONArrayOptJSONArray.length());
                int length = jSONArrayOptJSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        String strOptString = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                        String strDecodeBase64OrPlain = decodeBase64OrPlain(StringsKt.trim((CharSequence) strOptString).toString());
                        if (strDecodeBase64OrPlain != null && (string = StringsKt.trim((CharSequence) strDecodeBase64OrPlain).toString()) != null) {
                            String str = null;
                            String str2 = string.length() > 0 ? string : null;
                            if (str2 != null) {
                                String strOptString2 = jSONObjectOptJSONObject.optString("description", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                String strDecodeBase64OrPlain2 = decodeBase64OrPlain(StringsKt.trim((CharSequence) strOptString2).toString());
                                if (strDecodeBase64OrPlain2 != null) {
                                    String strReplace = new Regex("\\s+").replace(strDecodeBase64OrPlain2, " ");
                                    if (strReplace != null && (string2 = StringsKt.trim((CharSequence) strReplace).toString()) != null) {
                                        if (string2.length() <= 0) {
                                            string2 = null;
                                        }
                                        if (string2 != null) {
                                            if (string2.length() > 320) {
                                                String strSubstring = string2.substring(0, 319);
                                                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                                string2 = StringsKt.trimEnd((CharSequence) strSubstring).toString() + "…";
                                            }
                                            str = string2;
                                        }
                                    }
                                }
                                String str3 = str;
                                String strOptString3 = jSONObjectOptJSONObject.optString("start_timestamp", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                                String strOptString4 = jSONObjectOptJSONObject.optString("start", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                                long xtreamTimestamp = parseXtreamTimestamp(strOptString3, strOptString4, simpleDateFormat);
                                String strOptString5 = jSONObjectOptJSONObject.optString("stop_timestamp", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                                String strOptString6 = jSONObjectOptJSONObject.optString("end", "");
                                Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                                long xtreamTimestamp2 = parseXtreamTimestamp(strOptString5, strOptString6, simpleDateFormat);
                                if (xtreamTimestamp > 0 && xtreamTimestamp2 > xtreamTimestamp) {
                                    arrayList.add(new EpgParser.ProgramSlot(str2, xtreamTimestamp, xtreamTimestamp2, str3, null, null, 48, null));
                                }
                            }
                        }
                    }
                }
                List listSortedWith = CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.EpgDataStore$parseXtreamEpgJson$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Long.valueOf(((EpgParser.ProgramSlot) t).getStartMillis()), Long.valueOf(((EpgParser.ProgramSlot) t2).getStartMillis()));
                    }
                });
                HashSet hashSet = new HashSet();
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : listSortedWith) {
                    EpgParser.ProgramSlot programSlot = (EpgParser.ProgramSlot) obj;
                    if (hashSet.add(programSlot.getStartMillis() + "_" + programSlot.getEndMillis() + "_" + programSlot.getTitle())) {
                        arrayList2.add(obj);
                    }
                }
                return arrayList2;
            }
            return CollectionsKt.emptyList();
        } catch (Exception unused) {
            return CollectionsKt.emptyList();
        }
    }

    private final long parseXtreamTimestamp(String timestampSec, String dateTimeStr, SimpleDateFormat sqlDateFormat) {
        Long longOrNull = StringsKt.toLongOrNull(StringsKt.trim((CharSequence) timestampSec).toString());
        if (longOrNull != null && longOrNull.longValue() > 1000000000) {
            return longOrNull.longValue() > MediaPeriodQueue.INITIAL_RENDERER_POSITION_OFFSET_US ? longOrNull.longValue() : longOrNull.longValue() * 1000;
        }
        String string = StringsKt.trim((CharSequence) dateTimeStr).toString();
        if (string.length() <= 0) {
            return 0L;
        }
        try {
            Date date = sqlDateFormat.parse(string);
            if (date != null) {
                return date.getTime();
            }
            return 0L;
        } catch (Exception unused) {
            return 0L;
        }
    }

    private final String decodeBase64OrPlain(String raw) {
        boolean z;
        String str = raw;
        if (StringsKt.isBlank(str)) {
            return null;
        }
        String string = StringsKt.trim((CharSequence) str).toString();
        if (string.length() >= 4 && string.length() % 4 == 0) {
            String str2 = string;
            for (int i = 0; i < str2.length(); i++) {
                char cCharAt = str2.charAt(i);
                if (Character.isLetterOrDigit(cCharAt) || cCharAt == '+' || cCharAt == '/' || cCharAt == '=') {
                }
            }
            try {
                byte[] bArrDecode = Base64.decode(string, 0);
                Intrinsics.checkNotNull(bArrDecode);
                String string2 = StringsKt.trim((CharSequence) new String(bArrDecode, Charsets.UTF_8)).toString();
                String str3 = string2;
                int i2 = 0;
                while (true) {
                    if (i2 >= str3.length()) {
                        z = false;
                        break;
                    }
                    char cCharAt2 = str3.charAt(i2);
                    if (cCharAt2 < ' ' && cCharAt2 != '\n' && cCharAt2 != '\r' && cCharAt2 != '\t') {
                        z = true;
                        break;
                    }
                    i2++;
                }
                if (string2.length() > 0 && !z && !StringsKt.contains$default((CharSequence) string2, Utf8.REPLACEMENT_CHARACTER, false, 2, (Object) null)) {
                    return string2;
                }
            } catch (Exception unused) {
            }
        }
        return string;
    }

    public final String formatNowNextFromSlots(List<EpgParser.ProgramSlot> slots, long nowMillis) {
        EpgParser.ProgramSlot programSlotPrevious;
        Object next;
        String title;
        String title2;
        Intrinsics.checkNotNullParameter(slots, "slots");
        if (slots.isEmpty()) {
            return null;
        }
        ListIterator<EpgParser.ProgramSlot> listIterator = slots.listIterator(slots.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                programSlotPrevious = null;
                break;
            }
            programSlotPrevious = listIterator.previous();
            EpgParser.ProgramSlot programSlot = programSlotPrevious;
            long startMillis = programSlot.getStartMillis();
            if (nowMillis < programSlot.getEndMillis() && startMillis <= nowMillis) {
                break;
            }
        }
        EpgParser.ProgramSlot programSlot2 = programSlotPrevious;
        Iterator<T> it = slots.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            EpgParser.ProgramSlot programSlot3 = (EpgParser.ProgramSlot) next;
            if (programSlot3.getStartMillis() >= nowMillis && !Intrinsics.areEqual(programSlot3, programSlot2)) {
                break;
            }
        }
        EpgParser.ProgramSlot programSlot4 = (EpgParser.ProgramSlot) next;
        String string = (programSlot2 == null || (title2 = programSlot2.getTitle()) == null) ? null : StringsKt.trim((CharSequence) title2).toString();
        if (string == null) {
            string = "";
        }
        String string2 = (programSlot4 == null || (title = programSlot4.getTitle()) == null) ? null : StringsKt.trim((CharSequence) title).toString();
        String str = string2 != null ? string2 : "";
        String str2 = string;
        if (str2.length() > 0 && str.length() > 0) {
            return "▶ " + string + "\n⏭ " + str;
        }
        if (str2.length() > 0) {
            return "▶ " + string;
        }
        if (str.length() <= 0) {
            return null;
        }
        return "⏭ " + str;
    }

    public final String formatFullScheduleFromSlots(List<EpgParser.ProgramSlot> slots, long nowMillis) {
        List listTakeLast;
        SimpleDateFormat simpleDateFormat;
        String str;
        String string;
        String upperCase;
        EpgDataStore epgDataStore = this;
        long j = nowMillis;
        List<EpgParser.ProgramSlot> list = slots;
        if (list == null || list.isEmpty()) {
            return null;
        }
        SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("HH:mm", new Locale("tr", "TR"));
        simpleDateFormat2.setTimeZone(TimeZone.getDefault());
        SimpleDateFormat simpleDateFormat3 = new SimpleDateFormat("dd MMM EEEE", new Locale("tr", "TR"));
        simpleDateFormat3.setTimeZone(TimeZone.getDefault());
        ArrayList arrayList = new ArrayList();
        for (Object obj : slots) {
            if (((EpgParser.ProgramSlot) obj).getEndMillis() > j) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (!arrayList2.isEmpty()) {
            listTakeLast = CollectionsKt.take(arrayList2, 60);
        } else {
            listTakeLast = CollectionsKt.takeLast(slots, 24);
        }
        StringBuilder sb = new StringBuilder(listTakeLast.size() * 42);
        String strDayKey = epgDataStore.dayKey(j);
        String strDayKey2 = epgDataStore.dayKey(CalendarModelKt.MillisecondsIn24Hours + j);
        Iterator it = listTakeLast.iterator();
        String str2 = null;
        while (it.hasNext()) {
            EpgParser.ProgramSlot programSlot = (EpgParser.ProgramSlot) it.next();
            String title = programSlot.getTitle();
            String string2 = title != null ? StringsKt.trim((CharSequence) title).toString() : null;
            if (string2 == null) {
                string2 = "";
            }
            if (string2.length() != 0) {
                SimpleDateFormat simpleDateFormat4 = simpleDateFormat3;
                String strDayKey3 = epgDataStore.dayKey(programSlot.getStartMillis());
                if (Intrinsics.areEqual(strDayKey3, str2)) {
                    it = it;
                    simpleDateFormat = simpleDateFormat4;
                } else {
                    if (sb.length() > 0) {
                        sb.append("\n\n");
                    }
                    if (Intrinsics.areEqual(strDayKey3, strDayKey)) {
                        upperCase = "BUGÜN";
                    } else {
                        if (Intrinsics.areEqual(strDayKey3, strDayKey2)) {
                            upperCase = "YARIN";
                        } else {
                            simpleDateFormat = simpleDateFormat4;
                            String str3 = simpleDateFormat.format(new Date(programSlot.getStartMillis()));
                            Intrinsics.checkNotNullExpressionValue(str3, "format(...)");
                            upperCase = str3.toUpperCase(new Locale("tr", "TR"));
                            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
                        }
                        sb.append("── ");
                        sb.append(upperCase);
                        sb.append(" ──");
                        str2 = strDayKey3;
                    }
                    simpleDateFormat = simpleDateFormat4;
                    sb.append("── ");
                    sb.append(upperCase);
                    sb.append(" ──");
                    str2 = strDayKey3;
                }
                if (j < programSlot.getStartMillis() || j >= programSlot.getEndMillis()) {
                    str = programSlot.getStartMillis() > j ? "⏭" : "•";
                } else {
                    str = "▶";
                }
                String str4 = simpleDateFormat2.format(new Date(programSlot.getStartMillis()));
                String str5 = simpleDateFormat2.format(new Date(programSlot.getEndMillis()));
                sb.append('\n');
                sb.append(str);
                sb.append(' ');
                sb.append(str4);
                sb.append('-');
                sb.append(str5);
                sb.append("  ");
                sb.append(string2);
                String description = programSlot.getDescription();
                if (description != null && (string = StringsKt.trim((CharSequence) description).toString()) != null) {
                    if (string.length() <= 0) {
                        string = null;
                    }
                    if (string != null) {
                        sb.append("\n    ");
                        sb.append(string);
                    }
                }
                it = it;
                j = nowMillis;
                simpleDateFormat3 = simpleDateFormat;
                epgDataStore = this;
            }
        }
        if (sb.length() <= 0) {
            sb = null;
        }
        if (sb != null) {
            return sb.toString();
        }
        return null;
    }

    private final String dayKey(long millis) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(millis);
        return calendar.get(1) + "-" + calendar.get(6);
    }

    public final String normalizeForMatch(String input) {
        String str = input;
        if (str == null || StringsKt.isBlank(str)) {
            return "";
        }
        String lowerCase = input.toLowerCase(new Locale("tr", "TR"));
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        return new Regex("[^a-z0-9]+").replace(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, (char) 305, 'i', false, 4, (Object) null), (char) 304, 'i', false, 4, (Object) null), (char) 351, 's', false, 4, (Object) null), (char) 350, 's', false, 4, (Object) null), (char) 287, 'g', false, 4, (Object) null), (char) 286, 'g', false, 4, (Object) null), (char) 252, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 220, AbstractJsonLexerKt.UNICODE_ESC, false, 4, (Object) null), (char) 246, 'o', false, 4, (Object) null), (char) 214, 'o', false, 4, (Object) null), (char) 231, 'c', false, 4, (Object) null), (char) 199, 'c', false, 4, (Object) null), "");
    }

    private final double similarityDice(String a, String b) {
        if (!StringsKt.isBlank(a) && !StringsKt.isBlank(b)) {
            if (Intrinsics.areEqual(a, b)) {
                return 1.0d;
            }
            if (a.length() >= 2 && b.length() >= 2) {
                HashMap map = new HashMap(a.length());
                int length = a.length() - 1;
                for (int i = 0; i < length; i++) {
                    String strSubstring = a.substring(i, i + 2);
                    Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                    HashMap map2 = map;
                    Integer num = (Integer) map.get(strSubstring);
                    map2.put(strSubstring, Integer.valueOf((num != null ? num.intValue() : 0) + 1));
                }
                HashMap map3 = new HashMap(b.length());
                int length2 = b.length() - 1;
                for (int i2 = 0; i2 < length2; i2++) {
                    String strSubstring2 = b.substring(i2, i2 + 2);
                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                    HashMap map4 = map3;
                    Integer num2 = (Integer) map3.get(strSubstring2);
                    map4.put(strSubstring2, Integer.valueOf((num2 != null ? num2.intValue() : 0) + 1));
                }
                int iMin = 0;
                for (Map.Entry entry : map.entrySet()) {
                    String str = (String) entry.getKey();
                    int iIntValue = ((Number) entry.getValue()).intValue();
                    Integer num3 = (Integer) map3.get(str);
                    iMin += Math.min(iIntValue, num3 != null ? num3.intValue() : 0);
                }
                return (((double) iMin) * 2.0d) / ((double) ((a.length() - 1) + (b.length() - 1)));
            }
        }
        return FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
    }
}
