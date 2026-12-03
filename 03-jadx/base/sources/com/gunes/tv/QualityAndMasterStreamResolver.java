package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.common.util.GmsVersion;
import com.google.firebase.messaging.Constants;
import java.io.File;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import kotlin.Metadata;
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
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.Request;
import okhttp3.Response;

/* JADX INFO: compiled from: QualityAndMasterStreamResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u001aB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u00072\u0006\u0010\b\u001a\u00020\u0005J\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\b\u001a\u00020\u0005J*\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00052\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\nH\u0086@¢\u0006\u0002\u0010\u000fJ*\u0010\u0010\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00052\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\nH\u0086@¢\u0006\u0002\u0010\u000fJ\"\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u00132\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\nJH\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00052\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\u0012\u001a\u00020\u00132\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\nH\u0086@¢\u0006\u0002\u0010\u0019R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/QualityAndMasterStreamResolver;", "", "<init>", "()V", "TAG", "", "deriveMasterCandidates", "", "variantUrl", "deriveResolutionCandidates", "", "probeUrl", "", ImagesContract.URL, "headers", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "isMasterPlaylistContent", "buildSyntheticMasterPlaylist", "context", "Landroid/content/Context;", "variants", "resolveBestMasterOrQualities", "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "primaryUrl", "knownCandidateQualities", "(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "ResolutionResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class QualityAndMasterStreamResolver {
    public static final int $stable = 0;
    public static final QualityAndMasterStreamResolver INSTANCE = new QualityAndMasterStreamResolver();
    private static final String TAG = "QualityResolver";

    private QualityAndMasterStreamResolver() {
    }

    /* JADX INFO: compiled from: QualityAndMasterStreamResolver.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\b\u000e\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0003J-\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\fR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "", "playUrl", "", "isMasterOrSynthetic", "", "detectedQualities", "", "<init>", "(Ljava/lang/String;ZLjava/util/List;)V", "getPlayUrl", "()Ljava/lang/String;", "()Z", "getDetectedQualities", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ResolutionResult {
        public static final int $stable = 8;
        private final List<String> detectedQualities;
        private final boolean isMasterOrSynthetic;
        private final String playUrl;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ResolutionResult copy$default(ResolutionResult resolutionResult, String str, boolean z, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                str = resolutionResult.playUrl;
            }
            if ((i & 2) != 0) {
                z = resolutionResult.isMasterOrSynthetic;
            }
            if ((i & 4) != 0) {
                list = resolutionResult.detectedQualities;
            }
            return resolutionResult.copy(str, z, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getPlayUrl() {
            return this.playUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getIsMasterOrSynthetic() {
            return this.isMasterOrSynthetic;
        }

        public final List<String> component3() {
            return this.detectedQualities;
        }

        public final ResolutionResult copy(String playUrl, boolean isMasterOrSynthetic, List<String> detectedQualities) {
            Intrinsics.checkNotNullParameter(playUrl, "playUrl");
            Intrinsics.checkNotNullParameter(detectedQualities, "detectedQualities");
            return new ResolutionResult(playUrl, isMasterOrSynthetic, detectedQualities);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ResolutionResult)) {
                return false;
            }
            ResolutionResult resolutionResult = (ResolutionResult) other;
            return Intrinsics.areEqual(this.playUrl, resolutionResult.playUrl) && this.isMasterOrSynthetic == resolutionResult.isMasterOrSynthetic && Intrinsics.areEqual(this.detectedQualities, resolutionResult.detectedQualities);
        }

        public int hashCode() {
            return (((this.playUrl.hashCode() * 31) + Boolean.hashCode(this.isMasterOrSynthetic)) * 31) + this.detectedQualities.hashCode();
        }

        public String toString() {
            return "ResolutionResult(playUrl=" + this.playUrl + ", isMasterOrSynthetic=" + this.isMasterOrSynthetic + ", detectedQualities=" + this.detectedQualities + ")";
        }

        public ResolutionResult(String playUrl, boolean z, List<String> detectedQualities) {
            Intrinsics.checkNotNullParameter(playUrl, "playUrl");
            Intrinsics.checkNotNullParameter(detectedQualities, "detectedQualities");
            this.playUrl = playUrl;
            this.isMasterOrSynthetic = z;
            this.detectedQualities = detectedQualities;
        }

        public final String getPlayUrl() {
            return this.playUrl;
        }

        public final boolean isMasterOrSynthetic() {
            return this.isMasterOrSynthetic;
        }

        public final List<String> getDetectedQualities() {
            return this.detectedQualities;
        }
    }

    public final List<String> deriveMasterCandidates(String variantUrl) {
        Intrinsics.checkNotNullParameter(variantUrl, "variantUrl");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        String lowerCase = variantUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "master.m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/master.", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "virtual_master", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "rapidvid_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "pilavyer_resolved", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/sheila/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed/sheila", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null))) {
            return CollectionsKt.listOf(variantUrl);
        }
        Regex regex = new Regex("/(?:720p?|480p?|360p?|1080p?)/[^?#]*\\.m3u8", RegexOption.IGNORE_CASE);
        String str2 = variantUrl;
        if (regex.containsMatchIn(str2)) {
            linkedHashSet.add(regex.replace(str2, "/master.m3u8"));
            linkedHashSet.add(regex.replace(str2, "/playlist.m3u8"));
            linkedHashSet.add(regex.replace(str2, "/index.m3u8"));
        }
        Regex regex2 = new Regex("(?:720p?|480p?|360p?|1080p?)\\.m3u8", RegexOption.IGNORE_CASE);
        if (regex2.containsMatchIn(str2)) {
            linkedHashSet.add(regex2.replace(str2, "master.m3u8"));
            linkedHashSet.add(regex2.replace(str2, "playlist.m3u8"));
        }
        Regex regex3 = new Regex("([?&])(?:q|quality)=(?:720|480|360|1080)", RegexOption.IGNORE_CASE);
        if (regex3.containsMatchIn(str2)) {
            linkedHashSet.add(regex3.replace(str2, ""));
            linkedHashSet.add(regex3.replace(str2, "$1q=master"));
        }
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "stream.php", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_v", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream_a", false, 2, (Object) null))) {
            String strReplace = new Regex("\\?p=stream_[^&]*$", RegexOption.IGNORE_CASE).replace(new Regex("\\?p=stream_[^&]*&", RegexOption.IGNORE_CASE).replace(new Regex("&p=stream_[^&]*", RegexOption.IGNORE_CASE).replace(str2, ""), "?"), "");
            if (!Intrinsics.areEqual(strReplace, variantUrl)) {
                linkedHashSet.add(strReplace);
            }
        }
        return CollectionsKt.toList(linkedHashSet);
    }

    public final Map<String, String> deriveResolutionCandidates(String variantUrl) {
        Intrinsics.checkNotNullParameter(variantUrl, "variantUrl");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String lowerCase = variantUrl.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        List<String> listListOf = CollectionsKt.listOf((Object[]) new String[]{"1080", "720", "480", "360"});
        String str = lowerCase;
        String str2 = null;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "1080", false, 2, (Object) null)) {
            str2 = "1080";
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "720", false, 2, (Object) null)) {
            str2 = "720";
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "480", false, 2, (Object) null)) {
            str2 = "480";
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "360", false, 2, (Object) null)) {
            str2 = "360";
        }
        if (str2 != null) {
            linkedHashMap.put(str2 + "p", variantUrl);
            for (String str3 : listListOf) {
                if (!Intrinsics.areEqual(str3, str2)) {
                    String strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(variantUrl, "/" + str2 + "/", "/" + str3 + "/", false, 4, (Object) null), "/" + str2 + "p/", "/" + str3 + "p/", false, 4, (Object) null), str2 + "p", str3 + "p", false, 4, (Object) null), "_" + str2, "_" + str3, false, 4, (Object) null), "-" + str2, "-" + str3, false, 4, (Object) null), "q=" + str2, "q=" + str3, false, 4, (Object) null), "quality=" + str2, "quality=" + str3, false, 4, (Object) null);
                    if (!Intrinsics.areEqual(strReplace$default, variantUrl)) {
                        linkedHashMap.put(str3 + "p", strReplace$default);
                    }
                }
            }
        }
        return linkedHashMap;
    }

    /* JADX INFO: renamed from: com.gunes.tv.QualityAndMasterStreamResolver$probeUrl$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: QualityAndMasterStreamResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.QualityAndMasterStreamResolver$probeUrl$2", f = "QualityAndMasterStreamResolver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06562 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06562(String str, Map<String, String> map, Continuation<? super C06562> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06562 c06562 = new C06562(this.$url, this.$headers, continuation);
            c06562.L$0 = obj;
            return c06562;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C06562) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:71:0x0180  */
        /* JADX WARN: Code duplicated, block: B:85:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code restructure failed: missing block: B:48:0x013f, code lost:
        
            if (kotlin.text.StringsKt.contains$default((java.lang.CharSequence) r7, (java.lang.CharSequence) "mpegurl", false, 2, (java.lang.Object) null) != false) goto L49;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r12) {
            /*
                Method dump skipped, instruction units count: 399
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.QualityAndMasterStreamResolver.C06562.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public final Object probeUrl(String str, Map<String, String> map, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06562(str, map, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.QualityAndMasterStreamResolver$isMasterPlaylistContent$2, reason: invalid class name */
    /* JADX INFO: compiled from: QualityAndMasterStreamResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.QualityAndMasterStreamResolver$isMasterPlaylistContent$2", f = "QualityAndMasterStreamResolver.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$url, this.$headers, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:31:0x00dd  */
        /* JADX WARN: Code duplicated, block: B:43:? A[RETURN, SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            Boolean boolBoxBoolean;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(this.$url) || !StringsKt.startsWith(this.$url, ProxyConfig.MATCH_HTTP, true)) {
                return Boxing.boxBoolean(false);
            }
            String str = this.$url;
            Map<String, String> map = this.$headers;
            try {
                Result.Companion companion = Result.INSTANCE;
                Request.Builder builderUrl = new Request.Builder().url(str);
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    builderUrl.addHeader(entry.getKey(), entry.getValue());
                }
                Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newBuilder().connectTimeout(2500L, TimeUnit.MILLISECONDS).readTimeout(2500L, TimeUnit.MILLISECONDS).build().newCall(builderUrl.get().addHeader("Range", "bytes=0-2048").build()).execute();
                try {
                    Response response = responseExecute;
                    if (!response.getIsSuccessful()) {
                        CloseableKt.closeFinally(responseExecute, null);
                        objM11376constructorimpl = Result.m11376constructorimpl(Boxing.boxBoolean(false));
                        boolBoxBoolean = Boxing.boxBoolean(false);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            return boolBoxBoolean;
                        }
                        return objM11376constructorimpl;
                    }
                    Boolean boolBoxBoolean2 = Boxing.boxBoolean(StringsKt.contains((CharSequence) response.peekBody(2048L).string(), (CharSequence) "#EXT-X-STREAM-INF:", true));
                    CloseableKt.closeFinally(responseExecute, null);
                    return boolBoxBoolean2;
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
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            boolBoxBoolean = Boxing.boxBoolean(false);
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                return boolBoxBoolean;
            }
            return objM11376constructorimpl;
        }
    }

    public final Object isMasterPlaylistContent(String str, Map<String, String> map, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00cd  */
    public final String buildSyntheticMasterPlaylist(Context context, Map<String, String> variants) {
        int i;
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(variants, "variants");
        StringBuilder sb = new StringBuilder("#EXTM3U\n#EXT-X-VERSION:3\n");
        for (Map.Entry entry : CollectionsKt.sortedWith(variants.entrySet(), new Comparator() { // from class: com.gunes.tv.QualityAndMasterStreamResolver$buildSyntheticMasterPlaylist$$inlined$sortedByDescending$1
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int i2;
                String str2 = (String) ((Map.Entry) t2).getKey();
                int i3 = 0;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "2160", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "4k", false, 2, (Object) null)) {
                    i2 = 2160;
                } else if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "1080", false, 2, (Object) null)) {
                    i2 = 1080;
                } else if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "720", false, 2, (Object) null)) {
                    i2 = 720;
                } else if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "480", false, 2, (Object) null)) {
                    i2 = 480;
                } else {
                    i2 = StringsKt.contains$default((CharSequence) str2, (CharSequence) "360", false, 2, (Object) null) ? 360 : 0;
                }
                Integer numValueOf = Integer.valueOf(i2);
                String str3 = (String) ((Map.Entry) t).getKey();
                if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "2160", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "4k", false, 2, (Object) null)) {
                    i3 = 2160;
                } else if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "1080", false, 2, (Object) null)) {
                    i3 = 1080;
                } else if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "720", false, 2, (Object) null)) {
                    i3 = 720;
                } else if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "480", false, 2, (Object) null)) {
                    i3 = 480;
                } else if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "360", false, 2, (Object) null)) {
                    i3 = 360;
                }
                return ComparisonsKt.compareValues(numValueOf, Integer.valueOf(i3));
            }
        })) {
            String str2 = (String) entry.getKey();
            String str3 = (String) entry.getValue();
            String str4 = str2;
            if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "2160", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "4k", false, 2, (Object) null)) {
                i = 12000000;
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "1080", false, 2, (Object) null)) {
                i = GmsVersion.VERSION_MANCHEGO;
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "720", false, 2, (Object) null)) {
                i = 3000000;
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "480", false, 2, (Object) null)) {
                i = 1500000;
            } else {
                i = StringsKt.contains$default((CharSequence) str4, (CharSequence) "360", false, 2, (Object) null) ? 800000 : 2500000;
            }
            if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "2160", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "4k", false, 2, (Object) null)) {
                str = "3840x2160";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "1080", false, 2, (Object) null)) {
                str = "1920x1080";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "720", false, 2, (Object) null)) {
                str = "1280x720";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "480", false, 2, (Object) null)) {
                str = "854x480";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "360", false, 2, (Object) null)) {
                str = "640x360";
            } else {
                str = "1280x720";
            }
            if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "1080", false, 2, (Object) null)) {
                str2 = "1080p FHD";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "720", false, 2, (Object) null)) {
                str2 = "720p HD";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "480", false, 2, (Object) null)) {
                str2 = "480p SD";
            } else if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "360", false, 2, (Object) null)) {
                str2 = "360p";
            }
            sb.append("#EXT-X-STREAM-INF:BANDWIDTH=" + i + ",RESOLUTION=" + str + ",NAME=\"" + str2 + "\"");
            sb.append('\n');
            sb.append(str3);
            sb.append('\n');
        }
        File file = new File(context.getCacheDir(), "virtual_playlists");
        file.mkdirs();
        File file2 = new File(file, "master_" + System.currentTimeMillis() + ".m3u8");
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        FilesKt.writeText$default(file2, string, null, 2, null);
        Log.d(TAG, "🎬 Sentetik Master Playlist oluşturuldu (" + variants.size() + " kalite): " + file2.getAbsolutePath());
        String string2 = file2.toURI().toString();
        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
        return string2;
    }

    /* JADX INFO: renamed from: com.gunes.tv.QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: QualityAndMasterStreamResolver.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.QualityAndMasterStreamResolver$resolveBestMasterOrQualities$2", f = "QualityAndMasterStreamResolver.kt", i = {0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2}, l = {254, 269, 283}, m = "invokeSuspend", n = {"lower", "lower", "verifiedQualities", "masterCandidates", "mUrl", "lower", "verifiedQualities", "masterCandidates", "resCandidates", Constants.ScionAnalytics.PARAM_LABEL, "cUrl"}, s = {"L$0", "L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$3", "L$5", "L$6"}, v = 1)
    static final class C06572 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ResolutionResult>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ Map<String, String> $knownCandidateQualities;
        final /* synthetic */ String $primaryUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06572(String str, Map<String, String> map, Map<String, String> map2, Context context, Continuation<? super C06572> continuation) {
            super(2, continuation);
            this.$primaryUrl = str;
            this.$headers = map;
            this.$knownCandidateQualities = map2;
            this.$context = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06572(this.$primaryUrl, this.$headers, this.$knownCandidateQualities, this.$context, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ResolutionResult> continuation) {
            return ((C06572) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:52:0x01b6  */
        /* JADX WARN: Code duplicated, block: B:54:0x01cf  */
        /* JADX WARN: Code duplicated, block: B:56:0x01d7  */
        /* JADX WARN: Code duplicated, block: B:57:0x01de  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:42:0x016c -> B:44:0x0170). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:53:0x01cd -> B:63:0x0230). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:56:0x01d7 -> B:63:0x0230). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:58:0x0201 -> B:60:0x0204). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r17) {
            /*
                Method dump skipped, instruction units count: 815
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.QualityAndMasterStreamResolver.C06572.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object resolveBestMasterOrQualities$default(QualityAndMasterStreamResolver qualityAndMasterStreamResolver, String str, Map map, Context context, Map map2, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            map2 = MapsKt.emptyMap();
        }
        return qualityAndMasterStreamResolver.resolveBestMasterOrQualities(str, map, context, map2, continuation);
    }

    public final Object resolveBestMasterOrQualities(String str, Map<String, String> map, Context context, Map<String, String> map2, Continuation<? super ResolutionResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06572(str, map, map2, context, null), continuation);
    }
}
