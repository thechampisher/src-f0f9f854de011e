package com.gunes.tv;

import android.os.SystemClock;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.common.net.HttpHeaders;
import java.io.IOException;
import java.io.InputStream;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: ChannelManifestPrefetcher.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010$\n\u0002\b\u0004\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J4\u0010\f\u001a\u00020\r2\f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u0016\b\u0002\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0014J&\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u00102\u0014\u0010\u0013\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0014H\u0002J\u0006\u0010\u0017\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00070\u000bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/ChannelManifestPrefetcher;", "", "<init>", "()V", "TAG", "", "PREFETCH_TTL_MS", "", "scope", "Lkotlinx/coroutines/CoroutineScope;", "recentPrefetches", "Ljava/util/concurrent/ConcurrentHashMap;", "prefetchAdjacentChannels", "", "channels", "", "Lcom/gunes/tv/Channel;", "currentIndex", "", "providerHeaders", "", "prefetchSingleChannel", TvContractCompat.PARAM_CHANNEL, "clear", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelManifestPrefetcher {
    private static final long PREFETCH_TTL_MS = 15000;
    private static final String TAG = "ManifestPrefetcher";
    public static final ChannelManifestPrefetcher INSTANCE = new ChannelManifestPrefetcher();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO()));
    private static final ConcurrentHashMap<String, Long> recentPrefetches = new ConcurrentHashMap<>();
    public static final int $stable = 8;

    private ChannelManifestPrefetcher() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void prefetchAdjacentChannels$default(ChannelManifestPrefetcher channelManifestPrefetcher, List list, int i, Map map, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            map = null;
        }
        channelManifestPrefetcher.prefetchAdjacentChannels(list, i, map);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void prefetchAdjacentChannels(List<Channel> channels, int currentIndex, Map<String, String> providerHeaders) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        if (channels.isEmpty() || currentIndex < 0 || currentIndex >= channels.size()) {
            return;
        }
        int size = channels.size();
        int i = currentIndex - 1;
        if (i < 0) {
            i = size - 1;
        }
        BuildersKt__Builders_commonKt.launch$default(scope, null, null, new AnonymousClass1(CollectionsKt.listOfNotNull((Object[]) new Channel[]{CollectionsKt.getOrNull(channels, i), CollectionsKt.getOrNull(channels, (currentIndex + 1) % size)}), providerHeaders, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelManifestPrefetcher$prefetchAdjacentChannels$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelManifestPrefetcher.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelManifestPrefetcher$prefetchAdjacentChannels$1", f = "ChannelManifestPrefetcher.kt", i = {}, l = {50}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List<Channel> $adjacentChannels;
        final /* synthetic */ Map<String, String> $providerHeaders;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(List<Channel> list, Map<String, String> map, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$adjacentChannels = list;
            this.$providerHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$adjacentChannels, this.$providerHeaders, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (DelayKt.delay(2500L, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Iterator<Channel> it = this.$adjacentChannels.iterator();
            while (it.hasNext()) {
                try {
                    ChannelManifestPrefetcher.INSTANCE.prefetchSingleChannel(it.next(), this.$providerHeaders);
                } catch (Exception unused) {
                }
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:50:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:56:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:58:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:68:0x0118  */
    /* JADX WARN: Code duplicated, block: B:74:0x012c  */
    /* JADX WARN: Code duplicated, block: B:76:0x012f  */
    /* JADX WARN: Code duplicated, block: B:86:0x014d  */
    /* JADX WARN: Code duplicated, block: B:92:0x0161  */
    /* JADX WARN: Code duplicated, block: B:94:0x0164  */
    public final void prefetchSingleChannel(Channel channel, Map<String, String> providerHeaders) throws IOException {
        String string;
        String str;
        String str2;
        String url;
        ChannelStreamSource channelStreamSource = (ChannelStreamSource) CollectionsKt.firstOrNull((List) MainActivityKt.allStreamSources(channel));
        if (channelStreamSource == null || (url = channelStreamSource.getUrl()) == null || (string = StringsKt.trim((CharSequence) url).toString()) == null) {
            string = StringsKt.trim((CharSequence) channel.getUrl()).toString();
        }
        String str3 = string;
        if (str3.length() == 0) {
            return;
        }
        if ((!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) || StringsKt.startsWith$default(string, "http://localhost/", false, 2, (Object) null) || StringsKt.contains((CharSequence) str3, (CharSequence) "kool.to", true) || StringsKt.contains((CharSequence) str3, (CharSequence) "vavoo.to", true) || PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string) || PlayerFragmentSetupKt.isXtreamLiveUrl(string) || StringsKt.contains((CharSequence) str3, (CharSequence) "extension=ts", true) || StringsKt.contains((CharSequence) str3, (CharSequence) "/play/live.php", true)) {
            return;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        ConcurrentHashMap<String, Long> concurrentHashMap = recentPrefetches;
        Long l = concurrentHashMap.get(string);
        if (jElapsedRealtime - (l != null ? l.longValue() : 0L) < 15000) {
            return;
        }
        concurrentHashMap.put(string, Long.valueOf(jElapsedRealtime));
        if (PlayerFragmentSetupKt.isWatchtivoOrStalkerLiveUrl(string)) {
            string = PlayerFragmentSetupKt.normalizeStalkerLiveUrl(string);
        }
        Request.Builder builder = new Request.Builder().url(string).get();
        String userAgent = channel.getUserAgent();
        if (userAgent == null) {
            if (providerHeaders != null || (userAgent = providerHeaders.get("User-Agent")) == null || StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent == null) {
                userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0";
            }
        } else {
            if (StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent == null) {
                if (providerHeaders != null) {
                    userAgent = null;
                } else {
                    userAgent = null;
                }
                if (userAgent == null) {
                    userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:144.0) Gecko/20100101 Firefox/144.0";
                }
            }
        }
        builder.header("User-Agent", userAgent);
        String referrer = channel.getReferrer();
        if (referrer != null) {
            if (StringsKt.isBlank(referrer)) {
                referrer = null;
            }
            if (referrer == null || builder.header(HttpHeaders.REFERER, referrer) == null) {
                if (providerHeaders != null) {
                    if (StringsKt.isBlank(str)) {
                        str = null;
                    }
                    if (str != null) {
                        builder.header(HttpHeaders.REFERER, str);
                    }
                }
            }
        } else if (providerHeaders != null && (str = providerHeaders.get(HttpHeaders.REFERER)) != null) {
            if (StringsKt.isBlank(str)) {
                str = null;
            }
            if (str != null) {
                builder.header(HttpHeaders.REFERER, str);
            }
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            if (StringsKt.isBlank(origin)) {
                origin = null;
            }
            if (origin == null || builder.header(HttpHeaders.ORIGIN, origin) == null) {
                if (providerHeaders != null) {
                    if (StringsKt.isBlank(str2)) {
                        str2 = null;
                    }
                    if (str2 != null) {
                        builder.header(HttpHeaders.ORIGIN, str2);
                    }
                }
            }
        } else if (providerHeaders != null && (str2 = providerHeaders.get(HttpHeaders.ORIGIN)) != null) {
            if (StringsKt.isBlank(str2)) {
                str2 = null;
            }
            if (str2 != null) {
                builder.header(HttpHeaders.ORIGIN, str2);
            }
        }
        String cookie = channel.getCookie();
        if (cookie != null) {
            if (StringsKt.isBlank(cookie)) {
                cookie = null;
            }
            if (cookie != null) {
                builder.header(HttpHeaders.COOKIE, cookie);
            }
        }
        String str4 = string;
        if (!StringsKt.contains((CharSequence) str4, (CharSequence) ".m3u8", true) && !StringsKt.contains((CharSequence) str4, (CharSequence) "extension=m3u8", true)) {
            builder.header("Range", "bytes=0-2048");
        }
        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builder.build()).execute();
        try {
            Response response = responseExecute;
            if (response.getIsSuccessful() || response.code() == 206) {
                ResponseBody responseBodyBody = response.body();
                InputStream inputStreamByteStream = responseBodyBody != null ? responseBodyBody.byteStream() : null;
                if (inputStreamByteStream != null) {
                    inputStreamByteStream.read(new byte[4096]);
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
    }

    public final void clear() {
        recentPrefetches.clear();
    }
}
