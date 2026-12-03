package com.gunes.tv;

import androidx.media3.common.MimeTypes;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.MediaType;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J<\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u000fH\u0086@¢\u0006\u0002\u0010\u0012J,\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u000f0\b2\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u000f0\b2\u0006\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/GroqAudioSubtitleClient;", "", "<init>", "()V", "WAV_MEDIA_TYPE", "Lokhttp3/MediaType;", "JSON_MEDIA_TYPE", "transcribeAndTranslateWav", "", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "wavBytes", "", "chunkStartOffsetMs", "", "apiKey", "", "sourceLangCode", "targetLangCode", "([BJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "translateBatchViaGroqLlama", "lines", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GroqAudioSubtitleClient {
    public static final GroqAudioSubtitleClient INSTANCE = new GroqAudioSubtitleClient();
    private static final MediaType WAV_MEDIA_TYPE = MediaType.INSTANCE.get(MimeTypes.AUDIO_WAV);
    private static final MediaType JSON_MEDIA_TYPE = MediaType.INSTANCE.get("application/json; charset=utf-8");
    public static final int $stable = 8;

    private GroqAudioSubtitleClient() {
    }

    /* JADX INFO: renamed from: com.gunes.tv.GroqAudioSubtitleClient$transcribeAndTranslateWav$2, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.GroqAudioSubtitleClient$transcribeAndTranslateWav$2", f = "AiSubtitleProviderClients.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {1102}, m = "invokeSuspend", n = {"$this$withContext", "cleanKey", "multipartBuilder", "sttReq", "sttJsonText", "sttRoot", "detectedLangRaw", "detectedIso", "segArray", "rawPhrases"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends AiSubtitleSettingsManager.AiSubtitleSegment>>, Object> {
        final /* synthetic */ String $apiKey;
        final /* synthetic */ long $chunkStartOffsetMs;
        final /* synthetic */ String $sourceLangCode;
        final /* synthetic */ String $targetLangCode;
        final /* synthetic */ byte[] $wavBytes;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, byte[] bArr, String str2, long j, String str3, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$apiKey = str;
            this.$wavBytes = bArr;
            this.$sourceLangCode = str2;
            this.$chunkStartOffsetMs = j;
            this.$targetLangCode = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$apiKey, this.$wavBytes, this.$sourceLangCode, this.$chunkStartOffsetMs, this.$targetLangCode, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:80:0x02e4, code lost:
        
            if (r0 != null) goto L90;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r34) throws java.io.IOException {
            /*
                Method dump skipped, instruction units count: 1022
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.GroqAudioSubtitleClient.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public final Object transcribeAndTranslateWav(byte[] bArr, long j, String str, String str2, String str3, Continuation<? super List<AiSubtitleSettingsManager.AiSubtitleSegment>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, bArr, str2, j, str3, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<String> translateBatchViaGroqLlama(List<String> lines, String targetLangCode, String apiKey) throws JSONException, IOException {
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectOptJSONObject2;
        AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(targetLangCode);
        JSONArray jSONArray = new JSONArray((Collection) lines);
        String strTrimIndent = StringsKt.trimIndent("\n            Translate each subtitle string in the JSON array into natural, idiomatic " + languageOptionFindTargetLanguageOption.getEnglishName() + " (" + languageOptionFindTargetLanguageOption.getNativeName() + ", \"" + targetLangCode + "\").\n            Keep the exact same array length and order.\n            Return ONLY a JSON object with key \"translations\" containing the translated string array: {\"translations\":[\"...\"]}\n            Input: " + jSONArray + "\n        ");
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("model", "llama-3.3-70b-versatile");
        jSONObject.put("temperature", 0.1d);
        jSONObject.put("response_format", new JSONObject().put("type", "json_object"));
        jSONObject.put("messages", new JSONArray().put(new JSONObject().put("role", "user").put(FirebaseAnalytics.Param.CONTENT, strTrimIndent)));
        Request.Builder builderUrl = new Request.Builder().url("https://api.groq.com/openai/v1/chat/completions");
        StringBuilder sb = new StringBuilder("Bearer ");
        sb.append(apiKey);
        Request.Builder builderHeader = builderUrl.header("Authorization", sb.toString());
        RequestBody.Companion companion = RequestBody.INSTANCE;
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        Response responseExecute = AiSubtitleHttpClient.INSTANCE.getClient().newCall(builderHeader.post(companion.create(string, JSON_MEDIA_TYPE)).build()).execute();
        try {
            Response response = responseExecute;
            if (!response.getIsSuccessful()) {
                throw new IllegalStateException("Groq LLM HTTP " + response.code());
            }
            ResponseBody responseBodyBody = response.body();
            String strString = responseBodyBody != null ? responseBodyBody.string() : null;
            if (strString == null) {
                strString = "";
            }
            JSONArray jSONArrayOptJSONArray = new JSONObject(strString).optJSONArray("choices");
            int i = 0;
            String strOptString = (jSONArrayOptJSONArray == null || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null || (jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject("message")) == null) ? null : jSONObjectOptJSONObject2.optString(FirebaseAnalytics.Param.CONTENT);
            if (strOptString == null) {
                strOptString = "";
            }
            JSONArray jSONArrayOptJSONArray2 = new JSONObject(strOptString).optJSONArray("translations");
            if (jSONArrayOptJSONArray2 == null) {
                throw new IllegalStateException("Groq çeviri dizisi boş");
            }
            int length = jSONArrayOptJSONArray2.length();
            ArrayList arrayList = new ArrayList(length);
            while (i < length) {
                arrayList.add(jSONArrayOptJSONArray2.optString(i, (i < 0 || i >= lines.size()) ? "" : lines.get(i)));
                i++;
            }
            ArrayList arrayList2 = arrayList;
            CloseableKt.closeFinally(responseExecute, null);
            return arrayList2;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(responseExecute, th);
                throw th2;
            }
        }
    }
}
