package com.gunes.tv;

import com.google.android.gms.tasks.OnCanceledListener;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.OnSuccessListener;
import com.google.android.gms.tasks.Task;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONObject;

/* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003JJ\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00050\n2\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\f\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u00052\u0016\b\u0002\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u0086@¢\u0006\u0002\u0010\u0011J \u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002J\"\u0010\u0016\u001a\u0002H\u0017\"\u0004\b\u0000\u0010\u00172\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u0002H\u00170\u0019H\u0082@¢\u0006\u0002\u0010\u001aR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/FreeTranslationClient;", "", "<init>", "()V", "TAG", "", "readyTranslators", "Ljava/util/concurrent/ConcurrentHashMap;", "", "translateBatch", "", "texts", "sourceLangCode", "targetLangCode", "onModelStatus", "Lkotlin/Function1;", "", "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "translateViaMyMemoryFallback", "text", "src", "tgt", "awaitTask", "T", "task", "Lcom/google/android/gms/tasks/Task;", "(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class FreeTranslationClient {
    private static final String TAG = "FreeTranslationClient";
    public static final FreeTranslationClient INSTANCE = new FreeTranslationClient();
    private static final ConcurrentHashMap<String, Boolean> readyTranslators = new ConcurrentHashMap<>();
    public static final int $stable = 8;

    /* JADX INFO: renamed from: com.gunes.tv.FreeTranslationClient$translateBatch$1, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.FreeTranslationClient", f = "AiSubtitleProviderClients.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2}, l = {548, 559, 570}, m = "translateBatch", n = {"texts", "sourceLangCode", "targetLangCode", "onModelStatus", "src", "tgt", "mlSrc", "mlTgt", "pairKey", "options", "translator", "$this$translateBatch_u24lambda_u241", "$i$a$-runCatching-FreeTranslationClient$translateBatch$downloaded$1", "texts", "sourceLangCode", "targetLangCode", "onModelStatus", "src", "tgt", "mlSrc", "mlTgt", "pairKey", "options", "translator", "$this$map$iv", "$this$mapTo$iv$iv", "destination$iv$iv", "item$iv$iv", "line", "$this$translateBatch_u24lambda_u242_u240", "$i$f$map", "$i$f$mapTo", "$i$a$-map-FreeTranslationClient$translateBatch$2", "$i$a$-runCatching-FreeTranslationClient$translateBatch$2$1", "texts", "sourceLangCode", "targetLangCode", "onModelStatus", "src", "tgt", "mlSrc", "mlTgt"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$15", "L$16", "L$17", "I$0", "I$1", "I$2", "I$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
        Object L$17;
        Object L$18;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FreeTranslationClient.this.translateBatch(null, null, null, null, this);
        }
    }

    private FreeTranslationClient() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object translateBatch$default(FreeTranslationClient freeTranslationClient, List list, String str, String str2, Function1 function1, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            function1 = null;
        }
        return freeTranslationClient.translateBatch(list, str, str2, function1, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:77:0x02e5 A[Catch: all -> 0x03e1, TryCatch #0 {all -> 0x03e1, blocks: (B:107:0x03b3, B:111:0x03ce, B:112:0x03d8, B:75:0x02df, B:77:0x02e5, B:80:0x02ff, B:106:0x03a9, B:115:0x03e5, B:110:0x03c8), top: B:135:0x03a9 }] */
    /* JADX WARN: Code duplicated, block: B:79:0x02f6  */
    /* JADX WARN: Code duplicated, block: B:7:0x001f  */
    /* JADX WARN: Code duplicated, block: B:80:0x02ff A[Catch: all -> 0x03e1, TRY_LEAVE, TryCatch #0 {all -> 0x03e1, blocks: (B:107:0x03b3, B:111:0x03ce, B:112:0x03d8, B:75:0x02df, B:77:0x02e5, B:80:0x02ff, B:106:0x03a9, B:115:0x03e5, B:110:0x03c8), top: B:135:0x03a9 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x037d  */
    /* JADX WARN: Path cross not found for [B:10:0x0031, B:27:0x012e], limit reached: 153 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:106:0x03a9 -> B:107:0x03b3). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:79:0x02f6 -> B:112:0x03d8). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:90:0x037d -> B:141:0x0387). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object translateBatch(java.util.List<java.lang.String> r27, java.lang.String r28, java.lang.String r29, kotlin.jvm.functions.Function1<? super java.lang.String, kotlin.Unit> r30, kotlin.coroutines.Continuation<? super java.util.List<java.lang.String>> r31) {
        /*
            Method dump skipped, instruction units count: 1161
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.FreeTranslationClient.translateBatch(java.util.List, java.lang.String, java.lang.String, kotlin.jvm.functions.Function1, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.FreeTranslationClient$translateBatch$4, reason: invalid class name */
    /* JADX INFO: compiled from: AiSubtitleProviderClients.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.FreeTranslationClient$translateBatch$4", f = "AiSubtitleProviderClients.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends String>>, Object> {
        final /* synthetic */ String $src;
        final /* synthetic */ List<String> $texts;
        final /* synthetic */ String $tgt;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(List<String> list, String str, String str2, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$texts = list;
            this.$src = str;
            this.$tgt = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass4(this.$texts, this.$src, this.$tgt, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<String>> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            List<String> list = this.$texts;
            String str = this.$src;
            String str2 = this.$tgt;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            for (String str3 : list) {
                arrayList.add(StringsKt.isBlank(str3) ? "" : FreeTranslationClient.INSTANCE.translateViaMyMemoryFallback(str3, str, str2));
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:31:0x00b2  */
    public final String translateViaMyMemoryFallback(String text, String src, String tgt) {
        Object objM11376constructorimpl;
        String str;
        String strOptString;
        String str2;
        try {
            Result.Companion companion = Result.INSTANCE;
            FreeTranslationClient freeTranslationClient = this;
            Response responseExecute = AiSubtitleHttpClient.INSTANCE.getClient().newCall(new Request.Builder().url("https://api.mymemory.translated.net/get?q=" + URLEncoder.encode(text, "UTF-8") + "&langpair=" + src + "|" + tgt).header("User-Agent", "GunesTV/5.3").get().build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    String str3 = "";
                    if (strString == null) {
                        strString = "";
                    }
                    JSONObject jSONObjectOptJSONObject = new JSONObject(strString).optJSONObject("responseData");
                    String string = (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("translatedText")) == null) ? null : StringsKt.trim((CharSequence) strOptString).toString();
                    String str4 = string == null ? str3 : string;
                    if (str4.length() > 0) {
                        boolean zContains = StringsKt.contains((CharSequence) str4, (CharSequence) "MYMEMORY WARNING", true);
                        str = str4;
                        if (zContains) {
                            str = text;
                        }
                    } else {
                        str = text;
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    str2 = str;
                } else {
                    CloseableKt.closeFinally(responseExecute, null);
                    str2 = text;
                }
                objM11376constructorimpl = Result.m11376constructorimpl(str2);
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
        Object obj = text;
        if (!Result.m11382isFailureimpl(objM11376constructorimpl)) {
            obj = objM11376constructorimpl;
        }
        return (String) obj;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final <T> Object awaitTask(Task<T> task, Continuation<? super T> continuation) {
        CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(continuation), 1);
        cancellableContinuationImpl.initCancellability();
        final CancellableContinuationImpl cancellableContinuationImpl2 = cancellableContinuationImpl;
        final Function1<T, Unit> function1 = new Function1<T, Unit>() { // from class: com.gunes.tv.FreeTranslationClient$awaitTask$2$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(Object obj) {
                invoke2(obj);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(T t) {
                if (cancellableContinuationImpl2.isActive()) {
                    CancellableContinuation<T> cancellableContinuation = cancellableContinuationImpl2;
                    Result.Companion companion = Result.INSTANCE;
                    cancellableContinuation.resumeWith(Result.m11376constructorimpl(t));
                }
            }
        };
        task.addOnSuccessListener(new OnSuccessListener(function1) { // from class: com.gunes.tv.FreeTranslationClient$sam$com_google_android_gms_tasks_OnSuccessListener$0
            private final /* synthetic */ Function1 function;

            {
                Intrinsics.checkNotNullParameter(function1, "function");
                this.function = function1;
            }

            @Override // com.google.android.gms.tasks.OnSuccessListener
            public final /* synthetic */ void onSuccess(Object obj) {
                this.function.invoke(obj);
            }
        });
        task.addOnFailureListener(new OnFailureListener() { // from class: com.gunes.tv.FreeTranslationClient$awaitTask$2$2
            @Override // com.google.android.gms.tasks.OnFailureListener
            public final void onFailure(Exception err) {
                Intrinsics.checkNotNullParameter(err, "err");
                if (cancellableContinuationImpl2.isActive()) {
                    Continuation continuation2 = cancellableContinuationImpl2;
                    Result.Companion companion = Result.INSTANCE;
                    continuation2.resumeWith(Result.m11376constructorimpl(ResultKt.createFailure(err)));
                }
            }
        });
        task.addOnCanceledListener(new OnCanceledListener() { // from class: com.gunes.tv.FreeTranslationClient$awaitTask$2$3
            @Override // com.google.android.gms.tasks.OnCanceledListener
            public final void onCanceled() {
                if (cancellableContinuationImpl2.isActive()) {
                    CancellableContinuation.DefaultImpls.cancel$default(cancellableContinuationImpl2, null, 1, null);
                }
            }
        });
        Object result = cancellableContinuationImpl.getResult();
        if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            DebugProbesKt.probeCoroutineSuspended(continuation);
        }
        return result;
    }
}
