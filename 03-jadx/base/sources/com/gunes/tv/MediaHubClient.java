package com.gunes.tv;

import android.util.Log;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.CharsKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: MediaHubClient.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000e\bÇ\u0002\u0018\u00002\u00020\u0001:\u00029:B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005J\u000e\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0005J2\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u0016\u001a\u00020\u00172\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0086@¢\u0006\u0002\u0010\u001aJ0\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001c\u001a\u00020\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@¢\u0006\u0002\u0010\u001dJB\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\b\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@¢\u0006\u0002\u0010\"J:\u0010#\u001a\b\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001f\u001a\u00020\u00052\b\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@¢\u0006\u0002\u0010$J\u001a\u0010%\u001a\u0004\u0018\u00010\u00152\u0006\u0010&\u001a\u00020'2\u0006\u0010(\u001a\u00020\u0005H\u0002J8\u0010)\u001a\u0004\u0018\u00010'2\u0006\u0010*\u001a\u00020\u00052\u0006\u0010+\u001a\u00020'2\b\u0010!\u001a\u0004\u0018\u00010\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0002J&\u0010,\u001a\u0004\u0018\u00010-2\u0006\u0010\u001c\u001a\u00020\u00052\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0002J8\u0010.\u001a\b\u0012\u0004\u0012\u00020\u00150\u000f2\u0006\u0010\u001c\u001a\u00020\u00052\u0006\u0010/\u001a\u00020-2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0019H\u0082@¢\u0006\u0002\u00100J \u00101\u001a\u00020\u00052\u0006\u00102\u001a\u00020\u00052\u0006\u00103\u001a\u00020\u00052\u0006\u00104\u001a\u00020\u0005H\u0002J\u000e\u00105\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u0005J\u000e\u00107\u001a\u00020\u00052\u0006\u00108\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001b\u0010\b\u001a\u00020\t8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\f\u0010\r\u001a\u0004\b\n\u0010\u000bR\u0014\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00050\u000fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006;"}, d2 = {"Lcom/gunes/tv/MediaHubClient;", "", "<init>", "()V", "TAG", "", "BROWSER_UA", "CLIENT_VERSION", "httpClient", "Lokhttp3/OkHttpClient;", "getHttpClient", "()Lokhttp3/OkHttpClient;", "httpClient$delegate", "Lkotlin/Lazy;", "DEFAULT_V1_GROUPS", "", "normalizeEndpointUrl", "rawUrl", "cleanMediaHubChannelName", "rawName", "fetchChannels", "Lcom/gunes/tv/Channel;", "provider", "Lcom/gunes/tv/MediaHubProvider;", "extraHeaders", "", "(Lcom/gunes/tv/MediaHubProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchV1Channels", "endpoint", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchV1ChannelsForGroup", "catalogApiUrl", "groupName", "signature", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchV1GenericCatalog", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseV1ChannelItem", "item", "Lorg/json/JSONObject;", "fallbackGroup", "executePostJson", ImagesContract.URL, "payload", "fetchV2Manifest", "Lcom/gunes/tv/MediaHubClient$V2Manifest;", "fetchV2Channels", "manifest", "(Ljava/lang/String;Lcom/gunes/tv/MediaHubClient$V2Manifest;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveV2Category", "rawGroup", "rawCountry", "catalogFallback", "resolveCountryDisplayName", "rawCodeOrName", "translateGenre", TvContractCompat.PreviewProgramColumns.COLUMN_GENRE, "V2Catalog", "V2Manifest", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MediaHubClient {
    private static final String BROWSER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36";
    private static final String CLIENT_VERSION = "3.1.0";
    private static final String TAG = "MediaHubClient";
    public static final MediaHubClient INSTANCE = new MediaHubClient();

    /* JADX INFO: renamed from: httpClient$delegate, reason: from kotlin metadata */
    private static final Lazy httpClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MediaHubClient$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MediaHubClient.httpClient_delegate$lambda$0();
        }
    });
    private static final List<String> DEFAULT_V1_GROUPS = CollectionsKt.listOf((Object[]) new String[]{"Turkey", "Germany", "United Kingdom", "France", "Italy", "Spain", "Arabia", "Balkans", "Russia", "Poland", "Portugal", "Netherlands", "Albania", "Romania", "Bulgaria"});
    public static final int $stable = 8;

    private MediaHubClient() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OkHttpClient getHttpClient() {
        return (OkHttpClient) httpClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient httpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(25L, TimeUnit.SECONDS).build();
    }

    public final String normalizeEndpointUrl(String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        String string = StringsKt.trim((CharSequence) rawUrl).toString();
        if (string.length() == 0) {
            return "";
        }
        if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
            string = "https://" + string;
        }
        return StringsKt.trimEnd(string, '/');
    }

    public final String cleanMediaHubChannelName(String rawName) {
        Intrinsics.checkNotNullParameter(rawName, "rawName");
        String str = rawName;
        if (StringsKt.isBlank(str)) {
            return "İsimsiz Kanal";
        }
        String string = StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("\\s*\\((?:\\d+|[A-Za-z]{1,3})\\)\\s*$").replace(new Regex("\\s*(\\.[a-zA-Z0-9]{1,3})+$").replace(str, ""), ""), " ")).toString();
        if (StringsKt.isBlank(string)) {
            string = StringsKt.trim((CharSequence) str).toString();
        }
        return string;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MediaHubClient$fetchChannels$2, reason: invalid class name */
    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchChannels$2", f = "MediaHubClient.kt", i = {0, 0, 0, 0, 1, 1, 1}, l = {90, 97}, m = "invokeSuspend", n = {"$this$withContext", "endpoint", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-MediaHubClient$fetchChannels$2$v2Channels$1", "$this$withContext", "endpoint", "v2Channels"}, s = {"L$0", "L$1", "L$2", "I$0", "L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        final /* synthetic */ Map<String, String> $extraHeaders;
        final /* synthetic */ MediaHubProvider $provider;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(MediaHubProvider mediaHubProvider, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$provider = mediaHubProvider;
            this.$extraHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$provider, this.$extraHeaders, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:41:0x0104  */
        /* JADX WARN: Code duplicated, block: B:43:0x011d  */
        /* JADX WARN: Instruction removed from duplicated block: B:41:0x0104, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:43:0x011d, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r2v1 */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            String str;
            String str2;
            List list;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i != 0) {
                    if (i == 1) {
                        String str3 = (String) this.L$1;
                        ResultKt.throwOnFailure(obj);
                        i = str3;
                    } else {
                        if (i != 2) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        String str4 = (String) this.L$1;
                        ResultKt.throwOnFailure(obj);
                        str2 = str4;
                    }
                    list = (List) obj;
                    if (!list.isEmpty()) {
                        Log.d(MediaHubClient.TAG, "MediaHubMX v1 üzerinden " + list.size() + " kanal başarıyla çekildi.");
                        return list;
                    }
                    Log.w(MediaHubClient.TAG, "MediaHub üzerinden hiçbir kanal çekilemedi: " + str2);
                    return CollectionsKt.emptyList();
                }
                ResultKt.throwOnFailure(obj);
                String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(this.$provider.getServerUrl());
                if (StringsKt.isBlank(strNormalizeEndpointUrl)) {
                    return CollectionsKt.emptyList();
                }
                Log.d(MediaHubClient.TAG, "MediaHub kanalları çekiliyor: " + strNormalizeEndpointUrl + " (" + this.$provider.getName() + ")");
                Result.Companion companion = Result.INSTANCE;
                MHubEngine mHubEngine = MHubEngine.INSTANCE;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = strNormalizeEndpointUrl;
                this.L$2 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 1;
                obj = mHubEngine.fetchChannels(strNormalizeEndpointUrl, this);
                i = strNormalizeEndpointUrl;
                if (obj == coroutine_suspended) {
                }
                return coroutine_suspended;
                objM11376constructorimpl = Result.m11376constructorimpl((List) obj);
                str = i;
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                str = i;
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            List listEmptyList = (List) objM11376constructorimpl;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            if (listEmptyList.isEmpty()) {
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = str;
                this.L$2 = SpillingKt.nullOutSpilledVariable(listEmptyList);
                this.label = 2;
                obj = MediaHubClient.INSTANCE.fetchV1Channels(str, this.$extraHeaders, this);
                if (obj != coroutine_suspended) {
                    str2 = str;
                    list = (List) obj;
                    if (!list.isEmpty()) {
                        Log.d(MediaHubClient.TAG, "MediaHubMX v1 üzerinden " + list.size() + " kanal başarıyla çekildi.");
                        return list;
                    }
                    Log.w(MediaHubClient.TAG, "MediaHub üzerinden hiçbir kanal çekilemedi: " + str2);
                    return CollectionsKt.emptyList();
                }
                return coroutine_suspended;
            }
            Log.d(MediaHubClient.TAG, "mHub Protocol v2 üzerinden " + listEmptyList.size() + " kanal başarıyla çekildi.");
            return listEmptyList;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object fetchChannels$default(MediaHubClient mediaHubClient, MediaHubProvider mediaHubProvider, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return mediaHubClient.fetchChannels(mediaHubProvider, map, continuation);
    }

    public final Object fetchChannels(MediaHubProvider mediaHubProvider, Map<String, String> map, Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(mediaHubProvider, map, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MediaHubClient$fetchV1Channels$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchV1Channels$2", f = "MediaHubClient.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {130, 138}, m = "invokeSuspend", n = {"$this$coroutineScope", "signature", "catalogApiUrl", "resolvedChannels", "groupJobs", "$this$coroutineScope", "signature", "catalogApiUrl", "resolvedChannels", "groupJobs", "results"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"}, v = 1)
    static final class C06362 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        final /* synthetic */ String $endpoint;
        final /* synthetic */ Map<String, String> $extraHeaders;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06362(String str, Map<String, String> map, Continuation<? super C06362> continuation) {
            super(2, continuation);
            this.$endpoint = str;
            this.$extraHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06362 c06362 = new C06362(this.$endpoint, this.$extraHeaders, continuation);
            c06362.L$0 = obj;
            return c06362;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C06362) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:37:0x0165  */
        /* JADX WARN: Code duplicated, block: B:39:0x0178  */
        /* JADX WARN: Code duplicated, block: B:46:0x01b2  */
        /* JADX WARN: Code duplicated, block: B:48:0x01ba  */
        /* JADX WARN: Code duplicated, block: B:52:0x0184 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:54:0x015f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:58:0x01bd A[SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            List list;
            ArrayList arrayList;
            Object objAwaitAll;
            String str;
            String str2;
            Object objFetchV1GenericCatalog;
            List list2;
            HashSet hashSet;
            ArrayList arrayList2;
            Channel channel;
            String url;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            int i2 = 0;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String mediaHubAuthSignature$default = KoolResolverKt.getMediaHubAuthSignature$default(false, null, 0, 7, null);
                String str3 = mediaHubAuthSignature$default;
                if (str3 == null || StringsKt.isBlank(str3)) {
                    Log.w(MediaHubClient.TAG, "MediaHub imzası (signature) alınamadı, imzasız deneniyor...");
                }
                String str4 = this.$endpoint + "/mediahubmx-catalog.json";
                ArrayList arrayList3 = new ArrayList();
                List list3 = MediaHubClient.DEFAULT_V1_GROUPS;
                Map<String, String> map = this.$extraHeaders;
                ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
                Iterator it = list3.iterator();
                while (it.hasNext()) {
                    Map<String, String> map2 = map;
                    ArrayList arrayList5 = arrayList4;
                    arrayList5.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MediaHubClient$fetchV1Channels$2$groupJobs$1$1(str4, (String) it.next(), mediaHubAuthSignature$default, map2, null), 3, null));
                    arrayList3 = arrayList3;
                    arrayList4 = arrayList5;
                    map = map2;
                }
                list = arrayList3;
                arrayList = arrayList4;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = mediaHubAuthSignature$default;
                this.L$2 = str4;
                this.L$3 = list;
                this.L$4 = SpillingKt.nullOutSpilledVariable(arrayList);
                this.label = 1;
                objAwaitAll = AwaitKt.awaitAll(arrayList, this);
                if (objAwaitAll != coroutine_suspended) {
                    str = str4;
                    str2 = mediaHubAuthSignature$default;
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                arrayList = (List) this.L$4;
                List list4 = (List) this.L$3;
                str = (String) this.L$2;
                str2 = (String) this.L$1;
                ResultKt.throwOnFailure(obj);
                list = list4;
                objAwaitAll = obj;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list2 = (List) this.L$3;
                ResultKt.throwOnFailure(obj);
                objFetchV1GenericCatalog = obj;
            }
            list2.addAll((List) objFetchV1GenericCatalog);
            list = list2;
            hashSet = new HashSet();
            arrayList2 = new ArrayList();
            for (Object obj2 : list) {
                channel = (Channel) obj2;
                url = channel.getUrl();
                if (StringsKt.isBlank(url)) {
                    url = channel.getId();
                }
                if (hashSet.add(url)) {
                    arrayList2.add(obj2);
                }
            }
            final Comparator comparator = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$compareBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Channel channel2 = (Channel) t;
                    Channel channel3 = (Channel) t2;
                    return ComparisonsKt.compareValues((StringsKt.equals(channel2.getCategory(), "Türkiye", true) || StringsKt.equals(channel2.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1, (StringsKt.equals(channel3.getCategory(), "Türkiye", true) || StringsKt.equals(channel3.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1);
                }
            };
            final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    int iCompare = comparator.compare(t, t2);
                    return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getCategory(), ((Channel) t2).getCategory());
                }
            };
            List listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    int iCompare = comparator2.compare(t, t2);
                    return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getName(), ((Channel) t2).getName());
                }
            });
            for (Object obj3 : listSortedWith) {
                int i3 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                ((Channel) obj3).setP(i3);
                i2 = i3;
            }
            return listSortedWith;
            List list5 = (List) objAwaitAll;
            Iterator it2 = list5.iterator();
            while (it2.hasNext()) {
                list.addAll((List) it2.next());
            }
            if (list.isEmpty()) {
                Log.d(MediaHubClient.TAG, "Gruplardan kanal gelmedi, filtresiz genel katalog çekiliyor...");
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(str2);
                this.L$2 = SpillingKt.nullOutSpilledVariable(str);
                this.L$3 = list;
                this.L$4 = SpillingKt.nullOutSpilledVariable(arrayList);
                this.L$5 = SpillingKt.nullOutSpilledVariable(list5);
                this.label = 2;
                objFetchV1GenericCatalog = MediaHubClient.INSTANCE.fetchV1GenericCatalog(str, str2, this.$extraHeaders, this);
                if (objFetchV1GenericCatalog != coroutine_suspended) {
                    list2 = list;
                    list2.addAll((List) objFetchV1GenericCatalog);
                    list = list2;
                }
                return coroutine_suspended;
            }
            hashSet = new HashSet();
            arrayList2 = new ArrayList();
            while (r3.hasNext()) {
                channel = (Channel) obj2;
                url = channel.getUrl();
                if (StringsKt.isBlank(url)) {
                    url = channel.getId();
                }
                if (hashSet.add(url)) {
                    arrayList2.add(obj2);
                }
            }
            final Comparator comparator3 = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$compareBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Channel channel2 = (Channel) t;
                    Channel channel3 = (Channel) t2;
                    return ComparisonsKt.compareValues((StringsKt.equals(channel2.getCategory(), "Türkiye", true) || StringsKt.equals(channel2.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1, (StringsKt.equals(channel3.getCategory(), "Türkiye", true) || StringsKt.equals(channel3.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1);
                }
            };
            final Comparator comparator4 = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    int iCompare = comparator3.compare(t, t2);
                    return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getCategory(), ((Channel) t2).getCategory());
                }
            };
            List listSortedWith2 = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV1Channels$2$invokeSuspend$$inlined$thenBy$2
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    int iCompare = comparator4.compare(t, t2);
                    return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getName(), ((Channel) t2).getName());
                }
            });
            while (r2.hasNext()) {
                int i4 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                ((Channel) obj3).setP(i4);
                i2 = i4;
            }
            return listSortedWith2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object fetchV1Channels(String str, Map<String, String> map, Continuation<? super List<Channel>> continuation) {
        return CoroutineScopeKt.coroutineScope(new C06362(str, map, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MediaHubClient$fetchV1ChannelsForGroup$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchV1ChannelsForGroup$2", f = "MediaHubClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06372 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<Channel>>, Object> {
        final /* synthetic */ String $catalogApiUrl;
        final /* synthetic */ Map<String, String> $extraHeaders;
        final /* synthetic */ String $groupName;
        final /* synthetic */ String $signature;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06372(String str, String str2, Map<String, String> map, String str3, Continuation<? super C06372> continuation) {
            super(2, continuation);
            this.$catalogApiUrl = str;
            this.$signature = str2;
            this.$extraHeaders = map;
            this.$groupName = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06372(this.$catalogApiUrl, this.$signature, this.$extraHeaders, this.$groupName, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C06372) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws JSONException {
            JSONArray jSONArrayOptJSONArray;
            int length;
            Channel v1ChannelItem;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList = new ArrayList();
            Object objBoxInt = Boxing.boxInt(0);
            int i = 0;
            while (objBoxInt != null && i < 15) {
                i++;
                JSONObject jSONObject = new JSONObject();
                String str = this.$groupName;
                jSONObject.put(TranslationsController.RuntimeTranslation.LANGUAGE, "de");
                jSONObject.put("region", "AT");
                jSONObject.put("catalogId", "iptv");
                jSONObject.put("id", "iptv");
                jSONObject.put("adult", false);
                jSONObject.put(FirebaseAnalytics.Event.SEARCH, "");
                jSONObject.put("sort", "name");
                jSONObject.put("filter", new JSONObject().put("group", str));
                jSONObject.put("cursor", objBoxInt);
                jSONObject.put("clientVersion", MediaHubClient.CLIENT_VERSION);
                JSONObject jSONObjectExecutePostJson = MediaHubClient.INSTANCE.executePostJson(this.$catalogApiUrl, jSONObject, this.$signature, this.$extraHeaders);
                if (jSONObjectExecutePostJson == null || (jSONArrayOptJSONArray = jSONObjectExecutePostJson.optJSONArray(FirebaseAnalytics.Param.ITEMS)) == null || (length = jSONArrayOptJSONArray.length()) == 0) {
                    break;
                }
                for (int i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                    if (jSONObjectOptJSONObject != null && (v1ChannelItem = MediaHubClient.INSTANCE.parseV1ChannelItem(jSONObjectOptJSONObject, this.$groupName)) != null) {
                        Boxing.boxBoolean(arrayList.add(v1ChannelItem));
                    }
                }
                objBoxInt = jSONObjectExecutePostJson.opt("nextCursor");
                if (objBoxInt == null || Intrinsics.areEqual(objBoxInt, JSONObject.NULL) || Intrinsics.areEqual(objBoxInt, Boxing.boxInt(0)) || StringsKt.isBlank(objBoxInt.toString())) {
                    objBoxInt = null;
                }
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object fetchV1ChannelsForGroup(String str, String str2, String str3, Map<String, String> map, Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06372(str, str3, map, str2, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MediaHubClient$fetchV1GenericCatalog$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchV1GenericCatalog$2", f = "MediaHubClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06382 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<Channel>>, Object> {
        final /* synthetic */ String $catalogApiUrl;
        final /* synthetic */ Map<String, String> $extraHeaders;
        final /* synthetic */ String $signature;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06382(String str, String str2, Map<String, String> map, Continuation<? super C06382> continuation) {
            super(2, continuation);
            this.$catalogApiUrl = str;
            this.$signature = str2;
            this.$extraHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06382(this.$catalogApiUrl, this.$signature, this.$extraHeaders, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C06382) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws JSONException {
            JSONArray jSONArrayOptJSONArray;
            int length;
            Channel v1ChannelItem;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList = new ArrayList();
            Object objBoxInt = Boxing.boxInt(0);
            int i = 0;
            while (objBoxInt != null && i < 20) {
                i++;
                JSONObject jSONObject = new JSONObject();
                jSONObject.put(TranslationsController.RuntimeTranslation.LANGUAGE, "de");
                jSONObject.put("region", "AT");
                jSONObject.put("catalogId", "iptv");
                jSONObject.put("id", "iptv");
                jSONObject.put("adult", false);
                jSONObject.put(FirebaseAnalytics.Event.SEARCH, "");
                jSONObject.put("sort", "name");
                jSONObject.put("filter", new JSONObject());
                jSONObject.put("cursor", objBoxInt);
                jSONObject.put("clientVersion", MediaHubClient.CLIENT_VERSION);
                JSONObject jSONObjectExecutePostJson = MediaHubClient.INSTANCE.executePostJson(this.$catalogApiUrl, jSONObject, this.$signature, this.$extraHeaders);
                if (jSONObjectExecutePostJson == null || (jSONArrayOptJSONArray = jSONObjectExecutePostJson.optJSONArray(FirebaseAnalytics.Param.ITEMS)) == null || (length = jSONArrayOptJSONArray.length()) == 0) {
                    break;
                }
                for (int i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                    if (jSONObjectOptJSONObject != null && (v1ChannelItem = MediaHubClient.INSTANCE.parseV1ChannelItem(jSONObjectOptJSONObject, "Genel")) != null) {
                        Boxing.boxBoolean(arrayList.add(v1ChannelItem));
                    }
                }
                objBoxInt = jSONObjectExecutePostJson.opt("nextCursor");
                if (objBoxInt == null || Intrinsics.areEqual(objBoxInt, JSONObject.NULL) || Intrinsics.areEqual(objBoxInt, Boxing.boxInt(0)) || StringsKt.isBlank(objBoxInt.toString())) {
                    objBoxInt = null;
                }
            }
            return arrayList;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object fetchV1GenericCatalog(String str, String str2, Map<String, String> map, Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06382(str, str2, map, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x0079  */
    /* JADX WARN: Code duplicated, block: B:23:0x008a  */
    /* JADX WARN: Code duplicated, block: B:25:0x008d  */
    /* JADX WARN: Code duplicated, block: B:76:0x0186  */
    /* JADX WARN: Code duplicated, block: B:83:0x019a  */
    /* JADX WARN: Code duplicated, block: B:85:0x019d  */
    /* JADX WARN: Code duplicated, block: B:87:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:90:0x01b5  */
    /* JADX WARN: Code duplicated, block: B:93:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:94:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:95:0x01d7  */
    public final Channel parseV1ChannelItem(JSONObject item, String fallbackGroup) {
        String strOptString;
        String string;
        String strResolveCountryDisplayName;
        String str;
        String strOptString2;
        String strOptString3;
        String strOptString4;
        String strOptString5;
        String string2;
        String strOptString6;
        String strOptString7 = item.optString(ImagesContract.URL);
        if (StringsKt.isBlank(strOptString7)) {
            strOptString7 = item.optString("play");
        }
        String strOptString8 = strOptString7;
        if (StringsKt.isBlank(strOptString8)) {
            strOptString8 = item.optString("href");
        }
        Intrinsics.checkNotNullExpressionValue(strOptString8, "ifBlank(...)");
        String string3 = StringsKt.trim((CharSequence) strOptString8).toString();
        if (StringsKt.isBlank(string3)) {
            return null;
        }
        String strOptString9 = item.optString("name");
        Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
        String strCleanMediaHubChannelName = cleanMediaHubChannelName(StringsKt.trim((CharSequence) strOptString9).toString());
        JSONObject jSONObjectOptJSONObject = item.optJSONObject("ids");
        if (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("id")) == null) {
            strOptString = item.optString("id");
            Intrinsics.checkNotNull(strOptString);
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
            }
        } else {
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = item.optString("id");
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    strOptString = UUID.randomUUID().toString();
                    Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
                }
            }
        }
        JSONObject jSONObjectOptJSONObject2 = item.optJSONObject("ids");
        String str2 = (jSONObjectOptJSONObject2 == null || (strOptString6 = jSONObjectOptJSONObject2.optString("tvg")) == null || StringsKt.isBlank(strOptString6)) ? null : strOptString6;
        JSONArray jSONArrayOptJSONArray = item.optJSONArray("countries");
        if (jSONArrayOptJSONArray != null && jSONArrayOptJSONArray.length() > 0) {
            String strOptString10 = jSONArrayOptJSONArray.optString(0);
            Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
            string = StringsKt.trim((CharSequence) strOptString10).toString();
        } else {
            string = "";
        }
        if (StringsKt.isBlank(string)) {
            String strOptString11 = item.optString("country");
            Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
            string = StringsKt.trim((CharSequence) strOptString11).toString();
        }
        String strOptString12 = item.optString("group");
        if (StringsKt.isBlank(strOptString12)) {
            strOptString12 = item.optString("category");
        }
        String str3 = strOptString12;
        if (StringsKt.isBlank(str3)) {
            str3 = fallbackGroup;
        }
        Intrinsics.checkNotNullExpressionValue(str3, "ifBlank(...)");
        String string4 = StringsKt.trim((CharSequence) str3).toString();
        if (!StringsKt.isBlank(string)) {
            strResolveCountryDisplayName = resolveCountryDisplayName(string);
        } else {
            strResolveCountryDisplayName = resolveCountryDisplayName(string4);
        }
        String strTranslateGenre = "Türkiye";
        if (StringsKt.equals(string, "TR", true) || StringsKt.equals(string4, "Turkey", true) || StringsKt.equals(string4, "Türkiye", true)) {
            str = strTranslateGenre;
        } else if (StringsKt.isBlank(string4) || StringsKt.equals(string4, fallbackGroup, true)) {
            str = strResolveCountryDisplayName;
        } else {
            strTranslateGenre = translateGenre(string4);
            str = strTranslateGenre;
        }
        JSONObject jSONObjectOptJSONObject3 = item.optJSONObject("images");
        if (jSONObjectOptJSONObject3 == null || (strOptString3 = jSONObjectOptJSONObject3.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY)) == null) {
            if (jSONObjectOptJSONObject3 != null || (strOptString2 = jSONObjectOptJSONObject3.optString("poster")) == null || StringsKt.isBlank(strOptString2)) {
                strOptString2 = null;
            }
            if (strOptString2 == null) {
                strOptString4 = item.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                if (StringsKt.isBlank(strOptString4)) {
                    strOptString4 = item.optString("poster");
                }
                strOptString5 = strOptString4;
                if (StringsKt.isBlank(strOptString5)) {
                    strOptString5 = item.optString("image");
                }
                Intrinsics.checkNotNullExpressionValue(strOptString5, "ifBlank(...)");
                string2 = StringsKt.trim((CharSequence) strOptString5).toString();
                if (StringsKt.isBlank(string2)) {
                    strOptString3 = null;
                } else {
                    strOptString3 = string2;
                }
            } else {
                strOptString3 = strOptString2;
            }
        } else {
            if (StringsKt.isBlank(strOptString3)) {
                strOptString3 = null;
            }
            if (strOptString3 == null) {
                if (jSONObjectOptJSONObject3 != null) {
                    strOptString2 = null;
                } else {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString4 = item.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                    if (StringsKt.isBlank(strOptString4)) {
                        strOptString4 = item.optString("poster");
                    }
                    strOptString5 = strOptString4;
                    if (StringsKt.isBlank(strOptString5)) {
                        strOptString5 = item.optString("image");
                    }
                    Intrinsics.checkNotNullExpressionValue(strOptString5, "ifBlank(...)");
                    string2 = StringsKt.trim((CharSequence) strOptString5).toString();
                    if (StringsKt.isBlank(string2)) {
                        strOptString3 = string2;
                    } else {
                        strOptString3 = null;
                    }
                } else {
                    strOptString3 = strOptString2;
                }
            }
        }
        return new Channel(strOptString, strCleanMediaHubChannelName, string3, strResolveCountryDisplayName, 0, strOptString3, str, null, null, null, "live", null, str2, str, null, null, null, null, false, null, null, null, null, 8375168, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:45:0x0108  */
    /* JADX WARN: Code duplicated, block: B:46:0x010a  */
    /* JADX WARN: Instruction removed from duplicated block: B:46:0x010a, please report this as an issue */
    public final JSONObject executePostJson(String url, JSONObject payload, String signature, Map<String, String> extraHeaders) {
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        JSONObject jSONObject;
        Object obj = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            MediaHubClient mediaHubClient = this;
            Request.Builder builderUrl = new Request.Builder().url(url);
            RequestBody.Companion companion2 = RequestBody.INSTANCE;
            String string = payload.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            Request.Builder builderPost = builderUrl.post(companion2.create(string, MediaType.INSTANCE.get("application/json; charset=utf-8")));
            String str = extraHeaders.get("User-Agent");
            if (str == null) {
                str = "okhttp/4.11.0";
            }
            Request.Builder builderAddHeader = builderPost.addHeader("User-Agent", str).addHeader("Accept", "application/json").addHeader(HttpHeaders.ACCEPT_LANGUAGE, "de");
            String str2 = signature;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                builderAddHeader.addHeader("mediahubmx-signature", signature);
            }
            for (Map.Entry<String, String> entry : extraHeaders.entrySet()) {
                String key = entry.getKey();
                String value = entry.getValue();
                if (!StringsKt.equals(key, "User-Agent", true)) {
                    builderAddHeader.addHeader(key, value);
                }
            }
            Response responseExecute = getHttpClient().newCall(builderAddHeader.build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    if (!StringsKt.isBlank(strString)) {
                        jSONObject = new JSONObject(strString);
                        CloseableKt.closeFinally(responseExecute, null);
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(jSONObject);
                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                    if (thM11379exceptionOrNullimpl == null) {
                        obj = objM11376constructorimpl;
                    } else {
                        Log.w(TAG, "MediaHub POST hatası: " + thM11379exceptionOrNullimpl.getMessage());
                    }
                    return (JSONObject) obj;
                }
                Log.w(TAG, "MediaHub POST isteği başarısız (" + response.code() + "): " + url);
                CloseableKt.closeFinally(responseExecute, null);
                jSONObject = null;
                objM11376constructorimpl = Result.m11376constructorimpl(jSONObject);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
        }
        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl == null) {
            obj = objM11376constructorimpl;
        } else {
            Log.w(TAG, "MediaHub POST hatası: " + thM11379exceptionOrNullimpl.getMessage());
        }
        return (JSONObject) obj;
    }

    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/MediaHubClient$V2Catalog;", "", "id", "", "type", "name", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getType", "getName", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class V2Catalog {
        private final String id;
        private final String name;
        private final String type;

        public static /* synthetic */ V2Catalog copy$default(V2Catalog v2Catalog, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = v2Catalog.id;
            }
            if ((i & 2) != 0) {
                str2 = v2Catalog.type;
            }
            if ((i & 4) != 0) {
                str3 = v2Catalog.name;
            }
            return v2Catalog.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final V2Catalog copy(String id, String type, String name) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(name, "name");
            return new V2Catalog(id, type, name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof V2Catalog)) {
                return false;
            }
            V2Catalog v2Catalog = (V2Catalog) other;
            return Intrinsics.areEqual(this.id, v2Catalog.id) && Intrinsics.areEqual(this.type, v2Catalog.type) && Intrinsics.areEqual(this.name, v2Catalog.name);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.type.hashCode()) * 31) + this.name.hashCode();
        }

        public String toString() {
            return "V2Catalog(id=" + this.id + ", type=" + this.type + ", name=" + this.name + ")";
        }

        public V2Catalog(String id, String type, String name) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(name, "name");
            this.id = id;
            this.type = type;
            this.name = name;
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final String getType() {
            return this.type;
        }
    }

    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J-\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/MediaHubClient$V2Manifest;", "", "id", "", "name", "catalogs", "", "Lcom/gunes/tv/MediaHubClient$V2Catalog;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "getId", "()Ljava/lang/String;", "getName", "getCatalogs", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class V2Manifest {
        private final List<V2Catalog> catalogs;
        private final String id;
        private final String name;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ V2Manifest copy$default(V2Manifest v2Manifest, String str, String str2, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = v2Manifest.id;
            }
            if ((i & 2) != 0) {
                str2 = v2Manifest.name;
            }
            if ((i & 4) != 0) {
                list = v2Manifest.catalogs;
            }
            return v2Manifest.copy(str, str2, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final List<V2Catalog> component3() {
            return this.catalogs;
        }

        public final V2Manifest copy(String id, String name, List<V2Catalog> catalogs) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(catalogs, "catalogs");
            return new V2Manifest(id, name, catalogs);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof V2Manifest)) {
                return false;
            }
            V2Manifest v2Manifest = (V2Manifest) other;
            return Intrinsics.areEqual(this.id, v2Manifest.id) && Intrinsics.areEqual(this.name, v2Manifest.name) && Intrinsics.areEqual(this.catalogs, v2Manifest.catalogs);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.catalogs.hashCode();
        }

        public String toString() {
            return "V2Manifest(id=" + this.id + ", name=" + this.name + ", catalogs=" + this.catalogs + ")";
        }

        public V2Manifest(String id, String name, List<V2Catalog> catalogs) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(catalogs, "catalogs");
            this.id = id;
            this.name = name;
            this.catalogs = catalogs;
        }

        public final List<V2Catalog> getCatalogs() {
            return this.catalogs;
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }
    }

    private final V2Manifest fetchV2Manifest(String endpoint, Map<String, String> extraHeaders) {
        Object objM11376constructorimpl;
        V2Manifest v2Manifest;
        String str = endpoint + "/mhub-addon.json";
        try {
            Result.Companion companion = Result.INSTANCE;
            MediaHubClient mediaHubClient = this;
            Request.Builder builderUrl = new Request.Builder().url(str);
            String str2 = extraHeaders.get("User-Agent");
            if (str2 == null) {
                str2 = BROWSER_UA;
            }
            Response responseExecute = getHttpClient().newCall(builderUrl.addHeader("User-Agent", str2).addHeader("Accept", "application/json").build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    if (StringsKt.isBlank(strString)) {
                        CloseableKt.closeFinally(responseExecute, null);
                        v2Manifest = null;
                    } else {
                        JSONObject jSONObject = new JSONObject(strString);
                        String strOptString = jSONObject.optString("id");
                        String strOptString2 = jSONObject.optString("name", strOptString);
                        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("catalogs");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        ArrayList arrayList = new ArrayList();
                        int length = jSONArrayOptJSONArray.length();
                        for (int i = 0; i < length; i++) {
                            JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                            if (jSONObjectOptJSONObject != null) {
                                String strOptString3 = jSONObjectOptJSONObject.optString("id");
                                String strOptString4 = jSONObjectOptJSONObject.optString("type", "video");
                                String strOptString5 = jSONObjectOptJSONObject.optString("name", strOptString3);
                                Intrinsics.checkNotNull(strOptString3);
                                if (!StringsKt.isBlank(strOptString3)) {
                                    Intrinsics.checkNotNull(strOptString4);
                                    Intrinsics.checkNotNull(strOptString5);
                                    arrayList.add(new V2Catalog(strOptString3, strOptString4, strOptString5));
                                }
                            }
                        }
                        Intrinsics.checkNotNull(strOptString);
                        Intrinsics.checkNotNull(strOptString2);
                        v2Manifest = new V2Manifest(strOptString, strOptString2, arrayList);
                        CloseableKt.closeFinally(responseExecute, null);
                    }
                } else {
                    CloseableKt.closeFinally(responseExecute, null);
                    v2Manifest = null;
                }
                objM11376constructorimpl = Result.m11376constructorimpl(v2Manifest);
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
        return (V2Manifest) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MediaHubClient$fetchV2Channels$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MediaHubClient.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchV2Channels$2", f = "MediaHubClient.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06392 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        final /* synthetic */ String $endpoint;
        final /* synthetic */ Map<String, String> $extraHeaders;
        final /* synthetic */ V2Manifest $manifest;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06392(V2Manifest v2Manifest, String str, Map<String, String> map, Continuation<? super C06392> continuation) {
            super(2, continuation);
            this.$manifest = v2Manifest;
            this.$endpoint = str;
            this.$extraHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06392 c06392 = new C06392(this.$manifest, this.$endpoint, this.$extraHeaders, continuation);
            c06392.L$0 = obj;
            return c06392;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C06392) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:107:0x0237  */
        /* JADX WARN: Code duplicated, block: B:116:0x0251  */
        /* JADX WARN: Code duplicated, block: B:118:0x0254 A[Catch: all -> 0x024e, TryCatch #9 {all -> 0x024e, blocks: (B:128:0x027e, B:130:0x028a, B:131:0x0290, B:133:0x0298, B:134:0x029e, B:136:0x02ac, B:138:0x02b5, B:140:0x02bb, B:142:0x02c2, B:146:0x02cb, B:148:0x02da, B:150:0x02e2, B:152:0x02e8, B:154:0x02fc, B:156:0x0305, B:157:0x0318, B:159:0x0326, B:160:0x032c, B:162:0x0350, B:164:0x035b, B:166:0x0367, B:168:0x0372, B:109:0x023d, B:111:0x0243, B:118:0x0254, B:123:0x0268), top: B:263:0x027e }] */
        /* JADX WARN: Code duplicated, block: B:120:0x0264  */
        /* JADX WARN: Code duplicated, block: B:121:0x0265  */
        /* JADX WARN: Code duplicated, block: B:123:0x0268 A[Catch: all -> 0x024e, TryCatch #9 {all -> 0x024e, blocks: (B:128:0x027e, B:130:0x028a, B:131:0x0290, B:133:0x0298, B:134:0x029e, B:136:0x02ac, B:138:0x02b5, B:140:0x02bb, B:142:0x02c2, B:146:0x02cb, B:148:0x02da, B:150:0x02e2, B:152:0x02e8, B:154:0x02fc, B:156:0x0305, B:157:0x0318, B:159:0x0326, B:160:0x032c, B:162:0x0350, B:164:0x035b, B:166:0x0367, B:168:0x0372, B:109:0x023d, B:111:0x0243, B:118:0x0254, B:123:0x0268), top: B:263:0x027e }] */
        /* JADX WARN: Code duplicated, block: B:125:0x0278  */
        /* JADX WARN: Code duplicated, block: B:126:0x0279  */
        /* JADX WARN: Code duplicated, block: B:127:0x027c A[PHI: r1
          0x027c: PHI (r1v44 java.lang.String) = (r1v43 java.lang.String), (r1v47 java.lang.String), (r1v48 java.lang.String) binds: [B:117:0x0252, B:122:0x0266, B:125:0x0278] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:217:0x0439  */
        /* JADX WARN: Code duplicated, block: B:80:0x01d1 A[Catch: all -> 0x03a9, TRY_ENTER, TRY_LEAVE, TryCatch #6 {all -> 0x03a9, blocks: (B:67:0x01a2, B:87:0x01f5, B:95:0x0212, B:80:0x01d1), top: B:257:0x01a2 }] */
        /* JADX WARN: Code duplicated, block: B:83:0x01e2  */
        /* JADX WARN: Code duplicated, block: B:85:0x01e5 A[Catch: all -> 0x01cc, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x01cc, blocks: (B:70:0x01b7, B:72:0x01bd, B:89:0x01fb, B:91:0x0204, B:98:0x021c, B:100:0x0222, B:85:0x01e5), top: B:259:0x01b7 }] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r7v10 */
        /* JADX WARN: Type inference failed for: r7v11 */
        /* JADX WARN: Type inference failed for: r7v12 */
        /* JADX WARN: Type inference failed for: r7v13 */
        /* JADX WARN: Type inference failed for: r7v14 */
        /* JADX WARN: Type inference failed for: r7v15 */
        /* JADX WARN: Type inference failed for: r7v16 */
        /* JADX WARN: Type inference failed for: r7v17 */
        /* JADX WARN: Type inference failed for: r7v18 */
        /* JADX WARN: Type inference failed for: r7v19 */
        /* JADX WARN: Type inference failed for: r7v20 */
        /* JADX WARN: Type inference failed for: r7v25 */
        /* JADX WARN: Type inference failed for: r7v5 */
        /* JADX WARN: Type inference failed for: r7v51 */
        /* JADX WARN: Type inference failed for: r7v52 */
        /* JADX WARN: Type inference failed for: r7v53 */
        /* JADX WARN: Type inference failed for: r7v54 */
        /* JADX WARN: Type inference failed for: r7v6 */
        /* JADX WARN: Type inference failed for: r7v7 */
        /* JADX WARN: Type inference failed for: r8v0 */
        /* JADX WARN: Type inference failed for: r8v4, types: [boolean, int] */
        /* JADX WARN: Type inference failed for: r8v5 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String string;
            String str;
            String str2;
            Iterator<V2Catalog> it;
            ?? r7;
            Object objM11376constructorimpl;
            ?? r8;
            Object second;
            ?? r9;
            Throwable th;
            Pair pair;
            boolean z;
            boolean z2;
            int i;
            String strOptString;
            String strOptString2;
            String str3;
            String string2;
            JSONArray jSONArrayOptJSONArray;
            String strOptString3;
            String strOptString4;
            StringBuilder sb;
            String str4;
            this = this;
            String str5 = "ids";
            String str6 = "User-Agent";
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList = new ArrayList();
            Iterator<V2Catalog> it2 = this.$manifest.getCatalogs().iterator();
            while (true) {
                ?? r10 = 0;
                if (!it2.hasNext()) {
                    HashSet hashSet = new HashSet();
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj2 : arrayList) {
                        Channel channel = (Channel) obj2;
                        String url = channel.getUrl();
                        if (StringsKt.isBlank(url)) {
                            url = channel.getId();
                        }
                        if (hashSet.add(url)) {
                            arrayList2.add(obj2);
                        }
                    }
                    final Comparator comparator = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$compareBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            Channel channel2 = (Channel) t;
                            Channel channel3 = (Channel) t2;
                            return ComparisonsKt.compareValues((StringsKt.equals(channel2.getCategory(), "Türkiye", true) || StringsKt.equals(channel2.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1, (StringsKt.equals(channel3.getCategory(), "Türkiye", true) || StringsKt.equals(channel3.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1);
                        }
                    };
                    final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int iCompare = comparator.compare(t, t2);
                            return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getCategory(), ((Channel) t2).getCategory());
                        }
                    };
                    List listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.MediaHubClient$fetchV2Channels$2$invokeSuspend$$inlined$thenBy$2
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int iCompare = comparator2.compare(t, t2);
                            return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getName(), ((Channel) t2).getName());
                        }
                    });
                    int i2 = 0;
                    for (Object obj3 : listSortedWith) {
                        int i3 = i2 + 1;
                        if (i2 < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        ((Channel) obj3).setP(i3);
                        i2 = i3;
                    }
                    return listSortedWith;
                }
                V2Catalog next = it2.next();
                String str7 = this.$endpoint + "/catalog/" + next.getType() + "/" + next.getId() + ".json";
                Object objBoxInt = Boxing.boxInt(0);
                int i4 = 0;
                while (i4 < 20) {
                    i4++;
                    Throwable th2 = null;
                    if (Intrinsics.areEqual(objBoxInt, Boxing.boxInt(r10)) || Intrinsics.areEqual(objBoxInt, SessionDescription.SUPPORTED_SDP_VERSION)) {
                        string = str7;
                    } else {
                        if (StringsKt.contains$default(str7, "?", (boolean) r10, 2, (Object) null)) {
                            sb = new StringBuilder();
                            sb.append(str7);
                            str4 = "&cursor=";
                        } else {
                            sb = new StringBuilder();
                            sb.append(str7);
                            str4 = "?cursor=";
                        }
                        sb.append(str4);
                        sb.append(objBoxInt);
                        string = sb.toString();
                    }
                    Map<String, String> map = this.$extraHeaders;
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        Request.Builder builderUrl = new Request.Builder().url(string);
                        String str8 = map.get(str6);
                        if (str8 == null) {
                            str8 = MediaHubClient.BROWSER_UA;
                        }
                        Response responseExecute = MediaHubClient.INSTANCE.getHttpClient().newCall(builderUrl.addHeader(str6, str8).addHeader("Accept", "application/json").build()).execute();
                        try {
                            Response response = responseExecute;
                            if (response.getIsSuccessful()) {
                                ResponseBody responseBodyBody = response.body();
                                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                if (strString == null) {
                                    strString = "";
                                }
                                if (StringsKt.isBlank(strString)) {
                                    pair = new Pair(CollectionsKt.emptyList(), null);
                                    CloseableKt.closeFinally(responseExecute, null);
                                    str = str5;
                                    str2 = str6;
                                    it = it2;
                                    r7 = r10;
                                } else {
                                    try {
                                        JSONObject jSONObject = new JSONObject(strString);
                                        JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray(FirebaseAnalytics.Param.ITEMS);
                                        if (jSONArrayOptJSONArray2 == null) {
                                            try {
                                                pair = new Pair(CollectionsKt.emptyList(), null);
                                                try {
                                                    CloseableKt.closeFinally(responseExecute, th2);
                                                    str = str5;
                                                    str2 = str6;
                                                    it = it2;
                                                    r7 = 0;
                                                } catch (Throwable th3) {
                                                    th = th3;
                                                    str = str5;
                                                    str2 = str6;
                                                    it = it2;
                                                    r7 = 0;
                                                    Result.Companion companion2 = Result.INSTANCE;
                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                    r8 = r7;
                                                }
                                            } catch (Throwable th4) {
                                                th = th4;
                                                str = str5;
                                                str2 = str6;
                                                it = it2;
                                                r7 = 0;
                                                throw th;
                                            }
                                        } else {
                                            int length = jSONArrayOptJSONArray2.length();
                                            if (length == 0) {
                                                th2 = null;
                                                pair = new Pair(CollectionsKt.emptyList(), null);
                                                CloseableKt.closeFinally(responseExecute, th2);
                                                str = str5;
                                                str2 = str6;
                                                it = it2;
                                                r7 = 0;
                                            } else {
                                                Object obj4 = objBoxInt;
                                                ArrayList arrayList3 = new ArrayList();
                                                int i5 = 0;
                                                while (i5 < length) {
                                                    str2 = str6;
                                                    try {
                                                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray2.optJSONObject(i5);
                                                        if (jSONObjectOptJSONObject == null) {
                                                            i = i5;
                                                            str = str5;
                                                            it = it2;
                                                        } else {
                                                            i = i5;
                                                            MediaHubClient mediaHubClient = MediaHubClient.INSTANCE;
                                                            it = it2;
                                                            try {
                                                                String strOptString5 = jSONObjectOptJSONObject.optString("name");
                                                                Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                                                                String strCleanMediaHubChannelName = mediaHubClient.cleanMediaHubChannelName(strOptString5);
                                                                JSONObject jSONObjectOptJSONObject2 = jSONObjectOptJSONObject.optJSONObject(str5);
                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                    try {
                                                                        strOptString = jSONObjectOptJSONObject2.optString("id");
                                                                        if (strOptString == null) {
                                                                            strOptString = jSONObjectOptJSONObject.optString("id");
                                                                            Intrinsics.checkNotNull(strOptString);
                                                                            if (StringsKt.isBlank(strOptString)) {
                                                                                strOptString = null;
                                                                            }
                                                                            if (strOptString == null) {
                                                                                strOptString = UUID.randomUUID().toString();
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
                                                                            }
                                                                        } else {
                                                                            if (StringsKt.isBlank(strOptString)) {
                                                                                strOptString = null;
                                                                            }
                                                                            if (strOptString == null) {
                                                                                strOptString = jSONObjectOptJSONObject.optString("id");
                                                                                Intrinsics.checkNotNull(strOptString);
                                                                                if (StringsKt.isBlank(strOptString)) {
                                                                                    strOptString = null;
                                                                                }
                                                                                if (strOptString == null) {
                                                                                    strOptString = UUID.randomUUID().toString();
                                                                                    Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
                                                                                }
                                                                            }
                                                                        }
                                                                    } catch (Throwable th5) {
                                                                        th = th5;
                                                                        str = str5;
                                                                        r7 = 0;
                                                                        throw th;
                                                                    }
                                                                } else {
                                                                    strOptString = jSONObjectOptJSONObject.optString("id");
                                                                    Intrinsics.checkNotNull(strOptString);
                                                                    if (StringsKt.isBlank(strOptString)) {
                                                                        strOptString = null;
                                                                    }
                                                                    if (strOptString == null) {
                                                                        strOptString = UUID.randomUUID().toString();
                                                                        Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
                                                                    }
                                                                }
                                                                String str9 = strOptString;
                                                                JSONObject jSONObjectOptJSONObject3 = jSONObjectOptJSONObject.optJSONObject(str5);
                                                                String str10 = (jSONObjectOptJSONObject3 == null || (strOptString4 = jSONObjectOptJSONObject3.optString("tvg")) == null || StringsKt.isBlank(strOptString4)) ? null : strOptString4;
                                                                JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject.optJSONObject("images");
                                                                if (jSONObjectOptJSONObject4 == null || (strOptString3 = jSONObjectOptJSONObject4.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY)) == null) {
                                                                    str = str5;
                                                                    if (jSONObjectOptJSONObject4 != null || (strOptString2 = jSONObjectOptJSONObject4.optString("poster")) == null || StringsKt.isBlank(strOptString2)) {
                                                                        strOptString2 = null;
                                                                    }
                                                                    if (strOptString2 == null) {
                                                                        strOptString2 = jSONObjectOptJSONObject.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                                                                        Intrinsics.checkNotNull(strOptString2);
                                                                        if (!StringsKt.isBlank(strOptString2)) {
                                                                            strOptString2 = null;
                                                                        }
                                                                        if (strOptString2 == null) {
                                                                            strOptString2 = jSONObjectOptJSONObject.optString("poster");
                                                                            Intrinsics.checkNotNull(strOptString2);
                                                                            if (StringsKt.isBlank(strOptString2)) {
                                                                                str3 = null;
                                                                            } else {
                                                                                str3 = strOptString2;
                                                                            }
                                                                        } else {
                                                                            str3 = strOptString2;
                                                                        }
                                                                    } else {
                                                                        str3 = strOptString2;
                                                                    }
                                                                } else {
                                                                    if (StringsKt.isBlank(strOptString3)) {
                                                                        strOptString3 = null;
                                                                    }
                                                                    if (strOptString3 == null) {
                                                                        str = str5;
                                                                        if (jSONObjectOptJSONObject4 != null) {
                                                                            strOptString2 = null;
                                                                        } else {
                                                                            strOptString2 = null;
                                                                        }
                                                                        if (strOptString2 == null) {
                                                                            strOptString2 = jSONObjectOptJSONObject.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                                                                            Intrinsics.checkNotNull(strOptString2);
                                                                            if (!StringsKt.isBlank(strOptString2)) {
                                                                                strOptString2 = null;
                                                                            }
                                                                            if (strOptString2 == null) {
                                                                                strOptString2 = jSONObjectOptJSONObject.optString("poster");
                                                                                Intrinsics.checkNotNull(strOptString2);
                                                                                if (StringsKt.isBlank(strOptString2)) {
                                                                                    str3 = strOptString2;
                                                                                } else {
                                                                                    str3 = null;
                                                                                }
                                                                            } else {
                                                                                str3 = strOptString2;
                                                                            }
                                                                        } else {
                                                                            str3 = strOptString2;
                                                                        }
                                                                    } else {
                                                                        str = str5;
                                                                        str3 = strOptString3;
                                                                    }
                                                                }
                                                                try {
                                                                    String strOptString6 = jSONObjectOptJSONObject.optString(ImagesContract.URL);
                                                                    if (StringsKt.isBlank(strOptString6)) {
                                                                        strOptString6 = jSONObjectOptJSONObject.optString("play");
                                                                    }
                                                                    String strOptString7 = strOptString6;
                                                                    if (StringsKt.isBlank(strOptString7)) {
                                                                        strOptString7 = jSONObjectOptJSONObject.optString("href");
                                                                    }
                                                                    String strOptString8 = strOptString7;
                                                                    Intrinsics.checkNotNull(strOptString8);
                                                                    if (StringsKt.isBlank(strOptString8) && (jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("sources")) != null && jSONArrayOptJSONArray.length() > 0) {
                                                                        JSONObject jSONObjectOptJSONObject5 = jSONArrayOptJSONArray.optJSONObject(0);
                                                                        strOptString8 = jSONObjectOptJSONObject5 != null ? jSONObjectOptJSONObject5.optString(ImagesContract.URL) : null;
                                                                        if (strOptString8 == null) {
                                                                            strOptString8 = "";
                                                                        }
                                                                    }
                                                                    String str11 = strOptString8;
                                                                    Intrinsics.checkNotNull(str11);
                                                                    if (!StringsKt.isBlank(str11)) {
                                                                        JSONArray jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("countries");
                                                                        if (jSONArrayOptJSONArray3 == null || jSONArrayOptJSONArray3.length() <= 0) {
                                                                            string2 = "";
                                                                        } else {
                                                                            String strOptString9 = jSONArrayOptJSONArray3.optString(0);
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                                                                            string2 = StringsKt.trim((CharSequence) strOptString9).toString();
                                                                        }
                                                                        if (StringsKt.isBlank(string2)) {
                                                                            String strOptString10 = jSONObjectOptJSONObject.optString("country");
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
                                                                            string2 = StringsKt.trim((CharSequence) strOptString10).toString();
                                                                        }
                                                                        String strOptString11 = jSONObjectOptJSONObject.optString("group");
                                                                        if (StringsKt.isBlank(strOptString11)) {
                                                                            strOptString11 = jSONObjectOptJSONObject.optString("category");
                                                                        }
                                                                        Intrinsics.checkNotNullExpressionValue(strOptString11, "ifBlank(...)");
                                                                        String string3 = StringsKt.trim((CharSequence) strOptString11).toString();
                                                                        String strResolveV2Category = MediaHubClient.INSTANCE.resolveV2Category(string3, string2, next.getName());
                                                                        String strResolveCountryDisplayName = !StringsKt.isBlank(string2) ? MediaHubClient.INSTANCE.resolveCountryDisplayName(string2) : strResolveV2Category;
                                                                        Intrinsics.checkNotNull(str11);
                                                                        arrayList3.add(new Channel(str9, strCleanMediaHubChannelName, str11, strResolveCountryDisplayName, 0, str3, strResolveV2Category, null, null, null, "live", null, str10, !StringsKt.isBlank(string3) ? MediaHubClient.INSTANCE.translateGenre(string3) : strResolveV2Category, null, null, null, null, false, null, null, null, null, 8375168, null));
                                                                    }
                                                                } catch (Throwable th6) {
                                                                    th = th6;
                                                                    th = th;
                                                                    r7 = 0;
                                                                    throw th;
                                                                }
                                                            } catch (Throwable th7) {
                                                                th = th7;
                                                                str = str5;
                                                            }
                                                        }
                                                        i5 = i + 1;
                                                        str6 = str2;
                                                        it2 = it;
                                                        str5 = str;
                                                    } catch (Throwable th8) {
                                                        th = th8;
                                                        str = str5;
                                                        it = it2;
                                                    }
                                                }
                                                str = str5;
                                                str2 = str6;
                                                it = it2;
                                                try {
                                                    Object objOpt = jSONObject.opt("nextCursor");
                                                    if (objOpt == null || Intrinsics.areEqual(objOpt, JSONObject.NULL)) {
                                                        z = false;
                                                    } else {
                                                        r9 = 0;
                                                        z2 = false;
                                                        z = false;
                                                        z = false;
                                                        z = false;
                                                        try {
                                                            if (Intrinsics.areEqual(objOpt, Boxing.boxInt(0)) || StringsKt.isBlank(objOpt.toString()) || Intrinsics.areEqual(objOpt.toString(), obj4.toString())) {
                                                            }
                                                            Pair pair2 = new Pair(arrayList3, objOpt);
                                                            CloseableKt.closeFinally(responseExecute, null);
                                                            pair = pair2;
                                                            r7 = z2;
                                                        } catch (Throwable th9) {
                                                            th = th9;
                                                            th = th;
                                                            r7 = r9;
                                                            throw th;
                                                        }
                                                    }
                                                    objOpt = null;
                                                    z2 = z;
                                                    Pair pair3 = new Pair(arrayList3, objOpt);
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                    pair = pair3;
                                                    r7 = z2;
                                                } catch (Throwable th10) {
                                                    th = th10;
                                                    r9 = 0;
                                                    th = th;
                                                    r7 = r9;
                                                    throw th;
                                                }
                                            }
                                        }
                                    } catch (Throwable th11) {
                                        th = th11;
                                        str = str5;
                                        str2 = str6;
                                        it = it2;
                                    }
                                }
                            } else {
                                try {
                                    pair = new Pair(CollectionsKt.emptyList(), null);
                                    CloseableKt.closeFinally(responseExecute, null);
                                    str = str5;
                                    str2 = str6;
                                    it = it2;
                                    r7 = r10;
                                } catch (Throwable th12) {
                                    th = th12;
                                    str = str5;
                                    str2 = str6;
                                    it = it2;
                                    r7 = r10;
                                    try {
                                        throw th;
                                    } catch (Throwable th13) {
                                        CloseableKt.closeFinally(responseExecute, th);
                                        throw th13;
                                    }
                                }
                            }
                            try {
                                objM11376constructorimpl = Result.m11376constructorimpl(pair);
                                r8 = r7;
                            } catch (Throwable th14) {
                                th = th14;
                                Result.Companion companion3 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                r8 = r7;
                                if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                                    objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                                }
                                Pair pair4 = (Pair) objM11376constructorimpl;
                                arrayList.addAll((Collection) pair4.getFirst());
                                second = pair4.getSecond();
                                if (second != null) {
                                }
                                str6 = str2;
                                it2 = it;
                                str5 = str;
                                break;
                            }
                            if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                                objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                            }
                            Pair pair5 = (Pair) objM11376constructorimpl;
                            arrayList.addAll((Collection) pair5.getFirst());
                            second = pair5.getSecond();
                            if (second != null || ((List) pair5.getFirst()).isEmpty()) {
                                str6 = str2;
                                it2 = it;
                                str5 = str;
                                break;
                            }
                            objBoxInt = second;
                            r10 = r8;
                            str6 = str2;
                            it2 = it;
                            str5 = str;
                            this = this;
                        } catch (Throwable th15) {
                            th = th15;
                            str = str5;
                            str2 = str6;
                            it = it2;
                            r9 = r10;
                        }
                    } catch (Throwable th16) {
                        th = th16;
                        str = str5;
                        str2 = str6;
                        it = it2;
                        r7 = r10;
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object fetchV2Channels(String str, V2Manifest v2Manifest, Map<String, String> map, Continuation<? super List<Channel>> continuation) {
        return CoroutineScopeKt.coroutineScope(new C06392(v2Manifest, str, map, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String resolveV2Category(String rawGroup, String rawCountry, String catalogFallback) {
        if (StringsKt.equals(rawCountry, "TR", true) || StringsKt.equals(rawGroup, "Turkey", true) || StringsKt.equals(rawGroup, "Türkiye", true)) {
            return "Türkiye";
        }
        if (!StringsKt.isBlank(rawCountry)) {
            String strResolveCountryDisplayName = resolveCountryDisplayName(rawCountry);
            if (!StringsKt.isBlank(strResolveCountryDisplayName) && !Intrinsics.areEqual(strResolveCountryDisplayName, "Genel")) {
                return strResolveCountryDisplayName;
            }
        }
        if (!StringsKt.isBlank(rawGroup)) {
            return translateGenre(rawGroup);
        }
        String str = catalogFallback;
        return StringsKt.isBlank(str) ? "Genel" : str;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:237:0x02de A[Catch: all -> 0x02eb, TryCatch #0 {all -> 0x02eb, blocks: (B:235:0x02c8, B:237:0x02de, B:241:0x02e6), top: B:498:0x02c8 }] */
    /* JADX WARN: Code duplicated, block: B:240:0x02e5  */
    /* JADX WARN: Code duplicated, block: B:253:0x0304  */
    /* JADX WARN: Code duplicated, block: B:256:0x030c  */
    /* JADX WARN: Code duplicated, block: B:264:0x0330  */
    /* JADX WARN: Code duplicated, block: B:267:0x033a  */
    /* JADX WARN: Code duplicated, block: B:270:0x0345  */
    /* JADX WARN: Code duplicated, block: B:273:0x034f A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:274:0x0353  */
    /* JADX WARN: Code duplicated, block: B:277:0x035d A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:278:0x0361  */
    /* JADX WARN: Code duplicated, block: B:281:0x036b  */
    /* JADX WARN: Code duplicated, block: B:284:0x0376 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:285:0x037a  */
    /* JADX WARN: Code duplicated, block: B:288:0x0384 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:289:0x0388  */
    /* JADX WARN: Code duplicated, block: B:292:0x0393 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:293:0x0397  */
    /* JADX WARN: Code duplicated, block: B:296:0x03a2 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:297:0x03a6  */
    /* JADX WARN: Code duplicated, block: B:301:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:304:0x03bf A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:305:0x03c4  */
    /* JADX WARN: Code duplicated, block: B:308:0x03ce A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:309:0x03d2  */
    /* JADX WARN: Code duplicated, block: B:312:0x03dd  */
    /* JADX WARN: Code duplicated, block: B:315:0x03e7 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:316:0x03eb  */
    /* JADX WARN: Code duplicated, block: B:319:0x03f5  */
    /* JADX WARN: Code duplicated, block: B:322:0x03ff A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:323:0x0403  */
    /* JADX WARN: Code duplicated, block: B:326:0x040e  */
    /* JADX WARN: Code duplicated, block: B:329:0x0418 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:330:0x041c  */
    /* JADX WARN: Code duplicated, block: B:334:0x042b  */
    /* JADX WARN: Code duplicated, block: B:337:0x0435 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:338:0x0439  */
    /* JADX WARN: Code duplicated, block: B:341:0x0443 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:342:0x0447  */
    /* JADX WARN: Code duplicated, block: B:345:0x0451 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:346:0x0456  */
    /* JADX WARN: Code duplicated, block: B:349:0x0460 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:350:0x0464  */
    /* JADX WARN: Code duplicated, block: B:353:0x046e A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:354:0x0473  */
    /* JADX WARN: Code duplicated, block: B:357:0x047d  */
    /* JADX WARN: Code duplicated, block: B:360:0x0488  */
    /* JADX WARN: Code duplicated, block: B:363:0x0493  */
    /* JADX WARN: Code duplicated, block: B:366:0x049d  */
    /* JADX WARN: Code duplicated, block: B:369:0x04a7  */
    /* JADX WARN: Code duplicated, block: B:372:0x04b1 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:373:0x04b5  */
    /* JADX WARN: Code duplicated, block: B:376:0x04bf  */
    /* JADX WARN: Code duplicated, block: B:379:0x04ca A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:380:0x04ce  */
    /* JADX WARN: Code duplicated, block: B:383:0x04d8  */
    /* JADX WARN: Code duplicated, block: B:387:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:390:0x04f0  */
    /* JADX WARN: Code duplicated, block: B:391:0x04f4  */
    /* JADX WARN: Code duplicated, block: B:394:0x04ff  */
    /* JADX WARN: Code duplicated, block: B:398:0x050d  */
    /* JADX WARN: Code duplicated, block: B:401:0x0517  */
    /* JADX WARN: Code duplicated, block: B:402:0x051a  */
    /* JADX WARN: Code duplicated, block: B:405:0x0525  */
    /* JADX WARN: Code duplicated, block: B:408:0x0530  */
    /* JADX WARN: Code duplicated, block: B:411:0x053b  */
    /* JADX WARN: Code duplicated, block: B:412:0x053e  */
    /* JADX WARN: Code duplicated, block: B:415:0x0549  */
    /* JADX WARN: Code duplicated, block: B:416:0x054c  */
    /* JADX WARN: Code duplicated, block: B:420:0x055a  */
    /* JADX WARN: Code duplicated, block: B:423:0x0564  */
    /* JADX WARN: Code duplicated, block: B:424:0x0567  */
    /* JADX WARN: Code duplicated, block: B:427:0x0572  */
    /* JADX WARN: Code duplicated, block: B:430:0x057c  */
    /* JADX WARN: Code duplicated, block: B:431:0x057f  */
    /* JADX WARN: Code duplicated, block: B:434:0x0589  */
    /* JADX WARN: Code duplicated, block: B:435:0x058c  */
    /* JADX WARN: Code duplicated, block: B:438:0x0596  */
    /* JADX WARN: Code duplicated, block: B:439:0x0599  */
    /* JADX WARN: Code duplicated, block: B:443:0x05a6  */
    /* JADX WARN: Code duplicated, block: B:446:0x05b0  */
    /* JADX WARN: Code duplicated, block: B:447:0x05b3  */
    /* JADX WARN: Code duplicated, block: B:450:0x05bd  */
    /* JADX WARN: Code duplicated, block: B:451:0x05c1  */
    /* JADX WARN: Code duplicated, block: B:454:0x05cb  */
    /* JADX WARN: Code duplicated, block: B:455:0x05cf  */
    /* JADX WARN: Code duplicated, block: B:458:0x05d9  */
    /* JADX WARN: Code duplicated, block: B:459:0x05dd  */
    /* JADX WARN: Code duplicated, block: B:463:0x05ea  */
    /* JADX WARN: Code duplicated, block: B:467:0x05f8  */
    /* JADX WARN: Code duplicated, block: B:471:0x0605  */
    /* JADX WARN: Code duplicated, block: B:474:0x060e  */
    /* JADX WARN: Code duplicated, block: B:478:0x061a  */
    /* JADX WARN: Code duplicated, block: B:482:0x0626  */
    /* JADX WARN: Code duplicated, block: B:486:0x0633  */
    /* JADX WARN: Code duplicated, block: B:490:0x0640  */
    /* JADX WARN: Code duplicated, block: B:492:0x0646  */
    /* JADX WARN: Code duplicated, block: B:494:0x0656  */
    /* JADX WARN: Code duplicated, block: B:495:0x0663  */
    /* JADX WARN: Code duplicated, block: B:549:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:265:0x0336, code lost:
    
        if (r0.equals("italien") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:268:0x0341, code lost:
    
        if (r0.equals("united kingdom") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:279:0x0367, code lost:
    
        if (r0.equals("netherlands") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:298:0x03ac, code lost:
    
        if (r0.equals("holland") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:300:0x03b0, code lost:
    
        return "Hollanda";
     */
    /* JADX WARN: Code restructure failed: missing block: B:310:0x03d9, code lost:
    
        if (r0.equals("russland") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:317:0x03f1, code lost:
    
        if (r0.equals("frankreich") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:324:0x040a, code lost:
    
        if (r0.equals("spain") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:331:0x0422, code lost:
    
        if (r0.equals("italy") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:333:0x0426, code lost:
    
        return "İtalya";
     */
    /* JADX WARN: Code restructure failed: missing block: B:355:0x0479, code lost:
    
        if (r0.equals("arab") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:358:0x0484, code lost:
    
        if (r0.equals("usa") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:361:0x048f, code lost:
    
        if (r0.equals(com.google.mlkit.nl.translate.TranslateLanguage.UKRAINIAN) == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:364:0x0499, code lost:
    
        if (r0.equals("germany") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:367:0x04a3, code lost:
    
        if (r0.equals("bosnia and herzegovina") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:374:0x04bb, code lost:
    
        if (r0.equals("balkans") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:381:0x04d4, code lost:
    
        if (r0.equals("north macedonia") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:384:0x04de, code lost:
    
        if (r0.equals("great britain") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:386:0x04e2, code lost:
    
        return "Birleşik Krallık";
     */
    /* JADX WARN: Code restructure failed: missing block: B:392:0x04fb, code lost:
    
        if (r0.equals("türkei") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:395:0x0505, code lost:
    
        if (r0.equals("deutschland") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:403:0x0521, code lost:
    
        if (r0.equals("turkey") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:406:0x052c, code lost:
    
        if (r0.equals("turkei") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:417:0x0553, code lost:
    
        if (r0.equals("russia") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:425:0x056e, code lost:
    
        if (r0.equals("turkiye") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:440:0x059f, code lost:
    
        if (r0.equals("france") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:460:0x05e3, code lost:
    
        if (r0.equals("bosnia") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:464:0x05f1, code lost:
    
        if (r0.equals("türkiye") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:468:0x05fe, code lost:
    
        if (r0.equals("balkan") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:470:0x0601, code lost:
    
        return "Balkanlar";
     */
    /* JADX WARN: Code restructure failed: missing block: B:472:0x060b, code lost:
    
        if (r0.equals("arabic") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:475:0x0614, code lost:
    
        if (r0.equals("arabia") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:477:0x0617, code lost:
    
        return "Arapça / Arap Ülkeleri";
     */
    /* JADX WARN: Code restructure failed: missing block: B:479:0x0620, code lost:
    
        if (r0.equals("macedonia") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:483:0x062d, code lost:
    
        if (r0.equals("united states") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:487:0x063a, code lost:
    
        if (r0.equals("spanien") == false) goto L490;
     */
    /* JADX WARN: Code restructure failed: missing block: B:528:?, code lost:
    
        return r25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:532:?, code lost:
    
        return "Rusya";
     */
    /* JADX WARN: Code restructure failed: missing block: B:537:?, code lost:
    
        return "Fransa";
     */
    /* JADX WARN: Code restructure failed: missing block: B:542:?, code lost:
    
        return "Bosna-Hersek";
     */
    /* JADX WARN: Code restructure failed: missing block: B:543:?, code lost:
    
        return "Türkiye";
     */
    /* JADX WARN: Code restructure failed: missing block: B:546:?, code lost:
    
        return "Kuzey Makedonya";
     */
    /* JADX WARN: Code restructure failed: missing block: B:547:?, code lost:
    
        return "Amerika Birleşik Devletleri";
     */
    /* JADX WARN: Code restructure failed: missing block: B:548:?, code lost:
    
        return "İspanya";
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String resolveCountryDisplayName(java.lang.String r27) {
        /*
            Method dump skipped, instruction units count: 2100
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MediaHubClient.resolveCountryDisplayName(java.lang.String):java.lang.String");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final String translateGenre(String genre) {
        Intrinsics.checkNotNullParameter(genre, "genre");
        String str = genre;
        String string = StringsKt.trim((CharSequence) str).toString();
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = string.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        switch (lowerCase.hashCode()) {
            case -1360334095:
                if (lowerCase.equals("cinema")) {
                    return "Sinema";
                }
                break;
            case -1354823015:
                if (lowerCase.equals("comedy")) {
                    return "Komedi";
                }
                break;
            case -1281860764:
                if (lowerCase.equals("family")) {
                    return "Çocuk";
                }
                break;
            case -1146830912:
                if (lowerCase.equals("business")) {
                    return "Ekonomi";
                }
                break;
            case -1068259517:
                if (lowerCase.equals("movies")) {
                    return "Sinema";
                }
                break;
            case -905838985:
                if (lowerCase.equals("series")) {
                    return "Dizi";
                }
                break;
            case -895760513:
                if (lowerCase.equals(YouTubeLibraryManager.CATEGORY_SPORTS)) {
                    return "Spor";
                }
                break;
            case -865698022:
                if (lowerCase.equals("travel")) {
                    return "Seyahat";
                }
                break;
            case -547435215:
                if (lowerCase.equals("religion")) {
                    return "Dini";
                }
                break;
            case -290756696:
                if (lowerCase.equals("education")) {
                    return "Eğitim";
                }
                break;
            case -287675339:
                if (lowerCase.equals("lifestyle")) {
                    return "Yaşam";
                }
                break;
            case -244307501:
                if (lowerCase.equals("educational")) {
                    return "Eğitim";
                }
                break;
            case -174172015:
                if (lowerCase.equals("legislative")) {
                    return "Meclis / Yasama";
                }
                break;
            case -80148248:
                if (lowerCase.equals("general")) {
                    return "Genel";
                }
                break;
            case 3005871:
                if (lowerCase.equals("auto")) {
                    return "Otomotiv";
                }
                break;
            case 3088955:
                if (lowerCase.equals("docs")) {
                    return "Belgesel";
                }
                break;
            case 3143044:
                if (lowerCase.equals("film")) {
                    return "Sinema";
                }
                break;
            case 3148894:
                if (lowerCase.equals("food")) {
                    return "Yemek";
                }
                break;
            case 3291757:
                if (lowerCase.equals("kids")) {
                    return "Çocuk";
                }
                break;
            case 3377875:
                if (lowerCase.equals(YouTubeLibraryManager.CATEGORY_NEWS)) {
                    return "Haber";
                }
                break;
            case 97434479:
                if (lowerCase.equals("films")) {
                    return "Sinema";
                }
                break;
            case 104087344:
                if (lowerCase.equals("movie")) {
                    return "Sinema";
                }
                break;
            case 104263205:
                if (lowerCase.equals(YouTubeLibraryManager.CATEGORY_MUSIC)) {
                    return "Müzik";
                }
                break;
            case 109651828:
                if (lowerCase.equals("sport")) {
                    return "Spor";
                }
                break;
            case 209377851:
                if (lowerCase.equals("religious")) {
                    return "Dini";
                }
                break;
            case 500006792:
                if (lowerCase.equals("entertainment")) {
                    return "Eğlence";
                }
                break;
            case 506679149:
                if (lowerCase.equals("documentary")) {
                    return "Belgesel";
                }
                break;
            case 692443681:
                if (lowerCase.equals("classics")) {
                    return "Klasik";
                }
                break;
            case 853620882:
                if (lowerCase.equals("classic")) {
                    return "Klasik";
                }
                break;
            case 952189850:
                if (lowerCase.equals("cooking")) {
                    return "Yemek";
                }
                break;
            case 1118509956:
                if (lowerCase.equals("animation")) {
                    return "Çocuk";
                }
                break;
            case 1121473966:
                if (lowerCase.equals("culture")) {
                    return "Kültür";
                }
                break;
            case 1223440372:
                if (lowerCase.equals("weather")) {
                    return "Hava Durumu";
                }
                break;
            case 1587345611:
                if (lowerCase.equals("documentaries")) {
                    return "Belgesel";
                }
                break;
            case 1659526655:
                if (lowerCase.equals("children")) {
                    return "Çocuk";
                }
                break;
            case 1918081636:
                if (lowerCase.equals("science")) {
                    return "Bilim";
                }
                break;
            case 2014205639:
                if (lowerCase.equals("vehicles")) {
                    return "Otomotiv";
                }
                break;
        }
        String string2 = StringsKt.trim((CharSequence) str).toString();
        if (string2.length() <= 0) {
            return string2;
        }
        StringBuilder sb = new StringBuilder();
        char cCharAt = string2.charAt(0);
        sb.append((Object) (Character.isLowerCase(cCharAt) ? CharsKt.titlecase(cCharAt, new Locale("tr")) : String.valueOf(cCharAt)));
        String strSubstring = string2.substring(1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        sb.append(strSubstring);
        return sb.toString();
    }
}
