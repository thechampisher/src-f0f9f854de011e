package com.gunes.tv;

import android.util.Base64;
import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.common.C;
import androidx.media3.common.MimeTypes;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okhttp3.internal.url._UrlKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010 \n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\r\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J-\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00050\u000b2\u0006\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u0016H\u0000¢\u0006\u0002\b\u0018J\u001e\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00050\u000b2\u0006\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\u001cH\u0002J\u0018\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\nH\u0002JL\u0010 \u001a\b\u0012\u0004\u0012\u00020!0\u000b2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\r2\u0006\u0010%\u001a\u00020\r2\u0006\u0010&\u001a\u00020\u00052\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010'\u001a\u00020\u00052\u0006\u0010(\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)J\u0015\u0010*\u001a\u00020\u00052\u0006\u0010+\u001a\u00020\u0005H\u0000¢\u0006\u0002\b,J+\u0010-\u001a\b\u0012\u0004\u0012\u00020!0\u000b2\u0006\u0010.\u001a\u00020\u00052\u0006\u0010$\u001a\u00020\r2\u0006\u0010%\u001a\u00020\rH\u0000¢\u0006\u0002\b/R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R \u0010\b\u001a\u0014\u0012\u0004\u0012\u00020\n\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u000b0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\r0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00050\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000¨\u00060"}, d2 = {"Lcom/gunes/tv/GeminiAudioSubtitleClient;", "", "<init>", "()V", "TAG", "", "JSON_MEDIA_TYPE", "Lokhttp3/MediaType;", "discoveredModelsCache", "Ljava/util/concurrent/ConcurrentHashMap;", "", "", "modelCooldownUntilMs", "", "stickyWorkingModelByPref", "FALLBACK_DIVERSE_MODELS", "lastGeminiRequestStartedAtMs", "geminiPacerMutex", "Lkotlinx/coroutines/sync/Mutex;", "selectBestGeminiFlashModelsFromListJson", "modelsListJson", "preferLite", "", "preferPro", "selectBestGeminiFlashModelsFromListJson$app_release", "resolveCandidateModels", "cleanApiKey", "preferredModel", "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;", "extractGoogleErrorMessage", "respText", "httpCode", "transcribeAndTranslateWav", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "wavBytes", "", "chunkStartOffsetMs", "chunkDurationMs", "apiKey", "sourceLangCode", "targetLangCode", "([BJJLjava/lang/String;Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "extractGeminiCandidateText", "apiResponseJson", "extractGeminiCandidateText$app_release", "parseAiSubtitleJsonArray", "rawJson", "parseAiSubtitleJsonArray$app_release", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GeminiAudioSubtitleClient {
    private static final String TAG = "GeminiSubtitleClient";
    private static volatile long lastGeminiRequestStartedAtMs;
    public static final GeminiAudioSubtitleClient INSTANCE = new GeminiAudioSubtitleClient();
    private static final MediaType JSON_MEDIA_TYPE = MediaType.INSTANCE.get("application/json; charset=utf-8");
    private static final ConcurrentHashMap<Integer, List<String>> discoveredModelsCache = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Long> modelCooldownUntilMs = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, String> stickyWorkingModelByPref = new ConcurrentHashMap<>();
    private static final List<String> FALLBACK_DIVERSE_MODELS = CollectionsKt.listOf((Object[]) new String[]{"gemini-flash-lite-latest", "gemini-flash-latest", "gemini-3.1-flash-lite-preview", "gemini-3-flash-preview"});
    private static final Mutex geminiPacerMutex = MutexKt.Mutex$default(false, 1, null);
    public static final int $stable = 8;

    private GeminiAudioSubtitleClient() {
    }

    public static /* synthetic */ List selectBestGeminiFlashModelsFromListJson$app_release$default(GeminiAudioSubtitleClient geminiAudioSubtitleClient, String str, boolean z, boolean z2, int i, Object obj) {
        if ((i & 4) != 0) {
            z2 = false;
        }
        return geminiAudioSubtitleClient.selectBestGeminiFlashModelsFromListJson$app_release(str, z, z2);
    }

    /* JADX WARN: Code duplicated, block: B:157:0x0178 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:162:0x0175 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:? A[LOOP:1: B:69:0x0154->B:163:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:41:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:63:0x0138  */
    /* JADX WARN: Code duplicated, block: B:68:0x0150  */
    /* JADX WARN: Code duplicated, block: B:71:0x015a  */
    /* JADX WARN: Code duplicated, block: B:73:0x0167  */
    /* JADX WARN: Code duplicated, block: B:74:0x016c  */
    public final List<String> selectBestGeminiFlashModelsFromListJson$app_release(String modelsListJson, boolean preferLite, boolean preferPro) {
        Object objM11376constructorimpl;
        List<List> listListOf;
        JsonObject asJsonObject;
        String string;
        JsonArray asJsonArray;
        Iterable iterableUntil;
        Iterator it;
        JsonElement jsonElement;
        String asString;
        String asString2;
        Intrinsics.checkNotNullParameter(modelsListJson, "modelsListJson");
        try {
            Result.Companion companion = Result.INSTANCE;
            GeminiAudioSubtitleClient geminiAudioSubtitleClient = this;
            objM11376constructorimpl = Result.m11376constructorimpl(JsonParser.parseString(modelsListJson).getAsJsonObject());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Integer numValueOf = null;
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        JsonObject jsonObject = (JsonObject) objM11376constructorimpl;
        if (jsonObject == null) {
            return CollectionsKt.emptyList();
        }
        JsonArray asJsonArray2 = jsonObject.getAsJsonArray("models");
        if (asJsonArray2 == null) {
            return CollectionsKt.emptyList();
        }
        List listListOf2 = CollectionsKt.listOf((Object[]) new String[]{"tts", "image", "imagen", "veo", "embedding", "aqa", "robotics", "computer-use", "learnlm", "gemma", "vision", "thinking", "audio-dialog", "live", "1.0", "1.5", "2.0", "2.5"});
        ArrayList arrayList = new ArrayList();
        int size = asJsonArray2.size();
        for (int i = 0; i < size; i++) {
            JsonElement jsonElement2 = asJsonArray2.get(i);
            if (jsonElement2 != null) {
                if (!jsonElement2.isJsonObject()) {
                    jsonElement2 = null;
                }
                if (jsonElement2 != null && (asJsonObject = jsonElement2.getAsJsonObject()) != null) {
                    JsonElement jsonElement3 = asJsonObject.get("name");
                    if (jsonElement3 == null) {
                        string = null;
                    } else {
                        if (jsonElement3.isJsonNull()) {
                            jsonElement3 = null;
                        }
                        if (jsonElement3 == null || (asString2 = jsonElement3.getAsString()) == null) {
                            string = null;
                        } else {
                            string = StringsKt.trim((CharSequence) asString2).toString();
                        }
                    }
                    if (string == null) {
                        string = "";
                    }
                    String string2 = StringsKt.trim((CharSequence) StringsKt.removePrefix(string, (CharSequence) "models/")).toString();
                    Locale ROOT = Locale.ROOT;
                    Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                    String lowerCase = string2.toLowerCase(ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                    if (StringsKt.startsWith$default(lowerCase, "gemini-", false, 2, (Object) null)) {
                        String str = lowerCase;
                        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "flash", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pro", false, 2, (Object) null)) {
                            List list = listListOf2;
                            if ((list instanceof Collection) && list.isEmpty()) {
                                asJsonArray = asJsonObject.getAsJsonArray("supportedGenerationMethods");
                                if (asJsonArray != null) {
                                    iterableUntil = RangesKt.until(0, asJsonArray.size());
                                    if (iterableUntil instanceof Collection) {
                                        it = iterableUntil.iterator();
                                        while (it.hasNext()) {
                                            jsonElement = asJsonArray.get(((IntIterator) it).nextInt());
                                            if (jsonElement != null) {
                                                asString = jsonElement.getAsString();
                                            } else {
                                                asString = null;
                                            }
                                            if (Intrinsics.areEqual(asString, "generateContent")) {
                                                arrayList.add(string2);
                                                break;
                                                break;
                                            }
                                        }
                                    } else {
                                        it = iterableUntil.iterator();
                                        while (it.hasNext()) {
                                            jsonElement = asJsonArray.get(((IntIterator) it).nextInt());
                                            if (jsonElement != null) {
                                                asString = jsonElement.getAsString();
                                            } else {
                                                asString = null;
                                            }
                                            if (Intrinsics.areEqual(asString, "generateContent")) {
                                                arrayList.add(string2);
                                                break;
                                                break;
                                            }
                                        }
                                    }
                                }
                            } else {
                                Iterator it2 = list.iterator();
                                while (true) {
                                    if (it2.hasNext()) {
                                        if (StringsKt.contains$default((CharSequence) str, (CharSequence) it2.next(), false, 2, (Object) null)) {
                                        }
                                    } else {
                                        asJsonArray = asJsonObject.getAsJsonArray("supportedGenerationMethods");
                                        if (asJsonArray != null) {
                                            iterableUntil = RangesKt.until(0, asJsonArray.size());
                                            if ((iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                                                it = iterableUntil.iterator();
                                                while (it.hasNext()) {
                                                    jsonElement = asJsonArray.get(((IntIterator) it).nextInt());
                                                    if (jsonElement != null) {
                                                        asString = jsonElement.getAsString();
                                                    } else {
                                                        asString = null;
                                                    }
                                                    if (Intrinsics.areEqual(asString, "generateContent")) {
                                                        arrayList.add(string2);
                                                        break;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return CollectionsKt.emptyList();
        }
        List listSortedWith = CollectionsKt.sortedWith(CollectionsKt.distinct(arrayList), new Comparator() { // from class: com.gunes.tv.GeminiAudioSubtitleClient$selectBestGeminiFlashModelsFromListJson$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Integer.valueOf(GeminiAudioSubtitleClient.selectBestGeminiFlashModelsFromListJson$versionScore((String) t2)), Integer.valueOf(GeminiAudioSubtitleClient.selectBestGeminiFlashModelsFromListJson$versionScore((String) t)));
            }
        });
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : listSortedWith) {
            String str2 = (String) obj;
            if (StringsKt.contains((CharSequence) str2, (CharSequence) "flash", true) && StringsKt.contains((CharSequence) str2, (CharSequence) "lite", true)) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = arrayList2;
        ArrayList arrayList4 = new ArrayList();
        for (Object obj2 : listSortedWith) {
            String str3 = (String) obj2;
            String str4 = str3;
            if (StringsKt.contains((CharSequence) str4, (CharSequence) "flash", true) && !StringsKt.contains((CharSequence) str4, (CharSequence) "lite", true) && !StringsKt.startsWith(str3, "gemini-2.", true)) {
                arrayList4.add(obj2);
            }
        }
        ArrayList arrayList5 = arrayList4;
        ArrayList arrayList6 = new ArrayList();
        for (Object obj3 : listSortedWith) {
            String str5 = (String) obj3;
            String str6 = str5;
            if (StringsKt.contains((CharSequence) str6, (CharSequence) "flash", true) && !StringsKt.contains((CharSequence) str6, (CharSequence) "lite", true) && StringsKt.startsWith(str5, "gemini-2.", true)) {
                arrayList6.add(obj3);
            }
        }
        ArrayList arrayList7 = arrayList6;
        ArrayList arrayList8 = new ArrayList();
        for (Object obj4 : listSortedWith) {
            String str7 = (String) obj4;
            if (StringsKt.contains((CharSequence) str7, (CharSequence) "pro", true) && !StringsKt.contains((CharSequence) str7, (CharSequence) "flash", true)) {
                arrayList8.add(obj4);
            }
        }
        ArrayList arrayList9 = arrayList8;
        if (preferPro) {
            listListOf = CollectionsKt.listOf((Object[]) new List[]{arrayList9, arrayList3, arrayList7, arrayList5});
        } else if (preferLite) {
            listListOf = CollectionsKt.listOf((Object[]) new List[]{arrayList3, arrayList7, arrayList5});
        } else {
            listListOf = CollectionsKt.listOf((Object[]) new List[]{arrayList3, arrayList7, arrayList5});
        }
        ArrayList arrayList10 = new ArrayList();
        Iterator it3 = listListOf.iterator();
        if (it3.hasNext()) {
            numValueOf = Integer.valueOf(((List) it3.next()).size());
            while (it3.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((List) it3.next()).size());
                if (numValueOf.compareTo(numValueOf2) < 0) {
                    numValueOf = numValueOf2;
                }
            }
        }
        Integer num = numValueOf;
        int iIntValue = num != null ? num.intValue() : 0;
        for (int i2 = 0; i2 < iIntValue; i2++) {
            for (List list2 : listListOf) {
                if (i2 < list2.size()) {
                    String str8 = (String) list2.get(i2);
                    if (!arrayList10.contains(str8)) {
                        arrayList10.add(str8);
                    }
                }
            }
        }
        return arrayList10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int selectBestGeminiFlashModelsFromListJson$versionScore(String str) {
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        int i = 0;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("gemini-(\\d+)(?:\\.(\\d+))?"), str2, 0, 2, null);
        int iIntValue = 100;
        if (matchResultFind$default != null) {
            Integer intOrNull = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(1));
            int iIntValue2 = intOrNull != null ? intOrNull.intValue() : 0;
            Integer intOrNull2 = StringsKt.toIntOrNull(matchResultFind$default.getGroupValues().get(2));
            iIntValue = (iIntValue2 * 100) + ((intOrNull2 != null ? intOrNull2.intValue() : 0) * 10);
        } else if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "latest", false, 2, (Object) null)) {
            iIntValue = 295;
        }
        if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "preview", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "exp", false, 2, (Object) null)) {
            i = 25;
        }
        return iIntValue + i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:103:0x011b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:106:0x0106 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:17:0x0036  */
    /* JADX WARN: Code duplicated, block: B:21:0x006e A[Catch: all -> 0x008f, TryCatch #2 {all -> 0x008f, blocks: (B:19:0x0065, B:21:0x006e, B:22:0x0073, B:24:0x0079, B:28:0x0083), top: B:91:0x0065, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:22:0x0073 A[Catch: all -> 0x008f, TryCatch #2 {all -> 0x008f, blocks: (B:19:0x0065, B:21:0x006e, B:22:0x0073, B:24:0x0079, B:28:0x0083), top: B:91:0x0065, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0079 A[Catch: all -> 0x008f, TryCatch #2 {all -> 0x008f, blocks: (B:19:0x0065, B:21:0x006e, B:22:0x0073, B:24:0x0079, B:28:0x0083), top: B:91:0x0065, outer: #1 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x007e  */
    /* JADX WARN: Code duplicated, block: B:27:0x0081  */
    /* JADX WARN: Code duplicated, block: B:40:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:44:0x00db A[LOOP:2: B:42:0x00d5->B:44:0x00db, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:48:0x010c  */
    /* JADX WARN: Code duplicated, block: B:53:0x012d  */
    /* JADX WARN: Instruction removed from duplicated block: B:53:0x012d, please report this as an issue */
    public final List<String> resolveCandidateModels(String cleanApiKey, AiSubtitleSettingsManager.GeminiModel preferredModel) {
        Object objM11376constructorimpl;
        List listEmptyList;
        List list;
        ArrayList arrayList;
        Iterator it;
        ArrayList arrayList2;
        Response responseExecute;
        Response response;
        ResponseBody responseBodyBody;
        String strString;
        List<String> listSelectBestGeminiFlashModelsFromListJson$app_release;
        boolean z = preferredModel == AiSubtitleSettingsManager.GeminiModel.FLASH_LITE_LATEST;
        boolean z2 = preferredModel == AiSubtitleSettingsManager.GeminiModel.PRO_LATEST;
        int iHashCode = (cleanApiKey.hashCode() * 31) + preferredModel.ordinal();
        List<String> listDistinct = discoveredModelsCache.get(Integer.valueOf(iHashCode));
        String str = null;
        if (listDistinct == null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                responseExecute = AiSubtitleHttpClient.INSTANCE.getClient().newCall(new Request.Builder().url("https://generativelanguage.googleapis.com/v1beta/models").header("x-goog-api-key", cleanApiKey).get().build()).execute();
                try {
                    response = responseExecute;
                    if (response.getIsSuccessful()) {
                        responseBodyBody = response.body();
                        if (responseBodyBody != null) {
                            strString = responseBodyBody.string();
                        } else {
                            strString = null;
                        }
                        if (strString == null) {
                            strString = "";
                        }
                        listSelectBestGeminiFlashModelsFromListJson$app_release = selectBestGeminiFlashModelsFromListJson$app_release(strString, z, z2);
                    } else {
                        listSelectBestGeminiFlashModelsFromListJson$app_release = CollectionsKt.emptyList();
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(listSelectBestGeminiFlashModelsFromListJson$app_release);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            listEmptyList = CollectionsKt.emptyList();
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = listEmptyList;
            }
            List listCreateListBuilder = CollectionsKt.createListBuilder();
            list = (List) objM11376constructorimpl;
            listCreateListBuilder.addAll(list);
            listCreateListBuilder.addAll(FALLBACK_DIVERSE_MODELS);
            List listBuild = CollectionsKt.build(listCreateListBuilder);
            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listBuild, 10));
            it = listBuild.iterator();
            while (it.hasNext()) {
                arrayList.add(StringsKt.trim((CharSequence) StringsKt.removePrefix((String) it.next(), (CharSequence) "models/")).toString());
            }
            arrayList2 = new ArrayList();
            for (Object obj : arrayList) {
                if (((String) obj).length() > 0) {
                    arrayList2.add(obj);
                }
            }
            listDistinct = CollectionsKt.distinct(arrayList2);
            if (!list.isEmpty()) {
                discoveredModelsCache.put(Integer.valueOf(iHashCode), listDistinct);
                Log.i(TAG, "✅ Çapraz havuzlu Gemini modelleri hazır: " + CollectionsKt.take(listDistinct, 6));
            }
        } else {
            if (listDistinct.isEmpty()) {
                listDistinct = null;
            }
            if (listDistinct == null) {
                Result.Companion companion3 = Result.INSTANCE;
                responseExecute = AiSubtitleHttpClient.INSTANCE.getClient().newCall(new Request.Builder().url("https://generativelanguage.googleapis.com/v1beta/models").header("x-goog-api-key", cleanApiKey).get().build()).execute();
                response = responseExecute;
                if (response.getIsSuccessful()) {
                    listSelectBestGeminiFlashModelsFromListJson$app_release = CollectionsKt.emptyList();
                } else {
                    responseBodyBody = response.body();
                    if (responseBodyBody != null) {
                        strString = responseBodyBody.string();
                    } else {
                        strString = null;
                    }
                    if (strString == null) {
                        strString = "";
                    }
                    listSelectBestGeminiFlashModelsFromListJson$app_release = selectBestGeminiFlashModelsFromListJson$app_release(strString, z, z2);
                }
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(listSelectBestGeminiFlashModelsFromListJson$app_release);
                listEmptyList = CollectionsKt.emptyList();
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = listEmptyList;
                }
                List listCreateListBuilder2 = CollectionsKt.createListBuilder();
                list = (List) objM11376constructorimpl;
                listCreateListBuilder2.addAll(list);
                listCreateListBuilder2.addAll(FALLBACK_DIVERSE_MODELS);
                List listBuild2 = CollectionsKt.build(listCreateListBuilder2);
                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listBuild2, 10));
                it = listBuild2.iterator();
                while (it.hasNext()) {
                    arrayList.add(StringsKt.trim((CharSequence) StringsKt.removePrefix((String) it.next(), (CharSequence) "models/")).toString());
                }
                arrayList2 = new ArrayList();
                while (r1.hasNext()) {
                    if (((String) obj).length() > 0) {
                        arrayList2.add(obj);
                    }
                }
                listDistinct = CollectionsKt.distinct(arrayList2);
                if (!list.isEmpty()) {
                    discoveredModelsCache.put(Integer.valueOf(iHashCode), listDistinct);
                    Log.i(TAG, "✅ Çapraz havuzlu Gemini modelleri hazır: " + CollectionsKt.take(listDistinct, 6));
                }
            }
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String str2 = stickyWorkingModelByPref.get(preferredModel.getModelId());
        if (str2 != null) {
            Long l = modelCooldownUntilMs.get(str2);
            if ((l != null ? l.longValue() : 0L) <= jCurrentTimeMillis) {
                str = str2;
            }
        }
        List<String> list2 = listDistinct;
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : list2) {
            Long l2 = modelCooldownUntilMs.get((String) obj2);
            if ((l2 != null ? l2.longValue() : 0L) <= jCurrentTimeMillis) {
                arrayList3.add(obj2);
            }
        }
        ArrayList arrayList4 = arrayList3;
        ArrayList arrayList5 = new ArrayList();
        for (Object obj3 : list2) {
            Long l3 = modelCooldownUntilMs.get((String) obj3);
            if ((l3 != null ? l3.longValue() : 0L) > jCurrentTimeMillis) {
                arrayList5.add(obj3);
            }
        }
        ArrayList arrayList6 = arrayList5;
        List listCreateListBuilder3 = CollectionsKt.createListBuilder();
        if (str != null) {
            listCreateListBuilder3.add(str);
        }
        listCreateListBuilder3.addAll(arrayList4);
        listCreateListBuilder3.addAll(arrayList6);
        return CollectionsKt.distinct(CollectionsKt.build(listCreateListBuilder3));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String extractGoogleErrorMessage(String respText, int httpCode) {
        Object objM11376constructorimpl;
        JsonObject asJsonObject;
        JsonElement jsonElement;
        String asString;
        try {
            Result.Companion companion = Result.INSTANCE;
            GeminiAudioSubtitleClient geminiAudioSubtitleClient = this;
            JsonObject asJsonObject2 = JsonParser.parseString(respText).getAsJsonObject();
            objM11376constructorimpl = Result.m11376constructorimpl((asJsonObject2 == null || (asJsonObject = asJsonObject2.getAsJsonObject("error")) == null || (jsonElement = asJsonObject.get("message")) == null || (asString = jsonElement.getAsString()) == null) ? null : StringsKt.trim((CharSequence) asString).toString());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String str = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
        String str2 = str;
        if (str2 == null || StringsKt.isBlank(str2)) {
            return "Gemini HTTP " + httpCode;
        }
        return "Gemini HTTP " + httpCode + ": " + StringsKt.take(str, 80);
    }

    /* JADX INFO: renamed from: com.gunes.tv.GeminiAudioSubtitleClient$transcribeAndTranslateWav$2, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.GeminiAudioSubtitleClient$transcribeAndTranslateWav$2", f = "AiSubtitleProviderClients.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {1174, 863}, m = "invokeSuspend", n = {"cleanApiKey", "targetOption", "sourceHint", "maxSec", "prompt", "audioBase64", "requestRoot", "$this$withLock_u24default$iv", "$i$f$withLock", "cleanApiKey", "targetOption", "sourceHint", "maxSec", "prompt", "audioBase64", "requestRoot", "$this$withLock_u24default$iv", "$i$f$withLock", "$i$a$-withLock$default-GeminiAudioSubtitleClient$transcribeAndTranslateWav$2$1", "minSpacingMs", "elapsed"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0", "I$1", "J$0", "J$1"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends AiSubtitleSettingsManager.AiSubtitleSegment>>, Object> {
        final /* synthetic */ String $apiKey;
        final /* synthetic */ long $chunkDurationMs;
        final /* synthetic */ long $chunkStartOffsetMs;
        final /* synthetic */ AiSubtitleSettingsManager.GeminiModel $preferredModel;
        final /* synthetic */ String $sourceLangCode;
        final /* synthetic */ String $targetLangCode;
        final /* synthetic */ byte[] $wavBytes;
        int I$0;
        int I$1;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, String str2, String str3, long j, byte[] bArr, AiSubtitleSettingsManager.GeminiModel geminiModel, long j2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$apiKey = str;
            this.$targetLangCode = str2;
            this.$sourceLangCode = str3;
            this.$chunkDurationMs = j;
            this.$wavBytes = bArr;
            this.$preferredModel = geminiModel;
            this.$chunkStartOffsetMs = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$apiKey, this.$targetLangCode, this.$sourceLangCode, this.$chunkDurationMs, this.$wavBytes, this.$preferredModel, this.$chunkStartOffsetMs, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x0476  */
        /* JADX WARN: Code duplicated, block: B:101:0x0477 A[Catch: Exception -> 0x0504, IllegalArgumentException -> 0x0591, TryCatch #7 {IllegalArgumentException -> 0x0591, blocks: (B:48:0x031d, B:57:0x0351, B:60:0x0375, B:62:0x039f, B:64:0x03b1, B:66:0x03be, B:68:0x0401, B:94:0x044d, B:96:0x045b, B:98:0x0468, B:101:0x0477, B:109:0x04b3, B:111:0x04ec, B:86:0x042a, B:88:0x0438, B:112:0x04f8, B:113:0x0501, B:122:0x0518, B:123:0x051b), top: B:145:0x031d }] */
        /* JADX WARN: Code duplicated, block: B:103:0x04a1  */
        /* JADX WARN: Code duplicated, block: B:104:0x04a5  */
        /* JADX WARN: Code duplicated, block: B:106:0x04a9  */
        /* JADX WARN: Code duplicated, block: B:107:0x04ac  */
        /* JADX WARN: Code duplicated, block: B:108:0x04b0  */
        /* JADX WARN: Code duplicated, block: B:131:0x054c  */
        /* JADX WARN: Code duplicated, block: B:138:0x0597  */
        /* JADX WARN: Code duplicated, block: B:149:0x0375 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:44:0x02c8  */
        /* JADX WARN: Code duplicated, block: B:46:0x0310  */
        /* JADX WARN: Code duplicated, block: B:47:0x0317  */
        /* JADX WARN: Code duplicated, block: B:51:0x0331 A[Catch: all -> 0x0507, TryCatch #6 {all -> 0x0507, blocks: (B:49:0x0328, B:51:0x0331, B:55:0x033b), top: B:157:0x0328 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x0336  */
        /* JADX WARN: Code duplicated, block: B:54:0x0339  */
        /* JADX WARN: Code duplicated, block: B:82:0x0419  */
        /* JADX WARN: Code duplicated, block: B:98:0x0468 A[Catch: Exception -> 0x0504, IllegalArgumentException -> 0x0591, TryCatch #7 {IllegalArgumentException -> 0x0591, blocks: (B:48:0x031d, B:57:0x0351, B:60:0x0375, B:62:0x039f, B:64:0x03b1, B:66:0x03be, B:68:0x0401, B:94:0x044d, B:96:0x045b, B:98:0x0468, B:101:0x0477, B:109:0x04b3, B:111:0x04ec, B:86:0x042a, B:88:0x0438, B:112:0x04f8, B:113:0x0501, B:122:0x0518, B:123:0x051b), top: B:145:0x031d }] */
        /* JADX WARN: Instruction removed from duplicated block: B:44:0x02c8, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r4v0, types: [int] */
        /* JADX WARN: Type inference failed for: r4v1, types: [kotlinx.coroutines.sync.Mutex] */
        /* JADX WARN: Type inference failed for: r4v48 */
        /* JADX WARN: Type inference failed for: r4v49 */
        /* JADX WARN: Type inference failed for: r4v7, types: [kotlinx.coroutines.sync.Mutex] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws JSONException {
            String str;
            String strEncodeToString;
            AiSubtitleSettingsManager.LanguageOption languageOption;
            JSONObject jSONObject;
            String str2;
            long j;
            String str3;
            String str4;
            String str5;
            Mutex mutex;
            int i;
            int i2;
            JSONObject jSONObject2;
            String string;
            List listTake;
            Iterator it;
            int i3;
            String string2;
            int i4;
            String str6;
            OkHttpClient client;
            String str7;
            List list;
            Iterator it2;
            int i5;
            String str8;
            String str9;
            String localizedMessage;
            Response responseExecute;
            ResponseBody responseBodyBody;
            String strString;
            int iIntValue;
            boolean zBooleanValue;
            String str10;
            long jCurrentTimeMillis;
            long j2;
            Mutex mutex2;
            String str11 = ") -> sıradaki havuza geçiliyor";
            String str12 = GeminiAudioSubtitleClient.TAG;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            ?? r4 = this.label;
            String str13 = "";
            try {
                if (r4 == 0) {
                    ResultKt.throwOnFailure(obj);
                    String strReplace = new Regex("\\s+").replace(this.$apiKey, "");
                    if (strReplace.length() == 0) {
                        throw new IllegalArgumentException("Gemini API anahtarı boş.");
                    }
                    AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(this.$targetLangCode);
                    if (Intrinsics.areEqual(this.$sourceLangCode, "auto")) {
                        str = "automatically detect the spoken language";
                    } else {
                        str = "the spoken language is " + AiSubtitleSettingsManager.INSTANCE.findSourceLanguageOption(this.$sourceLangCode).getEnglishName() + " (" + this.$sourceLangCode + ")";
                    }
                    StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                    String str14 = String.format(Locale.US, "%.2f", Arrays.copyOf(new Object[]{Boxing.boxDouble(this.$chunkDurationMs / 1000.0d)}, 1));
                    Intrinsics.checkNotNullExpressionValue(str14, "format(...)");
                    String englishName = languageOptionFindTargetLanguageOption.getEnglishName();
                    String nativeName = languageOptionFindTargetLanguageOption.getNativeName();
                    String str15 = this.$targetLangCode;
                    String strTrimIndent = StringsKt.trimIndent("\n            You are a professional movie & TV subtitle timing and translation engine.\n            Listen carefully to this " + str14 + "-second audio clip (" + str + ").\n            Extract every spoken dialogue phrase with accurate relative timestamps in seconds from 0.0 up to " + str14 + ".\n            Split long sentences into natural subtitle cues (maximum 2 short lines, <= 45 characters per line, <= 4.5 seconds per cue).\n            Ignore pure background music, wind, or non-speech noise. If there is no human speech at all, return [].\n            For each cue:\n            - \"start\": relative start time in seconds (number, e.g. 0.45)\n            - \"end\": relative end time in seconds (number, e.g. 2.80)\n            - \"orig\": exact transcription in the original spoken language\n            - \"trans\": natural, idiomatic movie subtitle translation in " + englishName + " (" + nativeName + ", ISO code \"" + str15 + "\"). If the spoken language is already \"" + str15 + "\", set \"trans\" equal to \"orig\".\n            Return ONLY a valid JSON array of objects: [{\"start\":0.0,\"end\":1.5,\"orig\":\"...\",\"trans\":\"...\"}]\n        ");
                    strEncodeToString = Base64.encodeToString(this.$wavBytes, 2);
                    JSONObject jSONObject3 = new JSONObject();
                    JSONArray jSONArray = new JSONArray();
                    JSONObject jSONObject4 = new JSONObject();
                    String str16 = str;
                    languageOption = languageOptionFindTargetLanguageOption;
                    jSONObject4.put("parts", new JSONArray().put(new JSONObject().put("inlineData", new JSONObject().put("mimeType", MimeTypes.AUDIO_WAV).put("data", strEncodeToString))).put(new JSONObject().put("text", strTrimIndent)));
                    Unit unit = Unit.INSTANCE;
                    jSONObject3.put("contents", jSONArray.put(jSONObject4));
                    JSONObject jSONObject5 = new JSONObject();
                    jSONObject5.put("temperature", 0.1d);
                    jSONObject5.put("responseMimeType", "application/json");
                    Unit unit2 = Unit.INSTANCE;
                    jSONObject3.put("generationConfig", jSONObject5);
                    Mutex mutex3 = GeminiAudioSubtitleClient.geminiPacerMutex;
                    long j3 = this.$chunkDurationMs;
                    this.L$0 = strReplace;
                    this.L$1 = SpillingKt.nullOutSpilledVariable(languageOption);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(str16);
                    this.L$3 = SpillingKt.nullOutSpilledVariable(str14);
                    this.L$4 = SpillingKt.nullOutSpilledVariable(strTrimIndent);
                    this.L$5 = SpillingKt.nullOutSpilledVariable(strEncodeToString);
                    this.L$6 = jSONObject3;
                    this.L$7 = mutex3;
                    this.J$0 = j3;
                    this.I$0 = 0;
                    this.label = 1;
                    if (mutex3.lock(null, this) != coroutine_suspended) {
                        jSONObject = jSONObject3;
                        str2 = str14;
                        j = j3;
                        str3 = str16;
                        str4 = strTrimIndent;
                        str5 = strReplace;
                        mutex = mutex3;
                        i = 0;
                    }
                    return coroutine_suspended;
                }
                if (r4 == 1) {
                    int i6 = this.I$0;
                    j = this.J$0;
                    Mutex mutex4 = (Mutex) this.L$7;
                    jSONObject = (JSONObject) this.L$6;
                    strEncodeToString = (String) this.L$5;
                    String str17 = (String) this.L$4;
                    str2 = (String) this.L$3;
                    String str18 = (String) this.L$2;
                    AiSubtitleSettingsManager.LanguageOption languageOption2 = (AiSubtitleSettingsManager.LanguageOption) this.L$1;
                    String str19 = (String) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    i = i6;
                    languageOption = languageOption2;
                    str4 = str17;
                    str3 = str18;
                    str5 = str19;
                    mutex = mutex4;
                } else {
                    if (r4 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    Mutex mutex5 = (Mutex) this.L$7;
                    jSONObject2 = (JSONObject) this.L$6;
                    str5 = (String) this.L$0;
                    ResultKt.throwOnFailure(obj);
                    str13 = "";
                    i2 = 0;
                    mutex2 = mutex5;
                }
                jSONObject = jSONObject2;
                r4 = mutex2;
                GeminiAudioSubtitleClient geminiAudioSubtitleClient = GeminiAudioSubtitleClient.INSTANCE;
                GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs = System.currentTimeMillis();
                Unit unit3 = Unit.INSTANCE;
                r4.unlock(null);
                string = jSONObject.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                listTake = CollectionsKt.take(GeminiAudioSubtitleClient.INSTANCE.resolveCandidateModels(str5, this.$preferredModel), 5);
                it = listTake.iterator();
                i3 = i2;
                string2 = null;
                while (it.hasNext()) {
                    i4 = i3 + 1;
                    str6 = (String) it.next();
                    long jCurrentTimeMillis2 = System.currentTimeMillis();
                    Request requestBuild = new Request.Builder().url("https://generativelanguage.googleapis.com/v1beta/models/" + str6 + ":generateContent").header("x-goog-api-key", str5).post(RequestBody.INSTANCE.create(string, GeminiAudioSubtitleClient.JSON_MEDIA_TYPE)).build();
                    if (i3 < CollectionsKt.getLastIndex(listTake)) {
                        client = AiSubtitleHttpClient.INSTANCE.getFastGeminiAttemptClient();
                    } else {
                        client = AiSubtitleHttpClient.INSTANCE.getClient();
                    }
                    try {
                        try {
                            responseExecute = client.newCall(requestBuild).execute();
                            try {
                                Response response = responseExecute;
                                responseBodyBody = response.body();
                                if (responseBodyBody != null) {
                                    strString = responseBodyBody.string();
                                } else {
                                    strString = null;
                                }
                                if (strString == null) {
                                    strString = str13;
                                }
                                Triple triple = new Triple(Boxing.boxInt(response.code()), Boxing.boxBoolean(response.getIsSuccessful()), strString);
                                CloseableKt.closeFinally(responseExecute, null);
                                iIntValue = ((Number) triple.component1()).intValue();
                                zBooleanValue = ((Boolean) triple.component2()).booleanValue();
                                str10 = (String) triple.component3();
                                jCurrentTimeMillis = System.currentTimeMillis() - jCurrentTimeMillis2;
                                if (zBooleanValue) {
                                    try {
                                        GeminiAudioSubtitleClient.modelCooldownUntilMs.remove(str6);
                                        GeminiAudioSubtitleClient.stickyWorkingModelByPref.put(this.$preferredModel.getModelId(), str6);
                                        GeminiAudioSubtitleClient geminiAudioSubtitleClient2 = GeminiAudioSubtitleClient.INSTANCE;
                                        GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs = System.currentTimeMillis();
                                        str7 = string;
                                        list = listTake;
                                        try {
                                            List<AiSubtitleSettingsManager.AiSubtitleSegment> aiSubtitleJsonArray$app_release = GeminiAudioSubtitleClient.INSTANCE.parseAiSubtitleJsonArray$app_release(GeminiAudioSubtitleClient.INSTANCE.extractGeminiCandidateText$app_release(str10), this.$chunkStartOffsetMs, this.$chunkDurationMs);
                                            int size = aiSubtitleJsonArray$app_release.size();
                                            it2 = it;
                                            try {
                                                long j4 = this.$chunkStartOffsetMs;
                                                long j5 = 1000;
                                                i5 = i4;
                                                try {
                                                    str9 = str12;
                                                    Log.i(str9, "✅ [" + str6 + "] " + size + " satır çevrildi (" + jCurrentTimeMillis + "ms | aralık=" + (j4 / j5) + "s.." + ((j4 + this.$chunkDurationMs) / j5) + "s)");
                                                    return aiSubtitleJsonArray$app_release;
                                                } catch (Exception e) {
                                                    e = e;
                                                    str9 = str12;
                                                    str8 = str11;
                                                    long jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                                    GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                                    localizedMessage = e.getLocalizedMessage();
                                                    if (localizedMessage == null) {
                                                        localizedMessage = "Zaman aşımı";
                                                    }
                                                    Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis3 + "ms: " + localizedMessage + str8);
                                                    StringBuilder sb = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                                    sb.append(str6);
                                                    sb.append(")");
                                                    string2 = sb.toString();
                                                    str12 = str9;
                                                    str11 = str8;
                                                    listTake = list;
                                                    it = it2;
                                                    i3 = i5;
                                                    string = str7;
                                                }
                                            } catch (Exception e2) {
                                                e = e2;
                                                i5 = i4;
                                                str9 = str12;
                                                str8 = str11;
                                                long jCurrentTimeMillis4 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                                GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                                localizedMessage = e.getLocalizedMessage();
                                                if (localizedMessage == null) {
                                                    localizedMessage = "Zaman aşımı";
                                                }
                                                Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis4 + "ms: " + localizedMessage + str8);
                                                StringBuilder sb2 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                                sb2.append(str6);
                                                sb2.append(")");
                                                string2 = sb2.toString();
                                                str12 = str9;
                                                str11 = str8;
                                                listTake = list;
                                                it = it2;
                                                i3 = i5;
                                                string = str7;
                                            }
                                        } catch (Exception e3) {
                                            e = e3;
                                            it2 = it;
                                            i5 = i4;
                                            str9 = str12;
                                            str8 = str11;
                                            long jCurrentTimeMillis5 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                            GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                            localizedMessage = e.getLocalizedMessage();
                                            if (localizedMessage == null) {
                                                localizedMessage = "Zaman aşımı";
                                            }
                                            Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis5 + "ms: " + localizedMessage + str8);
                                            StringBuilder sb3 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                            sb3.append(str6);
                                            sb3.append(")");
                                            string2 = sb3.toString();
                                            str12 = str9;
                                            str11 = str8;
                                            listTake = list;
                                            it = it2;
                                            i3 = i5;
                                            string = str7;
                                        }
                                    } catch (Exception e4) {
                                        e = e4;
                                        str7 = string;
                                        list = listTake;
                                    }
                                } else {
                                    str7 = string;
                                    list = listTake;
                                    it2 = it;
                                    i5 = i4;
                                    str9 = str12;
                                    if ((iIntValue == 400 && iIntValue != 403) || (!StringsKt.contains((CharSequence) str10, (CharSequence) "API_KEY_INVALID", true) && !StringsKt.contains((CharSequence) str10, (CharSequence) "API key not valid", true))) {
                                        if (iIntValue == 404) {
                                            j2 = 3600000;
                                        } else if (iIntValue == 429) {
                                            try {
                                                if (StringsKt.contains((CharSequence) str10, (CharSequence) "billing", true) || StringsKt.contains((CharSequence) str10, (CharSequence) "limit: 0", true)) {
                                                    j2 = 3600000;
                                                } else if (StringsKt.contains((CharSequence) str10, (CharSequence) "no longer available", true)) {
                                                    j2 = 3600000;
                                                } else if (CollectionsKt.listOf((Object[]) new Integer[]{Boxing.boxInt(TypedValues.PositionType.TYPE_PERCENT_WIDTH), Boxing.boxInt(500), Boxing.boxInt(TypedValues.PositionType.TYPE_DRAWPATH), Boxing.boxInt(TypedValues.PositionType.TYPE_PERCENT_HEIGHT)}).contains(Boxing.boxInt(iIntValue))) {
                                                    j2 = 240000;
                                                } else if (iIntValue == 429) {
                                                    j2 = 20000;
                                                } else {
                                                    j2 = 60000;
                                                }
                                            } catch (Exception e5) {
                                                e = e5;
                                                str8 = str11;
                                                long jCurrentTimeMillis6 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                                GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                                localizedMessage = e.getLocalizedMessage();
                                                if (localizedMessage == null) {
                                                    localizedMessage = "Zaman aşımı";
                                                }
                                                Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis6 + "ms: " + localizedMessage + str8);
                                                StringBuilder sb4 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                                sb4.append(str6);
                                                sb4.append(")");
                                                string2 = sb4.toString();
                                            }
                                        } else if (StringsKt.contains((CharSequence) str10, (CharSequence) "no longer available", true)) {
                                            j2 = 3600000;
                                        } else if (CollectionsKt.listOf((Object[]) new Integer[]{Boxing.boxInt(TypedValues.PositionType.TYPE_PERCENT_WIDTH), Boxing.boxInt(500), Boxing.boxInt(TypedValues.PositionType.TYPE_DRAWPATH), Boxing.boxInt(TypedValues.PositionType.TYPE_PERCENT_HEIGHT)}).contains(Boxing.boxInt(iIntValue))) {
                                            j2 = 240000;
                                        } else if (iIntValue == 429) {
                                            j2 = 20000;
                                        } else {
                                            j2 = 60000;
                                        }
                                        GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + j2));
                                        string2 = GeminiAudioSubtitleClient.INSTANCE.extractGoogleErrorMessage(str10, iIntValue);
                                        StringBuilder sb5 = new StringBuilder();
                                        sb5.append("⚡ Model ");
                                        sb5.append(str6);
                                        sb5.append(" atlandı (");
                                        sb5.append(jCurrentTimeMillis);
                                        sb5.append("ms, ");
                                        sb5.append(string2);
                                        str8 = str11;
                                        try {
                                            sb5.append(str8);
                                            Log.w(str9, sb5.toString());
                                        } catch (Exception e6) {
                                            e = e6;
                                            long jCurrentTimeMillis7 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                            GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                            localizedMessage = e.getLocalizedMessage();
                                            if (localizedMessage == null) {
                                                localizedMessage = "Zaman aşımı";
                                            }
                                            Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis7 + "ms: " + localizedMessage + str8);
                                            StringBuilder sb6 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                            sb6.append(str6);
                                            sb6.append(")");
                                            string2 = sb6.toString();
                                        }
                                        str12 = str9;
                                        str11 = str8;
                                        listTake = list;
                                        it = it2;
                                        i3 = i5;
                                        string = str7;
                                    } else {
                                        str8 = str11;
                                        throw new IllegalArgumentException("Gemini API anahtarı geçersiz. Lütfen AI Studio anahtarınızı kontrol edin.");
                                    }
                                    e = e6;
                                    long jCurrentTimeMillis8 = System.currentTimeMillis() - jCurrentTimeMillis2;
                                    GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                                    localizedMessage = e.getLocalizedMessage();
                                    if (localizedMessage == null) {
                                        localizedMessage = "Zaman aşımı";
                                    }
                                    Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis8 + "ms: " + localizedMessage + str8);
                                    StringBuilder sb7 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                                    sb7.append(str6);
                                    sb7.append(")");
                                    string2 = sb7.toString();
                                    str12 = str9;
                                    str11 = str8;
                                    listTake = list;
                                    it = it2;
                                    i3 = i5;
                                    string = str7;
                                }
                                e = e5;
                                str8 = str11;
                                str12 = str9;
                                str11 = str8;
                                listTake = list;
                                it = it2;
                                i3 = i5;
                                string = str7;
                            } catch (Throwable th) {
                                str7 = string;
                                list = listTake;
                                it2 = it;
                                i5 = i4;
                                str8 = str11;
                                str9 = str12;
                                try {
                                    throw th;
                                } catch (Throwable th2) {
                                    try {
                                        CloseableKt.closeFinally(responseExecute, th);
                                        throw th2;
                                    } catch (Exception e7) {
                                        e = e7;
                                    }
                                }
                            }
                        } catch (Exception e8) {
                            e = e8;
                            str7 = string;
                            list = listTake;
                            it2 = it;
                            i5 = i4;
                            str8 = str11;
                            str9 = str12;
                        }
                    } catch (IllegalArgumentException e9) {
                        throw e9;
                    }
                    long jCurrentTimeMillis9 = System.currentTimeMillis() - jCurrentTimeMillis2;
                    GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                    localizedMessage = e.getLocalizedMessage();
                    if (localizedMessage == null) {
                        localizedMessage = "Zaman aşımı";
                    }
                    Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis9 + "ms: " + localizedMessage + str8);
                    StringBuilder sb8 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                    sb8.append(str6);
                    sb8.append(")");
                    string2 = sb8.toString();
                }
                if (string2 == null) {
                    string2 = "Gemini yanıt vermedi";
                }
                throw new IllegalStateException(string2);
                long j6 = j <= 11000 ? 2500L : 9500L;
                String str20 = str3;
                String str21 = str4;
                long jCurrentTimeMillis10 = System.currentTimeMillis() - GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs;
                if (GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs > 0 && 0 <= jCurrentTimeMillis10 && jCurrentTimeMillis10 < j6) {
                    this.L$0 = str5;
                    this.L$1 = SpillingKt.nullOutSpilledVariable(languageOption);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(str20);
                    this.L$3 = SpillingKt.nullOutSpilledVariable(str2);
                    this.L$4 = SpillingKt.nullOutSpilledVariable(str21);
                    this.L$5 = SpillingKt.nullOutSpilledVariable(strEncodeToString);
                    this.L$6 = jSONObject;
                    this.L$7 = mutex;
                    this.I$0 = i;
                    i2 = 0;
                    this.I$1 = 0;
                    this.J$0 = j6;
                    this.J$1 = jCurrentTimeMillis10;
                    this.label = 2;
                    if (DelayKt.delay(j6 - jCurrentTimeMillis10, this) != coroutine_suspended) {
                        jSONObject2 = jSONObject;
                        mutex2 = mutex;
                        jSONObject = jSONObject2;
                        r4 = mutex2;
                    }
                    return coroutine_suspended;
                }
                str11 = ") -> sıradaki havuza geçiliyor";
                str12 = GeminiAudioSubtitleClient.TAG;
                i2 = 0;
                r4 = mutex;
                GeminiAudioSubtitleClient geminiAudioSubtitleClient3 = GeminiAudioSubtitleClient.INSTANCE;
                GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs = System.currentTimeMillis();
                Unit unit4 = Unit.INSTANCE;
                r4.unlock(null);
                string = jSONObject.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                listTake = CollectionsKt.take(GeminiAudioSubtitleClient.INSTANCE.resolveCandidateModels(str5, this.$preferredModel), 5);
                it = listTake.iterator();
                i3 = i2;
                string2 = null;
                while (it.hasNext()) {
                    i4 = i3 + 1;
                    str6 = (String) it.next();
                    long jCurrentTimeMillis11 = System.currentTimeMillis();
                    Request requestBuild2 = new Request.Builder().url("https://generativelanguage.googleapis.com/v1beta/models/" + str6 + ":generateContent").header("x-goog-api-key", str5).post(RequestBody.INSTANCE.create(string, GeminiAudioSubtitleClient.JSON_MEDIA_TYPE)).build();
                    if (i3 < CollectionsKt.getLastIndex(listTake)) {
                        client = AiSubtitleHttpClient.INSTANCE.getFastGeminiAttemptClient();
                    } else {
                        client = AiSubtitleHttpClient.INSTANCE.getClient();
                    }
                    responseExecute = client.newCall(requestBuild2).execute();
                    Response response2 = responseExecute;
                    responseBodyBody = response2.body();
                    if (responseBodyBody != null) {
                        strString = responseBodyBody.string();
                    } else {
                        strString = null;
                    }
                    if (strString == null) {
                        strString = str13;
                    }
                    Triple triple2 = new Triple(Boxing.boxInt(response2.code()), Boxing.boxBoolean(response2.getIsSuccessful()), strString);
                    CloseableKt.closeFinally(responseExecute, null);
                    iIntValue = ((Number) triple2.component1()).intValue();
                    zBooleanValue = ((Boolean) triple2.component2()).booleanValue();
                    str10 = (String) triple2.component3();
                    jCurrentTimeMillis = System.currentTimeMillis() - jCurrentTimeMillis11;
                    if (zBooleanValue) {
                        GeminiAudioSubtitleClient.modelCooldownUntilMs.remove(str6);
                        GeminiAudioSubtitleClient.stickyWorkingModelByPref.put(this.$preferredModel.getModelId(), str6);
                        GeminiAudioSubtitleClient geminiAudioSubtitleClient4 = GeminiAudioSubtitleClient.INSTANCE;
                        GeminiAudioSubtitleClient.lastGeminiRequestStartedAtMs = System.currentTimeMillis();
                        str7 = string;
                        list = listTake;
                        List<AiSubtitleSettingsManager.AiSubtitleSegment> aiSubtitleJsonArray$app_release2 = GeminiAudioSubtitleClient.INSTANCE.parseAiSubtitleJsonArray$app_release(GeminiAudioSubtitleClient.INSTANCE.extractGeminiCandidateText$app_release(str10), this.$chunkStartOffsetMs, this.$chunkDurationMs);
                        int size2 = aiSubtitleJsonArray$app_release2.size();
                        it2 = it;
                        long j7 = this.$chunkStartOffsetMs;
                        long j8 = 1000;
                        i5 = i4;
                        str9 = str12;
                        Log.i(str9, "✅ [" + str6 + "] " + size2 + " satır çevrildi (" + jCurrentTimeMillis + "ms | aralık=" + (j7 / j8) + "s.." + ((j7 + this.$chunkDurationMs) / j8) + "s)");
                        return aiSubtitleJsonArray$app_release2;
                    }
                    str7 = string;
                    list = listTake;
                    it2 = it;
                    i5 = i4;
                    str9 = str12;
                    if (iIntValue == 400) {
                        str8 = str11;
                        throw new IllegalArgumentException("Gemini API anahtarı geçersiz. Lütfen AI Studio anahtarınızı kontrol edin.");
                    }
                    str8 = str11;
                    throw new IllegalArgumentException("Gemini API anahtarı geçersiz. Lütfen AI Studio anahtarınızı kontrol edin.");
                    str12 = str9;
                    str11 = str8;
                    listTake = list;
                    it = it2;
                    i3 = i5;
                    string = str7;
                    e = e5;
                    str8 = str11;
                    long jCurrentTimeMillis12 = System.currentTimeMillis() - jCurrentTimeMillis11;
                    GeminiAudioSubtitleClient.modelCooldownUntilMs.put(str6, Boxing.boxLong(System.currentTimeMillis() + LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS));
                    localizedMessage = e.getLocalizedMessage();
                    if (localizedMessage == null) {
                        localizedMessage = "Zaman aşımı";
                    }
                    Log.w(str9, "⏱️ Model " + str6 + " zaman aşımı/bağlantı uyarısı (" + jCurrentTimeMillis12 + "ms: " + localizedMessage + str8);
                    StringBuilder sb9 = new StringBuilder("Gemini yoğunluk/zaman aşımı (");
                    sb9.append(str6);
                    sb9.append(")");
                    string2 = sb9.toString();
                    str12 = str9;
                    str11 = str8;
                    listTake = list;
                    it = it2;
                    i3 = i5;
                    string = str7;
                }
                if (string2 == null) {
                    string2 = "Gemini yanıt vermedi";
                }
                throw new IllegalStateException(string2);
            } catch (Throwable th3) {
                r4.unlock(null);
                throw th3;
            }
        }
    }

    public final Object transcribeAndTranslateWav(byte[] bArr, long j, long j2, String str, AiSubtitleSettingsManager.GeminiModel geminiModel, String str2, String str3, Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, str3, str2, j2, bArr, geminiModel, j, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x00a1  */
    public final String extractGeminiCandidateText$app_release(String apiResponseJson) {
        Object objM11376constructorimpl;
        JsonArray asJsonArray;
        JsonObject asJsonObject;
        JsonObject asJsonObject2;
        JsonArray asJsonArray2;
        String asString;
        JsonObject asJsonObject3;
        JsonElement jsonElement;
        Intrinsics.checkNotNullParameter(apiResponseJson, "apiResponseJson");
        try {
            Result.Companion companion = Result.INSTANCE;
            GeminiAudioSubtitleClient geminiAudioSubtitleClient = this;
            objM11376constructorimpl = Result.m11376constructorimpl(JsonParser.parseString(apiResponseJson).getAsJsonObject());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        JsonObject jsonObject = (JsonObject) objM11376constructorimpl;
        String str = _UrlKt.PATH_SEGMENT_ENCODE_SET_URI;
        if (jsonObject == null || (asJsonArray = jsonObject.getAsJsonArray("candidates")) == null || asJsonArray.size() == 0) {
            return _UrlKt.PATH_SEGMENT_ENCODE_SET_URI;
        }
        JsonElement jsonElement2 = asJsonArray.get(0);
        if (jsonElement2 == null) {
            return _UrlKt.PATH_SEGMENT_ENCODE_SET_URI;
        }
        if (!jsonElement2.isJsonObject()) {
            jsonElement2 = null;
        }
        if (jsonElement2 == null || (asJsonObject = jsonElement2.getAsJsonObject()) == null || (asJsonObject2 = asJsonObject.getAsJsonObject(FirebaseAnalytics.Param.CONTENT)) == null || (asJsonArray2 = asJsonObject2.getAsJsonArray("parts")) == null) {
            return _UrlKt.PATH_SEGMENT_ENCODE_SET_URI;
        }
        StringBuilder sb = new StringBuilder();
        int size = asJsonArray2.size();
        for (int i = 0; i < size; i++) {
            JsonElement jsonElement3 = asJsonArray2.get(i);
            if (jsonElement3 == null) {
                asString = null;
            } else {
                if (!jsonElement3.isJsonObject()) {
                    jsonElement3 = null;
                }
                if (jsonElement3 == null || (asJsonObject3 = jsonElement3.getAsJsonObject()) == null || (jsonElement = asJsonObject3.get("text")) == null) {
                    asString = null;
                } else {
                    if (jsonElement.isJsonNull()) {
                        jsonElement = null;
                    }
                    if (jsonElement != null) {
                        asString = jsonElement.getAsString();
                    } else {
                        asString = null;
                    }
                }
            }
            if (asString == null) {
                asString = "";
            }
            if (asString.length() > 0) {
                sb.append(asString);
            }
        }
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        String string2 = StringsKt.trim((CharSequence) string).toString();
        if (string2.length() != 0) {
            str = string2;
        }
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:101:0x01af  */
    /* JADX WARN: Code duplicated, block: B:103:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:44:0x00e7  */
    /* JADX WARN: Code duplicated, block: B:73:0x0156  */
    /* JADX WARN: Code duplicated, block: B:75:0x015f  */
    /* JADX WARN: Code duplicated, block: B:78:0x0166  */
    /* JADX WARN: Code duplicated, block: B:80:0x0169  */
    /* JADX WARN: Code duplicated, block: B:81:0x016e  */
    /* JADX WARN: Code duplicated, block: B:83:0x0171  */
    /* JADX WARN: Code duplicated, block: B:93:0x0196  */
    /* JADX WARN: Code duplicated, block: B:95:0x019f  */
    /* JADX WARN: Code duplicated, block: B:98:0x01a6  */
    public final List<AiSubtitleSettingsManager.AiSubtitleSegment> parseAiSubtitleJsonArray$app_release(String rawJson, long chunkStartOffsetMs, long chunkDurationMs) {
        Object objM11376constructorimpl;
        JsonObject asJsonObject;
        double asDouble;
        long jCoerceAtMost;
        JsonElement jsonElement;
        String asString;
        JsonElement jsonElement2;
        String asString2;
        Intrinsics.checkNotNullParameter(rawJson, "rawJson");
        String string = StringsKt.trim((CharSequence) StringsKt.removeSuffix(StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.removePrefix(StringsKt.trim((CharSequence) rawJson).toString(), (CharSequence) "```json"), (CharSequence) "```JSON"), (CharSequence) "```"), (CharSequence) "```")).toString();
        String str = string;
        if (str.length() == 0) {
            return CollectionsKt.emptyList();
        }
        if (!StringsKt.startsWith$default(string, "[", false, 2, (Object) null)) {
            int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str, AbstractJsonLexerKt.BEGIN_LIST, 0, false, 6, (Object) null);
            int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) str, AbstractJsonLexerKt.END_LIST, 0, false, 6, (Object) null);
            if (iIndexOf$default >= 0 && iLastIndexOf$default > iIndexOf$default) {
                string = string.substring(iIndexOf$default, iLastIndexOf$default + 1);
                Intrinsics.checkNotNullExpressionValue(string, "substring(...)");
            } else {
                return CollectionsKt.emptyList();
            }
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            GeminiAudioSubtitleClient geminiAudioSubtitleClient = this;
            objM11376constructorimpl = Result.m11376constructorimpl(JsonParser.parseString(string).getAsJsonArray());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        JsonArray jsonArray = (JsonArray) objM11376constructorimpl;
        if (jsonArray == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        long j = chunkDurationMs + 1500;
        int size = jsonArray.size();
        for (int i = 0; i < size; i++) {
            JsonElement jsonElement3 = jsonArray.get(i);
            if (jsonElement3 != null) {
                if (!jsonElement3.isJsonObject()) {
                    jsonElement3 = null;
                }
                if (jsonElement3 != null && (asJsonObject = jsonElement3.getAsJsonObject()) != null) {
                    JsonElement jsonElement4 = asJsonObject.get("start");
                    double asDouble2 = -1.0d;
                    if (jsonElement4 == null) {
                        asDouble = -1.0d;
                    } else {
                        if (jsonElement4.isJsonNull()) {
                            jsonElement4 = null;
                        }
                        if (jsonElement4 != null) {
                            asDouble = jsonElement4.getAsDouble();
                        } else {
                            asDouble = -1.0d;
                        }
                    }
                    JsonElement jsonElement5 = asJsonObject.get("end");
                    if (jsonElement5 != null) {
                        if (jsonElement5.isJsonNull()) {
                            jsonElement5 = null;
                        }
                        if (jsonElement5 != null) {
                            asDouble2 = jsonElement5.getAsDouble();
                        }
                    }
                    if (asDouble >= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE && !Double.isNaN(asDouble)) {
                        long jCoerceIn = RangesKt.coerceIn((long) (asDouble * 1000.0d), 0L, j);
                        if (asDouble2 > asDouble && !Double.isNaN(asDouble2)) {
                            jCoerceAtMost = RangesKt.coerceIn((long) (asDouble2 * 1000.0d), jCoerceIn + 500, chunkDurationMs + C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS);
                        } else {
                            jCoerceAtMost = RangesKt.coerceAtMost(2200 + jCoerceIn, chunkDurationMs + C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS);
                        }
                        JsonElement jsonElement6 = asJsonObject.get("orig");
                        if (jsonElement6 == null) {
                            jsonElement = asJsonObject.get("text");
                            if (jsonElement == null) {
                                asString = null;
                            } else {
                                if (jsonElement.isJsonNull()) {
                                    jsonElement = null;
                                }
                                if (jsonElement != null) {
                                    asString = jsonElement.getAsString();
                                } else {
                                    asString = null;
                                }
                            }
                            if (asString == null) {
                                asString = "";
                            }
                        } else {
                            if (jsonElement6.isJsonNull()) {
                                jsonElement6 = null;
                            }
                            if (jsonElement6 == null || (asString = jsonElement6.getAsString()) == null) {
                                jsonElement = asJsonObject.get("text");
                                if (jsonElement == null) {
                                    asString = null;
                                } else {
                                    if (jsonElement.isJsonNull()) {
                                        jsonElement = null;
                                    }
                                    if (jsonElement != null) {
                                        asString = jsonElement.getAsString();
                                    } else {
                                        asString = null;
                                    }
                                }
                                if (asString == null) {
                                    asString = "";
                                }
                            }
                        }
                        String string2 = StringsKt.trim((CharSequence) asString).toString();
                        JsonElement jsonElement7 = asJsonObject.get("trans");
                        if (jsonElement7 == null) {
                            jsonElement2 = asJsonObject.get("translation");
                            if (jsonElement2 == null) {
                                asString2 = null;
                            } else {
                                if (jsonElement2.isJsonNull()) {
                                    jsonElement2 = null;
                                }
                                if (jsonElement2 != null) {
                                    asString2 = jsonElement2.getAsString();
                                } else {
                                    asString2 = null;
                                }
                            }
                            if (asString2 == null) {
                                asString2 = string2;
                            }
                        } else {
                            if (jsonElement7.isJsonNull()) {
                                jsonElement7 = null;
                            }
                            if (jsonElement7 == null || (asString2 = jsonElement7.getAsString()) == null) {
                                jsonElement2 = asJsonObject.get("translation");
                                if (jsonElement2 == null) {
                                    asString2 = null;
                                } else {
                                    if (jsonElement2.isJsonNull()) {
                                        jsonElement2 = null;
                                    }
                                    if (jsonElement2 != null) {
                                        asString2 = jsonElement2.getAsString();
                                    } else {
                                        asString2 = null;
                                    }
                                }
                                if (asString2 == null) {
                                    asString2 = string2;
                                }
                            }
                        }
                        String string3 = StringsKt.trim((CharSequence) asString2).toString();
                        String str2 = string2;
                        if (str2.length() != 0 || string3.length() != 0) {
                            long j2 = chunkStartOffsetMs + jCoerceIn;
                            long j3 = chunkStartOffsetMs + jCoerceAtMost;
                            if (str2.length() == 0) {
                                str2 = string3;
                            }
                            String str3 = str2;
                            String str4 = string3;
                            if (str4.length() != 0) {
                                string2 = str4;
                            }
                            arrayList.add(new AiSubtitleSettingsManager.AiSubtitleSegment(j2, j3, str3, string2));
                        }
                    }
                }
            }
        }
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.GeminiAudioSubtitleClient$parseAiSubtitleJsonArray$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t).getStartMs()), Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t2).getStartMs()));
            }
        });
    }
}
