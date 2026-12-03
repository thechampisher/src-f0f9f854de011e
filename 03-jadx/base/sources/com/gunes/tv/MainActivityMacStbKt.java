package com.gunes.tv;

import android.util.Log;
import androidx.mediarouter.media.GlobalMediaRouter;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivityMacStb.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010$\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0000\u001a\"\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006H\u0001\u001a\u001c\u0010\b\u001a\n\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0006*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0001\u001a\u001a\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0006*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\fH\u0001\u001a*\u0010\u0016\u001a\u00020\n2\u0006\u0010\u0017\u001a\u00020\n2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u0019H\u0080@¢\u0006\u0002\u0010\u001a\u001a0\u0010\u001b\u001a\u0004\u0018\u00010\n*\u00020\u00022\u0006\u0010\u001c\u001a\u00020\n2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u0019H\u0081@¢\u0006\u0002\u0010\u001d\u001a \u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010\u000b\u001a\u00020\fH\u0081@¢\u0006\u0002\u0010\u001f\u001aR\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010\u001c\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u00192\u0014\b\u0002\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u0019H\u0083@¢\u0006\u0002\u0010#\u001aT\u0010$\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010%\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u00192\u0006\u0010\u001c\u001a\u00020\n2\u0014\b\u0002\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u0019H\u0001\u001aX\u0010'\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u00022\u0006\u0010\u0017\u001a\u00020\n2\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u00192\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u001c\u001a\u00020\n2\u0012\u0010\"\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u0019H\u0081@¢\u0006\u0002\u0010(\u001a\u0018\u0010)\u001a\u0004\u0018\u00010\n2\u0006\u0010*\u001a\u00020\u0007H\u0080@¢\u0006\u0002\u0010+\u001a\u000e\u0010,\u001a\u0004\u0018\u00010\n*\u00020-H\u0000\"\u001b\u0010\r\u001a\u00020\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0011\u0010\u0012\u001a\u0004\b\u000f\u0010\u0010\"\u001b\u0010\u0013\u001a\u00020\u000e8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0015\u0010\u0012\u001a\u0004\b\u0014\u0010\u0010¨\u0006."}, d2 = {"saveMacChannelCache", "", "Lcom/gunes/tv/MainActivity;", "cacheFile", "Ljava/io/File;", "channels", "", "Lcom/gunes/tv/Channel;", "loadMacChannelCache", "buildPortalCandidates", "", "provider", "Lcom/gunes/tv/MacProvider;", "macStbHttpClient", "Lokhttp3/OkHttpClient;", "getMacStbHttpClient", "()Lokhttp3/OkHttpClient;", "macStbHttpClient$delegate", "Lkotlin/Lazy;", "macStbStreamHttpClient", "getMacStbStreamHttpClient", "macStbStreamHttpClient$delegate", "executeMacStbRequest", ImagesContract.URL, "headers", "", "(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "tryHandshake", "portalUrl", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMacStbChannels", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/MacProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMacChannelsPaged", "authedHeaders", "genreMap", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/MacProvider;Ljava/util/Map;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseMacStbChannels", "json", "externalGenreMap", "streamParseMacChannels", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MacProvider;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveMacStbUrl", TvContractCompat.PARAM_CHANNEL, "(Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "nextStringOrNull", "Lcom/google/gson/stream/JsonReader;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityMacStbKt {
    private static final Lazy macStbHttpClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivityMacStbKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivityMacStbKt.macStbHttpClient_delegate$lambda$0();
        }
    });
    private static final Lazy macStbStreamHttpClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivityMacStbKt$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivityMacStbKt.macStbStreamHttpClient_delegate$lambda$0();
        }
    });

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$fetchMacChannelsPaged$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacStb.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacStbKt", f = "MainActivityMacStb.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {GlobalMediaRouter.CallbackHandler.MSG_ROUTE_PRESENTATION_DISPLAY_CHANGED}, m = "fetchMacChannelsPaged", n = {"$this$fetchMacChannelsPaged", "portalUrl", "provider", "authedHeaders", "genreMap", "allChannels", ImagesContract.URL, "page", "hasMore"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "I$0", "I$1"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacStbKt.fetchMacChannelsPaged(null, null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$fetchMacStbChannels$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacStb.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacStbKt", f = "MainActivityMacStb.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5}, l = {152, 183, 194, 221, 231, 240}, m = "fetchMacStbChannels", n = {"$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "candidate", ImagesContract.URL, "$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "authedHeaders", "profileUrl", "$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "authedHeaders", "genreMap", "genreUrl", "$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "authedHeaders", "genreMap", "itvUrl", "$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "authedHeaders", "genreMap", "itvUrl", "channels", "allChannelsUrl", "$this$fetchMacStbChannels", "provider", "stbUserAgent", "baseHeaders", "portalCandidates", "workingPortalUrl", "token", "attemptErrors", "authedHeaders", "genreMap", "itvUrl", "channels"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$9", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11"}, v = 1)
    static final class C06141 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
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

        C06141(Continuation<? super C06141> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacStbKt.fetchMacStbChannels(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$tryHandshake$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacStb.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacStbKt", f = "MainActivityMacStb.kt", i = {0, 0, 0, 0}, l = {122}, m = "tryHandshake", n = {"$this$tryHandshake", "portalUrl", "headers", ImagesContract.URL}, s = {"L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class C06161 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C06161(Continuation<? super C06161> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacStbKt.tryHandshake(null, null, null, this);
        }
    }

    public static final void saveMacChannelCache(MainActivity mainActivity, File cacheFile, List<Channel> channels) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(cacheFile, "cacheFile");
        Intrinsics.checkNotNullParameter(channels, "channels");
        try {
            String json = new Gson().toJson(channels);
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(new FileOutputStream(cacheFile));
            try {
                Intrinsics.checkNotNull(json);
                byte[] bytes = json.getBytes(Charsets.UTF_8);
                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                gZIPOutputStream.write(bytes);
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(gZIPOutputStream, null);
                Log.d("MAC_STB", "Cache kaydedildi: " + cacheFile.getName() + " (" + (cacheFile.length() / ((long) 1024)) + "KB, " + channels.size() + " kanal)");
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(gZIPOutputStream, th);
                    throw th2;
                }
            }
        } catch (Exception e) {
            Log.w("MAC_STB", "Cache kaydedilemedi: " + e.getMessage());
        }
    }

    public static final List<Channel> loadMacChannelCache(MainActivity mainActivity, File cacheFile) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(cacheFile, "cacheFile");
        if (cacheFile.exists() && cacheFile.length() != 0) {
            try {
                GZIPInputStream gZIPInputStream = new GZIPInputStream(new FileInputStream(cacheFile));
                try {
                    String str = new String(ByteStreamsKt.readBytes(gZIPInputStream), Charsets.UTF_8);
                    CloseableKt.closeFinally(gZIPInputStream, null);
                    Object objFromJson = new Gson().fromJson(str, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityMacStbKt$loadMacChannelCache$type$1
                    }.getType());
                    Intrinsics.checkNotNullExpressionValue(objFromJson, "fromJson(...)");
                    List<Channel> list = (List) objFromJson;
                    Log.d("MAC_STB", "Cache okundu: " + cacheFile.getName() + " (" + list.size() + " kanal, yaş: " + ((System.currentTimeMillis() - cacheFile.lastModified()) / ((long) 60000)) + " dk)");
                    return list;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(gZIPInputStream, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.w("MAC_STB", "Cache okunamadı, siliniyor: " + e.getMessage());
                cacheFile.delete();
            }
        }
        return null;
    }

    public static final List<String> buildPortalCandidates(MainActivity mainActivity, MacProvider provider) {
        String str;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(provider, "provider");
        String string = StringsKt.trim((CharSequence) provider.getPortalUrl()).toString();
        String str2 = string;
        String strReplace = new Regex("^ttps://", RegexOption.IGNORE_CASE).replace(new Regex("^ttp://", RegexOption.IGNORE_CASE).replace(new Regex("^htp://", RegexOption.IGNORE_CASE).replace(new Regex("^htps://", RegexOption.IGNORE_CASE).replace(new Regex("^htto://", RegexOption.IGNORE_CASE).replace(str2, "http://"), "https://"), "http://"), "http://"), "https://");
        try {
            URI uri = new URI(strReplace);
            String host = uri.getHost();
            String str3 = host;
            if (str3 == null || StringsKt.isBlank(str3) || !StringsKt.contains$default((CharSequence) str3, '.', false, 2, (Object) null)) {
                Log.e("MAC_STB", "Geçersiz portal URL: '" + string + "' → host='" + host + "'. Lütfen URL'yi kontrol edin (örn: http://host.com veya http://host.com:8080)");
                return CollectionsKt.listOf(strReplace);
            }
            String scheme = uri.getScheme();
            String host2 = uri.getHost();
            if (uri.getPort() != -1) {
                str = ":" + uri.getPort();
            } else {
                str = "";
            }
            String str4 = scheme + "://" + host2 + str;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/portal.php", false, 2, (Object) null)) {
                return CollectionsKt.listOf((Object[]) new String[]{StringsKt.substringBefore$default(string, "?", (String) null, 2, (Object) null), str4 + "/c/index.html", str4 + "/stalker_portal/c/index.html"});
            }
            return CollectionsKt.listOf((Object[]) new String[]{str4 + "/portal.php", str4 + "/c/index.html", str4 + "/stalker_portal/server/load.php", str4 + "/server/load.php"});
        } catch (Exception unused) {
            return CollectionsKt.listOf(strReplace);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient getMacStbHttpClient() {
        return (OkHttpClient) macStbHttpClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient macStbHttpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(30L, TimeUnit.SECONDS).followRedirects(true).followSslRedirects(true).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient getMacStbStreamHttpClient() {
        return (OkHttpClient) macStbStreamHttpClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient macStbStreamHttpClient_delegate$lambda$0() {
        return getMacStbHttpClient().newBuilder().readTimeout(120L, TimeUnit.SECONDS).build();
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$executeMacStbRequest$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacStb.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacStbKt$executeMacStbRequest$2", f = "MainActivityMacStb.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$url, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Request.Builder builderUrl = new Request.Builder().url(this.$url);
            for (Map.Entry<String, String> entry : this.$headers.entrySet()) {
                builderUrl.addHeader(entry.getKey(), entry.getValue());
            }
            Set<String> setKeySet = this.$headers.keySet();
            if ((setKeySet instanceof Collection) && setKeySet.isEmpty()) {
                builderUrl.addHeader("Accept", "application/json, text/javascript, */*; q=0.01");
                break;
            }
            Iterator<T> it = setKeySet.iterator();
            do {
                if (!it.hasNext()) {
                    builderUrl.addHeader("Accept", "application/json, text/javascript, */*; q=0.01");
                    break;
                }
            } while (!StringsKt.equals((String) it.next(), "Accept", true));
            Response responseExecute = MainActivityMacStbKt.getMacStbHttpClient().newCall(builderUrl.build()).execute();
            try {
                Response response = responseExecute;
                ResponseBody responseBodyBody = response.body();
                String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                if (strString == null) {
                    strString = "";
                }
                if (response.getIsSuccessful()) {
                    CloseableKt.closeFinally(responseExecute, null);
                    return strString;
                }
                throw new IOException("HTTP " + response.code() + ": " + StringsKt.take(strString, 120));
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

    public static final Object executeMacStbRequest(String str, Map<String, String> map, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object tryHandshake(MainActivity mainActivity, String str, Map<String, String> map, Continuation<? super String> continuation) {
        C06161 c06161;
        if (continuation instanceof C06161) {
            c06161 = (C06161) continuation;
            if ((c06161.label & Integer.MIN_VALUE) != 0) {
                c06161.label -= Integer.MIN_VALUE;
            } else {
                c06161 = new C06161(continuation);
            }
        } else {
            c06161 = new C06161(continuation);
        }
        Object objExecuteMacStbRequest = c06161.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06161.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objExecuteMacStbRequest);
                String str2 = str + "?action=handshake&type=stb&token=&JsHttpRequest=1-xml";
                Log.d("MAC_STB", "Handshake deneniyor: " + str2);
                c06161.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity);
                c06161.L$1 = str;
                c06161.L$2 = SpillingKt.nullOutSpilledVariable(map);
                c06161.L$3 = SpillingKt.nullOutSpilledVariable(str2);
                c06161.label = 1;
                objExecuteMacStbRequest = executeMacStbRequest(str2, map, c06161);
                if (objExecuteMacStbRequest == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objExecuteMacStbRequest);
            }
            String str3 = (String) objExecuteMacStbRequest;
            if (StringsKt.isBlank(str3)) {
                return null;
            }
            JSONObject jSONObjectOptJSONObject = new JSONObject(str3).optJSONObject("js");
            String strOptString = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("token", "") : null;
            String str4 = strOptString;
            if (str4 == null || StringsKt.isBlank(str4)) {
                return null;
            }
            return strOptString;
        } catch (Exception e) {
            Log.w("MAC_STB", "Handshake başarısız (" + str + "): " + e.getMessage());
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:50:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:58:0x025b  */
    /* JADX WARN: Code duplicated, block: B:61:0x026f  */
    /* JADX WARN: Code duplicated, block: B:64:0x027c A[Catch: Exception -> 0x0285, TryCatch #22 {Exception -> 0x0285, blocks: (B:62:0x0271, B:64:0x027c, B:69:0x028d, B:71:0x0292, B:79:0x02d3), top: B:266:0x0271 }] */
    /* JADX WARN: Code duplicated, block: B:71:0x0292 A[Catch: Exception -> 0x0285, TRY_LEAVE, TryCatch #22 {Exception -> 0x0285, blocks: (B:62:0x0271, B:64:0x027c, B:69:0x028d, B:71:0x0292, B:79:0x02d3), top: B:266:0x0271 }] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:58:0x025b -> B:232:0x0263). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:90:0x0302 -> B:91:0x030c). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object fetchMacStbChannels(com.gunes.tv.MainActivity r23, com.gunes.tv.MacProvider r24, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.Channel>> r25) {
        /*
            Method dump skipped, instruction units count: 2126
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacStbKt.fetchMacStbChannels(com.gunes.tv.MainActivity, com.gunes.tv.MacProvider, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x007c  */
    /* JADX WARN: Code duplicated, block: B:23:0x00cc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:28:0x0106  */
    /* JADX WARN: Code duplicated, block: B:29:0x011b  */
    /* JADX WARN: Code duplicated, block: B:33:0x0143 A[Catch: Exception -> 0x0173, TryCatch #2 {Exception -> 0x0173, blocks: (B:30:0x0133, B:33:0x0143, B:35:0x0152), top: B:55:0x0133 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x0152 A[Catch: Exception -> 0x0173, TRY_LEAVE, TryCatch #2 {Exception -> 0x0173, blocks: (B:30:0x0133, B:33:0x0143, B:35:0x0152), top: B:55:0x0133 }] */
    /* JADX WARN: Code duplicated, block: B:43:0x0173  */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x00cd -> B:51:0x00de). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object fetchMacChannelsPaged(com.gunes.tv.MainActivity r17, java.lang.String r18, com.gunes.tv.MacProvider r19, java.util.Map<java.lang.String, java.lang.String> r20, java.util.Map<java.lang.String, java.lang.String> r21, kotlin.coroutines.Continuation<? super java.util.List<com.gunes.tv.Channel>> r22) {
        /*
            Method dump skipped, instruction units count: 417
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacStbKt.fetchMacChannelsPaged(com.gunes.tv.MainActivity, java.lang.String, com.gunes.tv.MacProvider, java.util.Map, java.util.Map, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ Object fetchMacChannelsPaged$default(MainActivity mainActivity, String str, MacProvider macProvider, Map map, Map map2, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            map2 = MapsKt.emptyMap();
        }
        return fetchMacChannelsPaged(mainActivity, str, macProvider, map, map2, continuation);
    }

    public static /* synthetic */ List parseMacStbChannels$default(MainActivity mainActivity, String str, MacProvider macProvider, Map map, String str2, Map map2, int i, Object obj) {
        if ((i & 16) != 0) {
            map2 = MapsKt.emptyMap();
        }
        return parseMacStbChannels(mainActivity, str, macProvider, map, str2, map2);
    }

    public static final List<Channel> parseMacStbChannels(MainActivity mainActivity, String json, MacProvider provider, Map<String, String> map, String portalUrl, Map<String, String> externalGenreMap) {
        String str;
        ArrayList arrayList;
        ArrayList arrayList2;
        JSONArray jSONArray;
        URI uri;
        String str2;
        String str3;
        String str4;
        Map map2;
        String str5;
        String str6;
        String str7;
        boolean z;
        String string;
        String str8;
        String str9;
        Map<String, String> authedHeaders = map;
        String str10 = "ffmpeg ";
        String str11 = ProxyConfig.MATCH_HTTP;
        String str12 = "optString(...)";
        String str13 = "MAC_STB";
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(json, "json");
        Intrinsics.checkNotNullParameter(provider, "provider");
        Intrinsics.checkNotNullParameter(authedHeaders, "authedHeaders");
        Intrinsics.checkNotNullParameter(portalUrl, "portalUrl");
        Intrinsics.checkNotNullParameter(externalGenreMap, "externalGenreMap");
        ArrayList arrayList3 = new ArrayList();
        try {
            JSONObject jSONObject = new JSONObject(json);
            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("js");
            if (jSONObjectOptJSONObject == null) {
                String string2 = jSONObject.toString();
                Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                Log.e("MAC_STB", "JSON'da 'js' alanı bulunamadı. Root: " + StringsKt.take(string2, 300));
                return CollectionsKt.emptyList();
            }
            JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("data");
            if (jSONArrayOptJSONArray == null) {
                String string3 = jSONObjectOptJSONObject.toString();
                Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
                Log.e("MAC_STB", "JSON'da 'data' alanı bulunamadı. js içeriği: " + StringsKt.take(string3, 300));
                return CollectionsKt.emptyList();
            }
            Map mutableMap = MapsKt.toMutableMap(externalGenreMap);
            String str14 = "id";
            String str15 = "";
            if (mutableMap.isEmpty()) {
                try {
                    JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("genres");
                    if (jSONArrayOptJSONArray2 != null) {
                        int length = jSONArrayOptJSONArray2.length();
                        int i = 0;
                        while (i < length) {
                            JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray2.optJSONObject(i);
                            if (jSONObjectOptJSONObject2 == null) {
                                jSONArray = jSONArrayOptJSONArray2;
                                arrayList2 = arrayList3;
                            } else {
                                jSONArray = jSONArrayOptJSONArray2;
                                String strOptString = jSONObjectOptJSONObject2.optString("id", "");
                                arrayList2 = arrayList3;
                                String strOptString2 = jSONObjectOptJSONObject2.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                                Intrinsics.checkNotNull(strOptString);
                                if (!StringsKt.isBlank(strOptString)) {
                                    Intrinsics.checkNotNull(strOptString2);
                                    if (!StringsKt.isBlank(strOptString2)) {
                                        mutableMap.put(strOptString, strOptString2);
                                    }
                                }
                            }
                            try {
                                i++;
                                jSONArrayOptJSONArray2 = jSONArray;
                                arrayList3 = arrayList2;
                            } catch (Exception e) {
                                e = e;
                                str = str13;
                                arrayList = arrayList2;
                                Log.e(str, "Kanal ayrıştırma hatası: " + e.getMessage(), e);
                                return arrayList;
                            }
                        }
                    }
                } catch (Exception e2) {
                    e = e2;
                    arrayList2 = arrayList3;
                    str = str13;
                    arrayList = arrayList2;
                    Log.e(str, "Kanal ayrıştırma hatası: " + e.getMessage(), e);
                    return arrayList;
                }
            }
            arrayList2 = arrayList3;
            Log.d("MAC_STB", "Bu yanıtta " + jSONArrayOptJSONArray.length() + " kanal bulundu. Genre map: " + mutableMap.size() + " kategori");
            try {
                uri = new URI(portalUrl);
            } catch (Exception unused) {
                uri = null;
            }
            if (uri != null) {
                String scheme = uri.getScheme();
                String host = uri.getHost();
                if (uri.getPort() != -1) {
                    str9 = ":" + uri.getPort();
                } else {
                    str9 = "";
                }
                str2 = scheme + "://" + host + str9;
            } else {
                str2 = "";
            }
            int length2 = jSONArrayOptJSONArray.length();
            int i2 = 0;
            while (i2 < length2) {
                JSONObject jSONObject2 = jSONArrayOptJSONArray.getJSONObject(i2);
                String strOptString3 = jSONObject2.optString(str14, str15);
                String strOptString4 = jSONObject2.optString("name", str15);
                Intrinsics.checkNotNullExpressionValue(strOptString4, str12);
                String string4 = StringsKt.trim((CharSequence) strOptString4).toString();
                String strOptString5 = jSONObject2.optString("cmd", str15);
                Intrinsics.checkNotNullExpressionValue(strOptString5, str12);
                String string5 = StringsKt.trim((CharSequence) strOptString5).toString();
                String str16 = str12;
                String strOptString6 = jSONObject2.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, str15);
                Intrinsics.checkNotNull(strOptString6);
                String str17 = str13;
                JSONArray jSONArray2 = jSONArrayOptJSONArray;
                int i3 = length2;
                try {
                    if (StringsKt.startsWith$default(strOptString6, str11, false, 2, (Object) null)) {
                        str3 = strOptString6;
                    } else if (!StringsKt.startsWith$default(strOptString6, "/", false, 2, (Object) null) || str2.length() <= 0) {
                        str3 = null;
                    } else {
                        strOptString6 = str2 + strOptString6;
                        str3 = strOptString6;
                    }
                    String strOptString7 = jSONObject2.optString("tv_genre_id", str15);
                    if (StringsKt.isBlank(strOptString7)) {
                        strOptString7 = jSONObject2.optString("genre_id", str15);
                    }
                    String str18 = (String) mutableMap.get(strOptString7);
                    if (str18 == null) {
                        String strOptString8 = jSONObject2.optString("genre_title", str15);
                        if (StringsKt.isBlank(strOptString8)) {
                            strOptString8 = "Diğer";
                        }
                        str18 = strOptString8;
                    }
                    String str19 = str18;
                    int i4 = i2 + 1;
                    int iOptInt = jSONObject2.optInt("number", i4);
                    Intrinsics.checkNotNull(strOptString3);
                    if (StringsKt.isBlank(strOptString3) || StringsKt.isBlank(string4) || StringsKt.isBlank(string5)) {
                        str4 = str10;
                        map2 = mutableMap;
                        str5 = str14;
                        str6 = str15;
                        arrayList = arrayList2;
                        str7 = str16;
                        str = str17;
                    } else {
                        Object obj = null;
                        if (StringsKt.startsWith$default(string5, str10, false, 2, (Object) null)) {
                            string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string5, str10, (String) null, 2, (Object) null)).toString();
                            z = false;
                            obj = null;
                        } else {
                            z = false;
                            if (StringsKt.startsWith$default(string5, str11, false, 2, (Object) null)) {
                                string = StringsKt.trim((CharSequence) string5).toString();
                            } else {
                                str4 = str10;
                                map2 = mutableMap;
                                str5 = str14;
                                str6 = str15;
                                arrayList = arrayList2;
                                str7 = str16;
                                str = str17;
                                try {
                                    Log.w(str, "Bilinmeyen cmd formatı, atlanıyor: " + StringsKt.take(string5, 80));
                                } catch (Exception e3) {
                                    e = e3;
                                    Log.e(str, "Kanal ayrıştırma hatası: " + e.getMessage(), e);
                                    return arrayList;
                                }
                            }
                        }
                        try {
                            if (StringsKt.isBlank(string)) {
                                str4 = str10;
                                map2 = mutableMap;
                                str5 = str14;
                                str6 = str15;
                                arrayList = arrayList2;
                                str7 = str16;
                                str = str17;
                            } else {
                                String str20 = "MAC_" + strOptString3;
                                Intrinsics.checkNotNull(str19);
                                String userAgent = provider.getUserAgent();
                                if (userAgent == null) {
                                    userAgent = "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
                                }
                                String referer = provider.getReferer();
                                String str21 = str14;
                                String origin = provider.getOrigin();
                                String str22 = authedHeaders.get(HttpHeaders.COOKIE);
                                str5 = str21;
                                map2 = mutableMap;
                                str4 = str10;
                                arrayList = arrayList2;
                                str8 = str17;
                                str6 = str15;
                                str7 = str16;
                                try {
                                    arrayList.add(new Channel(str20, string4, string, "STB", iOptInt, str3, str19, userAgent, referer, origin, "live", null, null, null, str22, null, null, null, false, null, null, portalUrl, null, 6273024, null));
                                    str = str8;
                                } catch (Exception e4) {
                                    e = e4;
                                    str = str8;
                                    Log.e(str, "Kanal ayrıştırma hatası: " + e.getMessage(), e);
                                    return arrayList;
                                }
                            }
                        } catch (Exception e5) {
                            e = e5;
                            arrayList = arrayList2;
                            str8 = str17;
                        }
                    }
                    arrayList2 = arrayList;
                    str13 = str;
                    i2 = i4;
                    str12 = str7;
                    str11 = str11;
                    jSONArrayOptJSONArray = jSONArray2;
                    length2 = i3;
                    str14 = str5;
                    mutableMap = map2;
                    str10 = str4;
                    str15 = str6;
                    authedHeaders = map;
                } catch (Exception e6) {
                    e = e6;
                    arrayList = arrayList2;
                    str = str17;
                }
            }
            return arrayList2;
        } catch (Exception e7) {
            e = e7;
            str = "MAC_STB";
            arrayList = arrayList3;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$streamParseMacChannels$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacStb.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacStbKt$streamParseMacChannels$2", f = "MainActivityMacStb.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06152 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        final /* synthetic */ Map<String, String> $genreMap;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $portalUrl;
        final /* synthetic */ MacProvider $provider;
        final /* synthetic */ String $url;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacStbKt$streamParseMacChannels$2$WhenMappings */
        /* JADX INFO: compiled from: MainActivityMacStb.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[JsonToken.values().length];
                try {
                    iArr[JsonToken.NUMBER.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[JsonToken.STRING.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[JsonToken.NULL.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06152(String str, MacProvider macProvider, Map<String, String> map, String str2, Map<String, String> map2, Continuation<? super C06152> continuation) {
            super(2, continuation);
            this.$portalUrl = str;
            this.$provider = macProvider;
            this.$headers = map;
            this.$url = str2;
            this.$genreMap = map2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06152 c06152 = new C06152(this.$portalUrl, this.$provider, this.$headers, this.$url, this.$genreMap, continuation);
            c06152.L$0 = obj;
            return c06152;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C06152) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            URI uri;
            String str;
            String str2;
            String str3;
            JsonReader jsonReader;
            String str4;
            int i;
            String str5;
            JsonReader jsonReader2;
            String str6;
            int i2;
            String str7;
            String string;
            int iNextDouble;
            String str8 = "ffmpeg ";
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList = new ArrayList();
            try {
                uri = new URI(this.$portalUrl);
            } catch (Exception unused) {
                uri = null;
            }
            if (uri != null) {
                str = uri.getScheme() + "://" + uri.getHost() + (uri.getPort() != -1 ? ":" + uri.getPort() : "");
            } else {
                str = "";
            }
            String userAgent = this.$provider.getUserAgent();
            if (userAgent == null) {
                userAgent = "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
            }
            String str9 = userAgent;
            String str10 = this.$headers.get(HttpHeaders.COOKIE);
            String str11 = str10 == null ? "" : str10;
            Request.Builder builderUrl = new Request.Builder().url(this.$url);
            for (Map.Entry<String, String> entry : this.$headers.entrySet()) {
                builderUrl.addHeader(entry.getKey(), entry.getValue());
            }
            Response responseExecute = MainActivityMacStbKt.getMacStbStreamHttpClient().newCall(builderUrl.build()).execute();
            String str12 = "MAC_STB";
            if (!responseExecute.getIsSuccessful()) {
                responseExecute.close();
                Log.w("MAC_STB", "streamParse HTTP hatası: " + responseExecute.code() + " " + this.$url);
                return CollectionsKt.emptyList();
            }
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody == null) {
                responseExecute.close();
                return CollectionsKt.emptyList();
            }
            try {
                try {
                    JsonReader jsonReader3 = new JsonReader(responseBodyBody.charStream());
                    int i3 = 1;
                    jsonReader3.setLenient(true);
                    jsonReader3.beginObject();
                    while (jsonReader3.hasNext()) {
                        if (Intrinsics.areEqual(jsonReader3.nextName(), "js")) {
                            jsonReader3.beginObject();
                            while (jsonReader3.hasNext()) {
                                if (Intrinsics.areEqual(jsonReader3.nextName(), "data")) {
                                    jsonReader3.beginArray();
                                    int i4 = 0;
                                    while (jsonReader3.hasNext()) {
                                        jsonReader3.beginObject();
                                        String str13 = "";
                                        String str14 = str13;
                                        String string2 = str14;
                                        String string3 = string2;
                                        String str15 = string3;
                                        int iIntValue = 0;
                                        while (jsonReader3.hasNext()) {
                                            String strNextName = jsonReader3.nextName();
                                            if (strNextName != null) {
                                                switch (strNextName.hashCode()) {
                                                    case -2089178508:
                                                        if (strNextName.equals("tv_genre_id")) {
                                                            String strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                            str15 = strNextStringOrNull == null ? "" : strNextStringOrNull;
                                                        }
                                                        i3 = 1;
                                                        break;
                                                    case -1034364087:
                                                        if (!strNextName.equals("number")) {
                                                            break;
                                                        } else {
                                                            JsonToken jsonTokenPeek = jsonReader3.peek();
                                                            int i5 = jsonTokenPeek == null ? -1 : WhenMappings.$EnumSwitchMapping$0[jsonTokenPeek.ordinal()];
                                                            if (i5 != i3) {
                                                                if (i5 == 2) {
                                                                    String strNextString = jsonReader3.nextString();
                                                                    Intrinsics.checkNotNullExpressionValue(strNextString, "nextString(...)");
                                                                    Integer intOrNull = StringsKt.toIntOrNull(strNextString);
                                                                    if (intOrNull != null) {
                                                                        iIntValue = intOrNull.intValue();
                                                                    }
                                                                } else if (i5 != 3) {
                                                                    jsonReader3.skipValue();
                                                                } else {
                                                                    jsonReader3.nextNull();
                                                                }
                                                                iIntValue = 0;
                                                            } else {
                                                                try {
                                                                    iNextDouble = jsonReader3.nextInt();
                                                                } catch (Exception unused2) {
                                                                    iNextDouble = (int) jsonReader3.nextDouble();
                                                                }
                                                                iIntValue = iNextDouble;
                                                            }
                                                        }
                                                        i3 = 1;
                                                        break;
                                                    case 3355:
                                                        if (strNextName.equals("id")) {
                                                            String strNextStringOrNull2 = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                            str14 = strNextStringOrNull2 == null ? "" : strNextStringOrNull2;
                                                        }
                                                        break;
                                                    case 98618:
                                                        if (strNextName.equals("cmd")) {
                                                            String strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                            if (strNextStringOrNull3 == null) {
                                                                strNextStringOrNull3 = "";
                                                            }
                                                            string3 = StringsKt.trim((CharSequence) strNextStringOrNull3).toString();
                                                        }
                                                        break;
                                                    case 3327403:
                                                        if (strNextName.equals(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY)) {
                                                            String strNextStringOrNull4 = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                            str13 = strNextStringOrNull4 == null ? "" : strNextStringOrNull4;
                                                        }
                                                        break;
                                                    case 3373707:
                                                        if (strNextName.equals("name")) {
                                                            String strNextStringOrNull5 = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                            if (strNextStringOrNull5 == null) {
                                                                strNextStringOrNull5 = "";
                                                            }
                                                            string2 = StringsKt.trim((CharSequence) strNextStringOrNull5).toString();
                                                        }
                                                        break;
                                                    case 1821988183:
                                                        if (strNextName.equals("genre_id")) {
                                                            if (StringsKt.isBlank(str15)) {
                                                                String strNextStringOrNull6 = MainActivityMacStbKt.nextStringOrNull(jsonReader3);
                                                                str15 = strNextStringOrNull6 == null ? "" : strNextStringOrNull6;
                                                            } else {
                                                                i3 = 1;
                                                            }
                                                        }
                                                        break;
                                                    default:
                                                        break;
                                                }
                                            }
                                            jsonReader3.skipValue();
                                            i3 = 1;
                                        }
                                        jsonReader3.endObject();
                                        if (StringsKt.isBlank(str14) || StringsKt.isBlank(string2) || StringsKt.isBlank(string3)) {
                                            str7 = str8;
                                        } else {
                                            if (StringsKt.startsWith$default(string3, str8, false, 2, (Object) null)) {
                                                string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string3, str8, (String) null, 2, (Object) null)).toString();
                                                str7 = str8;
                                            } else {
                                                str7 = str8;
                                                if (StringsKt.startsWith$default(string3, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                    string = StringsKt.trim((CharSequence) string3).toString();
                                                }
                                            }
                                            String str16 = string;
                                            if (!StringsKt.isBlank(str16)) {
                                                if (!StringsKt.startsWith$default(str13, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                                    str13 = (!StringsKt.startsWith$default(str13, "/", false, 2, (Object) null) || str.length() <= 0) ? null : str + str13;
                                                }
                                                String str17 = this.$genreMap.get(str15);
                                                if (str17 == null) {
                                                    str17 = "Diğer";
                                                }
                                                String str18 = str17;
                                                String str19 = "MAC_" + str14;
                                                if (iIntValue <= 0) {
                                                    iIntValue = i4 + 1;
                                                }
                                                JsonReader jsonReader4 = jsonReader3;
                                                String str20 = str13;
                                                str2 = str12;
                                                try {
                                                    arrayList.add(new Channel(str19, string2, str16, "STB", iIntValue, str20, str18, str9, this.$provider.getReferer(), this.$provider.getOrigin(), "live", null, null, null, str11, null, null, null, false, null, null, this.$portalUrl, null, 6273024, null));
                                                    int i6 = i4 + 1;
                                                    if (i6 % 5000 == 0) {
                                                        Log.d(str2, "Streaming parse: " + i6 + " kanal işlendi...");
                                                    }
                                                    i3 = 1;
                                                    str12 = str2;
                                                    i4 = i6;
                                                    jsonReader3 = jsonReader4;
                                                    str8 = str7;
                                                } catch (Exception e) {
                                                    e = e;
                                                    Log.e(str2, "Streaming parse hatası: " + e.getMessage(), e);
                                                    return arrayList;
                                                }
                                            }
                                        }
                                        jsonReader3 = jsonReader3;
                                        i3 = 1;
                                        str12 = str12;
                                        str8 = str7;
                                    }
                                    str5 = str8;
                                    jsonReader2 = jsonReader3;
                                    str6 = str12;
                                    i2 = i3;
                                    jsonReader2.endArray();
                                    Boxing.boxInt(Log.d(str6, "Streaming parse tamamlandı: " + arrayList.size() + " kanal"));
                                } else {
                                    str5 = str8;
                                    jsonReader2 = jsonReader3;
                                    str6 = str12;
                                    i2 = i3;
                                    jsonReader2.skipValue();
                                }
                                jsonReader3 = jsonReader2;
                                i3 = i2;
                                str12 = str6;
                                str8 = str5;
                            }
                            str3 = str8;
                            jsonReader = jsonReader3;
                            str4 = str12;
                            i = i3;
                            jsonReader.endObject();
                        } else {
                            str3 = str8;
                            jsonReader = jsonReader3;
                            str4 = str12;
                            i = i3;
                            jsonReader.skipValue();
                        }
                        jsonReader3 = jsonReader;
                        i3 = i;
                        str12 = str4;
                        str8 = str3;
                    }
                    JsonReader jsonReader5 = jsonReader3;
                    str2 = str12;
                    jsonReader5.endObject();
                    jsonReader5.close();
                } catch (Exception e2) {
                    e = e2;
                    str2 = str12;
                }
                return arrayList;
            } finally {
                responseBodyBody.close();
                responseExecute.close();
            }
        }
    }

    public static final Object streamParseMacChannels(MainActivity mainActivity, String str, Map<String, String> map, MacProvider macProvider, String str2, Map<String, String> map2, Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06152(str2, macProvider, map, str, map2, null), continuation);
    }

    public static final Object resolveMacStbUrl(Channel channel, Continuation<? super String> continuation) {
        String cookie;
        String strOptString;
        String string;
        String macPortalUrl = channel.getMacPortalUrl();
        if (macPortalUrl == null || (cookie = channel.getCookie()) == null) {
            return null;
        }
        String userAgent = channel.getUserAgent();
        if (userAgent == null) {
            userAgent = "Mozilla/5.0 (QtEmbedded; U; Linux; C) AppleWebKit/533.3 (KHTML, like Gecko) MAG200 stbapp ver: 2 rev: 250 Safari/533.3";
        }
        String str = macPortalUrl + "?action=create_link&type=itv&cmd=" + URLEncoder.encode("ffmpeg " + channel.getUrl(), "UTF-8") + "&JsHttpRequest=1-xml";
        Log.d("MAC_STB", "create_link çağrılıyor: " + str);
        try {
            Response responseExecute = getMacStbHttpClient().newCall(new Request.Builder().url(str).addHeader(HttpHeaders.COOKIE, cookie).addHeader("User-Agent", userAgent).build()).execute();
            ResponseBody responseBodyBody = responseExecute.body();
            String strString = responseBodyBody != null ? responseBodyBody.string() : null;
            responseExecute.close();
            String str2 = strString;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                Log.d("MAC_STB", "create_link yanıtı (ilk 300): " + StringsKt.take(strString, 300));
                JSONObject jSONObjectOptJSONObject = new JSONObject(strString).optJSONObject("js");
                if (jSONObjectOptJSONObject != null && (strOptString = jSONObjectOptJSONObject.optString("cmd")) != null) {
                    if (StringsKt.startsWith$default(strOptString, "ffmpeg ", false, 2, (Object) null)) {
                        string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(strOptString, "ffmpeg ", (String) null, 2, (Object) null)).toString();
                    } else {
                        string = StringsKt.startsWith$default(strOptString, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? StringsKt.trim((CharSequence) strOptString).toString() : null;
                    }
                    String str3 = string;
                    if (str3 != null && !StringsKt.isBlank(str3)) {
                        Log.d("MAC_STB", "create_link gerçek URL: " + string);
                    }
                    return string;
                }
                return null;
            }
            Log.w("MAC_STB", "create_link boş yanıt döndü");
            return null;
        } catch (Exception e) {
            Log.e("MAC_STB", "create_link başarısız: " + e.getMessage());
            return null;
        }
    }

    public static final String nextStringOrNull(JsonReader jsonReader) {
        Intrinsics.checkNotNullParameter(jsonReader, "<this>");
        if (jsonReader.peek() == JsonToken.NULL) {
            jsonReader.nextNull();
            return null;
        }
        return jsonReader.nextString();
    }
}
