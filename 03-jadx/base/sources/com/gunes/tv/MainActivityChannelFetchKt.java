package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.util.Log;
import androidx.activity.result.ActivityResultCaller;
import androidx.autofill.HintConstants;
import androidx.compose.material3.ProgressIndicatorKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.FrameMetricsAggregator;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.mediarouter.media.GlobalMediaRouter;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import androidx.work.PeriodicWorkRequest;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.material.internal.ViewUtils;
import com.google.common.net.HttpHeaders;
import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.gson.reflect.TypeToken;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.lang.reflect.Type;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import java.util.zip.GZIPInputStream;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Pair;
import kotlin.Result;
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
import kotlin.io.FilesKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: MainActivityChannelFetch.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000¦\u0001\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a4\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00012\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u0006H\u0080@¢\u0006\u0002\u0010\u0007\u001a0\u0010\b\u001a\u00020\u0001*\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0014\b\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u0006H\u0080@¢\u0006\u0002\u0010\f\u001a\f\u0010\r\u001a\u00020\u000e*\u00020\u0001H\u0002\u001a\f\u0010\u000f\u001a\u00020\u000e*\u00020\u0010H\u0002\u001a$\u0010\u0011\u001a\u00020\u00122\u0006\u0010\n\u001a\u00020\u00132\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00010\u0006H\u0002\u001a\u001a\u0010\u0014\u001a\u00020\u0001*\u00020\t2\u0006\u0010\u0015\u001a\u00020\u0001H\u0082@¢\u0006\u0002\u0010\u0016\u001a\u001e\u0010\u0017\u001a\u0004\u0018\u00010\u0018*\u00020\t2\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0001H\u0001\u001a\u0014\u0010\u001c\u001a\u00020\u001d*\u00020\t2\u0006\u0010\n\u001a\u00020\u001eH\u0001\u001a\u001a\u0010(\u001a\u0004\u0018\u00010!2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0001H\u0002\u001a\u001a\u0010,\u001a\u00020\u001d*\u00020\t2\u0006\u0010-\u001a\u00020\u0001H\u0081@¢\u0006\u0002\u0010\u0016\u001a0\u0010.\u001a\u0004\u0018\u00010!*\u00020\t2\u0006\u0010\n\u001a\u00020\u001e2\b\b\u0002\u0010/\u001a\u0002002\b\b\u0002\u00101\u001a\u00020\u000eH\u0081@¢\u0006\u0002\u00102\u001a\u0010\u00103\u001a\u00020\u000e2\u0006\u00104\u001a\u000205H\u0002\u001aX\u00106\u001a\u00020\u000e2&\u00107\u001a\"\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u000108j\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u0001`92&\u0010:\u001a\"\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u000108j\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u0001`9H\u0002\u001a$\u0010;\u001a\u00020\u000e2\f\u00107\u001a\b\u0012\u0004\u0012\u0002050<2\f\u0010:\u001a\b\u0012\u0004\u0012\u0002050<H\u0002\u001aH\u0010=\u001a\u00020\u000e2\b\u0010>\u001a\u0004\u0018\u00010!2\f\u0010?\u001a\b\u0012\u0004\u0012\u0002050<2&\u0010@\u001a\"\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u000108j\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u0001`9H\u0002\u001a\f\u0010A\u001a\u00020\u0018*\u00020\tH\u0003\u001a\u0014\u0010B\u001a\u00020\u0018*\u00020\t2\u0006\u0010-\u001a\u00020\u0001H\u0003\u001a\u0014\u0010C\u001a\u00020\u0018*\u00020\t2\u0006\u0010-\u001a\u00020\u0001H\u0003\u001aZ\u0010D\u001a\u00020\u001d*\u00020\t2\u0006\u0010-\u001a\u00020\u00012\f\u0010E\u001a\b\u0012\u0004\u0012\u0002050<2&\u0010\u0005\u001a\"\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u000108j\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u0001`92\b\b\u0002\u0010F\u001a\u000200H\u0083@¢\u0006\u0002\u0010G\u001a\u001c\u0010H\u001a\u0004\u0018\u00010I*\u00020\t2\u0006\u0010-\u001a\u00020\u0001H\u0083@¢\u0006\u0002\u0010\u0016\u001aL\u0010J\u001a\u0004\u0018\u00010I*\u00020\t2\u0006\u0010-\u001a\u00020\u00012\u0006\u0010K\u001a\u00020L2&\u0010M\u001a\"\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u000108j\u0010\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u0001\u0018\u0001`9H\u0083@¢\u0006\u0002\u0010N\u001a\u0016\u0010O\u001a\u0004\u0018\u00010!*\u00020\t2\u0006\u0010P\u001a\u00020\u0018H\u0003\" \u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020!0 X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#\"\u0016\u0010$\u001a\n &*\u0004\u0018\u00010%0%X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0016\u0010'\u001a\n &*\u0004\u0018\u00010%0%X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006Q"}, d2 = {"executeCronetRequest", "", "context", "Landroid/content/Context;", ImagesContract.URL, "headers", "", "(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "readServiceProviderJson", "Lcom/gunes/tv/MainActivity;", "provider", "Lcom/gunes/tv/ServiceProvider;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ServiceProvider;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "isNetworkSource", "", "isSinglePlayableStream", "Lcom/gunes/tv/MediaSourceType;", "buildSingleStreamM3u8Data", "Lcom/gunes/tv/M3u8Data;", "Lcom/gunes/tv/M3u8Provider;", "readLocalJsonSource", "source", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "copyUriToInternalStorage", "Ljava/io/File;", "uri", "Landroid/net/Uri;", "newFileName", "fetchChannels", "", "Lcom/gunes/tv/Provider;", "LIVE_CHANNEL_MEMORY_CACHE", "Ljava/util/concurrent/ConcurrentHashMap;", "Lcom/gunes/tv/LiveChannelCachePayload;", "getLIVE_CHANNEL_MEMORY_CACHE", "()Ljava/util/concurrent/ConcurrentHashMap;", "LIVE_CHANNEL_LIST_TYPE", "Ljava/lang/reflect/Type;", "kotlin.jvm.PlatformType", "LIVE_CHANNEL_HEADERS_TYPE", "parseLegacyLiveChannelCachePayload", "gson", "Lcom/google/gson/Gson;", "json", "invalidateLiveChannelCache", "providerId", "loadChannelsForManagedSync", "cacheMaxAgeMs", "", "forceRefresh", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/Provider;JZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "isValidLegacyCachedChannel", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "areHeadersEquivalent", "left", "Ljava/util/HashMap;", "Lkotlin/collections/HashMap;", "right", "areChannelListsEquivalent", "", "shouldApplyLiveUiUpdate", "shownCachePayload", "freshChannels", "freshHeaders", "liveChannelCacheDir", "liveChannelLegacyCacheFile", "macChannelLegacyCacheFile", "persistLiveChannelCache", "channels", "updatedAt", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/util/List;Ljava/util/HashMap;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadPersistedLiveChannelCache", "Lcom/gunes/tv/PersistedLiveChannelCache;", "publishPersistentLiveCacheIfPresent", "listFragment", "Lcom/gunes/tv/IListFragment;", "fallbackHeaders", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/IListFragment;Ljava/util/HashMap;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadLegacyLiveChannelCache", "cacheFile", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityChannelFetchKt {
    private static final ConcurrentHashMap<String, LiveChannelCachePayload> LIVE_CHANNEL_MEMORY_CACHE = new ConcurrentHashMap<>();
    private static final Type LIVE_CHANNEL_LIST_TYPE = new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.MainActivityChannelFetchKt$LIVE_CHANNEL_LIST_TYPE$1
    }.getType();
    private static final Type LIVE_CHANNEL_HEADERS_TYPE = new TypeToken<HashMap<String, String>>() { // from class: com.gunes.tv.MainActivityChannelFetchKt$LIVE_CHANNEL_HEADERS_TYPE$1
    }.getType();

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$invalidateLiveChannelCache$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt", f = "MainActivityChannelFetch.kt", i = {0, 0}, l = {757}, m = "invalidateLiveChannelCache", n = {"$this$invalidateLiveChannelCache", "providerId"}, s = {"L$0", "L$1"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityChannelFetchKt.invalidateLiveChannelCache(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$loadChannelsForManagedSync$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt", f = "MainActivityChannelFetch.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11, 11, 11, 11}, l = {ViewUtils.EDGE_TO_EDGE_FLAGS, 830, 846, 862, 889, 903, 908, 913, 923, 941, 947, 966}, m = "loadChannelsForManagedSync", n = {"$this$loadChannelsForManagedSync", "provider", "cacheMaxAgeMs", "forceRefresh", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "json", "iptvEntries", "tempMacProvider", "$this$loadChannelsForManagedSync_u24lambda_u2419_u242", "stalkerEntry", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "contentHeaders", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "liveCategoriesJson", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "vodCategoriesJson", "liveCategoriesJson", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "vodCategoriesJson", "seriesCategoriesJson", "categoryMap", "liveCategoriesJson", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "$this$loadChannelsForManagedSync_u24lambda_u2419", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh", "$i$a$-runCatching-MainActivityChannelFetchKt$loadChannelsForManagedSync$freshPayload$1", "$this$loadChannelsForManagedSync", "provider", "persistedCache", "userEnteredHeaders", "fallbackHeaders", "freshPayload", "cacheMaxAgeMs", "forceRefresh", "isLocalFileProvider", "isCacheFresh"}, s = {"L$0", "L$1", "J$0", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "Z$0", "I$0", "I$1", "I$2", "I$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "Z$0", "I$0", "I$1", "I$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "Z$0", "I$0", "I$1"}, v = 1)
    static final class C06021 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        long J$0;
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
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C06021(Continuation<? super C06021> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityChannelFetchKt.loadChannelsForManagedSync(null, null, 0L, false, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$loadPersistedLiveChannelCache$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt", f = "MainActivityChannelFetch.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2}, l = {1078, 1086, 1102}, m = "loadPersistedLiveChannelCache", n = {"$this$loadPersistedLiveChannelCache", "providerId", "$this$loadPersistedLiveChannelCache", "providerId", "genericLegacyFile", "legacyPayload", "$i$a$-let-MainActivityChannelFetchKt$loadPersistedLiveChannelCache$3", "updatedAt", "$this$loadPersistedLiveChannelCache", "providerId", "genericLegacyFile", "macLegacyFile", "legacyChannels", "$i$a$-let-MainActivityChannelFetchKt$loadPersistedLiveChannelCache$5", "updatedAt"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "I$0", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "J$0"}, v = 1)
    static final class C06031 extends ContinuationImpl {
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C06031(Continuation<? super C06031> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityChannelFetchKt.loadPersistedLiveChannelCache(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$persistLiveChannelCache$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt", f = "MainActivityChannelFetch.kt", i = {0, 0, 0, 0, 0}, l = {1060}, m = "persistLiveChannelCache", n = {"$this$persistLiveChannelCache", "providerId", "channels", "headers", "updatedAt"}, s = {"L$0", "L$1", "L$2", "L$3", "J$0"}, v = 1)
    static final class C06041 extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C06041(Continuation<? super C06041> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityChannelFetchKt.persistLiveChannelCache(null, null, null, null, 0L, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$publishPersistentLiveCacheIfPresent$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt", f = "MainActivityChannelFetch.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {1127, 1130}, m = "publishPersistentLiveCacheIfPresent", n = {"$this$publishPersistentLiveCacheIfPresent", "providerId", "listFragment", "fallbackHeaders", "$this$publishPersistentLiveCacheIfPresent", "providerId", "listFragment", "fallbackHeaders", "cached", "effectiveHeaders"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5"}, v = 1)
    static final class C06051 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        C06051(Continuation<? super C06051> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityChannelFetchKt.publishPersistentLiveCacheIfPresent(null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$executeCronetRequest$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$executeCronetRequest$2", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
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
            String strString;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            Request.Builder builderUrl = new Request.Builder().url(this.$url);
            for (Map.Entry<String, String> entry : this.$headers.entrySet()) {
                builderUrl.addHeader(entry.getKey(), entry.getValue());
            }
            if (!this.$headers.containsKey("Accept")) {
                builderUrl.addHeader("Accept", "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,*/*;q=0.8");
            }
            if (!this.$headers.containsKey(HttpHeaders.ACCEPT_LANGUAGE)) {
                builderUrl.addHeader(HttpHeaders.ACCEPT_LANGUAGE, "en-US,en;q=0.5");
            }
            if (!this.$headers.containsKey("Cache-Control")) {
                builderUrl.addHeader("Cache-Control", "no-cache");
            }
            if (!this.$headers.containsKey(HttpHeaders.PRAGMA)) {
                builderUrl.addHeader(HttpHeaders.PRAGMA, "no-cache");
            }
            if (!this.$headers.containsKey(HttpHeaders.SEC_FETCH_DEST)) {
                builderUrl.addHeader(HttpHeaders.SEC_FETCH_DEST, "document");
            }
            if (!this.$headers.containsKey(HttpHeaders.SEC_FETCH_MODE)) {
                builderUrl.addHeader(HttpHeaders.SEC_FETCH_MODE, "navigate");
            }
            if (!this.$headers.containsKey(HttpHeaders.SEC_FETCH_SITE)) {
                builderUrl.addHeader(HttpHeaders.SEC_FETCH_SITE, "none");
            }
            if (!this.$headers.containsKey(HttpHeaders.SEC_FETCH_USER)) {
                builderUrl.addHeader(HttpHeaders.SEC_FETCH_USER, "?1");
            }
            if (!this.$headers.containsKey(HttpHeaders.UPGRADE_INSECURE_REQUESTS)) {
                builderUrl.addHeader(HttpHeaders.UPGRADE_INSECURE_REQUESTS, "1");
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderUrl.build()).execute();
            Log.d("API_HEADERS", "İSTEK YAPILDI: " + this.$url);
            Log.d("API_HEADERS", "   Durum Kodu: " + responseExecute.code());
            Log.d("API_HEADERS", "   Gelen Başlıklar (Sunucudan):");
            for (Pair<? extends String, ? extends String> pair : responseExecute.headers()) {
                Log.d("API_HEADERS", "      - " + pair.component1() + ": " + pair.component2());
            }
            if (!responseExecute.getIsSuccessful()) {
                ResponseBody responseBodyBody = responseExecute.body();
                if (responseBodyBody != null) {
                    responseBodyBody.close();
                }
                throw new IOException("HTTP error " + responseExecute.code() + ": " + responseExecute.message() + " for URL " + this.$url);
            }
            ResponseBody responseBodyBody2 = responseExecute.body();
            return (responseBodyBody2 == null || (strString = responseBodyBody2.string()) == null) ? "" : strString;
        }
    }

    public static /* synthetic */ Object executeCronetRequest$default(Context context, String str, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            map = MapsKt.emptyMap();
        }
        return executeCronetRequest(context, str, map, continuation);
    }

    public static final Object executeCronetRequest(Context context, String str, Map<String, String> map, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, map, null), continuation);
    }

    public static /* synthetic */ Object readServiceProviderJson$default(MainActivity mainActivity, ServiceProvider serviceProvider, Map map, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return readServiceProviderJson(mainActivity, serviceProvider, map, continuation);
    }

    public static final Object readServiceProviderJson(MainActivity mainActivity, ServiceProvider serviceProvider, Map<String, String> map, Continuation<? super String> continuation) {
        String string = StringsKt.trim((CharSequence) serviceProvider.getUrl()).toString();
        if (isNetworkSource(string)) {
            return executeCronetRequest(mainActivity, string, map, continuation);
        }
        return readLocalJsonSource(mainActivity, string, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isNetworkSource(String str) {
        return StringsKt.startsWith(str, "http://", true) || StringsKt.startsWith(str, "https://", true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isSinglePlayableStream(MediaSourceType mediaSourceType) {
        return mediaSourceType == MediaSourceType.PROGRESSIVE || mediaSourceType == MediaSourceType.DASH;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final M3u8Data buildSingleStreamM3u8Data(M3u8Provider m3u8Provider, Map<String, String> map) {
        String string = StringsKt.trim((CharSequence) m3u8Provider.getSource()).toString();
        String stableId = m3u8Provider.getStableId();
        if (StringsKt.isBlank(stableId)) {
            stableId = String.valueOf(string.hashCode());
        }
        return new M3u8Data(CollectionsKt.listOf(new Channel(stableId, m3u8Provider.getName(), string, "Radio", 1, null, "Radio", map.get("User-Agent"), map.get(HttpHeaders.REFERER), map.get(HttpHeaders.ORIGIN), "live", null, null, null, map.get(HttpHeaders.COOKIE), null, null, null, false, null, null, null, null, 8370176, null)), map);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$readLocalJsonSource$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$readLocalJsonSource$2", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06072 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ String $source;
        final /* synthetic */ MainActivity $this_readLocalJsonSource;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06072(String str, MainActivity mainActivity, Continuation<? super C06072> continuation) {
            super(2, continuation);
            this.$source = str;
            this.$this_readLocalJsonSource = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06072(this.$source, this.$this_readLocalJsonSource, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((C06072) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(this.$source)) {
                return "";
            }
            if (StringsKt.startsWith(this.$source, "content://", true) || StringsKt.startsWith(this.$source, "file://", true)) {
                Uri uri = Uri.parse(this.$source);
                InputStream inputStreamOpenInputStream = this.$this_readLocalJsonSource.getContentResolver().openInputStream(uri);
                if (inputStreamOpenInputStream != null) {
                    Reader inputStreamReader = new InputStreamReader(inputStreamOpenInputStream, Charsets.UTF_8);
                    BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                    try {
                        String text = TextStreamsKt.readText(bufferedReader);
                        CloseableKt.closeFinally(bufferedReader, null);
                        if (text != null) {
                            return text;
                        }
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(bufferedReader, th);
                            throw th2;
                        }
                    }
                }
                String path = uri.getPath();
                if (path != null) {
                    if (StringsKt.isBlank(path)) {
                        path = null;
                    }
                    if (path != null) {
                        return FilesKt.readText$default(new File(path), null, 1, null);
                    }
                }
                return "";
            }
            return FilesKt.readText$default(new File(this.$source), null, 1, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object readLocalJsonSource(MainActivity mainActivity, String str, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06072(str, mainActivity, null), continuation);
    }

    public static final File copyUriToInternalStorage(MainActivity mainActivity, Uri uri, String newFileName) {
        String lowerCase;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(newFileName, "newFileName");
        try {
            File file = new File(mainActivity.getFilesDir(), newFileName);
            String scheme = uri.getScheme();
            if (scheme != null) {
                Locale ROOT = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                lowerCase = scheme.toLowerCase(ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTP) || Intrinsics.areEqual(lowerCase, ProxyConfig.MATCH_HTTPS)) {
                String string = uri.toString();
                Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                Response responseExecute = new OkHttpClient.Builder().followRedirects(true).followSslRedirects(true).connectTimeout(15L, TimeUnit.SECONDS).readTimeout(15L, TimeUnit.SECONDS).build().newCall(new Request.Builder().url(string).header("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36").build()).execute();
                if (responseExecute.getIsSuccessful() && responseExecute.body() != null) {
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        ResponseBody responseBodyBody = responseExecute.body();
                        Intrinsics.checkNotNull(responseBodyBody);
                        ByteStreamsKt.copyTo$default(responseBodyBody.byteStream(), fileOutputStream, 0, 2, null);
                        CloseableKt.closeFinally(fileOutputStream, null);
                        return file;
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(fileOutputStream, th);
                            throw th2;
                        }
                    }
                }
                Log.e("MainActivity", "HTTP download failed with code " + responseExecute.code());
                return null;
            }
            InputStream inputStreamOpenInputStream = mainActivity.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream == null) {
                return null;
            }
            InputStream inputStream = inputStreamOpenInputStream;
            try {
                InputStream inputStream2 = inputStream;
                FileOutputStream fileOutputStream2 = new FileOutputStream(file);
                try {
                    ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream2, 0, 2, null);
                    CloseableKt.closeFinally(fileOutputStream2, null);
                    CloseableKt.closeFinally(inputStream, null);
                    return file;
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(fileOutputStream2, th3);
                        throw th4;
                    }
                }
            } catch (Throwable th5) {
                try {
                    throw th5;
                } catch (Throwable th6) {
                    CloseableKt.closeFinally(inputStream, th5);
                    throw th6;
                }
            }
        } catch (Exception e) {
            Log.e("MainActivity", "Dosya kopyalanamadı", e);
            return null;
        }
        Log.e("MainActivity", "Dosya kopyalanamadı", e);
        return null;
    }

    /* JADX WARN: Type inference failed for: r8v11, types: [T, com.gunes.tv.LiveChannelCachePayload] */
    public static final void fetchChannels(MainActivity mainActivity, Provider provider) {
        Ref.BooleanRef booleanRef;
        Ref.ObjectRef objectRef;
        IListFragment iListFragment;
        boolean z;
        long j;
        LiveChannelCachePayload liveChannelCachePayload;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        Intrinsics.checkNotNullParameter(provider, "provider");
        ActivityResultCaller activityResultCallerFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        IListFragment iListFragment2 = activityResultCallerFindFragmentById instanceof IListFragment ? (IListFragment) activityResultCallerFindFragmentById : null;
        if (iListFragment2 == null) {
            return;
        }
        boolean z2 = provider instanceof Provider.Service;
        if (!z2) {
            iListFragment2.updateEpgUrl(null);
        }
        Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
        Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
        boolean z3 = provider instanceof Provider.Mac;
        if (!z3 && (liveChannelCachePayload = LIVE_CHANNEL_MEMORY_CACHE.get(provider.getId())) != 0 && !liveChannelCachePayload.getChannels().isEmpty()) {
            mainActivity.setAllChannels(liveChannelCachePayload.getChannels());
            iListFragment2.updateChannels(liveChannelCachePayload.getChannels(), liveChannelCachePayload.getHeaders());
            iListFragment2.showRefreshIndicator(true);
            booleanRef2.element = true;
            objectRef2.element = liveChannelCachePayload;
            Log.d("LIVE_CACHE", "Cache'den " + liveChannelCachePayload.getChannels().size() + " kanal yüklendi (" + provider.getName() + ")");
        }
        if (!booleanRef2.element) {
            iListFragment2.showLoading();
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (z2) {
            Provider.Service service = (Provider.Service) provider;
            booleanRef = booleanRef2;
            objectRef = objectRef2;
            iListFragment = iListFragment2;
            z = z3;
            j = jCurrentTimeMillis;
            Log.d("HEADER_DEBUG", "fetchChannels Service provider: name=" + service.getServiceProvider().getName() + " ua=" + service.getServiceProvider().getUserAgent() + " ref=" + service.getServiceProvider().getReferer() + " org=" + service.getServiceProvider().getOrigin());
            String userAgent = service.getServiceProvider().getUserAgent();
            if (userAgent != null) {
                linkedHashMap.put("User-Agent", userAgent);
            }
            String referer = service.getServiceProvider().getReferer();
            if (referer != null) {
                linkedHashMap.put(HttpHeaders.REFERER, referer);
            }
            String origin = service.getServiceProvider().getOrigin();
            if (origin != null) {
                linkedHashMap.put(HttpHeaders.ORIGIN, origin);
            }
        } else {
            booleanRef = booleanRef2;
            objectRef = objectRef2;
            iListFragment = iListFragment2;
            z = z3;
            j = jCurrentTimeMillis;
            if (provider instanceof Provider.M3u8) {
                Provider.M3u8 m3u8 = (Provider.M3u8) provider;
                Log.d("HEADER_DEBUG", "fetchChannels M3u8 provider: name=" + m3u8.getM3u8Provider().getName() + " ua=" + m3u8.getM3u8Provider().getUserAgent() + " ref=" + m3u8.getM3u8Provider().getReferer() + " org=" + m3u8.getM3u8Provider().getOrigin());
                String userAgent2 = m3u8.getM3u8Provider().getUserAgent();
                if (userAgent2 != null) {
                    linkedHashMap.put("User-Agent", userAgent2);
                }
                String referer2 = m3u8.getM3u8Provider().getReferer();
                if (referer2 != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, referer2);
                }
                String origin2 = m3u8.getM3u8Provider().getOrigin();
                if (origin2 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, origin2);
                }
            } else if (provider instanceof Provider.Html) {
                Provider.Html html = (Provider.Html) provider;
                Log.d("HEADER_DEBUG", "fetchChannels Html provider: name=" + html.getHtmlProvider().getName() + " ua=" + html.getHtmlProvider().getUserAgent() + " ref=" + html.getHtmlProvider().getReferer() + " org=" + html.getHtmlProvider().getOrigin());
                String userAgent3 = html.getHtmlProvider().getUserAgent();
                if (userAgent3 != null) {
                    linkedHashMap.put("User-Agent", userAgent3);
                }
                String referer3 = html.getHtmlProvider().getReferer();
                if (referer3 != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, referer3);
                }
                String origin3 = html.getHtmlProvider().getOrigin();
                if (origin3 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, origin3);
                }
            } else if (provider instanceof Provider.Xtream) {
                Provider.Xtream xtream = (Provider.Xtream) provider;
                Log.d("HEADER_DEBUG", "fetchChannels Xtream provider: name=" + xtream.getXtreamProvider().getName() + " ua=" + xtream.getXtreamProvider().getUserAgent() + " ref=" + xtream.getXtreamProvider().getReferer() + " org=" + xtream.getXtreamProvider().getOrigin());
                String userAgent4 = xtream.getXtreamProvider().getUserAgent();
                if (userAgent4 != null) {
                    linkedHashMap.put("User-Agent", userAgent4);
                }
                String referer4 = xtream.getXtreamProvider().getReferer();
                if (referer4 != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, referer4);
                }
                String origin4 = xtream.getXtreamProvider().getOrigin();
                if (origin4 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, origin4);
                }
            } else if (z) {
                Provider.Mac mac = (Provider.Mac) provider;
                String userAgent5 = mac.getMacProvider().getUserAgent();
                if (userAgent5 != null) {
                    linkedHashMap.put("User-Agent", userAgent5);
                }
                String referer5 = mac.getMacProvider().getReferer();
                if (referer5 != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, referer5);
                }
                String origin5 = mac.getMacProvider().getOrigin();
                if (origin5 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, origin5);
                }
            } else {
                if (!(provider instanceof Provider.MediaHub)) {
                    throw new NoWhenBranchMatchedException();
                }
                Provider.MediaHub mediaHub = (Provider.MediaHub) provider;
                String userAgent6 = mediaHub.getMediaHubProvider().getUserAgent();
                if (userAgent6 != null) {
                    linkedHashMap.put("User-Agent", userAgent6);
                }
                String referer6 = mediaHub.getMediaHubProvider().getReferer();
                if (referer6 != null) {
                    linkedHashMap.put(HttpHeaders.REFERER, referer6);
                }
                String origin6 = mediaHub.getMediaHubProvider().getOrigin();
                if (origin6 != null) {
                    linkedHashMap.put(HttpHeaders.ORIGIN, origin6);
                }
            }
        }
        Log.d("HEADER_DEBUG", "fetchChannels userEnteredHeaders sonuç: " + linkedHashMap);
        HashMap map = !linkedHashMap.isEmpty() ? new HashMap(linkedHashMap) : null;
        if (z2) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass19(booleanRef, objectRef, mainActivity, provider, iListFragment, map, linkedHashMap, j, 2000L, null), 2, null);
            return;
        }
        Ref.BooleanRef booleanRef3 = booleanRef;
        Ref.ObjectRef objectRef3 = objectRef;
        IListFragment iListFragment3 = iListFragment;
        long j2 = j;
        if (provider instanceof Provider.M3u8) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass20(booleanRef3, objectRef3, mainActivity, provider, iListFragment3, map, j2, 2000L, null), 2, null);
            return;
        }
        if (provider instanceof Provider.Html) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass21(booleanRef3, objectRef3, mainActivity, provider, iListFragment3, map, linkedHashMap, j2, 2000L, null), 2, null);
            return;
        }
        if (provider instanceof Provider.Xtream) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass22(booleanRef3, objectRef3, mainActivity, provider, iListFragment3, map, linkedHashMap, j2, 2000L, null), 2, null);
        } else if (z) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass23(mainActivity, provider, map, j2, 2000L, iListFragment3, null), 2, null);
        } else {
            if (provider instanceof Provider.MediaHub) {
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(mainActivity), Dispatchers.getIO(), null, new AnonymousClass24(booleanRef3, objectRef3, mainActivity, provider, iListFragment3, map, linkedHashMap, j2, 2000L, null), 2, null);
                return;
            }
            throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19", f = "MainActivityChannelFetch.kt", i = {0, 0, 0, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6}, l = {233, 241, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_CHANGED, 290, 292, 297, 300}, m = "invokeSuspend", n = {"channels", "errorMsg", "extractedEpgUrl", "channels", "errorMsg", "extractedEpgUrl", "channels", "errorMsg", "extractedEpgUrl", "json", "iptvEntries", "stalkerEntry", "tempMacProvider", "channels", "errorMsg", "extractedEpgUrl", "elapsedTime", "channels", "errorMsg", "extractedEpgUrl", "elapsedTime", "channels", "errorMsg", "extractedEpgUrl", "elapsedTime", "channels", "errorMsg", "extractedEpgUrl", "elapsedTime"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0"}, v = 1)
    static final class AnonymousClass19 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        final /* synthetic */ Map<String, String> $userEnteredHeaders;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass19(Ref.BooleanRef booleanRef, Ref.ObjectRef<LiveChannelCachePayload> objectRef, MainActivity mainActivity, Provider provider, IListFragment iListFragment, HashMap<String, String> map, Map<String, String> map2, long j, long j2, Continuation<? super AnonymousClass19> continuation) {
            super(2, continuation);
            this.$hasShownCachedData = booleanRef;
            this.$shownCachePayload = objectRef;
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$listFragment = iListFragment;
            this.$headersToPassToFragment = map;
            this.$userEnteredHeaders = map2;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass19(this.$hasShownCachedData, this.$shownCachePayload, this.$this_fetchChannels, this.$provider, this.$listFragment, this.$headersToPassToFragment, this.$userEnteredHeaders, this.$startTime, this.$MIN_LOADING_TIME, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass19) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x032f  */
        /* JADX WARN: Code duplicated, block: B:103:0x0364 A[PHI: r0 r3 r6 r7
          0x0364: PHI (r0v29 kotlin.jvm.internal.Ref$ObjectRef) = (r0v28 kotlin.jvm.internal.Ref$ObjectRef), (r0v75 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:101:0x0361, B:8:0x003b] A[DONT_GENERATE, DONT_INLINE]
          0x0364: PHI (r3v5 long) = (r3v4 long), (r3v9 long) binds: [B:101:0x0361, B:8:0x003b] A[DONT_GENERATE, DONT_INLINE]
          0x0364: PHI (r6v9 kotlin.jvm.internal.Ref$ObjectRef) = (r6v8 kotlin.jvm.internal.Ref$ObjectRef), (r6v33 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:101:0x0361, B:8:0x003b] A[DONT_GENERATE, DONT_INLINE]
          0x0364: PHI (r7v10 kotlin.jvm.internal.Ref$ObjectRef) = (r7v9 kotlin.jvm.internal.Ref$ObjectRef), (r7v32 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:101:0x0361, B:8:0x003b] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:106:0x0387 A[PHI: r0 r3 r6 r7
          0x0387: PHI (r0v30 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r0v28 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v29 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v77 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:99:0x032d, B:104:0x0384, B:7:0x0028] A[DONT_GENERATE, DONT_INLINE]
          0x0387: PHI (r3v6 long) = (r3v4 long), (r3v5 long), (r3v10 long) binds: [B:99:0x032d, B:104:0x0384, B:7:0x0028] A[DONT_GENERATE, DONT_INLINE]
          0x0387: PHI (r6v10 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v8 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v9 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v35 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:99:0x032d, B:104:0x0384, B:7:0x0028] A[DONT_GENERATE, DONT_INLINE]
          0x0387: PHI (r7v11 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r7v9 kotlin.jvm.internal.Ref$ObjectRef)
          (r7v10 kotlin.jvm.internal.Ref$ObjectRef)
          (r7v34 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:99:0x032d, B:104:0x0384, B:7:0x0028] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:116:0x0186 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:117:0x0168 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:124:0x014e A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:18:0x00a0 A[PHI: r0 r6 r7 r8
          0x00a0: PHI (r0v44 java.lang.Object) = (r0v39 java.lang.Object), (r0v59 java.lang.Object) binds: [B:35:0x012d, B:17:0x009e] A[DONT_GENERATE, DONT_INLINE]
          0x00a0: PHI (r6v18 kotlin.jvm.internal.Ref$ObjectRef) = (r6v14 kotlin.jvm.internal.Ref$ObjectRef), (r6v26 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:35:0x012d, B:17:0x009e] A[DONT_GENERATE, DONT_INLINE]
          0x00a0: PHI (r7v20 kotlin.jvm.internal.Ref$ObjectRef) = (r7v16 kotlin.jvm.internal.Ref$ObjectRef), (r7v25 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:35:0x012d, B:17:0x009e] A[DONT_GENERATE, DONT_INLINE]
          0x00a0: PHI (r8v27 kotlin.jvm.internal.Ref$ObjectRef) = (r8v23 kotlin.jvm.internal.Ref$ObjectRef), (r8v30 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:35:0x012d, B:17:0x009e] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:39:0x013d A[Catch: Exception -> 0x02c4, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:41:0x0143 A[Catch: Exception -> 0x02c4, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:44:0x0154 A[Catch: Exception -> 0x02c4, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:59:0x018c A[Catch: Exception -> 0x02c4, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:61:0x01be A[Catch: Exception -> 0x02c4, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:65:0x0248  */
        /* JADX WARN: Code duplicated, block: B:66:0x024a A[Catch: Exception -> 0x0089, PHI: r0 r6 r7 r8 r9 r10
          0x024a: PHI (r0v60 java.lang.Object) = (r0v55 java.lang.Object), (r0v71 java.lang.Object) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE]
          0x024a: PHI (r6v27 com.gunes.tv.IptvnatorPlaylistEntry) = (r6v24 com.gunes.tv.IptvnatorPlaylistEntry), (r6v29 com.gunes.tv.IptvnatorPlaylistEntry) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE]
          0x024a: PHI (r7v26 java.lang.String) = (r7v22 java.lang.String), (r7v28 java.lang.String) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE]
          0x024a: PHI (r8v31 kotlin.jvm.internal.Ref$ObjectRef) = (r8v28 kotlin.jvm.internal.Ref$ObjectRef), (r8v33 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE]
          0x024a: PHI (r9v26 kotlin.jvm.internal.Ref$ObjectRef) = (r9v25 kotlin.jvm.internal.Ref$ObjectRef), (r9v28 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE]
          0x024a: PHI (r10v16 kotlin.jvm.internal.Ref$ObjectRef) = (r10v15 kotlin.jvm.internal.Ref$ObjectRef), (r10v18 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:64:0x0246, B:12:0x0085] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {Exception -> 0x0089, blocks: (B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, outer: #3 }] */
        /* JADX WARN: Code duplicated, block: B:68:0x0255 A[Catch: Exception -> 0x0089, TRY_LEAVE, TryCatch #2 {Exception -> 0x0089, blocks: (B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, outer: #3 }] */
        /* JADX WARN: Code duplicated, block: B:76:0x0289 A[Catch: Exception -> 0x02b9, TryCatch #1 {Exception -> 0x02b9, blocks: (B:74:0x0285, B:76:0x0289, B:77:0x02a3, B:79:0x02a9, B:81:0x02af), top: B:113:0x0285 }] */
        /* JADX WARN: Code duplicated, block: B:79:0x02a9 A[Catch: Exception -> 0x02b9, TryCatch #1 {Exception -> 0x02b9, blocks: (B:74:0x0285, B:76:0x0289, B:77:0x02a3, B:79:0x02a9, B:81:0x02af), top: B:113:0x0285 }] */
        /* JADX WARN: Code duplicated, block: B:85:0x02bc A[Catch: Exception -> 0x02c4, TRY_ENTER, TRY_LEAVE, TryCatch #3 {Exception -> 0x02c4, blocks: (B:70:0x025a, B:72:0x027e, B:37:0x0131, B:39:0x013d, B:41:0x0143, B:42:0x014e, B:44:0x0154, B:46:0x0168, B:48:0x0170, B:51:0x0177, B:53:0x017f, B:57:0x0187, B:59:0x018c, B:61:0x01be, B:62:0x01c8, B:85:0x02bc, B:11:0x0082, B:66:0x024a, B:68:0x0255, B:63:0x0224), top: B:111:0x000c, inners: #2 }] */
        /* JADX WARN: Code duplicated, block: B:93:0x0306  */
        /* JADX WARN: Code duplicated, block: B:95:0x030c  */
        /* JADX WARN: Code duplicated, block: B:98:0x032b A[PHI: r0 r3 r6 r7
          0x032b: PHI (r0v28 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r0v14 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v14 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v14 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v73 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:92:0x0304, B:94:0x030a, B:96:0x0327, B:9:0x004e] A[DONT_GENERATE, DONT_INLINE]
          0x032b: PHI (r3v4 long) = (r3v3 long), (r3v3 long), (r3v3 long), (r3v8 long) binds: [B:92:0x0304, B:94:0x030a, B:96:0x0327, B:9:0x004e] A[DONT_GENERATE, DONT_INLINE]
          0x032b: PHI (r6v8 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v31 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:92:0x0304, B:94:0x030a, B:96:0x0327, B:9:0x004e] A[DONT_GENERATE, DONT_INLINE]
          0x032b: PHI (r7v9 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r7v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r7v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r7v5 kotlin.jvm.internal.Ref$ObjectRef)
          (r7v30 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:92:0x0304, B:94:0x030a, B:96:0x0327, B:9:0x004e] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code restructure failed: missing block: B:107:0x03ca, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass19.AnonymousClass1(r26.$listFragment, r10, r11, r26.$this_fetchChannels, r26.$shownCachePayload, r26.$headersToPassToFragment, r26.$hasShownCachedData, r16, null), r26) == r2) goto L108;
         */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x00f2, code lost:
        
            if (r9 == r2) goto L108;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:59:0x018c, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v12, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v22, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v27, types: [T, java.util.List] */
        /* JADX WARN: Type inference failed for: r0v61, types: [T, java.util.List] */
        /* JADX WARN: Type inference failed for: r0v8, types: [T, java.util.List] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r27) {
            /*
                Method dump skipped, instruction units count: 996
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass19.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$19$1", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<List<Channel>> $channels;
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.ObjectRef<String> $extractedEpgUrl;
            final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(IListFragment iListFragment, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<List<Channel>> objectRef2, MainActivity mainActivity, Ref.ObjectRef<LiveChannelCachePayload> objectRef3, HashMap<String, String> map, Ref.BooleanRef booleanRef, Ref.ObjectRef<String> objectRef4, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$listFragment = iListFragment;
                this.$extractedEpgUrl = objectRef;
                this.$channels = objectRef2;
                this.$this_fetchChannels = mainActivity;
                this.$shownCachePayload = objectRef3;
                this.$headersToPassToFragment = map;
                this.$hasShownCachedData = booleanRef;
                this.$errorMsg = objectRef4;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$listFragment, this.$extractedEpgUrl, this.$channels, this.$this_fetchChannels, this.$shownCachePayload, this.$headersToPassToFragment, this.$hasShownCachedData, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$listFragment.updateEpgUrl(this.$extractedEpgUrl.element);
                Log.d("EPG", "Service JSON extracted epgUrl=" + ((Object) this.$extractedEpgUrl.element));
                if (this.$channels.element != null) {
                    MainActivity mainActivity = this.$this_fetchChannels;
                    List<Channel> list = this.$channels.element;
                    Intrinsics.checkNotNull(list);
                    mainActivity.setAllChannels(list);
                    LiveChannelCachePayload liveChannelCachePayload = this.$shownCachePayload.element;
                    List<Channel> list2 = this.$channels.element;
                    Intrinsics.checkNotNull(list2);
                    if (MainActivityChannelFetchKt.shouldApplyLiveUiUpdate(liveChannelCachePayload, list2, this.$headersToPassToFragment)) {
                        IListFragment iListFragment = this.$listFragment;
                        List<Channel> list3 = this.$channels.element;
                        Intrinsics.checkNotNull(list3);
                        iListFragment.updateChannels(list3, this.$headersToPassToFragment);
                    } else {
                        Log.d("LIVE_CACHE", "Service verisi cache ile aynı, UI yeniden çizilmedi.");
                        String str = this.$extractedEpgUrl.element;
                        if (str != null && !StringsKt.isBlank(str)) {
                            this.$listFragment.triggerEpgRefreshIfPossible("service_epg_url_refresh_without_ui_update");
                        }
                    }
                } else if (!this.$hasShownCachedData.element) {
                    IListFragment iListFragment2 = this.$listFragment;
                    String str2 = this.$errorMsg.element;
                    if (str2 == null) {
                        str2 = "Bilinmeyen hata.";
                    }
                    iListFragment2.showError(str2);
                }
                if (this.$hasShownCachedData.element) {
                    this.$listFragment.showRefreshIndicator(false);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$20, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$20", f = "MainActivityChannelFetch.kt", i = {0, 0, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7}, l = {333, 347, 352, 364, 381, 383, 389, 393}, m = "invokeSuspend", n = {"m3u8Data", "errorMsg", "m3u8Data", "errorMsg", "contentHeaders", "m3u8Data", "errorMsg", "contentHeaders", "source", "m3u8Data", "errorMsg", "contentHeaders", "source", "detectedFormat", "m3u8Data", "errorMsg", "combinedHeaders", "headersToSend", "elapsedTime", "m3u8Data", "errorMsg", "combinedHeaders", "headersToSend", "elapsedTime", "m3u8Data", "errorMsg", "combinedHeaders", "headersToSend", "elapsedTime", "m3u8Data", "errorMsg", "combinedHeaders", "headersToSend", "elapsedTime"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0"}, v = 1)
    static final class AnonymousClass20 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass20(Ref.BooleanRef booleanRef, Ref.ObjectRef<LiveChannelCachePayload> objectRef, MainActivity mainActivity, Provider provider, IListFragment iListFragment, HashMap<String, String> map, long j, long j2, Continuation<? super AnonymousClass20> continuation) {
            super(2, continuation);
            this.$hasShownCachedData = booleanRef;
            this.$shownCachePayload = objectRef;
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$listFragment = iListFragment;
            this.$headersToPassToFragment = map;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass20(this.$hasShownCachedData, this.$shownCachePayload, this.$this_fetchChannels, this.$provider, this.$listFragment, this.$headersToPassToFragment, this.$startTime, this.$MIN_LOADING_TIME, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass20) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x0313  */
        /* JADX WARN: Code duplicated, block: B:103:0x0334 A[PHI: r0 r3 r5 r7 r8
          0x0334: PHI (r0v18 java.util.HashMap) = (r0v12 java.util.HashMap), (r0v12 java.util.HashMap), (r0v12 java.util.HashMap), (r0v58 java.util.HashMap) binds: [B:97:0x030b, B:99:0x0311, B:101:0x0330, B:9:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x0334: PHI (r3v10 long) = (r3v4 long), (r3v4 long), (r3v4 long), (r3v48 long) binds: [B:97:0x030b, B:99:0x0311, B:101:0x0330, B:9:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x0334: PHI (r5v3 java.util.HashMap) = (r5v2 java.util.HashMap), (r5v2 java.util.HashMap), (r5v2 java.util.HashMap), (r5v31 java.util.HashMap) binds: [B:97:0x030b, B:99:0x0311, B:101:0x0330, B:9:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x0334: PHI (r7v4 ??) = (r7v49 ??), (r7v50 ??), (r7v51 ??), (r7v52 ??) binds: [B:97:0x030b, B:99:0x0311, B:101:0x0330, B:9:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x0334: PHI (r8v5 ??) = (r8v63 ??), (r8v64 ??), (r8v65 ??), (r8v66 ??) binds: [B:97:0x030b, B:99:0x0311, B:101:0x0330, B:9:0x005c] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:105:0x0339  */
        /* JADX WARN: Code duplicated, block: B:108:0x036f  */
        /* JADX WARN: Code duplicated, block: B:111:0x037e  */
        /* JADX WARN: Code duplicated, block: B:115:0x03ac  */
        /* JADX WARN: Code duplicated, block: B:42:0x013e A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:45:0x0154 A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:48:0x016a A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:51:0x0180 A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:53:0x0198  */
        /* JADX WARN: Code duplicated, block: B:54:0x019a  */
        /* JADX WARN: Code duplicated, block: B:56:0x01a6 A[Catch: Exception -> 0x0287, PHI: r3 r5 r7
          0x01a6: PHI (r3v24 kotlin.jvm.internal.Ref$ObjectRef) = (r3v60 kotlin.jvm.internal.Ref$ObjectRef), (r3v26 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:50:0x017e, B:55:0x01a0] A[DONT_GENERATE, DONT_INLINE]
          0x01a6: PHI (r5v13 kotlin.jvm.internal.Ref$ObjectRef) = (r5v9 kotlin.jvm.internal.Ref$ObjectRef), (r5v15 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:50:0x017e, B:55:0x01a0] A[DONT_GENERATE, DONT_INLINE]
          0x01a6: PHI (r7v16 java.util.HashMap) = (r7v11 java.util.HashMap), (r7v18 java.util.HashMap) binds: [B:50:0x017e, B:55:0x01a0] A[DONT_GENERATE, DONT_INLINE], TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:58:0x01ca A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:67:0x01fa A[Catch: Exception -> 0x0287, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:68:0x0232 A[Catch: Exception -> 0x0287, TRY_LEAVE, TryCatch #1 {Exception -> 0x0287, blocks: (B:11:0x008b, B:63:0x01eb, B:65:0x01f4, B:67:0x01fa, B:68:0x0232, B:56:0x01a6, B:58:0x01ca, B:60:0x01d0, B:64:0x01ee, B:40:0x012b, B:42:0x013e, B:43:0x0146, B:45:0x0154, B:46:0x015c, B:48:0x016a, B:49:0x0172, B:51:0x0180), top: B:123:0x000e }] */
        /* JADX WARN: Code duplicated, block: B:71:0x0269  */
        /* JADX WARN: Code duplicated, block: B:75:0x027c A[Catch: Exception -> 0x0284, TRY_LEAVE, TryCatch #3 {Exception -> 0x0284, blocks: (B:72:0x026a, B:73:0x026c, B:75:0x027c), top: B:126:0x026a }] */
        /* JADX WARN: Code duplicated, block: B:83:0x02bf  */
        /* JADX WARN: Code duplicated, block: B:86:0x02ca  */
        /* JADX WARN: Code duplicated, block: B:91:0x02de A[LOOP:0: B:89:0x02d8->B:91:0x02de, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:94:0x02fd  */
        /* JADX WARN: Code duplicated, block: B:95:0x02ff  */
        /* JADX WARN: Code duplicated, block: B:98:0x030d  */
        /* JADX WARN: Code restructure failed: missing block: B:112:0x03a6, code lost:
        
            if (r9 == r2) goto L118;
         */
        /* JADX WARN: Code restructure failed: missing block: B:117:0x03ed, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass20.AnonymousClass6(r8, r19.$this_fetchChannels, r19.$shownCachePayload, r11, r19.$listFragment, r19.$hasShownCachedData, r14, null), r19) == r2) goto L118;
         */
        /* JADX WARN: Code restructure failed: missing block: B:28:0x010d, code lost:
        
            if (r9 == r2) goto L118;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:67:0x01fa, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v4, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v46, types: [T] */
        /* JADX WARN: Type inference failed for: r0v72 */
        /* JADX WARN: Type inference failed for: r0v73 */
        /* JADX WARN: Type inference failed for: r14v0 */
        /* JADX WARN: Type inference failed for: r14v3, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r14v4 */
        /* JADX WARN: Type inference failed for: r3v0, types: [int] */
        /* JADX WARN: Type inference failed for: r3v1, types: [kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v2 */
        /* JADX WARN: Type inference failed for: r3v29 */
        /* JADX WARN: Type inference failed for: r3v34 */
        /* JADX WARN: Type inference failed for: r3v36 */
        /* JADX WARN: Type inference failed for: r3v37 */
        /* JADX WARN: Type inference failed for: r3v38, types: [kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v39 */
        /* JADX WARN: Type inference failed for: r3v51 */
        /* JADX WARN: Type inference failed for: r3v52 */
        /* JADX WARN: Type inference failed for: r3v53 */
        /* JADX WARN: Type inference failed for: r3v54 */
        /* JADX WARN: Type inference failed for: r3v55 */
        /* JADX WARN: Type inference failed for: r3v56 */
        /* JADX WARN: Type inference failed for: r5v0 */
        /* JADX WARN: Type inference failed for: r5v1 */
        /* JADX WARN: Type inference failed for: r5v22 */
        /* JADX WARN: Type inference failed for: r5v24 */
        /* JADX WARN: Type inference failed for: r7v3, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v4, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v44 */
        /* JADX WARN: Type inference failed for: r7v45 */
        /* JADX WARN: Type inference failed for: r7v46 */
        /* JADX WARN: Type inference failed for: r7v47 */
        /* JADX WARN: Type inference failed for: r7v48 */
        /* JADX WARN: Type inference failed for: r7v49 */
        /* JADX WARN: Type inference failed for: r7v5, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r7v50 */
        /* JADX WARN: Type inference failed for: r7v51 */
        /* JADX WARN: Type inference failed for: r7v52 */
        /* JADX WARN: Type inference failed for: r7v8 */
        /* JADX WARN: Type inference failed for: r8v10 */
        /* JADX WARN: Type inference failed for: r8v3 */
        /* JADX WARN: Type inference failed for: r8v4, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r8v49 */
        /* JADX WARN: Type inference failed for: r8v5, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r8v56 */
        /* JADX WARN: Type inference failed for: r8v57 */
        /* JADX WARN: Type inference failed for: r8v58 */
        /* JADX WARN: Type inference failed for: r8v59 */
        /* JADX WARN: Type inference failed for: r8v6, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r8v60 */
        /* JADX WARN: Type inference failed for: r8v61 */
        /* JADX WARN: Type inference failed for: r8v62 */
        /* JADX WARN: Type inference failed for: r8v63 */
        /* JADX WARN: Type inference failed for: r8v64 */
        /* JADX WARN: Type inference failed for: r8v65 */
        /* JADX WARN: Type inference failed for: r8v66 */
        /* JADX WARN: Type inference failed for: r8v7, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r9v33 */
        /* JADX WARN: Type inference failed for: r9v34, types: [T] */
        /* JADX WARN: Type inference failed for: r9v53 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r20) {
            /*
                Method dump skipped, instruction units count: 1034
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass20.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$20$6, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$20$6", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass6 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
            final /* synthetic */ HashMap<String, String> $headersToSend;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ Ref.ObjectRef<M3u8Data> $m3u8Data;
            final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass6(Ref.ObjectRef<M3u8Data> objectRef, MainActivity mainActivity, Ref.ObjectRef<LiveChannelCachePayload> objectRef2, HashMap<String, String> map, IListFragment iListFragment, Ref.BooleanRef booleanRef, Ref.ObjectRef<String> objectRef3, Continuation<? super AnonymousClass6> continuation) {
                super(2, continuation);
                this.$m3u8Data = objectRef;
                this.$this_fetchChannels = mainActivity;
                this.$shownCachePayload = objectRef2;
                this.$headersToSend = map;
                this.$listFragment = iListFragment;
                this.$hasShownCachedData = booleanRef;
                this.$errorMsg = objectRef3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass6(this.$m3u8Data, this.$this_fetchChannels, this.$shownCachePayload, this.$headersToSend, this.$listFragment, this.$hasShownCachedData, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$m3u8Data.element != null) {
                    this.$this_fetchChannels.setAllChannels(this.$m3u8Data.element.getChannels());
                    if (MainActivityChannelFetchKt.shouldApplyLiveUiUpdate(this.$shownCachePayload.element, this.$m3u8Data.element.getChannels(), this.$headersToSend)) {
                        this.$listFragment.updateChannels(this.$m3u8Data.element.getChannels(), this.$headersToSend);
                    } else {
                        Boxing.boxInt(Log.d("LIVE_CACHE", "M3U8 verisi cache ile aynı, UI yeniden çizilmedi."));
                    }
                } else if (!this.$hasShownCachedData.element) {
                    IListFragment iListFragment = this.$listFragment;
                    String str = this.$errorMsg.element;
                    if (str == null) {
                        str = "M3U8 hatası.";
                    }
                    iListFragment.showError(str);
                }
                if (this.$hasShownCachedData.element) {
                    this.$listFragment.showRefreshIndicator(false);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$21, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$21", f = "MainActivityChannelFetch.kt", i = {0, 0, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5}, l = {419, 434, 451, 453, 458, 461}, m = "invokeSuspend", n = {"channels", "errorMsg", "channels", "errorMsg", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0"}, v = 1)
    static final class AnonymousClass21 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        final /* synthetic */ Map<String, String> $userEnteredHeaders;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass21(Ref.BooleanRef booleanRef, Ref.ObjectRef<LiveChannelCachePayload> objectRef, MainActivity mainActivity, Provider provider, IListFragment iListFragment, HashMap<String, String> map, Map<String, String> map2, long j, long j2, Continuation<? super AnonymousClass21> continuation) {
            super(2, continuation);
            this.$hasShownCachedData = booleanRef;
            this.$shownCachePayload = objectRef;
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$listFragment = iListFragment;
            this.$headersToPassToFragment = map;
            this.$userEnteredHeaders = map2;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass21(this.$hasShownCachedData, this.$shownCachePayload, this.$this_fetchChannels, this.$provider, this.$listFragment, this.$headersToPassToFragment, this.$userEnteredHeaders, this.$startTime, this.$MIN_LOADING_TIME, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass21) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:32:0x00d2 A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:34:0x00e6 A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:36:0x0102 A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:38:0x010f A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:39:0x0112 A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:50:0x0131  */
        /* JADX WARN: Code duplicated, block: B:51:0x0133 A[Catch: Exception -> 0x01bd, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:53:0x014b A[Catch: Exception -> 0x01bd, TRY_LEAVE, TryCatch #0 {Exception -> 0x01bd, blocks: (B:30:0x00c3, B:32:0x00d2, B:34:0x00e6, B:36:0x0102, B:38:0x010f, B:40:0x011a, B:42:0x0125, B:48:0x012d, B:49:0x0130, B:39:0x0112, B:51:0x0133, B:53:0x014b, B:41:0x011c, B:46:0x012b), top: B:96:0x00c3, inners: #1, #2 }] */
        /* JADX WARN: Code duplicated, block: B:56:0x0170  */
        /* JADX WARN: Code duplicated, block: B:59:0x0176 A[Catch: Exception -> 0x0061, TryCatch #3 {Exception -> 0x0061, blocks: (B:11:0x005a, B:57:0x0172, B:59:0x0176, B:62:0x018e, B:65:0x019c, B:67:0x01a5, B:71:0x01b8, B:61:0x018a), top: B:101:0x005a }] */
        /* JADX WARN: Code duplicated, block: B:61:0x018a A[Catch: Exception -> 0x0061, TryCatch #3 {Exception -> 0x0061, blocks: (B:11:0x005a, B:57:0x0172, B:59:0x0176, B:62:0x018e, B:65:0x019c, B:67:0x01a5, B:71:0x01b8, B:61:0x018a), top: B:101:0x005a }] */
        /* JADX WARN: Code duplicated, block: B:64:0x019a A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:66:0x01a3  */
        /* JADX WARN: Code duplicated, block: B:67:0x01a5 A[Catch: Exception -> 0x0061, TryCatch #3 {Exception -> 0x0061, blocks: (B:11:0x005a, B:57:0x0172, B:59:0x0176, B:62:0x018e, B:65:0x019c, B:67:0x01a5, B:71:0x01b8, B:61:0x018a), top: B:101:0x005a }] */
        /* JADX WARN: Code duplicated, block: B:69:0x01b3  */
        /* JADX WARN: Code duplicated, block: B:70:0x01b6  */
        /* JADX WARN: Code duplicated, block: B:78:0x01ff  */
        /* JADX WARN: Code duplicated, block: B:80:0x0205  */
        /* JADX WARN: Code duplicated, block: B:83:0x021c A[PHI: r0 r3 r6
          0x021c: PHI (r0v55 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r0v39 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v39 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v39 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v57 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:77:0x01fd, B:79:0x0203, B:81:0x0218, B:9:0x0041] A[DONT_GENERATE, DONT_INLINE]
          0x021c: PHI (r3v28 long) = (r3v23 long), (r3v23 long), (r3v23 long), (r3v29 long) binds: [B:77:0x01fd, B:79:0x0203, B:81:0x0218, B:9:0x0041] A[DONT_GENERATE, DONT_INLINE]
          0x021c: PHI (r6v19 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v8 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v8 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v8 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v21 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:77:0x01fd, B:79:0x0203, B:81:0x0218, B:9:0x0041] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:85:0x0220  */
        /* JADX WARN: Code duplicated, block: B:88:0x024d A[PHI: r0 r3 r6
          0x024d: PHI (r0v58 kotlin.jvm.internal.Ref$ObjectRef) = (r0v55 kotlin.jvm.internal.Ref$ObjectRef), (r0v60 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:86:0x024a, B:8:0x0032] A[DONT_GENERATE, DONT_INLINE]
          0x024d: PHI (r3v30 long) = (r3v28 long), (r3v31 long) binds: [B:86:0x024a, B:8:0x0032] A[DONT_GENERATE, DONT_INLINE]
          0x024d: PHI (r6v22 kotlin.jvm.internal.Ref$ObjectRef) = (r6v19 kotlin.jvm.internal.Ref$ObjectRef), (r6v24 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:86:0x024a, B:8:0x0032] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:91:0x026e A[PHI: r0 r3 r6
          0x026e: PHI (r0v61 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r0v55 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v58 kotlin.jvm.internal.Ref$ObjectRef)
          (r0v66 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:84:0x021e, B:89:0x026b, B:7:0x0023] A[DONT_GENERATE, DONT_INLINE]
          0x026e: PHI (r3v32 long) = (r3v28 long), (r3v30 long), (r3v34 long) binds: [B:84:0x021e, B:89:0x026b, B:7:0x0023] A[DONT_GENERATE, DONT_INLINE]
          0x026e: PHI (r6v25 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v19 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v22 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v29 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:84:0x021e, B:89:0x026b, B:7:0x0023] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code restructure failed: missing block: B:19:0x00a6, code lost:
        
            if (r8 == r2) goto L93;
         */
        /* JADX WARN: Code restructure failed: missing block: B:92:0x02a2, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass21.AnonymousClass2(r8, r17.$this_fetchChannels, r17.$shownCachePayload, r17.$headersToPassToFragment, r17.$listFragment, r17.$hasShownCachedData, r14, null), r17) == r2) goto L93;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v38, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 698
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass21.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$21$2, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$21$2", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<List<Channel>> $channels;
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(Ref.ObjectRef<List<Channel>> objectRef, MainActivity mainActivity, Ref.ObjectRef<LiveChannelCachePayload> objectRef2, HashMap<String, String> map, IListFragment iListFragment, Ref.BooleanRef booleanRef, Ref.ObjectRef<String> objectRef3, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$channels = objectRef;
                this.$this_fetchChannels = mainActivity;
                this.$shownCachePayload = objectRef2;
                this.$headersToPassToFragment = map;
                this.$listFragment = iListFragment;
                this.$hasShownCachedData = booleanRef;
                this.$errorMsg = objectRef3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$channels, this.$this_fetchChannels, this.$shownCachePayload, this.$headersToPassToFragment, this.$listFragment, this.$hasShownCachedData, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$channels.element != null) {
                    MainActivity mainActivity = this.$this_fetchChannels;
                    List<Channel> list = this.$channels.element;
                    Intrinsics.checkNotNull(list);
                    mainActivity.setAllChannels(list);
                    LiveChannelCachePayload liveChannelCachePayload = this.$shownCachePayload.element;
                    List<Channel> list2 = this.$channels.element;
                    Intrinsics.checkNotNull(list2);
                    if (MainActivityChannelFetchKt.shouldApplyLiveUiUpdate(liveChannelCachePayload, list2, this.$headersToPassToFragment)) {
                        IListFragment iListFragment = this.$listFragment;
                        List<Channel> list3 = this.$channels.element;
                        Intrinsics.checkNotNull(list3);
                        iListFragment.updateChannels(list3, this.$headersToPassToFragment);
                    } else {
                        Boxing.boxInt(Log.d("LIVE_CACHE", "HTML verisi cache ile aynı, UI yeniden çizilmedi."));
                    }
                } else if (!this.$hasShownCachedData.element) {
                    IListFragment iListFragment2 = this.$listFragment;
                    String str = this.$errorMsg.element;
                    if (str == null) {
                        str = "HTML hatası.";
                    }
                    iListFragment2.showError(str);
                }
                if (this.$hasShownCachedData.element) {
                    this.$listFragment.showRefreshIndicator(false);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$22, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$22", f = "MainActivityChannelFetch.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8}, l = {488, FrameMetricsAggregator.EVERY_DURATION, GlobalMediaRouter.CallbackHandler.MSG_PROVIDER_REMOVED, 517, 528, 560, 562, 567, 570}, m = "invokeSuspend", n = {"finalChannels", "errorMsg", "combinedCategoryMap", "finalChannels", "errorMsg", "combinedCategoryMap", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "liveCatUrl", "finalChannels", "errorMsg", "combinedCategoryMap", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "liveCategoriesJson", "liveCatUrl", "vodCatUrl", "finalChannels", "errorMsg", "combinedCategoryMap", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "liveCategoriesJson", "vodCategoriesJson", "liveCatUrl", "vodCatUrl", "seriesCatUrl", "finalChannels", "errorMsg", "combinedCategoryMap", HintConstants.AUTOFILL_HINT_USERNAME, HintConstants.AUTOFILL_HINT_PASSWORD, "serverUrl", "liveCategoriesJson", "vodCategoriesJson", "seriesCategoriesJson", "liveStreamsUrl", "liveStreamsSuccessful", "finalChannels", "errorMsg", "combinedCategoryMap", "liveStreamsJson", "elapsedTime", "finalChannels", "errorMsg", "combinedCategoryMap", "liveStreamsJson", "elapsedTime", "finalChannels", "errorMsg", "combinedCategoryMap", "liveStreamsJson", "elapsedTime", "finalChannels", "errorMsg", "combinedCategoryMap", "liveStreamsJson", "elapsedTime"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0"}, v = 1)
    static final class AnonymousClass22 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        final /* synthetic */ Map<String, String> $userEnteredHeaders;
        int I$0;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$10;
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
        AnonymousClass22(Ref.BooleanRef booleanRef, Ref.ObjectRef<LiveChannelCachePayload> objectRef, MainActivity mainActivity, Provider provider, IListFragment iListFragment, HashMap<String, String> map, Map<String, String> map2, long j, long j2, Continuation<? super AnonymousClass22> continuation) {
            super(2, continuation);
            this.$hasShownCachedData = booleanRef;
            this.$shownCachePayload = objectRef;
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$listFragment = iListFragment;
            this.$headersToPassToFragment = map;
            this.$userEnteredHeaders = map2;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass22(this.$hasShownCachedData, this.$shownCachePayload, this.$this_fetchChannels, this.$provider, this.$listFragment, this.$headersToPassToFragment, this.$userEnteredHeaders, this.$startTime, this.$MIN_LOADING_TIME, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass22) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:124:0x0446  */
        /* JADX WARN: Code duplicated, block: B:129:0x0463  */
        /* JADX WARN: Code duplicated, block: B:132:0x0468  */
        /* JADX WARN: Code duplicated, block: B:151:0x04be A[Catch: Exception -> 0x04df, TryCatch #13 {Exception -> 0x04df, blocks: (B:149:0x04b2, B:151:0x04be, B:156:0x04cb, B:158:0x04d6), top: B:219:0x0499 }] */
        /* JADX WARN: Code duplicated, block: B:156:0x04cb A[Catch: Exception -> 0x04df, TryCatch #13 {Exception -> 0x04df, blocks: (B:149:0x04b2, B:151:0x04be, B:156:0x04cb, B:158:0x04d6), top: B:219:0x0499 }] */
        /* JADX WARN: Code duplicated, block: B:158:0x04d6 A[Catch: Exception -> 0x04df, TRY_LEAVE, TryCatch #13 {Exception -> 0x04df, blocks: (B:149:0x04b2, B:151:0x04be, B:156:0x04cb, B:158:0x04d6), top: B:219:0x0499 }] */
        /* JADX WARN: Code duplicated, block: B:175:0x0537  */
        /* JADX WARN: Code duplicated, block: B:177:0x053d  */
        /* JADX WARN: Code duplicated, block: B:180:0x056c A[PHI: r0 r3 r5 r6 r7 r8
          0x056c: PHI (r0v140 java.lang.String) = (r0v167 java.lang.String), (r0v168 java.lang.String), (r0v169 java.lang.String), (r0v170 java.lang.String) binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]
          0x056c: PHI (r3v23 ??) = (r3v33 ??), (r3v34 ??), (r3v35 ??), (r3v24 ??) binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]
          0x056c: PHI (r5v45 java.util.Map<java.lang.String, java.lang.String>) = 
          (r5v41 java.util.Map<java.lang.String, java.lang.String>)
          (r5v41 java.util.Map<java.lang.String, java.lang.String>)
          (r5v41 java.util.Map<java.lang.String, java.lang.String>)
          (r5v47 java.util.Map<java.lang.String, java.lang.String>)
         binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]
          0x056c: PHI (r6v38 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v36 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v36 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v36 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v40 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]
          0x056c: PHI (r7v23 ??) = (r7v39 ??), (r7v40 ??), (r7v41 ??), (r7v42 ??) binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]
          0x056c: PHI (r8v47 long) = (r8v40 long), (r8v40 long), (r8v40 long), (r8v48 long) binds: [B:174:0x0535, B:176:0x053b, B:178:0x0568, B:9:0x0066] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:182:0x0570  */
        /* JADX WARN: Code duplicated, block: B:185:0x05b4 A[PHI: r0 r3 r5 r6 r7 r8
          0x05b4: PHI (r0v143 java.lang.String) = (r0v165 java.lang.String), (r0v166 java.lang.String) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]
          0x05b4: PHI (r3v25 ??) = (r3v32 ??), (r3v26 ??) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]
          0x05b4: PHI (r5v48 java.util.Map<java.lang.String, java.lang.String>) = (r5v45 java.util.Map<java.lang.String, java.lang.String>), (r5v50 java.util.Map<java.lang.String, java.lang.String>) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]
          0x05b4: PHI (r6v41 kotlin.jvm.internal.Ref$ObjectRef) = (r6v38 kotlin.jvm.internal.Ref$ObjectRef), (r6v43 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]
          0x05b4: PHI (r7v26 ??) = (r7v37 ??), (r7v38 ??) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]
          0x05b4: PHI (r8v49 long) = (r8v47 long), (r8v50 long) binds: [B:183:0x05b0, B:8:0x004d] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:188:0x05e1 A[PHI: r0 r3 r5 r6 r7 r8
          0x05e1: PHI (r0v146 java.lang.String) = (r0v162 java.lang.String), (r0v163 java.lang.String), (r0v164 java.lang.String) binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]
          0x05e1: PHI (r3v27 ??) = (r3v30 ??), (r3v31 ??), (r3v28 ??) binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]
          0x05e1: PHI (r5v51 java.util.Map<java.lang.String, java.lang.String>) = 
          (r5v45 java.util.Map<java.lang.String, java.lang.String>)
          (r5v48 java.util.Map<java.lang.String, java.lang.String>)
          (r5v54 java.util.Map<java.lang.String, java.lang.String>)
         binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]
          0x05e1: PHI (r6v44 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r6v38 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v41 kotlin.jvm.internal.Ref$ObjectRef)
          (r6v48 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]
          0x05e1: PHI (r7v29 ??) = (r7v34 ??), (r7v35 ??), (r7v36 ??) binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]
          0x05e1: PHI (r8v51 long) = (r8v47 long), (r8v49 long), (r8v55 long) binds: [B:181:0x056e, B:186:0x05de, B:7:0x0034] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:223:0x044d A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:245:0x049b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:43:0x021b  */
        /* JADX WARN: Code duplicated, block: B:44:0x0220  */
        /* JADX WARN: Code duplicated, block: B:47:0x022b  */
        /* JADX WARN: Code duplicated, block: B:48:0x022d  */
        /* JADX WARN: Code duplicated, block: B:59:0x02a5  */
        /* JADX WARN: Code duplicated, block: B:68:0x0301  */
        /* JADX WARN: Code duplicated, block: B:77:0x0363  */
        /* JADX WARN: Code restructure failed: missing block: B:189:0x0636, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass22.AnonymousClass1(r7, r28.$this_fetchChannels, r28.$shownCachePayload, r28.$headersToPassToFragment, r28.$listFragment, r28.$hasShownCachedData, r13, null), r28) == r4) goto L190;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v104, types: [T, java.util.List] */
        /* JADX WARN: Type inference failed for: r0v94, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r11v27 */
        /* JADX WARN: Type inference failed for: r11v31 */
        /* JADX WARN: Type inference failed for: r11v32 */
        /* JADX WARN: Type inference failed for: r11v37 */
        /* JADX WARN: Type inference failed for: r11v38 */
        /* JADX WARN: Type inference failed for: r11v40 */
        /* JADX WARN: Type inference failed for: r11v45 */
        /* JADX WARN: Type inference failed for: r3v11, types: [T] */
        /* JADX WARN: Type inference failed for: r3v12, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r3v13 */
        /* JADX WARN: Type inference failed for: r3v14 */
        /* JADX WARN: Type inference failed for: r3v15 */
        /* JADX WARN: Type inference failed for: r3v16 */
        /* JADX WARN: Type inference failed for: r3v17 */
        /* JADX WARN: Type inference failed for: r3v19 */
        /* JADX WARN: Type inference failed for: r3v20 */
        /* JADX WARN: Type inference failed for: r3v23, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r3v24 */
        /* JADX WARN: Type inference failed for: r3v25 */
        /* JADX WARN: Type inference failed for: r3v26 */
        /* JADX WARN: Type inference failed for: r3v27, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r3v28 */
        /* JADX WARN: Type inference failed for: r3v29 */
        /* JADX WARN: Type inference failed for: r3v30 */
        /* JADX WARN: Type inference failed for: r3v31 */
        /* JADX WARN: Type inference failed for: r3v32 */
        /* JADX WARN: Type inference failed for: r3v33 */
        /* JADX WARN: Type inference failed for: r3v34 */
        /* JADX WARN: Type inference failed for: r3v35 */
        /* JADX WARN: Type inference failed for: r3v37 */
        /* JADX WARN: Type inference failed for: r3v38 */
        /* JADX WARN: Type inference failed for: r3v39 */
        /* JADX WARN: Type inference failed for: r3v40 */
        /* JADX WARN: Type inference failed for: r3v41 */
        /* JADX WARN: Type inference failed for: r3v42 */
        /* JADX WARN: Type inference failed for: r3v43 */
        /* JADX WARN: Type inference failed for: r3v44 */
        /* JADX WARN: Type inference failed for: r3v8 */
        /* JADX WARN: Type inference failed for: r6v11 */
        /* JADX WARN: Type inference failed for: r6v12, types: [T] */
        /* JADX WARN: Type inference failed for: r6v49 */
        /* JADX WARN: Type inference failed for: r7v15, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r7v23, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r7v26, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r7v29, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r7v34 */
        /* JADX WARN: Type inference failed for: r7v35 */
        /* JADX WARN: Type inference failed for: r7v36 */
        /* JADX WARN: Type inference failed for: r7v37 */
        /* JADX WARN: Type inference failed for: r7v38 */
        /* JADX WARN: Type inference failed for: r7v39 */
        /* JADX WARN: Type inference failed for: r7v40 */
        /* JADX WARN: Type inference failed for: r7v41 */
        /* JADX WARN: Type inference failed for: r7v42 */
        /* JADX WARN: Type inference failed for: r7v48 */
        /* JADX WARN: Type inference failed for: r7v49 */
        /* JADX WARN: Type inference failed for: r7v50 */
        /* JADX WARN: Type inference failed for: r8v37 */
        /* JADX WARN: Type inference failed for: r8v41 */
        /* JADX WARN: Type inference failed for: r8v56 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r29) {
            /*
                Method dump skipped, instruction units count: 1620
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass22.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$22$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$22$1", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.ObjectRef<List<Channel>> $finalChannels;
            final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(Ref.ObjectRef<List<Channel>> objectRef, MainActivity mainActivity, Ref.ObjectRef<LiveChannelCachePayload> objectRef2, HashMap<String, String> map, IListFragment iListFragment, Ref.BooleanRef booleanRef, Ref.ObjectRef<String> objectRef3, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$finalChannels = objectRef;
                this.$this_fetchChannels = mainActivity;
                this.$shownCachePayload = objectRef2;
                this.$headersToPassToFragment = map;
                this.$listFragment = iListFragment;
                this.$hasShownCachedData = booleanRef;
                this.$errorMsg = objectRef3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$finalChannels, this.$this_fetchChannels, this.$shownCachePayload, this.$headersToPassToFragment, this.$listFragment, this.$hasShownCachedData, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$finalChannels.element != null) {
                    this.$this_fetchChannels.setAllChannels(this.$finalChannels.element);
                    if (MainActivityChannelFetchKt.shouldApplyLiveUiUpdate(this.$shownCachePayload.element, this.$finalChannels.element, this.$headersToPassToFragment)) {
                        this.$listFragment.updateChannels(this.$finalChannels.element, this.$headersToPassToFragment);
                    } else {
                        Boxing.boxInt(Log.d("LIVE_CACHE", "Xtream verisi cache ile aynı, UI yeniden çizilmedi."));
                    }
                } else if (!this.$hasShownCachedData.element) {
                    this.$listFragment.showError(this.$errorMsg.element);
                }
                if (this.$hasShownCachedData.element) {
                    this.$listFragment.showRefreshIndicator(false);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23", f = "MainActivityChannelFetch.kt", i = {0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 12, 12, 12, 12, 12, 12}, l = {595, 599, TypedValues.MotionType.TYPE_ANIMATE_CIRCLEANGLE_TO, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, TypedValues.MotionType.TYPE_QUANTIZE_INTERPOLATOR_ID, 617, 618, 632, 640, 645, ProgressIndicatorKt.SecondLineHeadDelay, 659, 661}, m = "invokeSuspend", n = {"cacheMaxAgeMs", "persistedCache", "cachedChannels", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "fresh", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "fresh", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "fresh", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "e", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "finalChannels", "errorMsg", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "finalChannels", "errorMsg", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "finalChannels", "errorMsg", "cacheMaxAgeMs", "persistedCache", "cachedChannels", "finalChannels", "errorMsg", "cacheMaxAgeMs", "elapsedTime", "persistedCache", "cachedChannels", "finalChannels", "errorMsg", "cacheMaxAgeMs", "elapsedTime"}, s = {"J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "J$1", "L$0", "L$1", "L$2", "L$3", "J$0", "J$1"}, v = 1)
    static final class AnonymousClass23 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass23(MainActivity mainActivity, Provider provider, HashMap<String, String> map, long j, long j2, IListFragment iListFragment, Continuation<? super AnonymousClass23> continuation) {
            super(2, continuation);
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$headersToPassToFragment = map;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
            this.$listFragment = iListFragment;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass23(this.$this_fetchChannels, this.$provider, this.$headersToPassToFragment, this.$startTime, this.$MIN_LOADING_TIME, this.$listFragment, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass23) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:111:0x03fe  */
        /* JADX WARN: Code duplicated, block: B:114:0x0423 A[PHI: r0 r3 r5 r7 r9 r10
          0x0423: PHI (r0v13 ??) = (r0v124 ??), (r0v125 ??), (r0v126 ??) binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]
          0x0423: PHI (r3v7 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r3v4 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v4 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v24 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]
          0x0423: PHI (r5v6 long) = (r5v4 long), (r5v4 long), (r5v28 long) binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]
          0x0423: PHI (r7v5 long) = (r7v3 long), (r7v3 long), (r7v44 long) binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]
          0x0423: PHI (r9v8 java.util.List<com.gunes.tv.Channel>) = 
          (r9v5 java.util.List<com.gunes.tv.Channel>)
          (r9v5 java.util.List<com.gunes.tv.Channel>)
          (r9v41 java.util.List<com.gunes.tv.Channel>)
         binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]
          0x0423: PHI (r10v7 com.gunes.tv.PersistedLiveChannelCache) = 
          (r10v5 com.gunes.tv.PersistedLiveChannelCache)
          (r10v5 com.gunes.tv.PersistedLiveChannelCache)
          (r10v20 com.gunes.tv.PersistedLiveChannelCache)
         binds: [B:110:0x03fc, B:112:0x0420, B:7:0x002b] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:47:0x015b  */
        /* JADX WARN: Code duplicated, block: B:59:0x01ba  */
        /* JADX WARN: Code duplicated, block: B:64:0x01ed A[Catch: Exception -> 0x0102, TRY_ENTER, TryCatch #4 {Exception -> 0x0102, blocks: (B:21:0x00bf, B:24:0x00d2, B:28:0x00e9, B:73:0x0246, B:31:0x00fb, B:67:0x020f, B:69:0x021b, B:64:0x01ed), top: B:121:0x000b }] */
        /* JADX WARN: Code duplicated, block: B:66:0x020d  */
        /* JADX WARN: Code duplicated, block: B:67:0x020f A[Catch: Exception -> 0x0102, PHI: r0 r5 r7 r8
          0x020f: PHI (r0v51 java.lang.Object) = (r0v39 java.lang.Object), (r0v61 java.lang.Object) binds: [B:65:0x020b, B:32:0x00fe] A[DONT_GENERATE, DONT_INLINE]
          0x020f: PHI (r5v15 long) = (r5v12 long), (r5v16 long) binds: [B:65:0x020b, B:32:0x00fe] A[DONT_GENERATE, DONT_INLINE]
          0x020f: PHI (r7v17 java.util.List<com.gunes.tv.Channel>) = (r7v12 java.util.List<com.gunes.tv.Channel>), (r7v19 java.util.List<com.gunes.tv.Channel>) binds: [B:65:0x020b, B:32:0x00fe] A[DONT_GENERATE, DONT_INLINE]
          0x020f: PHI (r8v16 com.gunes.tv.PersistedLiveChannelCache) = (r8v13 com.gunes.tv.PersistedLiveChannelCache), (r8v18 com.gunes.tv.PersistedLiveChannelCache) binds: [B:65:0x020b, B:32:0x00fe] A[DONT_GENERATE, DONT_INLINE], TryCatch #4 {Exception -> 0x0102, blocks: (B:21:0x00bf, B:24:0x00d2, B:28:0x00e9, B:73:0x0246, B:31:0x00fb, B:67:0x020f, B:69:0x021b, B:64:0x01ed), top: B:121:0x000b }] */
        /* JADX WARN: Code duplicated, block: B:69:0x021b A[Catch: Exception -> 0x0102, TryCatch #4 {Exception -> 0x0102, blocks: (B:21:0x00bf, B:24:0x00d2, B:28:0x00e9, B:73:0x0246, B:31:0x00fb, B:67:0x020f, B:69:0x021b, B:64:0x01ed), top: B:121:0x000b }] */
        /* JADX WARN: Code duplicated, block: B:71:0x0243  */
        /* JADX WARN: Code duplicated, block: B:72:0x0245  */
        /* JADX WARN: Code duplicated, block: B:76:0x026a  */
        /* JADX WARN: Code duplicated, block: B:87:0x02f8  */
        /* JADX WARN: Code duplicated, block: B:91:0x0333  */
        /* JADX WARN: Code duplicated, block: B:94:0x0340 A[Catch: Exception -> 0x03b5, TryCatch #3 {Exception -> 0x03b5, blocks: (B:92:0x0334, B:94:0x0340, B:95:0x034b), top: B:124:0x0334 }] */
        /* JADX WARN: Code duplicated, block: B:95:0x034b A[Catch: Exception -> 0x03b5, TRY_LEAVE, TryCatch #3 {Exception -> 0x03b5, blocks: (B:92:0x0334, B:94:0x0340, B:95:0x034b), top: B:124:0x0334 }] */
        /* JADX WARN: Code duplicated, block: B:98:0x0384  */
        /* JADX WARN: Code restructure failed: missing block: B:100:0x03b1, code lost:
        
            if (com.gunes.tv.UserM3uListManagerKt.syncManagedUserM3uListsForSourceProvider$default(r22.$this_fetchChannels, r22.$provider, (java.util.List) r7.element, null, r22, 4, null) == r2) goto L116;
         */
        /* JADX WARN: Code restructure failed: missing block: B:115:0x0464, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass23.AnonymousClass5(r12, r22.$this_fetchChannels, r22.$listFragment, r22.$headersToPassToFragment, r16, null), r22) == r2) goto L116;
         */
        /* JADX WARN: Code restructure failed: missing block: B:60:0x01e6, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass23.AnonymousClass2(r22.$listFragment, null), r22) == r2) goto L116;
         */
        /* JADX WARN: Code restructure failed: missing block: B:78:0x02a7, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass23.AnonymousClass3(r22.$this_fetchChannels, r17, r18, r22.$listFragment, r22.$headersToPassToFragment, null), r22) == r2) goto L116;
         */
        /* JADX WARN: Code restructure failed: missing block: B:83:0x02f1, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass23.AnonymousClass4(r22.$listFragment, null), r22) == r2) goto L116;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v10, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v11, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r0v12 */
        /* JADX WARN: Type inference failed for: r0v124 */
        /* JADX WARN: Type inference failed for: r0v125 */
        /* JADX WARN: Type inference failed for: r0v126 */
        /* JADX WARN: Type inference failed for: r0v127 */
        /* JADX WARN: Type inference failed for: r0v13 */
        /* JADX WARN: Type inference failed for: r0v84, types: [T] */
        /* JADX WARN: Type inference failed for: r0v96 */
        /* JADX WARN: Type inference failed for: r0v99 */
        /* JADX WARN: Type inference failed for: r16v0, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v10, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v13 */
        /* JADX WARN: Type inference failed for: r3v14, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v18, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r3v25 */
        /* JADX WARN: Type inference failed for: r3v26 */
        /* JADX WARN: Type inference failed for: r3v27 */
        /* JADX WARN: Type inference failed for: r3v28 */
        /* JADX WARN: Type inference failed for: r3v29 */
        /* JADX WARN: Type inference failed for: r3v3, types: [kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v30 */
        /* JADX WARN: Type inference failed for: r3v31 */
        /* JADX WARN: Type inference failed for: r3v5 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r23) {
            /*
                Method dump skipped, instruction units count: 1162
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass23.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$1", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<Channel> $cachedChannels;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ PersistedLiveChannelCache $persistedCache;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(MainActivity mainActivity, List<Channel> list, IListFragment iListFragment, PersistedLiveChannelCache persistedLiveChannelCache, HashMap<String, String> map, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$this_fetchChannels = mainActivity;
                this.$cachedChannels = list;
                this.$listFragment = iListFragment;
                this.$persistedCache = persistedLiveChannelCache;
                this.$headersToPassToFragment = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$this_fetchChannels, this.$cachedChannels, this.$listFragment, this.$persistedCache, this.$headersToPassToFragment, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$this_fetchChannels.setAllChannels(this.$cachedChannels);
                IListFragment iListFragment = this.$listFragment;
                List<Channel> list = this.$cachedChannels;
                HashMap<String, String> headers = this.$persistedCache.getPayload().getHeaders();
                if (headers == null) {
                    headers = this.$headersToPassToFragment;
                }
                iListFragment.updateChannels(list, headers);
                this.$listFragment.showRefreshIndicator(true);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$2, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$2", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ IListFragment $listFragment;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(IListFragment iListFragment, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$listFragment = iListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$listFragment, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$listFragment.showRefreshIndicator(false);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$3, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$3", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Integer>, Object> {
            final /* synthetic */ List<Channel> $cachedChannels;
            final /* synthetic */ List<Channel> $fresh;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(MainActivity mainActivity, List<Channel> list, List<Channel> list2, IListFragment iListFragment, HashMap<String, String> map, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$this_fetchChannels = mainActivity;
                this.$fresh = list;
                this.$cachedChannels = list2;
                this.$listFragment = iListFragment;
                this.$headersToPassToFragment = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.$this_fetchChannels, this.$fresh, this.$cachedChannels, this.$listFragment, this.$headersToPassToFragment, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Integer> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$this_fetchChannels.setAllChannels(this.$fresh);
                if (MainActivityChannelFetchKt.areChannelListsEquivalent(this.$cachedChannels, this.$fresh)) {
                    Boxing.boxInt(Log.d("MAC_STB", "Fresh veri cache ile aynı, UI yeniden çizilmedi."));
                } else {
                    this.$listFragment.updateChannels(this.$fresh, this.$headersToPassToFragment);
                }
                this.$listFragment.showRefreshIndicator(false);
                return Boxing.boxInt(Log.d("MAC_STB", "Arka plan güncelleme tamamlandı: " + this.$fresh.size() + " kanal"));
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$4, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$4", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ IListFragment $listFragment;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(IListFragment iListFragment, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.$listFragment = iListFragment;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.$listFragment, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$listFragment.showRefreshIndicator(false);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$5, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$23$5", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.ObjectRef<List<Channel>> $finalChannels;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(Ref.ObjectRef<List<Channel>> objectRef, MainActivity mainActivity, IListFragment iListFragment, HashMap<String, String> map, Ref.ObjectRef<String> objectRef2, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.$finalChannels = objectRef;
                this.$this_fetchChannels = mainActivity;
                this.$listFragment = iListFragment;
                this.$headersToPassToFragment = map;
                this.$errorMsg = objectRef2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.$finalChannels, this.$this_fetchChannels, this.$listFragment, this.$headersToPassToFragment, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$finalChannels.element != null) {
                    this.$this_fetchChannels.setAllChannels(this.$finalChannels.element);
                    this.$listFragment.updateChannels(this.$finalChannels.element, this.$headersToPassToFragment);
                } else {
                    this.$listFragment.showError(this.$errorMsg.element);
                }
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$24, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$24", f = "MainActivityChannelFetch.kt", i = {0, 0, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5}, l = {677, 686, 698, TypedValues.TransitionType.TYPE_DURATION, TypedValues.TransitionType.TYPE_INTERPOLATOR, 708}, m = "invokeSuspend", n = {"channels", "errorMsg", "channels", "errorMsg", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime", "channels", "errorMsg", "elapsedTime"}, s = {"L$0", "L$1", "L$0", "L$1", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0", "L$0", "L$1", "J$0"}, v = 1)
    static final class AnonymousClass24 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ long $MIN_LOADING_TIME;
        final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
        final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ Provider $provider;
        final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
        final /* synthetic */ long $startTime;
        final /* synthetic */ MainActivity $this_fetchChannels;
        final /* synthetic */ Map<String, String> $userEnteredHeaders;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass24(Ref.BooleanRef booleanRef, Ref.ObjectRef<LiveChannelCachePayload> objectRef, MainActivity mainActivity, Provider provider, IListFragment iListFragment, HashMap<String, String> map, Map<String, String> map2, long j, long j2, Continuation<? super AnonymousClass24> continuation) {
            super(2, continuation);
            this.$hasShownCachedData = booleanRef;
            this.$shownCachePayload = objectRef;
            this.$this_fetchChannels = mainActivity;
            this.$provider = provider;
            this.$listFragment = iListFragment;
            this.$headersToPassToFragment = map;
            this.$userEnteredHeaders = map2;
            this.$startTime = j;
            this.$MIN_LOADING_TIME = j2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass24(this.$hasShownCachedData, this.$shownCachePayload, this.$this_fetchChannels, this.$provider, this.$listFragment, this.$headersToPassToFragment, this.$userEnteredHeaders, this.$startTime, this.$MIN_LOADING_TIME, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass24) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:31:0x00de  */
        /* JADX WARN: Code duplicated, block: B:32:0x00e0 A[Catch: Exception -> 0x00f3, PHI: r0 r3 r5
          0x00e0: PHI (r0v21 java.lang.Object) = (r0v16 java.lang.Object), (r0v26 java.lang.Object) binds: [B:30:0x00dc, B:12:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x00e0: PHI (r3v11 kotlin.jvm.internal.Ref$ObjectRef) = (r3v21 kotlin.jvm.internal.Ref$ObjectRef), (r3v22 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:30:0x00dc, B:12:0x005c] A[DONT_GENERATE, DONT_INLINE]
          0x00e0: PHI (r5v12 kotlin.jvm.internal.Ref$ObjectRef) = (r5v8 kotlin.jvm.internal.Ref$ObjectRef), (r5v14 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:30:0x00dc, B:12:0x005c] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {Exception -> 0x00f3, blocks: (B:11:0x0059, B:32:0x00e0, B:34:0x00eb, B:35:0x00ee, B:29:0x00c0), top: B:59:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:34:0x00eb A[Catch: Exception -> 0x00f3, TryCatch #0 {Exception -> 0x00f3, blocks: (B:11:0x0059, B:32:0x00e0, B:34:0x00eb, B:35:0x00ee, B:29:0x00c0), top: B:59:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:35:0x00ee A[Catch: Exception -> 0x00f3, TRY_LEAVE, TryCatch #0 {Exception -> 0x00f3, blocks: (B:11:0x0059, B:32:0x00e0, B:34:0x00eb, B:35:0x00ee, B:29:0x00c0), top: B:59:0x000a }] */
        /* JADX WARN: Code duplicated, block: B:41:0x0131  */
        /* JADX WARN: Code duplicated, block: B:43:0x0137  */
        /* JADX WARN: Code duplicated, block: B:46:0x014e A[PHI: r0 r3 r5
          0x014e: PHI (r0v5 ??) = (r0v43 ??), (r0v44 ??), (r0v45 ??), (r0v46 ??) binds: [B:40:0x012f, B:42:0x0135, B:44:0x014a, B:9:0x0040] A[DONT_GENERATE, DONT_INLINE]
          0x014e: PHI (r3v3 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r3v2 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v2 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v2 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v15 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:40:0x012f, B:42:0x0135, B:44:0x014a, B:9:0x0040] A[DONT_GENERATE, DONT_INLINE]
          0x014e: PHI (r5v3 long) = (r5v2 long), (r5v2 long), (r5v2 long), (r5v15 long) binds: [B:40:0x012f, B:42:0x0135, B:44:0x014a, B:9:0x0040] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:48:0x0152  */
        /* JADX WARN: Code duplicated, block: B:51:0x017f A[PHI: r0 r3 r5
          0x017f: PHI (r0v6 ??) = (r0v41 ??), (r0v42 ??) binds: [B:49:0x017c, B:8:0x0031] A[DONT_GENERATE, DONT_INLINE]
          0x017f: PHI (r3v4 kotlin.jvm.internal.Ref$ObjectRef) = (r3v3 kotlin.jvm.internal.Ref$ObjectRef), (r3v17 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:49:0x017c, B:8:0x0031] A[DONT_GENERATE, DONT_INLINE]
          0x017f: PHI (r5v4 long) = (r5v3 long), (r5v16 long) binds: [B:49:0x017c, B:8:0x0031] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:54:0x01a0 A[PHI: r0 r3 r5
          0x01a0: PHI (r0v7 ??) = (r0v38 ??), (r0v39 ??), (r0v40 ??) binds: [B:47:0x0150, B:52:0x019d, B:7:0x0022] A[DONT_GENERATE, DONT_INLINE]
          0x01a0: PHI (r3v5 kotlin.jvm.internal.Ref$ObjectRef) = 
          (r3v3 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v4 kotlin.jvm.internal.Ref$ObjectRef)
          (r3v19 kotlin.jvm.internal.Ref$ObjectRef)
         binds: [B:47:0x0150, B:52:0x019d, B:7:0x0022] A[DONT_GENERATE, DONT_INLINE]
          0x01a0: PHI (r5v5 long) = (r5v3 long), (r5v4 long), (r5v17 long) binds: [B:47:0x0150, B:52:0x019d, B:7:0x0022] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code restructure failed: missing block: B:17:0x00a2, code lost:
        
            if (r7 == r2) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:55:0x01d4, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass24.AnonymousClass1(r8, r17.$this_fetchChannels, r17.$shownCachePayload, r17.$headersToPassToFragment, r17.$listFragment, r17.$hasShownCachedData, r14, null), r17) == r2) goto L56;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v22, types: [T, java.util.List] */
        /* JADX WARN: Type inference failed for: r0v3, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v38 */
        /* JADX WARN: Type inference failed for: r0v39 */
        /* JADX WARN: Type inference failed for: r0v4, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r0v40 */
        /* JADX WARN: Type inference failed for: r0v41 */
        /* JADX WARN: Type inference failed for: r0v42 */
        /* JADX WARN: Type inference failed for: r0v43 */
        /* JADX WARN: Type inference failed for: r0v44 */
        /* JADX WARN: Type inference failed for: r0v45 */
        /* JADX WARN: Type inference failed for: r0v46 */
        /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r0v6, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r0v7 */
        /* JADX WARN: Type inference failed for: r14v2, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r3v0 */
        /* JADX WARN: Type inference failed for: r3v1 */
        /* JADX WARN: Type inference failed for: r3v23 */
        /* JADX WARN: Type inference failed for: r3v24 */
        /* JADX WARN: Type inference failed for: r7v24 */
        /* JADX WARN: Type inference failed for: r7v25, types: [T] */
        /* JADX WARN: Type inference failed for: r7v30 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r18) {
            /*
                Method dump skipped, instruction units count: 492
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityChannelFetchKt.AnonymousClass24.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$24$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$fetchChannels$24$1", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<List<Channel>> $channels;
            final /* synthetic */ Ref.ObjectRef<String> $errorMsg;
            final /* synthetic */ Ref.BooleanRef $hasShownCachedData;
            final /* synthetic */ HashMap<String, String> $headersToPassToFragment;
            final /* synthetic */ IListFragment $listFragment;
            final /* synthetic */ Ref.ObjectRef<LiveChannelCachePayload> $shownCachePayload;
            final /* synthetic */ MainActivity $this_fetchChannels;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(Ref.ObjectRef<List<Channel>> objectRef, MainActivity mainActivity, Ref.ObjectRef<LiveChannelCachePayload> objectRef2, HashMap<String, String> map, IListFragment iListFragment, Ref.BooleanRef booleanRef, Ref.ObjectRef<String> objectRef3, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$channels = objectRef;
                this.$this_fetchChannels = mainActivity;
                this.$shownCachePayload = objectRef2;
                this.$headersToPassToFragment = map;
                this.$listFragment = iListFragment;
                this.$hasShownCachedData = booleanRef;
                this.$errorMsg = objectRef3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$channels, this.$this_fetchChannels, this.$shownCachePayload, this.$headersToPassToFragment, this.$listFragment, this.$hasShownCachedData, this.$errorMsg, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.$channels.element != null) {
                    MainActivity mainActivity = this.$this_fetchChannels;
                    List<Channel> list = this.$channels.element;
                    Intrinsics.checkNotNull(list);
                    mainActivity.setAllChannels(list);
                    LiveChannelCachePayload liveChannelCachePayload = this.$shownCachePayload.element;
                    List<Channel> list2 = this.$channels.element;
                    Intrinsics.checkNotNull(list2);
                    if (MainActivityChannelFetchKt.shouldApplyLiveUiUpdate(liveChannelCachePayload, list2, this.$headersToPassToFragment)) {
                        IListFragment iListFragment = this.$listFragment;
                        List<Channel> list3 = this.$channels.element;
                        Intrinsics.checkNotNull(list3);
                        iListFragment.updateChannels(list3, this.$headersToPassToFragment);
                    } else {
                        Boxing.boxInt(Log.d("LIVE_CACHE", "MediaHub verisi cache ile aynı, UI yeniden çizilmedi."));
                    }
                } else if (!this.$hasShownCachedData.element) {
                    IListFragment iListFragment2 = this.$listFragment;
                    String str = this.$errorMsg.element;
                    if (str == null) {
                        str = "MediaHub hatası.";
                    }
                    iListFragment2.showError(str);
                }
                if (this.$hasShownCachedData.element) {
                    this.$listFragment.showRefreshIndicator(false);
                }
                return Unit.INSTANCE;
            }
        }
    }

    public static final ConcurrentHashMap<String, LiveChannelCachePayload> getLIVE_CHANNEL_MEMORY_CACHE() {
        return LIVE_CHANNEL_MEMORY_CACHE;
    }

    private static final LiveChannelCachePayload parseLegacyLiveChannelCachePayload(Gson gson, String str) {
        Object objM11376constructorimpl;
        JsonElement jsonElement;
        List list;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(JsonParser.parseString(str).getAsJsonObject());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        HashMap map = null;
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        JsonObject jsonObject = (JsonObject) objM11376constructorimpl;
        if (jsonObject == null || (jsonElement = jsonObject.get("channels")) == null || (list = (List) gson.fromJson(jsonElement, LIVE_CHANNEL_LIST_TYPE)) == null) {
            return null;
        }
        List list2 = list;
        if (!(list2 instanceof Collection) || !list2.isEmpty()) {
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                if (!isValidLegacyCachedChannel((Channel) it.next())) {
                    return null;
                }
            }
        }
        JsonElement jsonElement2 = jsonObject.get("headers");
        if (jsonElement2 != null && !jsonElement2.isJsonNull()) {
            map = (HashMap) gson.fromJson(jsonElement2, LIVE_CHANNEL_HEADERS_TYPE);
        }
        return new LiveChannelCachePayload(list, map);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object invalidateLiveChannelCache(MainActivity mainActivity, String str, Continuation<? super Unit> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            LIVE_CHANNEL_MEMORY_CACHE.remove(str);
            anonymousClass1.L$0 = mainActivity;
            anonymousClass1.L$1 = str;
            anonymousClass1.label = 1;
            if (LiveChannelCacheStoreKt.deletePersistedLiveChannelCache(mainActivity, str, anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            str = (String) anonymousClass1.L$1;
            mainActivity = (MainActivity) anonymousClass1.L$0;
            ResultKt.throwOnFailure(obj);
        }
        liveChannelLegacyCacheFile(mainActivity, str).delete();
        macChannelLegacyCacheFile(mainActivity, str).delete();
        return Unit.INSTANCE;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x054f  */
    /* JADX WARN: Code duplicated, block: B:104:0x0561  */
    /* JADX WARN: Code duplicated, block: B:107:0x0573  */
    /* JADX WARN: Code duplicated, block: B:108:0x057d  */
    /* JADX WARN: Code duplicated, block: B:110:0x0581  */
    /* JADX WARN: Code duplicated, block: B:112:0x058e  */
    /* JADX WARN: Code duplicated, block: B:115:0x05a0  */
    /* JADX WARN: Code duplicated, block: B:118:0x05b2  */
    /* JADX WARN: Code duplicated, block: B:119:0x05bc  */
    /* JADX WARN: Code duplicated, block: B:121:0x05c0  */
    /* JADX WARN: Code duplicated, block: B:123:0x05cd  */
    /* JADX WARN: Code duplicated, block: B:126:0x05df  */
    /* JADX WARN: Code duplicated, block: B:129:0x05f1  */
    /* JADX WARN: Code duplicated, block: B:130:0x05fb  */
    /* JADX WARN: Code duplicated, block: B:132:0x05ff  */
    /* JADX WARN: Code duplicated, block: B:134:0x060c  */
    /* JADX WARN: Code duplicated, block: B:137:0x061e  */
    /* JADX WARN: Code duplicated, block: B:140:0x0630  */
    /* JADX WARN: Code duplicated, block: B:141:0x0639  */
    /* JADX WARN: Code duplicated, block: B:143:0x063d  */
    /* JADX WARN: Code duplicated, block: B:145:0x064a  */
    /* JADX WARN: Code duplicated, block: B:148:0x065c  */
    /* JADX WARN: Code duplicated, block: B:151:0x066e  */
    /* JADX WARN: Code duplicated, block: B:154:0x067f  */
    /* JADX WARN: Code duplicated, block: B:155:0x0681  */
    /* JADX WARN: Code duplicated, block: B:157:0x0684  */
    /* JADX WARN: Code duplicated, block: B:158:0x068c  */
    /* JADX WARN: Code duplicated, block: B:173:0x06cb  */
    /* JADX WARN: Code duplicated, block: B:176:0x06e3 A[Catch: all -> 0x08b6, TryCatch #13 {all -> 0x08b6, blocks: (B:174:0x06d9, B:176:0x06e3, B:177:0x06ef), top: B:580:0x06d9 }] */
    /* JADX WARN: Code duplicated, block: B:185:0x070e A[Catch: all -> 0x0730, TryCatch #7 {all -> 0x0730, blocks: (B:183:0x0705, B:185:0x070e, B:187:0x0716, B:190:0x071d, B:192:0x0725, B:208:0x0757), top: B:568:0x0705 }] */
    /* JADX WARN: Code duplicated, block: B:206:0x074b A[Catch: all -> 0x086b, TRY_LEAVE, TryCatch #34 {all -> 0x086b, blocks: (B:204:0x0745, B:206:0x074b, B:209:0x0762), top: B:621:0x0745 }] */
    /* JADX WARN: Code duplicated, block: B:208:0x0757 A[Catch: all -> 0x0730, TRY_ENTER, TRY_LEAVE, TryCatch #7 {all -> 0x0730, blocks: (B:183:0x0705, B:185:0x070e, B:187:0x0716, B:190:0x071d, B:192:0x0725, B:208:0x0757), top: B:568:0x0705 }] */
    /* JADX WARN: Code duplicated, block: B:217:0x0800  */
    /* JADX WARN: Code duplicated, block: B:232:0x0842  */
    /* JADX WARN: Code duplicated, block: B:235:0x0847 A[Catch: all -> 0x085b, TryCatch #27 {all -> 0x085b, blocks: (B:230:0x083c, B:233:0x0843, B:235:0x0847, B:241:0x0855), top: B:607:0x083c }] */
    /* JADX WARN: Code duplicated, block: B:237:0x0850  */
    /* JADX WARN: Code duplicated, block: B:238:0x0851  */
    /* JADX WARN: Code duplicated, block: B:240:0x0854  */
    /* JADX WARN: Code duplicated, block: B:241:0x0855 A[Catch: all -> 0x085b, TRY_LEAVE, TryCatch #27 {all -> 0x085b, blocks: (B:230:0x083c, B:233:0x0843, B:235:0x0847, B:241:0x0855), top: B:607:0x083c }] */
    /* JADX WARN: Code duplicated, block: B:247:0x0868  */
    /* JADX WARN: Code duplicated, block: B:250:0x0871  */
    /* JADX WARN: Code duplicated, block: B:256:0x089a  */
    /* JADX WARN: Code duplicated, block: B:257:0x089b  */
    /* JADX WARN: Code duplicated, block: B:259:0x089e A[Catch: all -> 0x08af, TRY_LEAVE, TryCatch #6 {all -> 0x08af, blocks: (B:253:0x087e, B:254:0x0891, B:259:0x089e), top: B:566:0x087e }] */
    /* JADX WARN: Code duplicated, block: B:261:0x08a9  */
    /* JADX WARN: Code duplicated, block: B:281:0x0903  */
    /* JADX WARN: Code duplicated, block: B:286:0x0929  */
    /* JADX WARN: Code duplicated, block: B:288:0x0935  */
    /* JADX WARN: Code duplicated, block: B:291:0x0944 A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:294:0x095a A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:298:0x09ad  */
    /* JADX WARN: Code duplicated, block: B:301:0x09c5  */
    /* JADX WARN: Code duplicated, block: B:304:0x09cb A[Catch: all -> 0x0a1a, TryCatch #49 {all -> 0x0a1a, blocks: (B:360:0x0b17, B:299:0x09b9, B:304:0x09cb, B:306:0x09d2, B:307:0x09da, B:308:0x09e6, B:310:0x09ec, B:311:0x0a02, B:315:0x0a11), top: B:562:0x0031 }] */
    /* JADX WARN: Code duplicated, block: B:306:0x09d2 A[Catch: all -> 0x0a1a, TryCatch #49 {all -> 0x0a1a, blocks: (B:360:0x0b17, B:299:0x09b9, B:304:0x09cb, B:306:0x09d2, B:307:0x09da, B:308:0x09e6, B:310:0x09ec, B:311:0x0a02, B:315:0x0a11), top: B:562:0x0031 }] */
    /* JADX WARN: Code duplicated, block: B:310:0x09ec A[Catch: all -> 0x0a1a, LOOP:0: B:308:0x09e6->B:310:0x09ec, LOOP_END, TryCatch #49 {all -> 0x0a1a, blocks: (B:360:0x0b17, B:299:0x09b9, B:304:0x09cb, B:306:0x09d2, B:307:0x09da, B:308:0x09e6, B:310:0x09ec, B:311:0x0a02, B:315:0x0a11), top: B:562:0x0031 }] */
    /* JADX WARN: Code duplicated, block: B:313:0x0a0f  */
    /* JADX WARN: Code duplicated, block: B:314:0x0a10  */
    /* JADX WARN: Code duplicated, block: B:324:0x0a30  */
    /* JADX WARN: Code duplicated, block: B:329:0x0a43 A[Catch: all -> 0x0ace, TRY_ENTER, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:331:0x0a59 A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:333:0x0a72 A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:335:0x0a7f A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:336:0x0a82 A[Catch: all -> 0x0ace, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:348:0x0aa2  */
    /* JADX WARN: Code duplicated, block: B:349:0x0aac A[Catch: all -> 0x0ace, TRY_LEAVE, TryCatch #19 {all -> 0x0ace, blocks: (B:287:0x092b, B:289:0x0937, B:291:0x0944, B:292:0x094d, B:294:0x095a, B:295:0x0963, B:329:0x0a43, B:331:0x0a59, B:333:0x0a72, B:335:0x0a7f, B:337:0x0a8a, B:340:0x0a96, B:346:0x0a9e, B:347:0x0aa1, B:336:0x0a82, B:349:0x0aac, B:338:0x0a8c, B:344:0x0a9c), top: B:592:0x0912, inners: #47, #50 }] */
    /* JADX WARN: Code duplicated, block: B:354:0x0ad1 A[Catch: all -> 0x0b58, TRY_ENTER, TRY_LEAVE, TryCatch #24 {all -> 0x0b58, blocks: (B:327:0x0a36, B:354:0x0ad1), top: B:601:0x0a36 }] */
    /* JADX WARN: Code duplicated, block: B:359:0x0b0c  */
    /* JADX WARN: Code duplicated, block: B:366:0x0b36  */
    /* JADX WARN: Code duplicated, block: B:368:0x0b39 A[Catch: all -> 0x0b32, TryCatch #8 {all -> 0x0b32, blocks: (B:363:0x0b1e, B:368:0x0b39, B:369:0x0b3e, B:374:0x0b4b), top: B:570:0x0b1e }] */
    /* JADX WARN: Code duplicated, block: B:371:0x0b47  */
    /* JADX WARN: Code duplicated, block: B:372:0x0b48  */
    /* JADX WARN: Code duplicated, block: B:374:0x0b4b A[Catch: all -> 0x0b32, TRY_LEAVE, TryCatch #8 {all -> 0x0b32, blocks: (B:363:0x0b1e, B:368:0x0b39, B:369:0x0b3e, B:374:0x0b4b), top: B:570:0x0b1e }] */
    /* JADX WARN: Code duplicated, block: B:376:0x0b53  */
    /* JADX WARN: Code duplicated, block: B:382:0x0b60  */
    /* JADX WARN: Code duplicated, block: B:385:0x0b66 A[Catch: all -> 0x0f18, TRY_LEAVE, TryCatch #44 {all -> 0x0f18, blocks: (B:383:0x0b62, B:385:0x0b66), top: B:638:0x0b62 }] */
    /* JADX WARN: Code duplicated, block: B:391:0x0be4  */
    /* JADX WARN: Code duplicated, block: B:404:0x0c69  */
    /* JADX WARN: Code duplicated, block: B:418:0x0cef  */
    /* JADX WARN: Code duplicated, block: B:419:0x0cf2  */
    /* JADX WARN: Code duplicated, block: B:429:0x0d91  */
    /* JADX WARN: Code duplicated, block: B:430:0x0d94  */
    /* JADX WARN: Code duplicated, block: B:433:0x0dbf  */
    /* JADX WARN: Code duplicated, block: B:434:0x0dc0  */
    /* JADX WARN: Code duplicated, block: B:436:0x0dc3 A[Catch: all -> 0x0dd4, TRY_LEAVE, TryCatch #22 {all -> 0x0dd4, blocks: (B:431:0x0d9e, B:436:0x0dc3), top: B:597:0x0d9e }] */
    /* JADX WARN: Code duplicated, block: B:438:0x0dce  */
    /* JADX WARN: Code duplicated, block: B:481:0x0e54  */
    /* JADX WARN: Code duplicated, block: B:484:0x0e59 A[Catch: all -> 0x0f16, TRY_LEAVE, TryCatch #42 {all -> 0x0f16, blocks: (B:482:0x0e55, B:484:0x0e59, B:498:0x0eaf, B:500:0x0eb3, B:512:0x0f10, B:513:0x0f15), top: B:635:0x0e55 }] */
    /* JADX WARN: Code duplicated, block: B:487:0x0e8b  */
    /* JADX WARN: Code duplicated, block: B:490:0x0ea0  */
    /* JADX WARN: Code duplicated, block: B:491:0x0ea1  */
    /* JADX WARN: Code duplicated, block: B:493:0x0ea4 A[Catch: all -> 0x0eac, TRY_LEAVE, TryCatch #3 {all -> 0x0eac, blocks: (B:504:0x0ef3, B:510:0x0f08, B:509:0x0f03, B:488:0x0e94, B:493:0x0ea4), top: B:562:0x0031 }] */
    /* JADX WARN: Code duplicated, block: B:495:0x0eaa A[PHI: r2 r3 r5 r6 r7 r8 r10 r13 r15 r17 r18 r21 r23
      0x0eaa: PHI (r2v113 com.gunes.tv.MainActivity) = 
      (r2v81 com.gunes.tv.MainActivity)
      (r2v107 com.gunes.tv.MainActivity)
      (r2v110 com.gunes.tv.MainActivity)
      (r2v114 com.gunes.tv.MainActivity)
     binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r3v72 ??) = (r3v36 ??), (r3v66 ??), (r3v68 ??), (r3v73 ??) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r5v67 com.gunes.tv.PersistedLiveChannelCache) = 
      (r5v30 com.gunes.tv.PersistedLiveChannelCache)
      (r5v62 com.gunes.tv.PersistedLiveChannelCache)
      (r5v64 com.gunes.tv.PersistedLiveChannelCache)
      (r5v68 com.gunes.tv.PersistedLiveChannelCache)
     binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r6v141 java.lang.Object) = (r6v92 java.lang.Object), (r6v134 java.lang.Object), (r6v137 java.lang.Object), (r6v142 java.lang.Object) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r7v81 boolean) = (r7v48 boolean), (r7v76 boolean), (r7v78 boolean), (r7v82 boolean) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r8v89 java.util.HashMap) = (r8v36 java.util.HashMap), (r8v70 java.util.HashMap), (r8v85 java.util.HashMap), (r8v90 java.util.HashMap) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r10v61 ??) = (r10v25 ??), (r10v56 ??), (r10v58 ??), (r10v62 ??) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r13v60 long) = (r13v36 long), (r13v55 long), (r13v57 long), (r13v61 long) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r15v72 ??) = (r15v33 ??), (r15v65 ??), (r15v68 ??), (r15v73 ??) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r17v89 ??) = (r17v48 ??), (r17v82 ??), (r17v85 ??), (r17v90 ??) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r18v74 ??) = (r18v35 ??), (r18v65 ??), (r18v69 ??), (r18v75 ??) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r21v51 java.lang.Object) = (r21v21 java.lang.Object), (r21v46 java.lang.Object), (r21v48 java.lang.Object), (r21v52 java.lang.Object) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]
      0x0eaa: PHI (r23v63 java.lang.String) = (r23v38 java.lang.String), (r23v58 java.lang.String), (r23v60 java.lang.String), (r23v64 java.lang.String) binds: [B:261:0x08a9, B:438:0x0dce, B:492:0x0ea2, B:508:0x0f01] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:498:0x0eaf A[Catch: all -> 0x0f16, TRY_ENTER, TryCatch #42 {all -> 0x0f16, blocks: (B:482:0x0e55, B:484:0x0e59, B:498:0x0eaf, B:500:0x0eb3, B:512:0x0f10, B:513:0x0f15), top: B:635:0x0e55 }] */
    /* JADX WARN: Code duplicated, block: B:500:0x0eb3 A[Catch: all -> 0x0f16, TRY_LEAVE, TryCatch #42 {all -> 0x0f16, blocks: (B:482:0x0e55, B:484:0x0e59, B:498:0x0eaf, B:500:0x0eb3, B:512:0x0f10, B:513:0x0f15), top: B:635:0x0e55 }] */
    /* JADX WARN: Code duplicated, block: B:503:0x0eea  */
    /* JADX WARN: Code duplicated, block: B:506:0x0eff  */
    /* JADX WARN: Code duplicated, block: B:507:0x0f00  */
    /* JADX WARN: Code duplicated, block: B:509:0x0f03 A[Catch: all -> 0x0eac, TryCatch #3 {all -> 0x0eac, blocks: (B:504:0x0ef3, B:510:0x0f08, B:509:0x0f03, B:488:0x0e94, B:493:0x0ea4), top: B:562:0x0031 }] */
    /* JADX WARN: Code duplicated, block: B:512:0x0f10 A[Catch: all -> 0x0f16, TRY_ENTER, TryCatch #42 {all -> 0x0f16, blocks: (B:482:0x0e55, B:484:0x0e59, B:498:0x0eaf, B:500:0x0eb3, B:512:0x0f10, B:513:0x0f15), top: B:635:0x0e55 }] */
    /* JADX WARN: Code duplicated, block: B:530:0x0f4c  */
    /* JADX WARN: Code duplicated, block: B:531:0x0f80  */
    /* JADX WARN: Code duplicated, block: B:534:0x0f8c  */
    /* JADX WARN: Code duplicated, block: B:537:0x0f92  */
    /* JADX WARN: Code duplicated, block: B:540:0x1011 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:541:0x1012  */
    /* JADX WARN: Code duplicated, block: B:543:0x101b  */
    /* JADX WARN: Code duplicated, block: B:548:0x102c  */
    /* JADX WARN: Code duplicated, block: B:551:0x1046  */
    /* JADX WARN: Code duplicated, block: B:552:0x104b  */
    /* JADX WARN: Code duplicated, block: B:554:0x104d  */
    /* JADX WARN: Code duplicated, block: B:556:0x0914 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:566:0x087e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:570:0x0b1e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:578:0x06f5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:601:0x0a36 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:617:0x0693 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:653:0x073f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:654:0x072b A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:658:0x072b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:662:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x042a  */
    /* JADX WARN: Code duplicated, block: B:68:0x0436  */
    /* JADX WARN: Code duplicated, block: B:70:0x043a  */
    /* JADX WARN: Code duplicated, block: B:71:0x0446  */
    /* JADX WARN: Code duplicated, block: B:76:0x0458  */
    /* JADX WARN: Code duplicated, block: B:79:0x0475  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:80:0x0477  */
    /* JADX WARN: Code duplicated, block: B:89:0x0505  */
    /* JADX WARN: Code duplicated, block: B:91:0x0512  */
    /* JADX WARN: Code duplicated, block: B:94:0x0524  */
    /* JADX WARN: Code duplicated, block: B:97:0x0536  */
    /* JADX WARN: Code duplicated, block: B:98:0x0540 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:99:0x0542  */
    /* JADX WARN: Instruction removed from duplicated block: B:530:0x0f4c, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:537:0x0f92, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 11, insn: 0x0294: MOVE (r7 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY]) = (r11 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY]), block:B:37:0x0291 */
    /* JADX WARN: Not initialized variable reg: 11, insn: 0x0322: MOVE (r5 I:??[OBJECT, ARRAY]) = (r11 I:??[OBJECT, ARRAY]), block:B:46:0x0319 */
    /* JADX WARN: Not initialized variable reg: 11, insn: 0x0a1c: MOVE (r5 I:??[OBJECT, ARRAY]) = (r11 I:??[OBJECT, ARRAY]), block:B:318:0x0a1b */
    /* JADX WARN: Not initialized variable reg: 16, insn: 0x0136: MOVE (r5 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:24:0x012d */
    /* JADX WARN: Not initialized variable reg: 18, insn: 0x0131: MOVE (r4 I:??[OBJECT, ARRAY]) = (r18 I:??[OBJECT, ARRAY]), block:B:24:0x012d */
    /* JADX WARN: Not initialized variable reg: 18, insn: 0x031d: MOVE (r4 I:??[OBJECT, ARRAY]) = (r18 I:??[OBJECT, ARRAY]), block:B:46:0x0319 */
    /* JADX WARN: Type inference failed for: r0v100 */
    /* JADX WARN: Type inference failed for: r0v112 */
    /* JADX WARN: Type inference failed for: r0v120 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14, types: [int] */
    /* JADX WARN: Type inference failed for: r0v146 */
    /* JADX WARN: Type inference failed for: r0v150 */
    /* JADX WARN: Type inference failed for: r0v158 */
    /* JADX WARN: Type inference failed for: r0v195 */
    /* JADX WARN: Type inference failed for: r0v248 */
    /* JADX WARN: Type inference failed for: r0v352 */
    /* JADX WARN: Type inference failed for: r0v36 */
    /* JADX WARN: Type inference failed for: r0v374 */
    /* JADX WARN: Type inference failed for: r0v41 */
    /* JADX WARN: Type inference failed for: r0v46 */
    /* JADX WARN: Type inference failed for: r0v51 */
    /* JADX WARN: Type inference failed for: r0v56 */
    /* JADX WARN: Type inference failed for: r0v74 */
    /* JADX WARN: Type inference failed for: r0v92 */
    /* JADX WARN: Type inference failed for: r0v96 */
    /* JADX WARN: Type inference failed for: r10v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v10, types: [int] */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r10v18 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v21 */
    /* JADX WARN: Type inference failed for: r10v22 */
    /* JADX WARN: Type inference failed for: r10v23 */
    /* JADX WARN: Type inference failed for: r10v25 */
    /* JADX WARN: Type inference failed for: r10v26 */
    /* JADX WARN: Type inference failed for: r10v29 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v34 */
    /* JADX WARN: Type inference failed for: r10v35 */
    /* JADX WARN: Type inference failed for: r10v36 */
    /* JADX WARN: Type inference failed for: r10v37 */
    /* JADX WARN: Type inference failed for: r10v38 */
    /* JADX WARN: Type inference failed for: r10v39 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r10v41 */
    /* JADX WARN: Type inference failed for: r10v42 */
    /* JADX WARN: Type inference failed for: r10v44, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v49 */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r10v51 */
    /* JADX WARN: Type inference failed for: r10v55 */
    /* JADX WARN: Type inference failed for: r10v56 */
    /* JADX WARN: Type inference failed for: r10v57 */
    /* JADX WARN: Type inference failed for: r10v58 */
    /* JADX WARN: Type inference failed for: r10v59 */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r10v60 */
    /* JADX WARN: Type inference failed for: r10v61 */
    /* JADX WARN: Type inference failed for: r10v62 */
    /* JADX WARN: Type inference failed for: r10v63 */
    /* JADX WARN: Type inference failed for: r10v7 */
    /* JADX WARN: Type inference failed for: r10v72 */
    /* JADX WARN: Type inference failed for: r10v73 */
    /* JADX WARN: Type inference failed for: r10v74 */
    /* JADX WARN: Type inference failed for: r10v75 */
    /* JADX WARN: Type inference failed for: r10v76 */
    /* JADX WARN: Type inference failed for: r10v77 */
    /* JADX WARN: Type inference failed for: r10v78 */
    /* JADX WARN: Type inference failed for: r10v79 */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r10v80 */
    /* JADX WARN: Type inference failed for: r10v81 */
    /* JADX WARN: Type inference failed for: r10v82 */
    /* JADX WARN: Type inference failed for: r10v83 */
    /* JADX WARN: Type inference failed for: r10v84 */
    /* JADX WARN: Type inference failed for: r10v85 */
    /* JADX WARN: Type inference failed for: r10v86, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r10v87 */
    /* JADX WARN: Type inference failed for: r10v88 */
    /* JADX WARN: Type inference failed for: r10v9 */
    /* JADX WARN: Type inference failed for: r11v117 */
    /* JADX WARN: Type inference failed for: r11v118 */
    /* JADX WARN: Type inference failed for: r11v119 */
    /* JADX WARN: Type inference failed for: r11v120 */
    /* JADX WARN: Type inference failed for: r11v121 */
    /* JADX WARN: Type inference failed for: r11v122 */
    /* JADX WARN: Type inference failed for: r11v123 */
    /* JADX WARN: Type inference failed for: r11v124 */
    /* JADX WARN: Type inference failed for: r11v125 */
    /* JADX WARN: Type inference failed for: r11v47 */
    /* JADX WARN: Type inference failed for: r11v50 */
    /* JADX WARN: Type inference failed for: r11v51 */
    /* JADX WARN: Type inference failed for: r11v52 */
    /* JADX WARN: Type inference failed for: r11v53 */
    /* JADX WARN: Type inference failed for: r11v54 */
    /* JADX WARN: Type inference failed for: r11v55 */
    /* JADX WARN: Type inference failed for: r11v56 */
    /* JADX WARN: Type inference failed for: r11v58 */
    /* JADX WARN: Type inference failed for: r11v59 */
    /* JADX WARN: Type inference failed for: r11v93 */
    /* JADX WARN: Type inference failed for: r12v3, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r15v14 */
    /* JADX WARN: Type inference failed for: r15v15 */
    /* JADX WARN: Type inference failed for: r15v16 */
    /* JADX WARN: Type inference failed for: r15v18 */
    /* JADX WARN: Type inference failed for: r15v19 */
    /* JADX WARN: Type inference failed for: r15v2 */
    /* JADX WARN: Type inference failed for: r15v20 */
    /* JADX WARN: Type inference failed for: r15v21 */
    /* JADX WARN: Type inference failed for: r15v23 */
    /* JADX WARN: Type inference failed for: r15v27 */
    /* JADX WARN: Type inference failed for: r15v28 */
    /* JADX WARN: Type inference failed for: r15v31 */
    /* JADX WARN: Type inference failed for: r15v32 */
    /* JADX WARN: Type inference failed for: r15v33 */
    /* JADX WARN: Type inference failed for: r15v34 */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v40 */
    /* JADX WARN: Type inference failed for: r15v41 */
    /* JADX WARN: Type inference failed for: r15v42 */
    /* JADX WARN: Type inference failed for: r15v43 */
    /* JADX WARN: Type inference failed for: r15v47 */
    /* JADX WARN: Type inference failed for: r15v5 */
    /* JADX WARN: Type inference failed for: r15v58 */
    /* JADX WARN: Type inference failed for: r15v6, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r15v61 */
    /* JADX WARN: Type inference failed for: r15v65 */
    /* JADX WARN: Type inference failed for: r15v68 */
    /* JADX WARN: Type inference failed for: r15v71 */
    /* JADX WARN: Type inference failed for: r15v72 */
    /* JADX WARN: Type inference failed for: r15v73 */
    /* JADX WARN: Type inference failed for: r15v76 */
    /* JADX WARN: Type inference failed for: r15v77 */
    /* JADX WARN: Type inference failed for: r15v78 */
    /* JADX WARN: Type inference failed for: r15v79 */
    /* JADX WARN: Type inference failed for: r15v80 */
    /* JADX WARN: Type inference failed for: r15v81 */
    /* JADX WARN: Type inference failed for: r15v82 */
    /* JADX WARN: Type inference failed for: r15v83 */
    /* JADX WARN: Type inference failed for: r15v84 */
    /* JADX WARN: Type inference failed for: r15v85 */
    /* JADX WARN: Type inference failed for: r15v86 */
    /* JADX WARN: Type inference failed for: r15v87 */
    /* JADX WARN: Type inference failed for: r15v88 */
    /* JADX WARN: Type inference failed for: r15v89 */
    /* JADX WARN: Type inference failed for: r15v9 */
    /* JADX WARN: Type inference failed for: r15v90 */
    /* JADX WARN: Type inference failed for: r15v91 */
    /* JADX WARN: Type inference failed for: r15v92 */
    /* JADX WARN: Type inference failed for: r15v93 */
    /* JADX WARN: Type inference failed for: r15v94 */
    /* JADX WARN: Type inference failed for: r15v95 */
    /* JADX WARN: Type inference failed for: r15v96 */
    /* JADX WARN: Type inference failed for: r15v97 */
    /* JADX WARN: Type inference failed for: r15v99 */
    /* JADX WARN: Type inference failed for: r17v100 */
    /* JADX WARN: Type inference failed for: r17v101 */
    /* JADX WARN: Type inference failed for: r17v102 */
    /* JADX WARN: Type inference failed for: r17v103 */
    /* JADX WARN: Type inference failed for: r17v104 */
    /* JADX WARN: Type inference failed for: r17v105 */
    /* JADX WARN: Type inference failed for: r17v106 */
    /* JADX WARN: Type inference failed for: r17v107 */
    /* JADX WARN: Type inference failed for: r17v109 */
    /* JADX WARN: Type inference failed for: r17v110 */
    /* JADX WARN: Type inference failed for: r17v111 */
    /* JADX WARN: Type inference failed for: r17v112 */
    /* JADX WARN: Type inference failed for: r17v113 */
    /* JADX WARN: Type inference failed for: r17v114 */
    /* JADX WARN: Type inference failed for: r17v115 */
    /* JADX WARN: Type inference failed for: r17v116 */
    /* JADX WARN: Type inference failed for: r17v117 */
    /* JADX WARN: Type inference failed for: r17v118 */
    /* JADX WARN: Type inference failed for: r17v119 */
    /* JADX WARN: Type inference failed for: r17v13 */
    /* JADX WARN: Type inference failed for: r17v19 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r17v20 */
    /* JADX WARN: Type inference failed for: r17v23 */
    /* JADX WARN: Type inference failed for: r17v25 */
    /* JADX WARN: Type inference failed for: r17v29 */
    /* JADX WARN: Type inference failed for: r17v30 */
    /* JADX WARN: Type inference failed for: r17v38 */
    /* JADX WARN: Type inference failed for: r17v4 */
    /* JADX WARN: Type inference failed for: r17v41 */
    /* JADX WARN: Type inference failed for: r17v44 */
    /* JADX WARN: Type inference failed for: r17v45 */
    /* JADX WARN: Type inference failed for: r17v46 */
    /* JADX WARN: Type inference failed for: r17v47 */
    /* JADX WARN: Type inference failed for: r17v48 */
    /* JADX WARN: Type inference failed for: r17v49 */
    /* JADX WARN: Type inference failed for: r17v5 */
    /* JADX WARN: Type inference failed for: r17v51 */
    /* JADX WARN: Type inference failed for: r17v52 */
    /* JADX WARN: Type inference failed for: r17v55 */
    /* JADX WARN: Type inference failed for: r17v56 */
    /* JADX WARN: Type inference failed for: r17v59 */
    /* JADX WARN: Type inference failed for: r17v6, types: [com.gunes.tv.Provider, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r17v60 */
    /* JADX WARN: Type inference failed for: r17v61 */
    /* JADX WARN: Type inference failed for: r17v62 */
    /* JADX WARN: Type inference failed for: r17v66 */
    /* JADX WARN: Type inference failed for: r17v78 */
    /* JADX WARN: Type inference failed for: r17v79 */
    /* JADX WARN: Type inference failed for: r17v82 */
    /* JADX WARN: Type inference failed for: r17v85 */
    /* JADX WARN: Type inference failed for: r17v88 */
    /* JADX WARN: Type inference failed for: r17v89 */
    /* JADX WARN: Type inference failed for: r17v90 */
    /* JADX WARN: Type inference failed for: r17v93 */
    /* JADX WARN: Type inference failed for: r17v94 */
    /* JADX WARN: Type inference failed for: r17v95 */
    /* JADX WARN: Type inference failed for: r17v96 */
    /* JADX WARN: Type inference failed for: r17v97 */
    /* JADX WARN: Type inference failed for: r17v98 */
    /* JADX WARN: Type inference failed for: r17v99 */
    /* JADX WARN: Type inference failed for: r18v10 */
    /* JADX WARN: Type inference failed for: r18v104 */
    /* JADX WARN: Type inference failed for: r18v105 */
    /* JADX WARN: Type inference failed for: r18v106 */
    /* JADX WARN: Type inference failed for: r18v107 */
    /* JADX WARN: Type inference failed for: r18v108 */
    /* JADX WARN: Type inference failed for: r18v109 */
    /* JADX WARN: Type inference failed for: r18v11 */
    /* JADX WARN: Type inference failed for: r18v110 */
    /* JADX WARN: Type inference failed for: r18v112 */
    /* JADX WARN: Type inference failed for: r18v113 */
    /* JADX WARN: Type inference failed for: r18v114 */
    /* JADX WARN: Type inference failed for: r18v115 */
    /* JADX WARN: Type inference failed for: r18v116 */
    /* JADX WARN: Type inference failed for: r18v18 */
    /* JADX WARN: Type inference failed for: r18v21 */
    /* JADX WARN: Type inference failed for: r18v32 */
    /* JADX WARN: Type inference failed for: r18v33 */
    /* JADX WARN: Type inference failed for: r18v34 */
    /* JADX WARN: Type inference failed for: r18v35 */
    /* JADX WARN: Type inference failed for: r18v36 */
    /* JADX WARN: Type inference failed for: r18v37 */
    /* JADX WARN: Type inference failed for: r18v40 */
    /* JADX WARN: Type inference failed for: r18v41 */
    /* JADX WARN: Type inference failed for: r18v46 */
    /* JADX WARN: Type inference failed for: r18v47 */
    /* JADX WARN: Type inference failed for: r18v48 */
    /* JADX WARN: Type inference failed for: r18v6 */
    /* JADX WARN: Type inference failed for: r18v65 */
    /* JADX WARN: Type inference failed for: r18v68 */
    /* JADX WARN: Type inference failed for: r18v69 */
    /* JADX WARN: Type inference failed for: r18v72 */
    /* JADX WARN: Type inference failed for: r18v73 */
    /* JADX WARN: Type inference failed for: r18v74 */
    /* JADX WARN: Type inference failed for: r18v75 */
    /* JADX WARN: Type inference failed for: r18v78 */
    /* JADX WARN: Type inference failed for: r18v79 */
    /* JADX WARN: Type inference failed for: r18v80 */
    /* JADX WARN: Type inference failed for: r18v81 */
    /* JADX WARN: Type inference failed for: r18v82 */
    /* JADX WARN: Type inference failed for: r18v83 */
    /* JADX WARN: Type inference failed for: r18v84 */
    /* JADX WARN: Type inference failed for: r18v85 */
    /* JADX WARN: Type inference failed for: r18v86 */
    /* JADX WARN: Type inference failed for: r18v87 */
    /* JADX WARN: Type inference failed for: r18v88 */
    /* JADX WARN: Type inference failed for: r18v89 */
    /* JADX WARN: Type inference failed for: r18v9 */
    /* JADX WARN: Type inference failed for: r18v90 */
    /* JADX WARN: Type inference failed for: r18v91 */
    /* JADX WARN: Type inference failed for: r18v92 */
    /* JADX WARN: Type inference failed for: r18v93 */
    /* JADX WARN: Type inference failed for: r18v94 */
    /* JADX WARN: Type inference failed for: r18v95 */
    /* JADX WARN: Type inference failed for: r18v96 */
    /* JADX WARN: Type inference failed for: r18v97 */
    /* JADX WARN: Type inference failed for: r18v98 */
    /* JADX WARN: Type inference failed for: r18v99 */
    /* JADX WARN: Type inference failed for: r1v108 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v24, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r1v31 */
    /* JADX WARN: Type inference failed for: r1v33 */
    /* JADX WARN: Type inference failed for: r1v51 */
    /* JADX WARN: Type inference failed for: r1v7, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r21v14 */
    /* JADX WARN: Type inference failed for: r21v61 */
    /* JADX WARN: Type inference failed for: r21v62 */
    /* JADX WARN: Type inference failed for: r21v66 */
    /* JADX WARN: Type inference failed for: r21v67 */
    /* JADX WARN: Type inference failed for: r21v68 */
    /* JADX WARN: Type inference failed for: r21v69 */
    /* JADX WARN: Type inference failed for: r21v7 */
    /* JADX WARN: Type inference failed for: r21v70 */
    /* JADX WARN: Type inference failed for: r21v71 */
    /* JADX WARN: Type inference failed for: r21v72 */
    /* JADX WARN: Type inference failed for: r21v73 */
    /* JADX WARN: Type inference failed for: r21v74 */
    /* JADX WARN: Type inference failed for: r21v75 */
    /* JADX WARN: Type inference failed for: r21v8 */
    /* JADX WARN: Type inference failed for: r21v9 */
    /* JADX WARN: Type inference failed for: r29v1 */
    /* JADX WARN: Type inference failed for: r2v102, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v105 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v35 */
    /* JADX WARN: Type inference failed for: r2v41 */
    /* JADX WARN: Type inference failed for: r2v48 */
    /* JADX WARN: Type inference failed for: r2v57 */
    /* JADX WARN: Type inference failed for: r2v65 */
    /* JADX WARN: Type inference failed for: r2v7, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v73 */
    /* JADX WARN: Type inference failed for: r2v9, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v95, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v97 */
    /* JADX WARN: Type inference failed for: r2v99 */
    /* JADX WARN: Type inference failed for: r3v0, types: [int] */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v100 */
    /* JADX WARN: Type inference failed for: r3v101 */
    /* JADX WARN: Type inference failed for: r3v102 */
    /* JADX WARN: Type inference failed for: r3v103 */
    /* JADX WARN: Type inference failed for: r3v104 */
    /* JADX WARN: Type inference failed for: r3v105 */
    /* JADX WARN: Type inference failed for: r3v106 */
    /* JADX WARN: Type inference failed for: r3v107 */
    /* JADX WARN: Type inference failed for: r3v108 */
    /* JADX WARN: Type inference failed for: r3v109 */
    /* JADX WARN: Type inference failed for: r3v11, types: [com.gunes.tv.MainActivity] */
    /* JADX WARN: Type inference failed for: r3v110 */
    /* JADX WARN: Type inference failed for: r3v111 */
    /* JADX WARN: Type inference failed for: r3v112 */
    /* JADX WARN: Type inference failed for: r3v113 */
    /* JADX WARN: Type inference failed for: r3v114 */
    /* JADX WARN: Type inference failed for: r3v115 */
    /* JADX WARN: Type inference failed for: r3v116 */
    /* JADX WARN: Type inference failed for: r3v117 */
    /* JADX WARN: Type inference failed for: r3v118 */
    /* JADX WARN: Type inference failed for: r3v119 */
    /* JADX WARN: Type inference failed for: r3v120 */
    /* JADX WARN: Type inference failed for: r3v121 */
    /* JADX WARN: Type inference failed for: r3v122 */
    /* JADX WARN: Type inference failed for: r3v123 */
    /* JADX WARN: Type inference failed for: r3v124 */
    /* JADX WARN: Type inference failed for: r3v125 */
    /* JADX WARN: Type inference failed for: r3v126 */
    /* JADX WARN: Type inference failed for: r3v127 */
    /* JADX WARN: Type inference failed for: r3v128 */
    /* JADX WARN: Type inference failed for: r3v13, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v14, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v15, types: [com.gunes.tv.Provider, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v16 */
    /* JADX WARN: Type inference failed for: r3v17 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19 */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v20 */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v25 */
    /* JADX WARN: Type inference failed for: r3v26 */
    /* JADX WARN: Type inference failed for: r3v27 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v31, types: [int] */
    /* JADX WARN: Type inference failed for: r3v33 */
    /* JADX WARN: Type inference failed for: r3v34 */
    /* JADX WARN: Type inference failed for: r3v35 */
    /* JADX WARN: Type inference failed for: r3v36 */
    /* JADX WARN: Type inference failed for: r3v37 */
    /* JADX WARN: Type inference failed for: r3v38 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v40 */
    /* JADX WARN: Type inference failed for: r3v42 */
    /* JADX WARN: Type inference failed for: r3v43 */
    /* JADX WARN: Type inference failed for: r3v44 */
    /* JADX WARN: Type inference failed for: r3v45 */
    /* JADX WARN: Type inference failed for: r3v47 */
    /* JADX WARN: Type inference failed for: r3v48 */
    /* JADX WARN: Type inference failed for: r3v49 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v57 */
    /* JADX WARN: Type inference failed for: r3v58 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v61, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r3v62 */
    /* JADX WARN: Type inference failed for: r3v63 */
    /* JADX WARN: Type inference failed for: r3v65 */
    /* JADX WARN: Type inference failed for: r3v66 */
    /* JADX WARN: Type inference failed for: r3v68 */
    /* JADX WARN: Type inference failed for: r3v70 */
    /* JADX WARN: Type inference failed for: r3v72 */
    /* JADX WARN: Type inference failed for: r3v73 */
    /* JADX WARN: Type inference failed for: r3v79 */
    /* JADX WARN: Type inference failed for: r3v80 */
    /* JADX WARN: Type inference failed for: r3v81 */
    /* JADX WARN: Type inference failed for: r3v82 */
    /* JADX WARN: Type inference failed for: r3v83 */
    /* JADX WARN: Type inference failed for: r3v84 */
    /* JADX WARN: Type inference failed for: r3v85 */
    /* JADX WARN: Type inference failed for: r3v86 */
    /* JADX WARN: Type inference failed for: r3v87 */
    /* JADX WARN: Type inference failed for: r3v88 */
    /* JADX WARN: Type inference failed for: r3v89 */
    /* JADX WARN: Type inference failed for: r3v9 */
    /* JADX WARN: Type inference failed for: r3v90 */
    /* JADX WARN: Type inference failed for: r3v91 */
    /* JADX WARN: Type inference failed for: r3v92 */
    /* JADX WARN: Type inference failed for: r3v93 */
    /* JADX WARN: Type inference failed for: r3v94 */
    /* JADX WARN: Type inference failed for: r3v95 */
    /* JADX WARN: Type inference failed for: r3v96 */
    /* JADX WARN: Type inference failed for: r3v97 */
    /* JADX WARN: Type inference failed for: r3v98 */
    /* JADX WARN: Type inference failed for: r3v99 */
    /* JADX WARN: Type inference failed for: r40v0, types: [com.gunes.tv.Provider] */
    /* JADX WARN: Type inference failed for: r40v10 */
    /* JADX WARN: Type inference failed for: r40v14 */
    /* JADX WARN: Type inference failed for: r40v16 */
    /* JADX WARN: Type inference failed for: r40v17 */
    /* JADX WARN: Type inference failed for: r40v18 */
    /* JADX WARN: Type inference failed for: r40v26 */
    /* JADX WARN: Type inference failed for: r40v4 */
    /* JADX WARN: Type inference failed for: r40v5 */
    /* JADX WARN: Type inference failed for: r40v6 */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r5v17 */
    /* JADX WARN: Type inference failed for: r5v20 */
    /* JADX WARN: Type inference failed for: r5v22 */
    /* JADX WARN: Type inference failed for: r5v23 */
    /* JADX WARN: Type inference failed for: r5v27 */
    /* JADX WARN: Type inference failed for: r5v29 */
    /* JADX WARN: Type inference failed for: r5v31 */
    /* JADX WARN: Type inference failed for: r5v32 */
    /* JADX WARN: Type inference failed for: r5v33 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v50, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v51 */
    /* JADX WARN: Type inference failed for: r5v53 */
    /* JADX WARN: Type inference failed for: r5v55 */
    /* JADX WARN: Type inference failed for: r5v59 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v61 */
    /* JADX WARN: Type inference failed for: r5v63 */
    /* JADX WARN: Type inference failed for: r5v66 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v71 */
    /* JADX WARN: Type inference failed for: r5v72 */
    /* JADX WARN: Type inference failed for: r5v73 */
    /* JADX WARN: Type inference failed for: r5v74 */
    /* JADX WARN: Type inference failed for: r5v75 */
    /* JADX WARN: Type inference failed for: r5v76 */
    /* JADX WARN: Type inference failed for: r5v78 */
    /* JADX WARN: Type inference failed for: r5v79 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r5v80 */
    /* JADX WARN: Type inference failed for: r5v81 */
    /* JADX WARN: Type inference failed for: r5v82 */
    /* JADX WARN: Type inference failed for: r5v83, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v84, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v88 */
    /* JADX WARN: Type inference failed for: r5v9 */
    /* JADX WARN: Type inference failed for: r5v90, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v91, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v93, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v96, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r5v97, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v101 */
    /* JADX WARN: Type inference failed for: r6v113 */
    /* JADX WARN: Type inference failed for: r6v117 */
    /* JADX WARN: Type inference failed for: r6v119, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v124 */
    /* JADX WARN: Type inference failed for: r6v160 */
    /* JADX WARN: Type inference failed for: r6v167 */
    /* JADX WARN: Type inference failed for: r6v42 */
    /* JADX WARN: Type inference failed for: r6v61 */
    /* JADX WARN: Type inference failed for: r6v64 */
    /* JADX WARN: Type inference failed for: r6v67 */
    /* JADX WARN: Type inference failed for: r6v70 */
    /* JADX WARN: Type inference failed for: r6v73 */
    /* JADX WARN: Type inference failed for: r6v81 */
    /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r7v100 */
    /* JADX WARN: Type inference failed for: r7v101 */
    /* JADX WARN: Type inference failed for: r7v102 */
    /* JADX WARN: Type inference failed for: r7v103 */
    /* JADX WARN: Type inference failed for: r7v104 */
    /* JADX WARN: Type inference failed for: r7v105 */
    /* JADX WARN: Type inference failed for: r7v106 */
    /* JADX WARN: Type inference failed for: r7v114 */
    /* JADX WARN: Type inference failed for: r7v115 */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v130 */
    /* JADX WARN: Type inference failed for: r7v131 */
    /* JADX WARN: Type inference failed for: r7v132 */
    /* JADX WARN: Type inference failed for: r7v133 */
    /* JADX WARN: Type inference failed for: r7v134 */
    /* JADX WARN: Type inference failed for: r7v14 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v23 */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v30 */
    /* JADX WARN: Type inference failed for: r7v31 */
    /* JADX WARN: Type inference failed for: r7v32 */
    /* JADX WARN: Type inference failed for: r7v33, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v39, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r7v72 */
    /* JADX WARN: Type inference failed for: r7v8, types: [boolean] */
    /* JADX WARN: Type inference failed for: r7v80 */
    /* JADX WARN: Type inference failed for: r7v88 */
    /* JADX WARN: Type inference failed for: r7v89 */
    /* JADX WARN: Type inference failed for: r7v90 */
    /* JADX WARN: Type inference failed for: r7v91 */
    /* JADX WARN: Type inference failed for: r7v92 */
    /* JADX WARN: Type inference failed for: r7v93 */
    /* JADX WARN: Type inference failed for: r7v94 */
    /* JADX WARN: Type inference failed for: r7v95 */
    /* JADX WARN: Type inference failed for: r7v98 */
    /* JADX WARN: Type inference failed for: r7v99 */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v100 */
    /* JADX WARN: Type inference failed for: r8v101 */
    /* JADX WARN: Type inference failed for: r8v102 */
    /* JADX WARN: Type inference failed for: r8v103 */
    /* JADX WARN: Type inference failed for: r8v104 */
    /* JADX WARN: Type inference failed for: r8v105 */
    /* JADX WARN: Type inference failed for: r8v106 */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v110 */
    /* JADX WARN: Type inference failed for: r8v111 */
    /* JADX WARN: Type inference failed for: r8v112 */
    /* JADX WARN: Type inference failed for: r8v113 */
    /* JADX WARN: Type inference failed for: r8v114 */
    /* JADX WARN: Type inference failed for: r8v115 */
    /* JADX WARN: Type inference failed for: r8v116 */
    /* JADX WARN: Type inference failed for: r8v118 */
    /* JADX WARN: Type inference failed for: r8v12, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v123 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v14 */
    /* JADX WARN: Type inference failed for: r8v16 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v30 */
    /* JADX WARN: Type inference failed for: r8v33 */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v63 */
    /* JADX WARN: Type inference failed for: r8v7 */
    /* JADX WARN: Type inference failed for: r8v8, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r8v88 */
    /* JADX WARN: Type inference failed for: r8v93 */
    /* JADX WARN: Type inference failed for: r8v94 */
    /* JADX WARN: Type inference failed for: r8v96 */
    /* JADX WARN: Type inference failed for: r8v97 */
    /* JADX WARN: Type inference failed for: r8v99 */
    public static final Object loadChannelsForManagedSync(MainActivity mainActivity, Provider provider, long j, boolean z, Continuation<? super LiveChannelCachePayload> continuation) {
        C06021 c06021;
        Object obj;
        MainActivity mainActivity2;
        MainActivity mainActivity3;
        ?? r10;
        PersistedLiveChannelCache persistedLiveChannelCache;
        PersistedLiveChannelCache persistedLiveChannelCache2;
        boolean z2;
        boolean z3;
        MainActivity mainActivity4;
        PersistedLiveChannelCache persistedLiveChannelCache3;
        ?? r7;
        ?? r3;
        Object obj2;
        String str;
        Object obj3;
        ?? r18;
        ?? r17;
        ?? r15;
        long j2;
        Object obj4;
        Object obj5;
        ?? r4;
        ?? r16;
        ?? r19;
        ?? r21;
        ?? r11;
        ?? r8;
        ?? r110;
        ?? r5;
        String str2;
        ?? r9;
        ?? r6;
        Object objM11376constructorimpl;
        ?? r0;
        Object obj6;
        String str3;
        ?? r22;
        ?? r111;
        ?? r112;
        ?? r113;
        ?? r12;
        ?? r13;
        ?? r14;
        Object obj7;
        ?? r20;
        Throwable thM11379exceptionOrNullimpl;
        ?? r23;
        LiveChannelCachePayload liveChannelCachePayload;
        int size;
        LiveChannelCachePayload payload;
        List<Channel> channels;
        String id;
        List<Channel> channels2;
        Object obj8;
        HashMap<String, String> headers;
        long j3;
        MainActivity mainActivity5;
        Object obj9;
        boolean z4;
        ?? r24;
        PersistedLiveChannelCache persistedLiveChannelCache4;
        boolean z5;
        boolean zIsFile;
        ?? r25;
        Object obj10;
        long j4;
        boolean z6;
        HashMap map;
        String userAgent;
        String referer;
        String origin;
        String userAgent2;
        String referer2;
        String origin2;
        String userAgent3;
        String referer3;
        String origin3;
        String userAgent4;
        String referer4;
        String origin4;
        String userAgent5;
        String referer5;
        String origin5;
        HashMap map2;
        HashMap map3;
        ?? r26;
        String str4;
        Object obj11;
        Object obj12;
        PersistedLiveChannelCache persistedLiveChannelCache5;
        Object obj13;
        boolean z7;
        String str5;
        Object obj14;
        Object obj15;
        boolean z8;
        ?? r27;
        Object obj16;
        PersistedLiveChannelCache persistedLiveChannelCache6;
        PersistedLiveChannelCache persistedLiveChannelCache7;
        boolean z9;
        long j5;
        String str6;
        ?? r114;
        boolean z10;
        boolean z11;
        Object serviceProviderJson;
        Object obj17;
        Object obj18;
        boolean z12;
        ?? r1;
        ?? r28;
        HashMap map4;
        MainActivity mainActivity6;
        PersistedLiveChannelCache persistedLiveChannelCache8;
        int i;
        Object obj19;
        HashMap map5;
        String userAgent6;
        String referer6;
        String origin6;
        Object m3u8;
        boolean z13;
        ?? r115;
        PersistedLiveChannelCache persistedLiveChannelCache9;
        ?? r29;
        int i2;
        HashMap map6;
        MainActivity mainActivity7;
        HashMap map7;
        Object obj20;
        ?? r30;
        Object objExecuteCronetRequest;
        ?? r116;
        PersistedLiveChannelCache persistedLiveChannelCache10;
        ?? r31;
        int i3;
        HashMap map8;
        MainActivity mainActivity8;
        ?? r117;
        boolean z14;
        String text$default;
        String str7;
        InputStream inputStreamOpenInputStream;
        Reader inputStreamReader;
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        Object objFetchChannels;
        ?? r118;
        ?? r32;
        HashMap map9;
        MainActivity mainActivity9;
        ?? r119;
        boolean z15;
        Object objFetchMacStbChannels;
        String username;
        String password;
        String serverUrl;
        String str8;
        String str9;
        Object objExecuteCronetRequest2;
        Object obj21;
        Object obj22;
        ?? r2;
        Object obj23;
        ?? r33;
        HashMap map10;
        int i4;
        String str10;
        int i5;
        String str11;
        PersistedLiveChannelCache persistedLiveChannelCache11;
        ?? r34;
        boolean z16;
        String str12;
        MainActivity mainActivity10;
        String userAgent7;
        String referer7;
        String origin7;
        MainActivity mainActivity11;
        ?? r120;
        Object obj24;
        HashMap map11;
        Object obj25;
        String str13;
        String str14;
        Object obj26;
        Object obj27;
        String str15;
        String str16;
        Object obj28;
        MainActivity mainActivity12;
        List<Channel> channels3;
        List<IptvnatorPlaylistEntry> iptvnatorBackup;
        Iterator it;
        String str17;
        Object obj29;
        Object next;
        String str18;
        Object obj30;
        IptvnatorPlaylistEntry iptvnatorPlaylistEntry;
        String title;
        ?? r40;
        HashMap map12;
        HashMap map13;
        IptvnatorPlaylistEntry iptvnatorPlaylistEntry2;
        ?? r121;
        String str19;
        ?? r41;
        Object obj31;
        HashMap map14;
        HashMap map15;
        MainActivity mainActivity13;
        PersistedLiveChannelCache persistedLiveChannelCache12;
        ?? r35;
        IptvnatorPlaylistEntry iptvnatorPlaylistEntry3;
        String portalUrl;
        String macAddress;
        String str20;
        Object obj32;
        ?? r122;
        ?? r123;
        boolean z17;
        Object obj33;
        MainActivity mainActivity14;
        ?? r36;
        Object objM11376constructorimpl2;
        String str21;
        Object obj34;
        MainActivity mainActivity15;
        ?? r124;
        ?? r125;
        ?? r126;
        boolean z18;
        Object obj35;
        HashMap map16;
        ?? r37;
        HashMap map17;
        String str22;
        Object obj36;
        ?? r127;
        ?? r128;
        Object obj37;
        ?? r129;
        PersistedLiveChannelCache persistedLiveChannelCache13;
        LiveChannelCachePayload liveChannelCachePayload2;
        HashMap map18;
        HashMap map19;
        String str23;
        Object obj38;
        ?? r130;
        ?? r131;
        boolean z19;
        Object obj39;
        ?? r38;
        String str24;
        Object obj40;
        Object obj41;
        Object obj42;
        M3u8Data m3u8Data;
        HashMap map20;
        ?? r132;
        PersistedLiveChannelCache persistedLiveChannelCache14;
        ?? r133;
        PersistedLiveChannelCache persistedLiveChannelCache15;
        String str25;
        Object obj43;
        ?? r134;
        ?? r135;
        ?? r136;
        HashMap map21;
        boolean z20;
        Object obj44;
        ?? r39;
        MainActivity mainActivity16;
        String str26;
        Object obj45;
        ?? r137;
        ?? r138;
        ?? r139;
        HashMap map22;
        boolean z21;
        Object obj46;
        ?? r42;
        MainActivity mainActivity17;
        HashMap map23;
        boolean z22;
        ?? r43;
        PersistedLiveChannelCache persistedLiveChannelCache16;
        Object obj47;
        ?? r44;
        MainActivity mainActivity18;
        List<Channel> htmlChannels;
        String str27;
        Object obj48;
        Object obj49;
        Object obj50;
        Object obj51;
        String str28;
        Object obj52;
        Object obj53;
        MainActivity mainActivity19;
        int i6;
        Object obj54;
        ?? r45;
        String str29;
        boolean z23;
        boolean z24;
        String str30;
        String str31;
        String str32;
        boolean z25;
        MainActivity mainActivity20;
        int i7;
        Object objExecuteCronetRequest3;
        Object obj55;
        Object obj56;
        int i8;
        Object obj57;
        PersistedLiveChannelCache persistedLiveChannelCache17;
        String str33;
        MainActivity mainActivity21;
        ?? r46;
        MainActivity mainActivity22;
        ?? r140;
        HashMap map24;
        int i9;
        String str34;
        Object obj58;
        Object obj59;
        boolean z26;
        int i10;
        int i11;
        Object obj60;
        int i12;
        boolean z27;
        String str35;
        boolean z28;
        String str36;
        String str37;
        String str38;
        MainActivity mainActivity23;
        int i13;
        Object objExecuteCronetRequest4;
        Object obj61;
        Object obj62;
        int i14;
        HashMap map25;
        Object obj63;
        boolean z29;
        String str39;
        PersistedLiveChannelCache persistedLiveChannelCache18;
        ?? r47;
        String str40;
        String str41;
        MainActivity mainActivity24;
        ?? r48;
        int i15;
        String str42;
        Object obj64;
        Object obj65;
        int i16;
        int i17;
        int i18;
        Map<String, String> xtreamCategories;
        int i19;
        Object objExecuteCronetRequest5;
        Object obj66;
        Map<String, String> map26;
        PersistedLiveChannelCache persistedLiveChannelCache19;
        int i20;
        Object obj67;
        MainActivity mainActivity25;
        List<Channel> xtreamAllStreams;
        List list;
        List list2;
        if (continuation instanceof C06021) {
            c06021 = (C06021) continuation;
            if ((c06021.label & Integer.MIN_VALUE) != 0) {
                c06021.label -= Integer.MIN_VALUE;
            } else {
                c06021 = new C06021(continuation);
            }
        } else {
            c06021 = new C06021(continuation);
        }
        C06021 c06022 = c06021;
        Object objFetchMacStbChannels2 = c06022.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        ?? r49 = c06022.label;
        String str43 = " providerId=";
        ?? r50 = " channels=";
        Object obj68 = "&password=";
        ?? r51 = "/player_api.php?username=";
        ?? r52 = 1;
         = 1;
        int i21 = 1;
        ?? r53 = 1;
        r52 = 1;
        ?? r141 = "USER_M3U_SYNC";
        try {
            try {
                try {
                    try {
                        try {
                            switch (r49) {
                                case 0:
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    String id2 = provider.getId();
                                    c06022.L$0 = mainActivity;
                                    ?? r54 = provider;
                                    c06022.L$1 = r54;
                                    j3 = j;
                                    c06022.J$0 = j3;
                                    c06022.Z$0 = z;
                                    c06022.label = 1;
                                    Object persistedLiveChannelCache20 = LiveChannelCacheStoreKt.readPersistedLiveChannelCache(mainActivity, id2, c06022);
                                    if (persistedLiveChannelCache20 == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    mainActivity5 = mainActivity;
                                    obj9 = persistedLiveChannelCache20;
                                    z4 = z;
                                    r24 = r54;
                                    persistedLiveChannelCache4 = (PersistedLiveChannelCache) obj9;
                                    z5 = r24 instanceof Provider.M3u8;
                                    if (z5) {
                                        zIsFile = ((Provider.M3u8) r24).getM3u8Provider().isFile();
                                    } else if (r24 instanceof Provider.Html) {
                                        zIsFile = ((Provider.Html) r24).getHtmlProvider().isFile();
                                    } else {
                                        zIsFile = false;
                                    }
                                    r25 = (persistedLiveChannelCache4 != null || System.currentTimeMillis() - persistedLiveChannelCache4.getUpdatedAt() > j3) ? 0 : 1;
                                    String name = r24.getName();
                                    String id3 = r24.getId();
                                    String stableId = r24.getStableId();
                                    obj10 = coroutine_suspended;
                                    String source = r24.getSource();
                                    j4 = j3;
                                    if (persistedLiveChannelCache4 != null) {
                                        z6 = true;
                                    } else {
                                        z6 = false;
                                    }
                                    Log.d("USER_M3U_SYNC", "loadChannelsForManagedSync provider=" + name + " providerId=" + id3 + " stableId=" + stableId + " source=" + source + " forceRefresh=" + z4 + " isLocalFileProvider=" + zIsFile + " hasPersistedCache=" + z6 + " isCacheFresh=" + r25);
                                    if (z4 && !zIsFile && r25 != 0) {
                                        String name2 = r24.getName();
                                        Intrinsics.checkNotNull(persistedLiveChannelCache4);
                                        Log.d("USER_M3U_SYNC", "loadChannelsForManagedSync using persisted cache provider=" + name2 + " channels=" + persistedLiveChannelCache4.getPayload().getChannels().size());
                                        return persistedLiveChannelCache4.getPayload();
                                    }
                                    map = new HashMap();
                                    if (r24 instanceof Provider.Service) {
                                        Provider.Service service = (Provider.Service) r24;
                                        userAgent7 = service.getServiceProvider().getUserAgent();
                                        if (userAgent7 != null) {
                                            map.put("User-Agent", userAgent7);
                                            Unit unit = Unit.INSTANCE;
                                        }
                                        referer7 = service.getServiceProvider().getReferer();
                                        if (referer7 != null) {
                                            map.put(HttpHeaders.REFERER, referer7);
                                            Unit unit2 = Unit.INSTANCE;
                                        }
                                        origin7 = service.getServiceProvider().getOrigin();
                                        if (origin7 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin7);
                                            Unit unit3 = Unit.INSTANCE;
                                        }
                                    } else if (z5) {
                                        Provider.M3u8 m3u9 = (Provider.M3u8) r24;
                                        userAgent5 = m3u9.getM3u8Provider().getUserAgent();
                                        if (userAgent5 != null) {
                                            map.put("User-Agent", userAgent5);
                                            Unit unit4 = Unit.INSTANCE;
                                        }
                                        referer5 = m3u9.getM3u8Provider().getReferer();
                                        if (referer5 != null) {
                                            map.put(HttpHeaders.REFERER, referer5);
                                            Unit unit5 = Unit.INSTANCE;
                                        }
                                        origin5 = m3u9.getM3u8Provider().getOrigin();
                                        if (origin5 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin5);
                                            Unit unit6 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Html) {
                                        Provider.Html html = (Provider.Html) r24;
                                        userAgent4 = html.getHtmlProvider().getUserAgent();
                                        if (userAgent4 != null) {
                                            map.put("User-Agent", userAgent4);
                                            Unit unit7 = Unit.INSTANCE;
                                        }
                                        referer4 = html.getHtmlProvider().getReferer();
                                        if (referer4 != null) {
                                            map.put(HttpHeaders.REFERER, referer4);
                                            Unit unit8 = Unit.INSTANCE;
                                        }
                                        origin4 = html.getHtmlProvider().getOrigin();
                                        if (origin4 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin4);
                                            Unit unit9 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Xtream) {
                                        Provider.Xtream xtream = (Provider.Xtream) r24;
                                        userAgent3 = xtream.getXtreamProvider().getUserAgent();
                                        if (userAgent3 != null) {
                                            map.put("User-Agent", userAgent3);
                                            Unit unit10 = Unit.INSTANCE;
                                        }
                                        referer3 = xtream.getXtreamProvider().getReferer();
                                        if (referer3 != null) {
                                            map.put(HttpHeaders.REFERER, referer3);
                                            Unit unit11 = Unit.INSTANCE;
                                        }
                                        origin3 = xtream.getXtreamProvider().getOrigin();
                                        if (origin3 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin3);
                                            Unit unit12 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Mac) {
                                        Provider.Mac mac = (Provider.Mac) r24;
                                        userAgent2 = mac.getMacProvider().getUserAgent();
                                        if (userAgent2 != null) {
                                            map.put("User-Agent", userAgent2);
                                            Unit unit13 = Unit.INSTANCE;
                                        }
                                        referer2 = mac.getMacProvider().getReferer();
                                        if (referer2 != null) {
                                            map.put(HttpHeaders.REFERER, referer2);
                                            Unit unit14 = Unit.INSTANCE;
                                        }
                                        origin2 = mac.getMacProvider().getOrigin();
                                        if (origin2 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin2);
                                            Unit unit15 = Unit.INSTANCE;
                                        }
                                    } else {
                                        if (r24 instanceof Provider.MediaHub) {
                                            throw new NoWhenBranchMatchedException();
                                        }
                                        Provider.MediaHub mediaHub = (Provider.MediaHub) r24;
                                        userAgent = mediaHub.getMediaHubProvider().getUserAgent();
                                        if (userAgent != null) {
                                            map.put("User-Agent", userAgent);
                                            Unit unit16 = Unit.INSTANCE;
                                        }
                                        referer = mediaHub.getMediaHubProvider().getReferer();
                                        if (referer != null) {
                                            map.put(HttpHeaders.REFERER, referer);
                                            Unit unit17 = Unit.INSTANCE;
                                        }
                                        origin = mediaHub.getMediaHubProvider().getOrigin();
                                        if (origin != null) {
                                            map.put(HttpHeaders.ORIGIN, origin);
                                            Unit unit18 = Unit.INSTANCE;
                                        }
                                    }
                                    if (map.isEmpty()) {
                                        map2 = null;
                                    } else {
                                        map2 = map;
                                    }
                                    if (map2 != null) {
                                        map3 = new HashMap(map2);
                                    } else {
                                        map3 = null;
                                    }
                                    try {
                                        Result.Companion companion = Result.INSTANCE;
                                        if (r24 instanceof Provider.Service) {
                                            try {
                                                ServiceProvider serviceProvider = ((Provider.Service) r24).getServiceProvider();
                                                HashMap map27 = map;
                                                c06022.L$0 = mainActivity5;
                                                c06022.L$1 = r24;
                                                try {
                                                    c06022.L$2 = persistedLiveChannelCache4;
                                                    c06022.L$3 = map;
                                                    c06022.L$4 = map3;
                                                    c06022.L$5 = mainActivity5;
                                                    z10 = zIsFile;
                                                    j5 = j4;
                                                    try {
                                                        c06022.J$0 = j5;
                                                        c06022.Z$0 = z4;
                                                        z11 = z10;
                                                        try {
                                                            c06022.I$0 = z11 ? 1 : 0;
                                                            c06022.I$1 = r25;
                                                            persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                                            try {
                                                                c06022.I$2 = 0;
                                                                c06022.label = 2;
                                                                serviceProviderJson = readServiceProviderJson(mainActivity5, serviceProvider, map27, c06022);
                                                                obj17 = obj10;
                                                                obj51 = obj17;
                                                                if (serviceProviderJson != obj17) {
                                                                    obj18 = serviceProviderJson;
                                                                    z12 = z4;
                                                                    r1 = r24;
                                                                    r28 = r25;
                                                                    map4 = map3;
                                                                    mainActivity6 = mainActivity5;
                                                                    persistedLiveChannelCache8 = persistedLiveChannelCache7;
                                                                    i = 0;
                                                                    map11 = map;
                                                                    obj24 = obj17;
                                                                    r120 = z11;
                                                                    mainActivity11 = mainActivity5;
                                                                    obj25 = "USER_M3U_SYNC";
                                                                    try {
                                                                        str15 = (String) obj18;
                                                                        if (IptvnatorParserKt.isIptvnatorBackup(str15)) {
                                                                            iptvnatorBackup = IptvnatorParserKt.parseIptvnatorBackup(str15);
                                                                            it = iptvnatorBackup.iterator();
                                                                            str43 = str43;
                                                                            obj24 = obj24;
                                                                            while (true) {
                                                                                if (it.hasNext()) {
                                                                                    try {
                                                                                        next = it.next();
                                                                                        iptvnatorPlaylistEntry3 = (IptvnatorPlaylistEntry) next;
                                                                                        str17 = str43;
                                                                                        try {
                                                                                            obj29 = obj24;
                                                                                            try {
                                                                                                if (!Intrinsics.areEqual(iptvnatorPlaylistEntry3.getPortalType(), "stalker") && (portalUrl = iptvnatorPlaylistEntry3.getPortalUrl()) != null && !StringsKt.isBlank(portalUrl) && (macAddress = iptvnatorPlaylistEntry3.getMacAddress()) != null) {
                                                                                                    str17 = str17;
                                                                                                    obj29 = obj29;
                                                                                                    if (StringsKt.isBlank(macAddress)) {
                                                                                                    }
                                                                                                }
                                                                                                obj24 = obj29;
                                                                                                str43 = str17;
                                                                                            } catch (Throwable th) {
                                                                                                th = th;
                                                                                                obj30 = obj29;
                                                                                                str18 = str17;
                                                                                                obj26 = obj30;
                                                                                                str14 = str18;
                                                                                                obj4 = mainActivity6;
                                                                                                r11 = r120 == true ? 1 : 0;
                                                                                                r5 = persistedLiveChannelCache8;
                                                                                                j2 = j5;
                                                                                                r16 = map11;
                                                                                                r6 = r28;
                                                                                                obj2 = obj26;
                                                                                                r9 = z12;
                                                                                                r8 = map4;
                                                                                                r19 = r1;
                                                                                                r110 = r50;
                                                                                                r21 = obj25;
                                                                                                str2 = str14;
                                                                                                Result.Companion companion2 = Result.INSTANCE;
                                                                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                r0 = r6;
                                                                                                obj6 = obj4;
                                                                                                r20 = r5;
                                                                                                obj7 = obj2;
                                                                                                r14 = r9;
                                                                                                r13 = r8;
                                                                                                r12 = r11;
                                                                                                r113 = r16;
                                                                                                r112 = r19;
                                                                                                r111 = r110;
                                                                                                r22 = r21;
                                                                                                str3 = str2;
                                                                                            }
                                                                                        } catch (Throwable th2) {
                                                                                            th = th2;
                                                                                            obj30 = obj24;
                                                                                            str18 = str17;
                                                                                            obj26 = obj30;
                                                                                            str14 = str18;
                                                                                            obj4 = mainActivity6;
                                                                                            r11 = r120 == true ? 1 : 0;
                                                                                            r5 = persistedLiveChannelCache8;
                                                                                            j2 = j5;
                                                                                            r16 = map11;
                                                                                            r6 = r28;
                                                                                            obj2 = obj26;
                                                                                            r9 = z12;
                                                                                            r8 = map4;
                                                                                            r19 = r1;
                                                                                            r110 = r50;
                                                                                            r21 = obj25;
                                                                                            str2 = str14;
                                                                                            Result.Companion companion3 = Result.INSTANCE;
                                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                            r0 = r6;
                                                                                            obj6 = obj4;
                                                                                            r20 = r5;
                                                                                            obj7 = obj2;
                                                                                            r14 = r9;
                                                                                            r13 = r8;
                                                                                            r12 = r11;
                                                                                            r113 = r16;
                                                                                            r112 = r19;
                                                                                            r111 = r110;
                                                                                            r22 = r21;
                                                                                            str3 = str2;
                                                                                        }
                                                                                    } catch (Throwable th3) {
                                                                                        th = th3;
                                                                                        str17 = str43;
                                                                                    }
                                                                                } else {
                                                                                    str17 = str43;
                                                                                    obj29 = obj24;
                                                                                    next = null;
                                                                                }
                                                                            }
                                                                            try {
                                                                                iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) next;
                                                                                if (iptvnatorPlaylistEntry != null) {
                                                                                    title = iptvnatorPlaylistEntry.getTitle();
                                                                                    if (StringsKt.isBlank(title)) {
                                                                                        title = ((Provider.Service) r1).getServiceProvider().getName();
                                                                                    }
                                                                                    String portalUrl2 = iptvnatorPlaylistEntry.getPortalUrl();
                                                                                    Intrinsics.checkNotNull(portalUrl2);
                                                                                    String macAddress2 = iptvnatorPlaylistEntry.getMacAddress();
                                                                                    Intrinsics.checkNotNull(macAddress2);
                                                                                    MacProvider macProvider = new MacProvider(title, portalUrl2, macAddress2, null, null, ((Provider.Service) r1).getServiceProvider().getUserAgent(), ((Provider.Service) r1).getServiceProvider().getReferer(), ((Provider.Service) r1).getServiceProvider().getOrigin(), ((Provider.Service) r1).getServiceProvider().getStableId(), ((Provider.Service) r1).getServiceProvider().getPosterUrl(), null, 1048, null);
                                                                                    try {
                                                                                        Result.Companion companion4 = Result.INSTANCE;
                                                                                        c06022.L$0 = mainActivity6;
                                                                                        c06022.L$1 = r1;
                                                                                        c06022.L$2 = persistedLiveChannelCache8;
                                                                                        c06022.L$3 = map11;
                                                                                        c06022.L$4 = map4;
                                                                                        r41 = r1;
                                                                                        try {
                                                                                            c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                                                            c06022.L$6 = str15;
                                                                                            c06022.L$7 = SpillingKt.nullOutSpilledVariable(iptvnatorBackup);
                                                                                            c06022.L$8 = SpillingKt.nullOutSpilledVariable(macProvider);
                                                                                            c06022.L$9 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                                                            c06022.L$10 = iptvnatorPlaylistEntry;
                                                                                            c06022.J$0 = j5;
                                                                                            c06022.Z$0 = z12;
                                                                                            c06022.I$0 = r120 == true ? 1 : 0;
                                                                                            c06022.I$1 = r28;
                                                                                            c06022.I$2 = i;
                                                                                            c06022.I$3 = 0;
                                                                                            c06022.label = 3;
                                                                                            objFetchMacStbChannels2 = MainActivityMacStbKt.fetchMacStbChannels(mainActivity11, macProvider, c06022);
                                                                                            obj31 = obj29;
                                                                                            obj51 = obj31;
                                                                                            if (objFetchMacStbChannels2 != obj31) {
                                                                                                map14 = map11;
                                                                                                map15 = map4;
                                                                                                iptvnatorPlaylistEntry2 = iptvnatorPlaylistEntry;
                                                                                                mainActivity13 = mainActivity6;
                                                                                                str19 = str15;
                                                                                                persistedLiveChannelCache12 = persistedLiveChannelCache8;
                                                                                                r35 = r41;
                                                                                                r38 = r28;
                                                                                                obj39 = obj31;
                                                                                                z19 = z12;
                                                                                                r131 = r120;
                                                                                                r130 = r50;
                                                                                                obj38 = obj25;
                                                                                                str23 = str17;
                                                                                                try {
                                                                                                    objM11376constructorimpl2 = Result.m11376constructorimpl((List) objFetchMacStbChannels2);
                                                                                                    persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                                                                                    r118 = r35;
                                                                                                    map19 = map15;
                                                                                                    r32 = r38;
                                                                                                    map18 = map14;
                                                                                                    obj37 = obj39;
                                                                                                    z15 = z19;
                                                                                                    r128 = r131;
                                                                                                    r127 = r130;
                                                                                                    mainActivity12 = mainActivity13;
                                                                                                    obj36 = obj38;
                                                                                                    str22 = str23;
                                                                                                } catch (Throwable th4) {
                                                                                                    th = th4;
                                                                                                    persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                                                                                    r125 = r35;
                                                                                                    map17 = map15;
                                                                                                    r37 = r38;
                                                                                                    map16 = map14;
                                                                                                    obj35 = obj39;
                                                                                                    z18 = z19;
                                                                                                    r126 = r131;
                                                                                                    r124 = r130;
                                                                                                    mainActivity15 = mainActivity13;
                                                                                                    obj34 = obj38;
                                                                                                    str21 = str23;
                                                                                                    mainActivity14 = mainActivity15;
                                                                                                    map13 = map17;
                                                                                                    r36 = r37;
                                                                                                    map12 = map16;
                                                                                                    obj33 = obj35;
                                                                                                    z17 = z18;
                                                                                                    r123 = r126;
                                                                                                    r121 = r125;
                                                                                                    r122 = r124;
                                                                                                    obj32 = obj34;
                                                                                                    str20 = str21;
                                                                                                    try {
                                                                                                        Result.Companion companion5 = Result.INSTANCE;
                                                                                                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                        mainActivity12 = mainActivity14;
                                                                                                        map19 = map13;
                                                                                                        r32 = r36;
                                                                                                        map18 = map12;
                                                                                                        obj37 = obj33;
                                                                                                        z15 = z17;
                                                                                                        r128 = r123;
                                                                                                        r118 = r121;
                                                                                                        r127 = r122;
                                                                                                        obj36 = obj32;
                                                                                                        str22 = str20;
                                                                                                    } catch (Throwable th5) {
                                                                                                        th = th5;
                                                                                                        r8 = map13;
                                                                                                        r11 = r123;
                                                                                                        j2 = j5;
                                                                                                        r16 = map12;
                                                                                                        obj4 = mainActivity14;
                                                                                                        r5 = persistedLiveChannelCache8;
                                                                                                        r6 = r36;
                                                                                                        obj2 = obj33;
                                                                                                        r9 = z17;
                                                                                                        r19 = r121;
                                                                                                        r110 = r122;
                                                                                                        r21 = obj32;
                                                                                                        str2 = str20;
                                                                                                        Result.Companion companion6 = Result.INSTANCE;
                                                                                                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                        r0 = r6;
                                                                                                        obj6 = obj4;
                                                                                                        r20 = r5;
                                                                                                        obj7 = obj2;
                                                                                                        r14 = r9;
                                                                                                        r13 = r8;
                                                                                                        r12 = r11;
                                                                                                        r113 = r16;
                                                                                                        r112 = r19;
                                                                                                        r111 = r110;
                                                                                                        r22 = r21;
                                                                                                        str3 = str2;
                                                                                                    }
                                                                                                }
                                                                                                str15 = str19;
                                                                                                j2 = j5;
                                                                                                r119 = map18;
                                                                                                try {
                                                                                                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                                                                        objM11376constructorimpl2 = null;
                                                                                                    }
                                                                                                    channels3 = (List) objM11376constructorimpl2;
                                                                                                    if (channels3 == null) {
                                                                                                        channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                                                                        break;
                                                                                                    } else {
                                                                                                        if (channels3.isEmpty()) {
                                                                                                            channels3 = null;
                                                                                                        }
                                                                                                        if (channels3 == null) {
                                                                                                            channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                                                                            break;
                                                                                                        }
                                                                                                    }
                                                                                                    map9 = map19;
                                                                                                    r32 = r32;
                                                                                                    obj37 = obj37;
                                                                                                    z15 = z15;
                                                                                                    r128 = r128;
                                                                                                    r119 = r119;
                                                                                                    r118 = r118;
                                                                                                    r127 = r127;
                                                                                                    mainActivity12 = mainActivity12;
                                                                                                    obj36 = obj36;
                                                                                                    str22 = str22;
                                                                                                    if (channels3 == null) {
                                                                                                        try {
                                                                                                            channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                                                                                        } catch (Throwable th6) {
                                                                                                            th = th6;
                                                                                                            r11 = r128;
                                                                                                            r5 = persistedLiveChannelCache8;
                                                                                                            obj4 = mainActivity12;
                                                                                                            r6 = r32;
                                                                                                            obj2 = obj37;
                                                                                                            r9 = z15;
                                                                                                            r8 = map9;
                                                                                                            r16 = r119;
                                                                                                            r19 = r118;
                                                                                                            r110 = r127;
                                                                                                            r21 = obj36;
                                                                                                            str2 = str22;
                                                                                                            Result.Companion companion7 = Result.INSTANCE;
                                                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                            r0 = r6;
                                                                                                            obj6 = obj4;
                                                                                                            r20 = r5;
                                                                                                            obj7 = obj2;
                                                                                                            r14 = r9;
                                                                                                            r13 = r8;
                                                                                                            r12 = r11;
                                                                                                            r113 = r16;
                                                                                                            r112 = r19;
                                                                                                            r111 = r110;
                                                                                                            r22 = r21;
                                                                                                            str3 = str2;
                                                                                                        }
                                                                                                    }
                                                                                                    if (!channels3.isEmpty()) {
                                                                                                        channels3 = null;
                                                                                                    }
                                                                                                    if (channels3 != null) {
                                                                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                                                                                        r141 = r128;
                                                                                                        r50 = persistedLiveChannelCache8;
                                                                                                        coroutine_suspended = mainActivity12;
                                                                                                        r49 = r32;
                                                                                                        obj68 = obj37;
                                                                                                        r51 = z15;
                                                                                                        r52 = map9;
                                                                                                        r15 = r119;
                                                                                                        r17 = r118;
                                                                                                        r18 = r127;
                                                                                                        obj3 = obj36;
                                                                                                        str = str22;
                                                                                                    } else {
                                                                                                        r129 = r128;
                                                                                                        persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                                                                                        mainActivity9 = mainActivity12;
                                                                                                        liveChannelCachePayload2 = null;
                                                                                                        coroutine_suspended = mainActivity9;
                                                                                                        r49 = r32;
                                                                                                        r50 = persistedLiveChannelCache13;
                                                                                                        obj68 = obj37;
                                                                                                        r51 = z15;
                                                                                                        r52 = map9;
                                                                                                        r141 = r129;
                                                                                                        r15 = r119;
                                                                                                        r17 = r118;
                                                                                                        r18 = r127;
                                                                                                        obj3 = obj36;
                                                                                                        str = str22;
                                                                                                    }
                                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                                                    r0 = r49;
                                                                                                    obj6 = coroutine_suspended;
                                                                                                    r20 = r50;
                                                                                                    obj7 = obj68;
                                                                                                    r14 = r51;
                                                                                                    r13 = r52;
                                                                                                    r12 = r141;
                                                                                                    r113 = r15;
                                                                                                    r112 = r17;
                                                                                                    r111 = r18;
                                                                                                    r22 = obj3;
                                                                                                    str3 = str;
                                                                                                } catch (Throwable th7) {
                                                                                                    th = th7;
                                                                                                    map9 = map19;
                                                                                                    r11 = r128;
                                                                                                    r5 = persistedLiveChannelCache8;
                                                                                                    obj4 = mainActivity12;
                                                                                                    r6 = r32;
                                                                                                    obj2 = obj37;
                                                                                                    r9 = z15;
                                                                                                    r8 = map9;
                                                                                                    r16 = r119;
                                                                                                    r19 = r118;
                                                                                                    r110 = r127;
                                                                                                    r21 = obj36;
                                                                                                    str2 = str22;
                                                                                                    Result.Companion companion8 = Result.INSTANCE;
                                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                    r0 = r6;
                                                                                                    obj6 = obj4;
                                                                                                    r20 = r5;
                                                                                                    obj7 = obj2;
                                                                                                    r14 = r9;
                                                                                                    r13 = r8;
                                                                                                    r12 = r11;
                                                                                                    r113 = r16;
                                                                                                    r112 = r19;
                                                                                                    r111 = r110;
                                                                                                    r22 = r21;
                                                                                                    str3 = str2;
                                                                                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                                                                    if (thM11379exceptionOrNullimpl != null) {
                                                                                                        ?? r55 = r22;
                                                                                                        Log.e(r55, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                                                                        r23 = r55;
                                                                                                    } else {
                                                                                                        r23 = r22;
                                                                                                    }
                                                                                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                                                                        objM11376constructorimpl = null;
                                                                                                    }
                                                                                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                                                                    if (liveChannelCachePayload != null) {
                                                                                                        ?? r56 = r111;
                                                                                                        String name3 = r112.getName();
                                                                                                        if (r20 != 0) {
                                                                                                            size = 0;
                                                                                                        } else {
                                                                                                            size = 0;
                                                                                                        }
                                                                                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name3 + r56 + size);
                                                                                                        if (r20 != 0) {
                                                                                                            return r20.getPayload();
                                                                                                        }
                                                                                                        return null;
                                                                                                    }
                                                                                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                                                                    id = r112.getId();
                                                                                                    channels2 = liveChannelCachePayload.getChannels();
                                                                                                    obj8 = obj7;
                                                                                                    headers = liveChannelCachePayload.getHeaders();
                                                                                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                                                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                                                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                                                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                                                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                                                                    c06022.L$5 = liveChannelCachePayload;
                                                                                                    c06022.L$6 = null;
                                                                                                    c06022.L$7 = null;
                                                                                                    c06022.L$8 = null;
                                                                                                    c06022.L$9 = null;
                                                                                                    c06022.L$10 = null;
                                                                                                    c06022.L$11 = null;
                                                                                                    c06022.L$12 = null;
                                                                                                    c06022.J$0 = j2;
                                                                                                    c06022.Z$0 = r14;
                                                                                                    c06022.I$0 = r12;
                                                                                                    c06022.I$1 = r0;
                                                                                                    c06022.label = 12;
                                                                                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                                                                        return obj8;
                                                                                                    }
                                                                                                    return liveChannelCachePayload;
                                                                                                }
                                                                                            }
                                                                                        } catch (Throwable th8) {
                                                                                            th = th8;
                                                                                            r40 = r41;
                                                                                            map12 = map11;
                                                                                            map13 = map4;
                                                                                            iptvnatorPlaylistEntry2 = iptvnatorPlaylistEntry;
                                                                                            r121 = r40;
                                                                                            str19 = str15;
                                                                                            r36 = r28;
                                                                                            mainActivity14 = mainActivity6;
                                                                                            obj33 = obj29;
                                                                                            z17 = z12;
                                                                                            r123 = r120;
                                                                                            r122 = r50;
                                                                                            obj32 = obj25;
                                                                                            str20 = str17;
                                                                                            Result.Companion companion9 = Result.INSTANCE;
                                                                                            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                            mainActivity12 = mainActivity14;
                                                                                            map19 = map13;
                                                                                            r32 = r36;
                                                                                            map18 = map12;
                                                                                            obj37 = obj33;
                                                                                            z15 = z17;
                                                                                            r128 = r123;
                                                                                            r118 = r121;
                                                                                            r127 = r122;
                                                                                            obj36 = obj32;
                                                                                            str22 = str20;
                                                                                        }
                                                                                    } catch (Throwable th9) {
                                                                                        th = th9;
                                                                                        r40 = r1;
                                                                                    }
                                                                                } else {
                                                                                    obj28 = obj29;
                                                                                    str16 = str17;
                                                                                }
                                                                            } catch (Throwable th10) {
                                                                                th = th10;
                                                                                obj27 = obj29;
                                                                                str13 = str17;
                                                                                obj26 = obj27;
                                                                                str14 = str13;
                                                                                obj4 = mainActivity6;
                                                                                r11 = r120 == true ? 1 : 0;
                                                                                r5 = persistedLiveChannelCache8;
                                                                                j2 = j5;
                                                                                r16 = map11;
                                                                                r6 = r28;
                                                                                obj2 = obj26;
                                                                                r9 = z12;
                                                                                r8 = map4;
                                                                                r19 = r1;
                                                                                r110 = r50;
                                                                                r21 = obj25;
                                                                                str2 = str14;
                                                                                Result.Companion companion10 = Result.INSTANCE;
                                                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                r0 = r6;
                                                                                obj6 = obj4;
                                                                                r20 = r5;
                                                                                obj7 = obj2;
                                                                                r14 = r9;
                                                                                r13 = r8;
                                                                                r12 = r11;
                                                                                r113 = r16;
                                                                                r112 = r19;
                                                                                r111 = r110;
                                                                                r22 = r21;
                                                                                str3 = str2;
                                                                            }
                                                                        } else {
                                                                            str16 = " providerId=";
                                                                            obj28 = obj24;
                                                                        }
                                                                        r118 = r1;
                                                                        mainActivity12 = mainActivity6;
                                                                        j2 = j5;
                                                                        channels3 = null;
                                                                        r119 = map11;
                                                                        r32 = r28;
                                                                        obj37 = obj28;
                                                                        z15 = z12;
                                                                        map9 = map4;
                                                                        r128 = r120;
                                                                        r127 = r50;
                                                                        obj36 = obj25;
                                                                        str22 = str16;
                                                                        if (channels3 == null) {
                                                                            channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                                                        }
                                                                        if (!channels3.isEmpty()) {
                                                                            channels3 = null;
                                                                        }
                                                                        if (channels3 != null) {
                                                                            liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                                                            r141 = r128;
                                                                            r50 = persistedLiveChannelCache8;
                                                                            coroutine_suspended = mainActivity12;
                                                                            r49 = r32;
                                                                            obj68 = obj37;
                                                                            r51 = z15;
                                                                            r52 = map9;
                                                                            r15 = r119;
                                                                            r17 = r118;
                                                                            r18 = r127;
                                                                            obj3 = obj36;
                                                                            str = str22;
                                                                        } else {
                                                                            r129 = r128;
                                                                            persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                                                            mainActivity9 = mainActivity12;
                                                                            liveChannelCachePayload2 = null;
                                                                            coroutine_suspended = mainActivity9;
                                                                            r49 = r32;
                                                                            r50 = persistedLiveChannelCache13;
                                                                            obj68 = obj37;
                                                                            r51 = z15;
                                                                            r52 = map9;
                                                                            r141 = r129;
                                                                            r15 = r119;
                                                                            r17 = r118;
                                                                            r18 = r127;
                                                                            obj3 = obj36;
                                                                            str = str22;
                                                                        }
                                                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                        r0 = r49;
                                                                        obj6 = coroutine_suspended;
                                                                        r20 = r50;
                                                                        obj7 = obj68;
                                                                        r14 = r51;
                                                                        r13 = r52;
                                                                        r12 = r141;
                                                                        r113 = r15;
                                                                        r112 = r17;
                                                                        r111 = r18;
                                                                        r22 = obj3;
                                                                        str3 = str;
                                                                    } catch (Throwable th11) {
                                                                        th = th11;
                                                                        str13 = str43;
                                                                        obj27 = obj24;
                                                                    }
                                                                    break;
                                                                }
                                                                return obj51;
                                                            } catch (Throwable th12) {
                                                                th = th12;
                                                                z9 = z11;
                                                                r114 = r50;
                                                                str6 = str43;
                                                                r21 = "USER_M3U_SYNC";
                                                                r9 = z4;
                                                                r11 = z9;
                                                                obj4 = mainActivity5;
                                                                j2 = j5;
                                                                r5 = persistedLiveChannelCache7;
                                                                r16 = map;
                                                                r19 = r24;
                                                                r6 = r25;
                                                                r8 = map3;
                                                                obj2 = obj10;
                                                                r110 = r114;
                                                                str2 = str6;
                                                            }
                                                        } catch (Throwable th13) {
                                                            th = th13;
                                                            persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                                        }
                                                    } catch (Throwable th14) {
                                                        th = th14;
                                                        str6 = " providerId=";
                                                        persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                                        z9 = z10;
                                                        r114 = " channels=";
                                                    }
                                                } catch (Throwable th15) {
                                                    th = th15;
                                                    persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                                    z9 = zIsFile;
                                                    j5 = j4;
                                                    r114 = r50;
                                                    str6 = str43;
                                                    r21 = "USER_M3U_SYNC";
                                                    r9 = z4;
                                                    r11 = z9;
                                                    obj4 = mainActivity5;
                                                    j2 = j5;
                                                    r5 = persistedLiveChannelCache7;
                                                    r16 = map;
                                                    r19 = r24;
                                                    r6 = r25;
                                                    r8 = map3;
                                                    obj2 = obj10;
                                                    r110 = r114;
                                                    str2 = str6;
                                                    Result.Companion companion11 = Result.INSTANCE;
                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                    r0 = r6;
                                                    obj6 = obj4;
                                                    r20 = r5;
                                                    obj7 = obj2;
                                                    r14 = r9;
                                                    r13 = r8;
                                                    r12 = r11;
                                                    r113 = r16;
                                                    r112 = r19;
                                                    r111 = r110;
                                                    r22 = r21;
                                                    str3 = str2;
                                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                    if (thM11379exceptionOrNullimpl != null) {
                                                        ?? r57 = r22;
                                                        Log.e(r57, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                        r23 = r57;
                                                    } else {
                                                        r23 = r22;
                                                    }
                                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                        objM11376constructorimpl = null;
                                                    }
                                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                    if (liveChannelCachePayload != null) {
                                                        ?? r58 = r111;
                                                        String name4 = r112.getName();
                                                        if (r20 != 0) {
                                                            size = 0;
                                                        } else {
                                                            size = 0;
                                                        }
                                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name4 + r58 + size);
                                                        if (r20 != 0) {
                                                            return r20.getPayload();
                                                        }
                                                        return null;
                                                    }
                                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                    id = r112.getId();
                                                    channels2 = liveChannelCachePayload.getChannels();
                                                    obj8 = obj7;
                                                    headers = liveChannelCachePayload.getHeaders();
                                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                    c06022.L$5 = liveChannelCachePayload;
                                                    c06022.L$6 = null;
                                                    c06022.L$7 = null;
                                                    c06022.L$8 = null;
                                                    c06022.L$9 = null;
                                                    c06022.L$10 = null;
                                                    c06022.L$11 = null;
                                                    c06022.L$12 = null;
                                                    c06022.J$0 = j2;
                                                    c06022.Z$0 = r14;
                                                    c06022.I$0 = r12;
                                                    c06022.I$1 = r0;
                                                    c06022.label = 12;
                                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                        return obj8;
                                                    }
                                                    return liveChannelCachePayload;
                                                }
                                            } catch (Throwable th16) {
                                                th = th16;
                                                persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                            }
                                        } else {
                                            str4 = " providerId=";
                                            obj11 = " channels=";
                                            obj19 = obj10;
                                            persistedLiveChannelCache5 = persistedLiveChannelCache4;
                                            obj13 = "USER_M3U_SYNC";
                                            z7 = zIsFile;
                                            j2 = j4;
                                            try {
                                                try {
                                                    if (r24 instanceof Provider.M3u8) {
                                                        try {
                                                            map5 = new HashMap();
                                                            userAgent6 = ((Provider.M3u8) r24).getM3u8Provider().getUserAgent();
                                                            if (userAgent6 != null) {
                                                                map5.put("User-Agent", userAgent6);
                                                                Unit unit19 = Unit.INSTANCE;
                                                            }
                                                            referer6 = ((Provider.M3u8) r24).getM3u8Provider().getReferer();
                                                            if (referer6 != null) {
                                                                map5.put(HttpHeaders.REFERER, referer6);
                                                                Unit unit20 = Unit.INSTANCE;
                                                            }
                                                            origin6 = ((Provider.M3u8) r24).getM3u8Provider().getOrigin();
                                                            if (origin6 != null) {
                                                                map5.put(HttpHeaders.ORIGIN, origin6);
                                                                Unit unit21 = Unit.INSTANCE;
                                                            }
                                                            c06022.L$0 = mainActivity5;
                                                            c06022.L$1 = r24;
                                                            c06022.L$2 = persistedLiveChannelCache5;
                                                            c06022.L$3 = SpillingKt.nullOutSpilledVariable(map);
                                                            c06022.L$4 = map3;
                                                            c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                            c06022.L$6 = SpillingKt.nullOutSpilledVariable(map5);
                                                            c06022.J$0 = j2;
                                                            c06022.Z$0 = z4;
                                                            c06022.I$0 = z7 ? 1 : 0;
                                                            c06022.I$1 = r25;
                                                            c06022.I$2 = 0;
                                                            c06022.label = 4;
                                                            m3u8 = MainActivityChannelParsersKt.parseM3u8(mainActivity5, ((Provider.M3u8) r24).getM3u8Provider().getSource(), ((Provider.M3u8) r24).getM3u8Provider().isFile(), map5, c06022);
                                                            obj20 = obj19;
                                                            if (m3u8 != obj19) {
                                                                z13 = z4;
                                                                r115 = r24;
                                                                persistedLiveChannelCache9 = persistedLiveChannelCache5;
                                                                r29 = r25;
                                                                i2 = z7 ? 1 : 0;
                                                                map6 = map3;
                                                                mainActivity7 = mainActivity5;
                                                                j2 = j2;
                                                                map7 = map;
                                                                objFetchMacStbChannels2 = m3u8;
                                                                obj42 = obj19;
                                                                obj41 = obj11;
                                                                obj40 = obj13;
                                                                str24 = str4;
                                                                m3u8Data = (M3u8Data) objFetchMacStbChannels2;
                                                                if (m3u8Data.getChannels().isEmpty()) {
                                                                    r133 = i2;
                                                                    persistedLiveChannelCache15 = persistedLiveChannelCache9;
                                                                    mainActivity16 = mainActivity7;
                                                                    r39 = r29;
                                                                    obj44 = obj42;
                                                                    z20 = z13;
                                                                    map21 = map6;
                                                                    r136 = map7;
                                                                    r135 = r115;
                                                                    r134 = obj41;
                                                                    obj43 = obj40;
                                                                    str25 = str24;
                                                                    liveChannelCachePayload2 = null;
                                                                    mainActivity17 = mainActivity16;
                                                                    r42 = r39;
                                                                    obj46 = obj44;
                                                                    persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                                                    z21 = z20;
                                                                    map22 = map21;
                                                                    r132 = r133;
                                                                    r139 = r136;
                                                                    r138 = r135;
                                                                    r137 = r134;
                                                                    obj45 = obj43;
                                                                    str26 = str25;
                                                                } else {
                                                                    map20 = new HashMap();
                                                                    if (map6 != null) {
                                                                        map20.putAll(map6);
                                                                        Unit unit22 = Unit.INSTANCE;
                                                                    }
                                                                    for (Map.Entry<String, String> entry : m3u8Data.getHeaders().entrySet()) {
                                                                        map20.putIfAbsent(entry.getKey(), entry.getValue());
                                                                    }
                                                                    List<Channel> channels4 = m3u8Data.getChannels();
                                                                    if (map20.isEmpty()) {
                                                                        map20 = null;
                                                                    }
                                                                    liveChannelCachePayload2 = new LiveChannelCachePayload(channels4, map20);
                                                                    r132 = i2;
                                                                    persistedLiveChannelCache14 = persistedLiveChannelCache9;
                                                                    mainActivity17 = mainActivity7;
                                                                    r42 = r29;
                                                                    obj46 = obj42;
                                                                    z21 = z13;
                                                                    map22 = map6;
                                                                    r139 = map7;
                                                                    r138 = r115;
                                                                    r137 = obj41;
                                                                    obj45 = obj40;
                                                                    str26 = str24;
                                                                }
                                                                obj68 = obj46;
                                                                coroutine_suspended = mainActivity17;
                                                                r49 = r42;
                                                                r50 = persistedLiveChannelCache14;
                                                                r51 = z21;
                                                                r52 = map22;
                                                                r141 = r132;
                                                                r15 = r139;
                                                                r17 = r138;
                                                                r18 = r137;
                                                                obj3 = obj45;
                                                                str = str26;
                                                                objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                r0 = r49;
                                                                obj6 = coroutine_suspended;
                                                                r20 = r50;
                                                                obj7 = obj68;
                                                                r14 = r51;
                                                                r13 = r52;
                                                                r12 = r141;
                                                                r113 = r15;
                                                                r112 = r17;
                                                                r111 = r18;
                                                                r22 = obj3;
                                                                str3 = str;
                                                            }
                                                        } catch (Throwable th17) {
                                                            th = th17;
                                                            provider = map;
                                                            r9 = z4;
                                                            r19 = r24;
                                                            obj2 = obj19;
                                                            r6 = r25;
                                                            r8 = map3;
                                                            obj4 = mainActivity5;
                                                            j2 = j2;
                                                            r16 = provider;
                                                            r5 = persistedLiveChannelCache5;
                                                            r11 = z7;
                                                            r110 = obj11;
                                                            r21 = obj13;
                                                            str2 = str4;
                                                            Result.Companion companion12 = Result.INSTANCE;
                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                            r0 = r6;
                                                            obj6 = obj4;
                                                            r20 = r5;
                                                            obj7 = obj2;
                                                            r14 = r9;
                                                            r13 = r8;
                                                            r12 = r11;
                                                            r113 = r16;
                                                            r112 = r19;
                                                            r111 = r110;
                                                            r22 = r21;
                                                            str3 = str2;
                                                        }
                                                    } else {
                                                        provider = map;
                                                        try {
                                                            if (r24 instanceof Provider.Html) {
                                                                try {
                                                                    if (((Provider.Html) r24).getHtmlProvider().isFile()) {
                                                                        if (StringsKt.startsWith$default(((Provider.Html) r24).getHtmlProvider().getSource(), "content://", false, 2, (Object) null)) {
                                                                            inputStreamOpenInputStream = mainActivity5.getContentResolver().openInputStream(Uri.parse(((Provider.Html) r24).getHtmlProvider().getSource()));
                                                                            if (inputStreamOpenInputStream != null) {
                                                                                inputStreamReader = new InputStreamReader(inputStreamOpenInputStream, Charsets.UTF_8);
                                                                                if (inputStreamReader instanceof BufferedReader) {
                                                                                    bufferedReader = (BufferedReader) inputStreamReader;
                                                                                } else {
                                                                                    bufferedReader = new BufferedReader(inputStreamReader, 8192);
                                                                                }
                                                                                bufferedReader2 = bufferedReader;
                                                                                try {
                                                                                    text$default = TextStreamsKt.readText(bufferedReader2);
                                                                                    CloseableKt.closeFinally(bufferedReader2, null);
                                                                                } catch (Throwable th18) {
                                                                                    try {
                                                                                        throw th18;
                                                                                    } catch (Throwable th19) {
                                                                                        CloseableKt.closeFinally(bufferedReader2, th18);
                                                                                        throw th19;
                                                                                    }
                                                                                }
                                                                            } else {
                                                                                str7 = null;
                                                                            }
                                                                            r15 = provider;
                                                                            mainActivity18 = mainActivity5;
                                                                            r44 = r25;
                                                                            obj47 = obj19;
                                                                            persistedLiveChannelCache16 = persistedLiveChannelCache5;
                                                                            r43 = z7;
                                                                            z22 = z4;
                                                                            map23 = map3;
                                                                            r17 = r24;
                                                                            r18 = obj11;
                                                                            obj3 = obj13;
                                                                            str = str4;
                                                                        } else {
                                                                            text$default = FilesKt.readText$default(new File(((Provider.Html) r24).getHtmlProvider().getSource()), null, 1, null);
                                                                        }
                                                                        str7 = text$default;
                                                                        r15 = provider;
                                                                        mainActivity18 = mainActivity5;
                                                                        r44 = r25;
                                                                        obj47 = obj19;
                                                                        persistedLiveChannelCache16 = persistedLiveChannelCache5;
                                                                        r43 = z7;
                                                                        z22 = z4;
                                                                        map23 = map3;
                                                                        r17 = r24;
                                                                        r18 = obj11;
                                                                        obj3 = obj13;
                                                                        str = str4;
                                                                    } else {
                                                                        MainActivity mainActivity26 = mainActivity5;
                                                                        String source2 = ((Provider.Html) r24).getHtmlProvider().getSource();
                                                                        Map map28 = (Map) provider;
                                                                        c06022.L$0 = mainActivity5;
                                                                        c06022.L$1 = r24;
                                                                        c06022.L$2 = persistedLiveChannelCache5;
                                                                        r30 = provider;
                                                                        try {
                                                                            c06022.L$3 = r30;
                                                                            c06022.L$4 = map3;
                                                                            c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                                            c06022.J$0 = j2;
                                                                            c06022.Z$0 = z4;
                                                                            c06022.I$0 = z7 ? 1 : 0;
                                                                            c06022.I$1 = r25;
                                                                            c06022.I$2 = 0;
                                                                            c06022.label = 5;
                                                                            objExecuteCronetRequest = executeCronetRequest(mainActivity26, source2, map28, c06022);
                                                                            obj20 = obj19;
                                                                            if (objExecuteCronetRequest != obj19) {
                                                                                r116 = r24;
                                                                                persistedLiveChannelCache10 = persistedLiveChannelCache5;
                                                                                r31 = r25;
                                                                                i3 = z7 ? 1 : 0;
                                                                                map8 = map3;
                                                                                mainActivity8 = mainActivity5;
                                                                                j2 = j2;
                                                                                r117 = r30;
                                                                                z14 = z4;
                                                                                objFetchMacStbChannels2 = objExecuteCronetRequest;
                                                                                obj50 = obj19;
                                                                                obj49 = obj11;
                                                                                obj48 = obj13;
                                                                                str27 = str4;
                                                                                persistedLiveChannelCache16 = persistedLiveChannelCache10;
                                                                                str7 = (String) objFetchMacStbChannels2;
                                                                                mainActivity18 = mainActivity8;
                                                                                r44 = r31;
                                                                                obj47 = obj50;
                                                                                r43 = i3;
                                                                                z22 = z14;
                                                                                map23 = map8;
                                                                                r15 = r117;
                                                                                r17 = r116;
                                                                                r18 = obj49;
                                                                                obj3 = obj48;
                                                                                str = str27;
                                                                            }
                                                                        } catch (Throwable th20) {
                                                                            th = th20;
                                                                            obj16 = obj19;
                                                                            persistedLiveChannelCache6 = persistedLiveChannelCache5;
                                                                            r27 = r30;
                                                                            z8 = z7;
                                                                            obj15 = obj11;
                                                                            obj14 = obj13;
                                                                            str5 = str4;
                                                                            r6 = r25;
                                                                            r8 = map3;
                                                                            obj4 = mainActivity5;
                                                                            j2 = j2;
                                                                            r16 = r27;
                                                                            r9 = z4;
                                                                            r5 = persistedLiveChannelCache6;
                                                                            obj2 = obj16;
                                                                            r11 = z8;
                                                                            r19 = r24;
                                                                            r110 = obj15;
                                                                            r21 = obj14;
                                                                            str2 = str5;
                                                                            Result.Companion companion13 = Result.INSTANCE;
                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                            r0 = r6;
                                                                            obj6 = obj4;
                                                                            r20 = r5;
                                                                            obj7 = obj2;
                                                                            r14 = r9;
                                                                            r13 = r8;
                                                                            r12 = r11;
                                                                            r113 = r16;
                                                                            r112 = r19;
                                                                            r111 = r110;
                                                                            r22 = r21;
                                                                            str3 = str2;
                                                                        }
                                                                    }
                                                                    if (str7 != null) {
                                                                        try {
                                                                            htmlChannels = MainActivityChannelParsersKt.parseHtmlChannels(str7, ((Provider.Html) r17).getHtmlProvider().getName(), (Map) r15);
                                                                        } catch (Throwable th21) {
                                                                            th = th21;
                                                                            r141 = r43;
                                                                            coroutine_suspended = mainActivity18;
                                                                            r49 = r44;
                                                                            obj5 = obj47;
                                                                            r50 = persistedLiveChannelCache16;
                                                                            r51 = z22;
                                                                            r52 = map23;
                                                                            obj68 = obj5;
                                                                            obj4 = coroutine_suspended;
                                                                            r6 = r49;
                                                                            r5 = r50;
                                                                            obj2 = obj68;
                                                                            r9 = r51;
                                                                            r8 = r52;
                                                                            r11 = r141;
                                                                            r16 = r15;
                                                                            r19 = r17;
                                                                            r110 = r18;
                                                                            r21 = obj3;
                                                                            str2 = str;
                                                                            Result.Companion companion14 = Result.INSTANCE;
                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                            r0 = r6;
                                                                            obj6 = obj4;
                                                                            r20 = r5;
                                                                            obj7 = obj2;
                                                                            r14 = r9;
                                                                            r13 = r8;
                                                                            r12 = r11;
                                                                            r113 = r16;
                                                                            r112 = r19;
                                                                            r111 = r110;
                                                                            r22 = r21;
                                                                            str3 = str2;
                                                                        }
                                                                    } else {
                                                                        htmlChannels = null;
                                                                    }
                                                                    if (htmlChannels == null) {
                                                                        htmlChannels = CollectionsKt.emptyList();
                                                                    }
                                                                    if (htmlChannels.isEmpty()) {
                                                                        htmlChannels = null;
                                                                    }
                                                                    if (htmlChannels != null) {
                                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(htmlChannels, map23);
                                                                        r132 = r43;
                                                                        mainActivity17 = mainActivity18;
                                                                        r42 = r44;
                                                                        obj46 = obj47;
                                                                        persistedLiveChannelCache14 = persistedLiveChannelCache16;
                                                                        z21 = z22;
                                                                        map22 = map23;
                                                                        r139 = r15;
                                                                        r138 = r17;
                                                                        r137 = r18;
                                                                        obj45 = obj3;
                                                                        str26 = str;
                                                                    } else {
                                                                        r133 = r43;
                                                                        mainActivity16 = mainActivity18;
                                                                        r39 = r44;
                                                                        obj44 = obj47;
                                                                        persistedLiveChannelCache15 = persistedLiveChannelCache16;
                                                                        z20 = z22;
                                                                        map21 = map23;
                                                                        r136 = r15;
                                                                        r135 = r17;
                                                                        r134 = r18;
                                                                        obj43 = obj3;
                                                                        str25 = str;
                                                                        liveChannelCachePayload2 = null;
                                                                        mainActivity17 = mainActivity16;
                                                                        r42 = r39;
                                                                        obj46 = obj44;
                                                                        persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                                                        z21 = z20;
                                                                        map22 = map21;
                                                                        r132 = r133;
                                                                        r139 = r136;
                                                                        r138 = r135;
                                                                        r137 = r134;
                                                                        obj45 = obj43;
                                                                        str26 = str25;
                                                                    }
                                                                    obj68 = obj46;
                                                                    coroutine_suspended = mainActivity17;
                                                                    r49 = r42;
                                                                    r50 = persistedLiveChannelCache14;
                                                                    r51 = z21;
                                                                    r52 = map22;
                                                                    r141 = r132;
                                                                    r15 = r139;
                                                                    r17 = r138;
                                                                    r18 = r137;
                                                                    obj3 = obj45;
                                                                    str = str26;
                                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                    r0 = r49;
                                                                    obj6 = coroutine_suspended;
                                                                    r20 = r50;
                                                                    obj7 = obj68;
                                                                    r14 = r51;
                                                                    r13 = r52;
                                                                    r12 = r141;
                                                                    r113 = r15;
                                                                    r112 = r17;
                                                                    r111 = r18;
                                                                    r22 = obj3;
                                                                    str3 = str;
                                                                } catch (Throwable th22) {
                                                                    th = th22;
                                                                    r30 = provider;
                                                                }
                                                            } else {
                                                                r26 = provider;
                                                                try {
                                                                    if (!(r24 instanceof Provider.Xtream)) {
                                                                        username = ((Provider.Xtream) r24).getXtreamProvider().getUsername();
                                                                        password = ((Provider.Xtream) r24).getXtreamProvider().getPassword();
                                                                        serverUrl = ((Provider.Xtream) r24).getXtreamProvider().getServerUrl();
                                                                        MainActivity mainActivity27 = mainActivity5;
                                                                        try {
                                                                            StringBuilder sb = new StringBuilder();
                                                                            sb.append(serverUrl);
                                                                            sb.append("/player_api.php?username=");
                                                                            sb.append(username);
                                                                            str8 = "/player_api.php?username=";
                                                                            sb.append("&password=");
                                                                            sb.append(password);
                                                                            str9 = "&password=";
                                                                            sb.append("&action=get_live_categories");
                                                                            c06022.L$0 = mainActivity5;
                                                                            c06022.L$1 = r24;
                                                                            c06022.L$2 = persistedLiveChannelCache5;
                                                                            c06022.L$3 = r26;
                                                                            c06022.L$4 = map3;
                                                                            c06022.L$5 = mainActivity5;
                                                                            c06022.L$6 = username;
                                                                            c06022.L$7 = password;
                                                                            c06022.L$8 = serverUrl;
                                                                            c06022.J$0 = j2;
                                                                            c06022.Z$0 = z4;
                                                                            c06022.I$0 = z7 ? 1 : 0;
                                                                            c06022.I$1 = r25;
                                                                            c06022.I$2 = 0;
                                                                            c06022.label = 6;
                                                                            objExecuteCronetRequest2 = executeCronetRequest(mainActivity27, sb.toString(), (Map) r26, c06022);
                                                                            obj21 = obj19;
                                                                            obj20 = obj21;
                                                                            if (objExecuteCronetRequest2 != obj21) {
                                                                                obj22 = objExecuteCronetRequest2;
                                                                                r2 = r24;
                                                                                obj23 = obj21;
                                                                                r33 = r25;
                                                                                map10 = map3;
                                                                                MainActivity mainActivity28 = mainActivity5;
                                                                                i4 = 0;
                                                                                str10 = serverUrl;
                                                                                i5 = z7 ? 1 : 0;
                                                                                j2 = j2;
                                                                                str11 = password;
                                                                                persistedLiveChannelCache11 = persistedLiveChannelCache5;
                                                                                r34 = r26;
                                                                                z16 = z4;
                                                                                str12 = username;
                                                                                mainActivity10 = mainActivity28;
                                                                                mainActivity19 = mainActivity28;
                                                                                obj53 = obj11;
                                                                                obj52 = obj13;
                                                                                str28 = str4;
                                                                                try {
                                                                                    str29 = (String) obj22;
                                                                                    z23 = r33 == true ? 1 : 0;
                                                                                    try {
                                                                                        MainActivity mainActivity29 = mainActivity10;
                                                                                        StringBuilder sb2 = new StringBuilder();
                                                                                        sb2.append(str10);
                                                                                        i6 = i5;
                                                                                        String str44 = str8;
                                                                                        try {
                                                                                            sb2.append(str44);
                                                                                            sb2.append(str12);
                                                                                            str30 = str44;
                                                                                            String str45 = str9;
                                                                                            sb2.append(str45);
                                                                                            sb2.append(str11);
                                                                                            str31 = str45;
                                                                                            sb2.append("&action=get_vod_categories");
                                                                                            String string = sb2.toString();
                                                                                            Map map29 = (Map) r34;
                                                                                            c06022.L$0 = mainActivity19;
                                                                                            c06022.L$1 = r2;
                                                                                            c06022.L$2 = persistedLiveChannelCache11;
                                                                                            c06022.L$3 = r34;
                                                                                            c06022.L$4 = map10;
                                                                                            c06022.L$5 = mainActivity10;
                                                                                            c06022.L$6 = str12;
                                                                                            c06022.L$7 = str11;
                                                                                            c06022.L$8 = str10;
                                                                                            c06022.L$9 = str29;
                                                                                            c06022.J$0 = j2;
                                                                                            c06022.Z$0 = z16;
                                                                                            str32 = str12;
                                                                                            try {
                                                                                                c06022.I$0 = i6 == true ? 1 : 0;
                                                                                                i6 = i6 == true ? 1 : 0;
                                                                                                z25 = z23 ? 1 : 0;
                                                                                                try {
                                                                                                    c06022.I$1 = z25 ? 1 : 0;
                                                                                                    mainActivity20 = mainActivity10;
                                                                                                    int i22 = i4;
                                                                                                    c06022.I$2 = i22;
                                                                                                    i7 = i22;
                                                                                                    c06022.label = 7;
                                                                                                    objExecuteCronetRequest3 = executeCronetRequest(mainActivity29, string, map29, c06022);
                                                                                                    obj55 = obj23;
                                                                                                    obj51 = obj55;
                                                                                                    if (objExecuteCronetRequest3 != obj55) {
                                                                                                        obj56 = objExecuteCronetRequest3;
                                                                                                        i8 = z25 ? 1 : 0;
                                                                                                        obj57 = obj55;
                                                                                                        persistedLiveChannelCache17 = persistedLiveChannelCache11;
                                                                                                        str33 = str32;
                                                                                                        mainActivity21 = mainActivity20;
                                                                                                        r46 = r2;
                                                                                                        mainActivity22 = mainActivity19;
                                                                                                        r140 = r34;
                                                                                                        map24 = map10;
                                                                                                        i9 = i6 == true ? 1 : 0;
                                                                                                        z26 = z16;
                                                                                                        obj59 = obj53;
                                                                                                        obj58 = obj52;
                                                                                                        str34 = str28;
                                                                                                        try {
                                                                                                            str35 = (String) obj56;
                                                                                                            i10 = i9;
                                                                                                            try {
                                                                                                                MainActivity mainActivity30 = mainActivity21;
                                                                                                                StringBuilder sb3 = new StringBuilder();
                                                                                                                sb3.append(str10);
                                                                                                                z28 = z26 ? 1 : 0;
                                                                                                                String str46 = str30;
                                                                                                                try {
                                                                                                                    sb3.append(str46);
                                                                                                                    sb3.append(str33);
                                                                                                                    str36 = str46;
                                                                                                                    String str47 = str31;
                                                                                                                    sb3.append(str47);
                                                                                                                    sb3.append(str11);
                                                                                                                    str37 = str47;
                                                                                                                    sb3.append("&action=get_series_categories");
                                                                                                                    String string2 = sb3.toString();
                                                                                                                    Map map30 = (Map) r140;
                                                                                                                    c06022.L$0 = mainActivity22;
                                                                                                                    c06022.L$1 = r46;
                                                                                                                    c06022.L$2 = persistedLiveChannelCache17;
                                                                                                                    c06022.L$3 = r140;
                                                                                                                    c06022.L$4 = map24;
                                                                                                                    c06022.L$5 = mainActivity21;
                                                                                                                    c06022.L$6 = str33;
                                                                                                                    c06022.L$7 = str11;
                                                                                                                    c06022.L$8 = str10;
                                                                                                                    c06022.L$9 = str35;
                                                                                                                    c06022.L$10 = str29;
                                                                                                                    c06022.J$0 = j2;
                                                                                                                    str38 = str33;
                                                                                                                    try {
                                                                                                                        c06022.Z$0 = z28;
                                                                                                                        z28 = z28 ? 1 : 0;
                                                                                                                        try {
                                                                                                                            c06022.I$0 = i10 == true ? 1 : 0;
                                                                                                                            i10 = i10 == true ? 1 : 0;
                                                                                                                            i11 = i8;
                                                                                                                            try {
                                                                                                                                c06022.I$1 = i11 == true ? 1 : 0;
                                                                                                                                mainActivity23 = mainActivity21;
                                                                                                                                int i23 = i7;
                                                                                                                                c06022.I$2 = i23;
                                                                                                                                i13 = i23;
                                                                                                                                c06022.label = 8;
                                                                                                                                objExecuteCronetRequest4 = executeCronetRequest(mainActivity30, string2, map30, c06022);
                                                                                                                                obj61 = obj57;
                                                                                                                                if (objExecuteCronetRequest4 == obj61) {
                                                                                                                                    return obj61;
                                                                                                                                }
                                                                                                                                obj62 = objExecuteCronetRequest4;
                                                                                                                                i14 = i11 == true ? 1 : 0;
                                                                                                                                map25 = map24;
                                                                                                                                obj63 = obj61;
                                                                                                                                z29 = z28 ? 1 : 0;
                                                                                                                                str39 = str38;
                                                                                                                                persistedLiveChannelCache18 = persistedLiveChannelCache17;
                                                                                                                                r47 = r140;
                                                                                                                                str40 = str29;
                                                                                                                                str41 = str35;
                                                                                                                                mainActivity24 = mainActivity22;
                                                                                                                                r48 = r46;
                                                                                                                                i15 = i10 == true ? 1 : 0;
                                                                                                                                obj65 = obj59;
                                                                                                                                obj64 = obj58;
                                                                                                                                str42 = str34;
                                                                                                                                try {
                                                                                                                                    String str48 = (String) obj62;
                                                                                                                                    i18 = i15;
                                                                                                                                    try {
                                                                                                                                        xtreamCategories = MainActivityXtreamParserKt.parseXtreamCategories(str40, str41, str48);
                                                                                                                                        MainActivity mainActivity31 = mainActivity23;
                                                                                                                                        String str49 = str40;
                                                                                                                                        StringBuilder sb4 = new StringBuilder();
                                                                                                                                        sb4.append(str10);
                                                                                                                                        String str50 = str41;
                                                                                                                                        sb4.append(str36);
                                                                                                                                        sb4.append(str39);
                                                                                                                                        sb4.append(str37);
                                                                                                                                        sb4.append(str11);
                                                                                                                                        sb4.append("&action=get_live_streams");
                                                                                                                                        String string3 = sb4.toString();
                                                                                                                                        Map map31 = (Map) r47;
                                                                                                                                        c06022.L$0 = mainActivity24;
                                                                                                                                        c06022.L$1 = r48;
                                                                                                                                        c06022.L$2 = persistedLiveChannelCache18;
                                                                                                                                        c06022.L$3 = r47;
                                                                                                                                        c06022.L$4 = map25;
                                                                                                                                        c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity23);
                                                                                                                                        c06022.L$6 = SpillingKt.nullOutSpilledVariable(str39);
                                                                                                                                        c06022.L$7 = SpillingKt.nullOutSpilledVariable(str11);
                                                                                                                                        c06022.L$8 = SpillingKt.nullOutSpilledVariable(str10);
                                                                                                                                        c06022.L$9 = SpillingKt.nullOutSpilledVariable(str50);
                                                                                                                                        c06022.L$10 = SpillingKt.nullOutSpilledVariable(str48);
                                                                                                                                        c06022.L$11 = xtreamCategories;
                                                                                                                                        c06022.L$12 = SpillingKt.nullOutSpilledVariable(str49);
                                                                                                                                        c06022.J$0 = j2;
                                                                                                                                        c06022.Z$0 = z29;
                                                                                                                                        i16 = i18 == true ? 1 : 0;
                                                                                                                                        try {
                                                                                                                                            c06022.I$0 = i16 == true ? 1 : 0;
                                                                                                                                            i19 = i14;
                                                                                                                                            try {
                                                                                                                                                c06022.I$1 = i19 == true ? 1 : 0;
                                                                                                                                                c06022.I$2 = i13;
                                                                                                                                                c06022.label = 9;
                                                                                                                                                objExecuteCronetRequest5 = executeCronetRequest(mainActivity31, string3, map31, c06022);
                                                                                                                                                obj66 = obj63;
                                                                                                                                                if (objExecuteCronetRequest5 == obj66) {
                                                                                                                                                    return obj66;
                                                                                                                                                }
                                                                                                                                                r118 = r48;
                                                                                                                                                r119 = r47;
                                                                                                                                                map26 = xtreamCategories;
                                                                                                                                                persistedLiveChannelCache19 = persistedLiveChannelCache18;
                                                                                                                                                r32 = i19 == true ? 1 : 0;
                                                                                                                                                i20 = i16 == true ? 1 : 0;
                                                                                                                                                z15 = z29;
                                                                                                                                                objFetchMacStbChannels2 = objExecuteCronetRequest5;
                                                                                                                                                mainActivity25 = mainActivity24;
                                                                                                                                                map9 = map25;
                                                                                                                                                obj67 = obj66;
                                                                                                                                                r127 = obj65;
                                                                                                                                                obj36 = obj64;
                                                                                                                                                str22 = str42;
                                                                                                                                                try {
                                                                                                                                                    xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                                                                                                                                    if (!xtreamAllStreams.isEmpty()) {
                                                                                                                                                        xtreamAllStreams = null;
                                                                                                                                                    }
                                                                                                                                                    if (xtreamAllStreams != null) {
                                                                                                                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                                                                                                                                        r50 = persistedLiveChannelCache19;
                                                                                                                                                        coroutine_suspended = mainActivity25;
                                                                                                                                                        r141 = i20;
                                                                                                                                                        obj68 = obj67;
                                                                                                                                                        r49 = r32;
                                                                                                                                                        r51 = z15;
                                                                                                                                                        r52 = map9;
                                                                                                                                                        r15 = r119;
                                                                                                                                                        r17 = r118;
                                                                                                                                                        r18 = r127;
                                                                                                                                                        obj3 = obj36;
                                                                                                                                                        str = str22;
                                                                                                                                                    } else {
                                                                                                                                                        persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                                                                                                                                        mainActivity9 = mainActivity25;
                                                                                                                                                        r129 = i20;
                                                                                                                                                        obj37 = obj67;
                                                                                                                                                        liveChannelCachePayload2 = null;
                                                                                                                                                        coroutine_suspended = mainActivity9;
                                                                                                                                                        r49 = r32;
                                                                                                                                                        r50 = persistedLiveChannelCache13;
                                                                                                                                                        obj68 = obj37;
                                                                                                                                                        r51 = z15;
                                                                                                                                                        r52 = map9;
                                                                                                                                                        r141 = r129;
                                                                                                                                                        r15 = r119;
                                                                                                                                                        r17 = r118;
                                                                                                                                                        r18 = r127;
                                                                                                                                                        obj3 = obj36;
                                                                                                                                                        str = str22;
                                                                                                                                                    }
                                                                                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                                                                                                    r0 = r49;
                                                                                                                                                    obj6 = coroutine_suspended;
                                                                                                                                                    r20 = r50;
                                                                                                                                                    obj7 = obj68;
                                                                                                                                                    r14 = r51;
                                                                                                                                                    r13 = r52;
                                                                                                                                                    r12 = r141;
                                                                                                                                                    r113 = r15;
                                                                                                                                                    r112 = r17;
                                                                                                                                                    r111 = r18;
                                                                                                                                                    r22 = obj3;
                                                                                                                                                    str3 = str;
                                                                                                                                                } catch (Throwable th23) {
                                                                                                                                                    th = th23;
                                                                                                                                                    r5 = persistedLiveChannelCache19;
                                                                                                                                                    r11 = i20;
                                                                                                                                                    obj2 = obj67;
                                                                                                                                                    r6 = r32;
                                                                                                                                                    obj4 = mainActivity25;
                                                                                                                                                    r9 = z15;
                                                                                                                                                    r8 = map9;
                                                                                                                                                    r16 = r119;
                                                                                                                                                    r19 = r118;
                                                                                                                                                    r110 = r127;
                                                                                                                                                    r21 = obj36;
                                                                                                                                                    str2 = str22;
                                                                                                                                                    Result.Companion companion15 = Result.INSTANCE;
                                                                                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                                                                    r0 = r6;
                                                                                                                                                    obj6 = obj4;
                                                                                                                                                    r20 = r5;
                                                                                                                                                    obj7 = obj2;
                                                                                                                                                    r14 = r9;
                                                                                                                                                    r13 = r8;
                                                                                                                                                    r12 = r11;
                                                                                                                                                    r113 = r16;
                                                                                                                                                    r112 = r19;
                                                                                                                                                    r111 = r110;
                                                                                                                                                    r22 = r21;
                                                                                                                                                    str3 = str2;
                                                                                                                                                }
                                                                                                                                            } catch (Throwable th24) {
                                                                                                                                                th = th24;
                                                                                                                                                i17 = i19;
                                                                                                                                                PersistedLiveChannelCache persistedLiveChannelCache21 = persistedLiveChannelCache18;
                                                                                                                                                r9 = z29;
                                                                                                                                                r5 = persistedLiveChannelCache21;
                                                                                                                                                r11 = i16;
                                                                                                                                                r19 = r48;
                                                                                                                                                r16 = r47;
                                                                                                                                                obj2 = obj63;
                                                                                                                                                r6 = i17;
                                                                                                                                                obj4 = mainActivity24;
                                                                                                                                                r8 = map25;
                                                                                                                                                r110 = obj65;
                                                                                                                                                r21 = obj64;
                                                                                                                                                str2 = str42;
                                                                                                                                            }
                                                                                                                                        } catch (Throwable th25) {
                                                                                                                                            th = th25;
                                                                                                                                            i17 = i14;
                                                                                                                                            PersistedLiveChannelCache persistedLiveChannelCache22 = persistedLiveChannelCache18;
                                                                                                                                            r9 = z29;
                                                                                                                                            r5 = persistedLiveChannelCache22;
                                                                                                                                            r11 = i16;
                                                                                                                                            r19 = r48;
                                                                                                                                            r16 = r47;
                                                                                                                                            obj2 = obj63;
                                                                                                                                            r6 = i17;
                                                                                                                                            obj4 = mainActivity24;
                                                                                                                                            r8 = map25;
                                                                                                                                            r110 = obj65;
                                                                                                                                            r21 = obj64;
                                                                                                                                            str2 = str42;
                                                                                                                                            Result.Companion companion16 = Result.INSTANCE;
                                                                                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                                                            r0 = r6;
                                                                                                                                            obj6 = obj4;
                                                                                                                                            r20 = r5;
                                                                                                                                            obj7 = obj2;
                                                                                                                                            r14 = r9;
                                                                                                                                            r13 = r8;
                                                                                                                                            r12 = r11;
                                                                                                                                            r113 = r16;
                                                                                                                                            r112 = r19;
                                                                                                                                            r111 = r110;
                                                                                                                                            r22 = r21;
                                                                                                                                            str3 = str2;
                                                                                                                                            thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                                                                                                            if (thM11379exceptionOrNullimpl != null) {
                                                                                                                                                ?? r59 = r22;
                                                                                                                                                Log.e(r59, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                                                                                                                r23 = r59;
                                                                                                                                            } else {
                                                                                                                                                r23 = r22;
                                                                                                                                            }
                                                                                                                                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                                                                                                                objM11376constructorimpl = null;
                                                                                                                                            }
                                                                                                                                            liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                                                                                                            if (liveChannelCachePayload != null) {
                                                                                                                                                ?? r510 = r111;
                                                                                                                                                String name5 = r112.getName();
                                                                                                                                                if (r20 != 0) {
                                                                                                                                                    size = 0;
                                                                                                                                                } else {
                                                                                                                                                    size = 0;
                                                                                                                                                }
                                                                                                                                                Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name5 + r510 + size);
                                                                                                                                                if (r20 != 0) {
                                                                                                                                                    return r20.getPayload();
                                                                                                                                                }
                                                                                                                                                return null;
                                                                                                                                            }
                                                                                                                                            Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                                                                                                            id = r112.getId();
                                                                                                                                            channels2 = liveChannelCachePayload.getChannels();
                                                                                                                                            obj8 = obj7;
                                                                                                                                            headers = liveChannelCachePayload.getHeaders();
                                                                                                                                            c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                                                                                                            c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                                                                                                            c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                                                                                                            c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                                                                                                            c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                                                                                                            c06022.L$5 = liveChannelCachePayload;
                                                                                                                                            c06022.L$6 = null;
                                                                                                                                            c06022.L$7 = null;
                                                                                                                                            c06022.L$8 = null;
                                                                                                                                            c06022.L$9 = null;
                                                                                                                                            c06022.L$10 = null;
                                                                                                                                            c06022.L$11 = null;
                                                                                                                                            c06022.L$12 = null;
                                                                                                                                            c06022.J$0 = j2;
                                                                                                                                            c06022.Z$0 = r14;
                                                                                                                                            c06022.I$0 = r12;
                                                                                                                                            c06022.I$1 = r0;
                                                                                                                                            c06022.label = 12;
                                                                                                                                            if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                                                                                                                return obj8;
                                                                                                                                            }
                                                                                                                                            return liveChannelCachePayload;
                                                                                                                                        }
                                                                                                                                    } catch (Throwable th26) {
                                                                                                                                        th = th26;
                                                                                                                                        i17 = i14;
                                                                                                                                        i16 = i18 == true ? 1 : 0;
                                                                                                                                    }
                                                                                                                                } catch (Throwable th27) {
                                                                                                                                    th = th27;
                                                                                                                                    i16 = i15;
                                                                                                                                }
                                                                                                                            } catch (Throwable th28) {
                                                                                                                                th = th28;
                                                                                                                                obj60 = obj57;
                                                                                                                                i12 = i10;
                                                                                                                                z27 = z28;
                                                                                                                                r5 = persistedLiveChannelCache17;
                                                                                                                                r6 = i11;
                                                                                                                                obj4 = mainActivity22;
                                                                                                                                obj2 = obj60;
                                                                                                                                r9 = z27;
                                                                                                                                r8 = map24;
                                                                                                                                r11 = i12;
                                                                                                                                r16 = r140;
                                                                                                                                r19 = r46;
                                                                                                                                r110 = obj59;
                                                                                                                                r21 = obj58;
                                                                                                                                str2 = str34;
                                                                                                                            }
                                                                                                                        } catch (Throwable th29) {
                                                                                                                            th = th29;
                                                                                                                            i10 = i10 == true ? 1 : 0;
                                                                                                                            i11 = i8;
                                                                                                                            obj60 = obj57;
                                                                                                                            i12 = i10;
                                                                                                                            z27 = z28;
                                                                                                                            r5 = persistedLiveChannelCache17;
                                                                                                                            r6 = i11;
                                                                                                                            obj4 = mainActivity22;
                                                                                                                            obj2 = obj60;
                                                                                                                            r9 = z27;
                                                                                                                            r8 = map24;
                                                                                                                            r11 = i12;
                                                                                                                            r16 = r140;
                                                                                                                            r19 = r46;
                                                                                                                            r110 = obj59;
                                                                                                                            r21 = obj58;
                                                                                                                            str2 = str34;
                                                                                                                            Result.Companion companion17 = Result.INSTANCE;
                                                                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                                            r0 = r6;
                                                                                                                            obj6 = obj4;
                                                                                                                            r20 = r5;
                                                                                                                            obj7 = obj2;
                                                                                                                            r14 = r9;
                                                                                                                            r13 = r8;
                                                                                                                            r12 = r11;
                                                                                                                            r113 = r16;
                                                                                                                            r112 = r19;
                                                                                                                            r111 = r110;
                                                                                                                            r22 = r21;
                                                                                                                            str3 = str2;
                                                                                                                            thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                                                                                            if (thM11379exceptionOrNullimpl != null) {
                                                                                                                                ?? r511 = r22;
                                                                                                                                Log.e(r511, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                                                                                                r23 = r511;
                                                                                                                            } else {
                                                                                                                                r23 = r22;
                                                                                                                            }
                                                                                                                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                                                                                                objM11376constructorimpl = null;
                                                                                                                            }
                                                                                                                            liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                                                                                            if (liveChannelCachePayload != null) {
                                                                                                                                ?? r512 = r111;
                                                                                                                                String name6 = r112.getName();
                                                                                                                                if (r20 != 0) {
                                                                                                                                    size = 0;
                                                                                                                                } else {
                                                                                                                                    size = 0;
                                                                                                                                }
                                                                                                                                Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name6 + r512 + size);
                                                                                                                                if (r20 != 0) {
                                                                                                                                    return r20.getPayload();
                                                                                                                                }
                                                                                                                                return null;
                                                                                                                            }
                                                                                                                            Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                                                                                            id = r112.getId();
                                                                                                                            channels2 = liveChannelCachePayload.getChannels();
                                                                                                                            obj8 = obj7;
                                                                                                                            headers = liveChannelCachePayload.getHeaders();
                                                                                                                            c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                                                                                            c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                                                                                            c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                                                                                            c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                                                                                            c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                                                                                            c06022.L$5 = liveChannelCachePayload;
                                                                                                                            c06022.L$6 = null;
                                                                                                                            c06022.L$7 = null;
                                                                                                                            c06022.L$8 = null;
                                                                                                                            c06022.L$9 = null;
                                                                                                                            c06022.L$10 = null;
                                                                                                                            c06022.L$11 = null;
                                                                                                                            c06022.L$12 = null;
                                                                                                                            c06022.J$0 = j2;
                                                                                                                            c06022.Z$0 = r14;
                                                                                                                            c06022.I$0 = r12;
                                                                                                                            c06022.I$1 = r0;
                                                                                                                            c06022.label = 12;
                                                                                                                            if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                                                                                                return obj8;
                                                                                                                            }
                                                                                                                            return liveChannelCachePayload;
                                                                                                                        }
                                                                                                                    } catch (Throwable th30) {
                                                                                                                        th = th30;
                                                                                                                        z28 = z28 ? 1 : 0;
                                                                                                                    }
                                                                                                                } catch (Throwable th31) {
                                                                                                                    th = th31;
                                                                                                                }
                                                                                                            } catch (Throwable th32) {
                                                                                                                th = th32;
                                                                                                                boolean z30 = z26 ? 1 : 0;
                                                                                                                i11 = i8;
                                                                                                                obj60 = obj57;
                                                                                                                i12 = i10;
                                                                                                                z27 = z26;
                                                                                                                r5 = persistedLiveChannelCache17;
                                                                                                                r6 = i11;
                                                                                                                obj4 = mainActivity22;
                                                                                                                obj2 = obj60;
                                                                                                                r9 = z27;
                                                                                                                r8 = map24;
                                                                                                                r11 = i12;
                                                                                                                r16 = r140;
                                                                                                                r19 = r46;
                                                                                                                r110 = obj59;
                                                                                                                r21 = obj58;
                                                                                                                str2 = str34;
                                                                                                                Result.Companion companion18 = Result.INSTANCE;
                                                                                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                                r0 = r6;
                                                                                                                obj6 = obj4;
                                                                                                                r20 = r5;
                                                                                                                obj7 = obj2;
                                                                                                                r14 = r9;
                                                                                                                r13 = r8;
                                                                                                                r12 = r11;
                                                                                                                r113 = r16;
                                                                                                                r112 = r19;
                                                                                                                r111 = r110;
                                                                                                                r22 = r21;
                                                                                                                str3 = str2;
                                                                                                                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                                                                                if (thM11379exceptionOrNullimpl != null) {
                                                                                                                    ?? r513 = r22;
                                                                                                                    Log.e(r513, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                                                                                    r23 = r513;
                                                                                                                } else {
                                                                                                                    r23 = r22;
                                                                                                                }
                                                                                                                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                                                                                    objM11376constructorimpl = null;
                                                                                                                }
                                                                                                                liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                                                                                if (liveChannelCachePayload != null) {
                                                                                                                    ?? r514 = r111;
                                                                                                                    String name7 = r112.getName();
                                                                                                                    if (r20 != 0) {
                                                                                                                        size = 0;
                                                                                                                    } else {
                                                                                                                        size = 0;
                                                                                                                    }
                                                                                                                    Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name7 + r514 + size);
                                                                                                                    if (r20 != 0) {
                                                                                                                        return r20.getPayload();
                                                                                                                    }
                                                                                                                    return null;
                                                                                                                }
                                                                                                                Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                                                                                id = r112.getId();
                                                                                                                channels2 = liveChannelCachePayload.getChannels();
                                                                                                                obj8 = obj7;
                                                                                                                headers = liveChannelCachePayload.getHeaders();
                                                                                                                c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                                                                                c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                                                                                c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                                                                                c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                                                                                c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                                                                                c06022.L$5 = liveChannelCachePayload;
                                                                                                                c06022.L$6 = null;
                                                                                                                c06022.L$7 = null;
                                                                                                                c06022.L$8 = null;
                                                                                                                c06022.L$9 = null;
                                                                                                                c06022.L$10 = null;
                                                                                                                c06022.L$11 = null;
                                                                                                                c06022.L$12 = null;
                                                                                                                c06022.J$0 = j2;
                                                                                                                c06022.Z$0 = r14;
                                                                                                                c06022.I$0 = r12;
                                                                                                                c06022.I$1 = r0;
                                                                                                                c06022.label = 12;
                                                                                                                if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                                                                                    return obj8;
                                                                                                                }
                                                                                                                return liveChannelCachePayload;
                                                                                                            }
                                                                                                        } catch (Throwable th33) {
                                                                                                            th = th33;
                                                                                                            boolean z31 = z26 ? 1 : 0;
                                                                                                            i10 = i9;
                                                                                                        }
                                                                                                    }
                                                                                                    return obj51;
                                                                                                } catch (Throwable th34) {
                                                                                                    th = th34;
                                                                                                    z24 = z25;
                                                                                                    r45 = z24;
                                                                                                    obj54 = obj23;
                                                                                                    r19 = r2;
                                                                                                    r16 = r34;
                                                                                                    r5 = persistedLiveChannelCache11;
                                                                                                    r11 = i6;
                                                                                                    r6 = r45;
                                                                                                    obj4 = mainActivity19;
                                                                                                    obj2 = obj54;
                                                                                                    r9 = z16;
                                                                                                    r8 = map10;
                                                                                                    r110 = obj53;
                                                                                                    r21 = obj52;
                                                                                                    str2 = str28;
                                                                                                }
                                                                                            } catch (Throwable th35) {
                                                                                                th = th35;
                                                                                                i6 = i6 == true ? 1 : 0;
                                                                                                z24 = z23 ? 1 : 0;
                                                                                                r45 = z24;
                                                                                                obj54 = obj23;
                                                                                                r19 = r2;
                                                                                                r16 = r34;
                                                                                                r5 = persistedLiveChannelCache11;
                                                                                                r11 = i6;
                                                                                                r6 = r45;
                                                                                                obj4 = mainActivity19;
                                                                                                obj2 = obj54;
                                                                                                r9 = z16;
                                                                                                r8 = map10;
                                                                                                r110 = obj53;
                                                                                                r21 = obj52;
                                                                                                str2 = str28;
                                                                                                Result.Companion companion19 = Result.INSTANCE;
                                                                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                                                r0 = r6;
                                                                                                obj6 = obj4;
                                                                                                r20 = r5;
                                                                                                obj7 = obj2;
                                                                                                r14 = r9;
                                                                                                r13 = r8;
                                                                                                r12 = r11;
                                                                                                r113 = r16;
                                                                                                r112 = r19;
                                                                                                r111 = r110;
                                                                                                r22 = r21;
                                                                                                str3 = str2;
                                                                                                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                                                                if (thM11379exceptionOrNullimpl != null) {
                                                                                                    ?? r515 = r22;
                                                                                                    Log.e(r515, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                                                                    r23 = r515;
                                                                                                } else {
                                                                                                    r23 = r22;
                                                                                                }
                                                                                                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                                                                    objM11376constructorimpl = null;
                                                                                                }
                                                                                                liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                                                                if (liveChannelCachePayload != null) {
                                                                                                    ?? r516 = r111;
                                                                                                    String name8 = r112.getName();
                                                                                                    if (r20 != 0) {
                                                                                                        size = 0;
                                                                                                    } else {
                                                                                                        size = 0;
                                                                                                    }
                                                                                                    Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name8 + r516 + size);
                                                                                                    if (r20 != 0) {
                                                                                                        return r20.getPayload();
                                                                                                    }
                                                                                                    return null;
                                                                                                }
                                                                                                Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                                                                id = r112.getId();
                                                                                                channels2 = liveChannelCachePayload.getChannels();
                                                                                                obj8 = obj7;
                                                                                                headers = liveChannelCachePayload.getHeaders();
                                                                                                c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                                                                c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                                                                c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                                                                c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                                                                c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                                                                c06022.L$5 = liveChannelCachePayload;
                                                                                                c06022.L$6 = null;
                                                                                                c06022.L$7 = null;
                                                                                                c06022.L$8 = null;
                                                                                                c06022.L$9 = null;
                                                                                                c06022.L$10 = null;
                                                                                                c06022.L$11 = null;
                                                                                                c06022.L$12 = null;
                                                                                                c06022.J$0 = j2;
                                                                                                c06022.Z$0 = r14;
                                                                                                c06022.I$0 = r12;
                                                                                                c06022.I$1 = r0;
                                                                                                c06022.label = 12;
                                                                                                if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                                                                    return obj8;
                                                                                                }
                                                                                                return liveChannelCachePayload;
                                                                                            }
                                                                                        } catch (Throwable th36) {
                                                                                            th = th36;
                                                                                        }
                                                                                    } catch (Throwable th37) {
                                                                                        th = th37;
                                                                                        i6 = i5;
                                                                                    }
                                                                                } catch (Throwable th38) {
                                                                                    th = th38;
                                                                                    boolean z32 = r33 == true ? 1 : 0;
                                                                                    i6 = i5;
                                                                                    obj54 = obj23;
                                                                                    r45 = r33;
                                                                                }
                                                                            }
                                                                        } catch (Throwable th39) {
                                                                            th = th39;
                                                                            obj12 = obj19;
                                                                            persistedLiveChannelCache6 = persistedLiveChannelCache5;
                                                                            obj16 = obj12;
                                                                            r27 = r26;
                                                                            z8 = z7;
                                                                            obj15 = obj11;
                                                                            obj14 = obj13;
                                                                            str5 = str4;
                                                                            r6 = r25;
                                                                            r8 = map3;
                                                                            obj4 = mainActivity5;
                                                                            j2 = j2;
                                                                            r16 = r27;
                                                                            r9 = z4;
                                                                            r5 = persistedLiveChannelCache6;
                                                                            obj2 = obj16;
                                                                            r11 = z8;
                                                                            r19 = r24;
                                                                            r110 = obj15;
                                                                            r21 = obj14;
                                                                            str2 = str5;
                                                                        }
                                                                    } else {
                                                                        obj12 = obj19;
                                                                        try {
                                                                            if (r24 instanceof Provider.Mac) {
                                                                                MacProvider macProvider2 = ((Provider.Mac) r24).getMacProvider();
                                                                                c06022.L$0 = mainActivity5;
                                                                                c06022.L$1 = r24;
                                                                                c06022.L$2 = persistedLiveChannelCache5;
                                                                                c06022.L$3 = SpillingKt.nullOutSpilledVariable(r26);
                                                                                c06022.L$4 = map3;
                                                                                c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                                                c06022.J$0 = j2;
                                                                                c06022.Z$0 = z4;
                                                                                c06022.I$0 = z7 ? 1 : 0;
                                                                                c06022.I$1 = r25;
                                                                                c06022.I$2 = 0;
                                                                                c06022.label = 10;
                                                                                objFetchMacStbChannels = MainActivityMacStbKt.fetchMacStbChannels(mainActivity5, macProvider2, c06022);
                                                                                obj51 = obj12;
                                                                                if (objFetchMacStbChannels != obj12) {
                                                                                    r118 = r24;
                                                                                    r32 = r25;
                                                                                    map9 = map3;
                                                                                    mainActivity9 = mainActivity5;
                                                                                    j2 = j2;
                                                                                    r119 = r26;
                                                                                    z15 = z4;
                                                                                    objFetchMacStbChannels2 = objFetchMacStbChannels;
                                                                                    persistedLiveChannelCache13 = persistedLiveChannelCache5;
                                                                                    obj37 = obj12;
                                                                                    r129 = z7;
                                                                                    r127 = obj11;
                                                                                    obj36 = obj13;
                                                                                    str22 = str4;
                                                                                    list = (List) objFetchMacStbChannels2;
                                                                                    if (list.isEmpty()) {
                                                                                        list = null;
                                                                                    }
                                                                                    if (list != null) {
                                                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(list, map9);
                                                                                        coroutine_suspended = mainActivity9;
                                                                                        r49 = r32;
                                                                                        r50 = persistedLiveChannelCache13;
                                                                                        obj68 = obj37;
                                                                                        r51 = z15;
                                                                                        r52 = map9;
                                                                                        r141 = r129;
                                                                                        r15 = r119;
                                                                                        r17 = r118;
                                                                                        r18 = r127;
                                                                                        obj3 = obj36;
                                                                                        str = str22;
                                                                                    } else {
                                                                                        liveChannelCachePayload2 = null;
                                                                                        coroutine_suspended = mainActivity9;
                                                                                        r49 = r32;
                                                                                        r50 = persistedLiveChannelCache13;
                                                                                        obj68 = obj37;
                                                                                        r51 = z15;
                                                                                        r52 = map9;
                                                                                        r141 = r129;
                                                                                        r15 = r119;
                                                                                        r17 = r118;
                                                                                        r18 = r127;
                                                                                        obj3 = obj36;
                                                                                        str = str22;
                                                                                    }
                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                                    r0 = r49;
                                                                                    obj6 = coroutine_suspended;
                                                                                    r20 = r50;
                                                                                    obj7 = obj68;
                                                                                    r14 = r51;
                                                                                    r13 = r52;
                                                                                    r12 = r141;
                                                                                    r113 = r15;
                                                                                    r112 = r17;
                                                                                    r111 = r18;
                                                                                    r22 = obj3;
                                                                                    str3 = str;
                                                                                }
                                                                            } else {
                                                                                if (r24 instanceof Provider.MediaHub) {
                                                                                    throw new NoWhenBranchMatchedException();
                                                                                }
                                                                                c06022.L$0 = mainActivity5;
                                                                                c06022.L$1 = r24;
                                                                                c06022.L$2 = persistedLiveChannelCache5;
                                                                                c06022.L$3 = SpillingKt.nullOutSpilledVariable(r26);
                                                                                c06022.L$4 = map3;
                                                                                c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                                                c06022.J$0 = j2;
                                                                                c06022.Z$0 = z4;
                                                                                c06022.I$0 = z7 ? 1 : 0;
                                                                                c06022.I$1 = r25;
                                                                                c06022.I$2 = 0;
                                                                                c06022.label = 11;
                                                                                objFetchChannels = MediaHubClient.INSTANCE.fetchChannels(((Provider.MediaHub) r24).getMediaHubProvider(), (Map) r26, c06022);
                                                                                obj51 = obj12;
                                                                                if (objFetchChannels != obj12) {
                                                                                    r118 = r24;
                                                                                    r32 = r25;
                                                                                    map9 = map3;
                                                                                    mainActivity9 = mainActivity5;
                                                                                    j2 = j2;
                                                                                    r119 = r26;
                                                                                    z15 = z4;
                                                                                    objFetchMacStbChannels2 = objFetchChannels;
                                                                                    persistedLiveChannelCache13 = persistedLiveChannelCache5;
                                                                                    obj37 = obj12;
                                                                                    r129 = z7;
                                                                                    r127 = obj11;
                                                                                    obj36 = obj13;
                                                                                    str22 = str4;
                                                                                    list2 = (List) objFetchMacStbChannels2;
                                                                                    if (list2.isEmpty()) {
                                                                                        list2 = null;
                                                                                    }
                                                                                    if (list2 != null) {
                                                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(list2, map9);
                                                                                        coroutine_suspended = mainActivity9;
                                                                                        r49 = r32;
                                                                                        r50 = persistedLiveChannelCache13;
                                                                                        obj68 = obj37;
                                                                                        r51 = z15;
                                                                                        r52 = map9;
                                                                                        r141 = r129;
                                                                                        r15 = r119;
                                                                                        r17 = r118;
                                                                                        r18 = r127;
                                                                                        obj3 = obj36;
                                                                                        str = str22;
                                                                                    } else {
                                                                                        liveChannelCachePayload2 = null;
                                                                                        coroutine_suspended = mainActivity9;
                                                                                        r49 = r32;
                                                                                        r50 = persistedLiveChannelCache13;
                                                                                        obj68 = obj37;
                                                                                        r51 = z15;
                                                                                        r52 = map9;
                                                                                        r141 = r129;
                                                                                        r15 = r119;
                                                                                        r17 = r118;
                                                                                        r18 = r127;
                                                                                        obj3 = obj36;
                                                                                        str = str22;
                                                                                    }
                                                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                                                    r0 = r49;
                                                                                    obj6 = coroutine_suspended;
                                                                                    r20 = r50;
                                                                                    obj7 = obj68;
                                                                                    r14 = r51;
                                                                                    r13 = r52;
                                                                                    r12 = r141;
                                                                                    r113 = r15;
                                                                                    r112 = r17;
                                                                                    r111 = r18;
                                                                                    r22 = obj3;
                                                                                    str3 = str;
                                                                                }
                                                                            }
                                                                            return obj51;
                                                                        } catch (Throwable th40) {
                                                                            th = th40;
                                                                            persistedLiveChannelCache6 = persistedLiveChannelCache5;
                                                                            obj16 = obj12;
                                                                            r27 = r26;
                                                                            z8 = z7;
                                                                            obj15 = obj11;
                                                                            obj14 = obj13;
                                                                            str5 = str4;
                                                                            r6 = r25;
                                                                            r8 = map3;
                                                                            obj4 = mainActivity5;
                                                                            j2 = j2;
                                                                            r16 = r27;
                                                                            r9 = z4;
                                                                            r5 = persistedLiveChannelCache6;
                                                                            obj2 = obj16;
                                                                            r11 = z8;
                                                                            r19 = r24;
                                                                            r110 = obj15;
                                                                            r21 = obj14;
                                                                            str2 = str5;
                                                                            Result.Companion companion110 = Result.INSTANCE;
                                                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                            r0 = r6;
                                                                            obj6 = obj4;
                                                                            r20 = r5;
                                                                            obj7 = obj2;
                                                                            r14 = r9;
                                                                            r13 = r8;
                                                                            r12 = r11;
                                                                            r113 = r16;
                                                                            r112 = r19;
                                                                            r111 = r110;
                                                                            r22 = r21;
                                                                            str3 = str2;
                                                                        }
                                                                    }
                                                                } catch (Throwable th41) {
                                                                    th = th41;
                                                                    obj12 = obj19;
                                                                }
                                                                persistedLiveChannelCache6 = persistedLiveChannelCache5;
                                                                obj16 = obj12;
                                                                r27 = r26;
                                                                z8 = z7;
                                                                obj15 = obj11;
                                                                obj14 = obj13;
                                                                str5 = str4;
                                                                r6 = r25;
                                                                r8 = map3;
                                                                obj4 = mainActivity5;
                                                                j2 = j2;
                                                                r16 = r27;
                                                                r9 = z4;
                                                                r5 = persistedLiveChannelCache6;
                                                                obj2 = obj16;
                                                                r11 = z8;
                                                                r19 = r24;
                                                                r110 = obj15;
                                                                r21 = obj14;
                                                                str2 = str5;
                                                                Result.Companion companion111 = Result.INSTANCE;
                                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                                r0 = r6;
                                                                obj6 = obj4;
                                                                r20 = r5;
                                                                obj7 = obj2;
                                                                r14 = r9;
                                                                r13 = r8;
                                                                r12 = r11;
                                                                r113 = r16;
                                                                r112 = r19;
                                                                r111 = r110;
                                                                r22 = r21;
                                                                str3 = str2;
                                                            }
                                                        } catch (Throwable th42) {
                                                            th = th42;
                                                            r26 = provider;
                                                        }
                                                    }
                                                    return obj20;
                                                } catch (Throwable th43) {
                                                    th = th43;
                                                }
                                            } catch (Throwable th44) {
                                                th = th44;
                                                r26 = map;
                                            }
                                        }
                                    } catch (Throwable th45) {
                                        th = th45;
                                        r26 = map;
                                        str4 = " providerId=";
                                        obj11 = " channels=";
                                        obj12 = obj10;
                                        persistedLiveChannelCache5 = persistedLiveChannelCache4;
                                        obj13 = "USER_M3U_SYNC";
                                        z7 = zIsFile;
                                        j2 = j4;
                                    }
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r517 = r22;
                                        Log.e(r517, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r517;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r518 = r111;
                                        String name9 = r112.getName();
                                        if (r20 != 0 || (payload = r20.getPayload()) == null || (channels = payload.getChannels()) == null) {
                                            size = 0;
                                        } else {
                                            size = channels.size();
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name9 + r518 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 1:
                                    boolean z33 = c06022.Z$0;
                                    j3 = c06022.J$0;
                                    Provider provider2 = (Provider) c06022.L$1;
                                    MainActivity mainActivity32 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    z4 = z33;
                                    obj9 = objFetchMacStbChannels2;
                                    r24 = provider2;
                                    mainActivity5 = mainActivity32;
                                    persistedLiveChannelCache4 = (PersistedLiveChannelCache) obj9;
                                    z5 = r24 instanceof Provider.M3u8;
                                    if (z5) {
                                        zIsFile = ((Provider.M3u8) r24).getM3u8Provider().isFile();
                                    } else if (r24 instanceof Provider.Html) {
                                        zIsFile = ((Provider.Html) r24).getHtmlProvider().isFile();
                                    } else {
                                        zIsFile = false;
                                    }
                                    if (persistedLiveChannelCache4 != null) {
                                    }
                                    String name10 = r24.getName();
                                    String id4 = r24.getId();
                                    String stableId2 = r24.getStableId();
                                    obj10 = coroutine_suspended;
                                    String source3 = r24.getSource();
                                    j4 = j3;
                                    if (persistedLiveChannelCache4 != null) {
                                        z6 = true;
                                    } else {
                                        z6 = false;
                                    }
                                    Log.d("USER_M3U_SYNC", "loadChannelsForManagedSync provider=" + name10 + " providerId=" + id4 + " stableId=" + stableId2 + " source=" + source3 + " forceRefresh=" + z4 + " isLocalFileProvider=" + zIsFile + " hasPersistedCache=" + z6 + " isCacheFresh=" + r25);
                                    if (z4) {
                                    }
                                    map = new HashMap();
                                    if (r24 instanceof Provider.Service) {
                                        Provider.Service service2 = (Provider.Service) r24;
                                        userAgent7 = service2.getServiceProvider().getUserAgent();
                                        if (userAgent7 != null) {
                                            map.put("User-Agent", userAgent7);
                                            Unit unit23 = Unit.INSTANCE;
                                        }
                                        referer7 = service2.getServiceProvider().getReferer();
                                        if (referer7 != null) {
                                            map.put(HttpHeaders.REFERER, referer7);
                                            Unit unit24 = Unit.INSTANCE;
                                        }
                                        origin7 = service2.getServiceProvider().getOrigin();
                                        if (origin7 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin7);
                                            Unit unit25 = Unit.INSTANCE;
                                        }
                                    } else if (z5) {
                                        Provider.M3u8 m3u10 = (Provider.M3u8) r24;
                                        userAgent5 = m3u10.getM3u8Provider().getUserAgent();
                                        if (userAgent5 != null) {
                                            map.put("User-Agent", userAgent5);
                                            Unit unit26 = Unit.INSTANCE;
                                        }
                                        referer5 = m3u10.getM3u8Provider().getReferer();
                                        if (referer5 != null) {
                                            map.put(HttpHeaders.REFERER, referer5);
                                            Unit unit27 = Unit.INSTANCE;
                                        }
                                        origin5 = m3u10.getM3u8Provider().getOrigin();
                                        if (origin5 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin5);
                                            Unit unit28 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Html) {
                                        Provider.Html html2 = (Provider.Html) r24;
                                        userAgent4 = html2.getHtmlProvider().getUserAgent();
                                        if (userAgent4 != null) {
                                            map.put("User-Agent", userAgent4);
                                            Unit unit29 = Unit.INSTANCE;
                                        }
                                        referer4 = html2.getHtmlProvider().getReferer();
                                        if (referer4 != null) {
                                            map.put(HttpHeaders.REFERER, referer4);
                                            Unit unit30 = Unit.INSTANCE;
                                        }
                                        origin4 = html2.getHtmlProvider().getOrigin();
                                        if (origin4 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin4);
                                            Unit unit31 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Xtream) {
                                        Provider.Xtream xtream2 = (Provider.Xtream) r24;
                                        userAgent3 = xtream2.getXtreamProvider().getUserAgent();
                                        if (userAgent3 != null) {
                                            map.put("User-Agent", userAgent3);
                                            Unit unit110 = Unit.INSTANCE;
                                        }
                                        referer3 = xtream2.getXtreamProvider().getReferer();
                                        if (referer3 != null) {
                                            map.put(HttpHeaders.REFERER, referer3);
                                            Unit unit111 = Unit.INSTANCE;
                                        }
                                        origin3 = xtream2.getXtreamProvider().getOrigin();
                                        if (origin3 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin3);
                                            Unit unit112 = Unit.INSTANCE;
                                        }
                                    } else if (r24 instanceof Provider.Mac) {
                                        Provider.Mac mac2 = (Provider.Mac) r24;
                                        userAgent2 = mac2.getMacProvider().getUserAgent();
                                        if (userAgent2 != null) {
                                            map.put("User-Agent", userAgent2);
                                            Unit unit113 = Unit.INSTANCE;
                                        }
                                        referer2 = mac2.getMacProvider().getReferer();
                                        if (referer2 != null) {
                                            map.put(HttpHeaders.REFERER, referer2);
                                            Unit unit114 = Unit.INSTANCE;
                                        }
                                        origin2 = mac2.getMacProvider().getOrigin();
                                        if (origin2 != null) {
                                            map.put(HttpHeaders.ORIGIN, origin2);
                                            Unit unit115 = Unit.INSTANCE;
                                        }
                                    } else {
                                        if (r24 instanceof Provider.MediaHub) {
                                            throw new NoWhenBranchMatchedException();
                                        }
                                        Provider.MediaHub mediaHub2 = (Provider.MediaHub) r24;
                                        userAgent = mediaHub2.getMediaHubProvider().getUserAgent();
                                        if (userAgent != null) {
                                            map.put("User-Agent", userAgent);
                                            Unit unit116 = Unit.INSTANCE;
                                        }
                                        referer = mediaHub2.getMediaHubProvider().getReferer();
                                        if (referer != null) {
                                            map.put(HttpHeaders.REFERER, referer);
                                            Unit unit117 = Unit.INSTANCE;
                                        }
                                        origin = mediaHub2.getMediaHubProvider().getOrigin();
                                        if (origin != null) {
                                            map.put(HttpHeaders.ORIGIN, origin);
                                            Unit unit118 = Unit.INSTANCE;
                                        }
                                    }
                                    if (map.isEmpty()) {
                                        map2 = map;
                                    } else {
                                        map2 = null;
                                    }
                                    if (map2 != null) {
                                        map3 = new HashMap(map2);
                                    } else {
                                        map3 = null;
                                    }
                                    Result.Companion companion20 = Result.INSTANCE;
                                    if (r24 instanceof Provider.Service) {
                                        ServiceProvider serviceProvider2 = ((Provider.Service) r24).getServiceProvider();
                                        HashMap map210 = map;
                                        c06022.L$0 = mainActivity5;
                                        c06022.L$1 = r24;
                                        c06022.L$2 = persistedLiveChannelCache4;
                                        c06022.L$3 = map;
                                        c06022.L$4 = map3;
                                        c06022.L$5 = mainActivity5;
                                        z10 = zIsFile;
                                        j5 = j4;
                                        c06022.J$0 = j5;
                                        c06022.Z$0 = z4;
                                        z11 = z10;
                                        c06022.I$0 = z11 ? 1 : 0;
                                        c06022.I$1 = r25;
                                        persistedLiveChannelCache7 = persistedLiveChannelCache4;
                                        c06022.I$2 = 0;
                                        c06022.label = 2;
                                        serviceProviderJson = readServiceProviderJson(mainActivity5, serviceProvider2, map210, c06022);
                                        obj17 = obj10;
                                        obj51 = obj17;
                                        if (serviceProviderJson != obj17) {
                                            obj18 = serviceProviderJson;
                                            z12 = z4;
                                            r1 = r24;
                                            r28 = r25;
                                            map4 = map3;
                                            mainActivity6 = mainActivity5;
                                            persistedLiveChannelCache8 = persistedLiveChannelCache7;
                                            i = 0;
                                            map11 = map;
                                            obj24 = obj17;
                                            r120 = z11;
                                            mainActivity11 = mainActivity5;
                                            obj25 = "USER_M3U_SYNC";
                                            str15 = (String) obj18;
                                            if (IptvnatorParserKt.isIptvnatorBackup(str15)) {
                                                iptvnatorBackup = IptvnatorParserKt.parseIptvnatorBackup(str15);
                                                it = iptvnatorBackup.iterator();
                                                str43 = str43;
                                                obj24 = obj24;
                                                while (true) {
                                                    if (it.hasNext()) {
                                                        next = it.next();
                                                        iptvnatorPlaylistEntry3 = (IptvnatorPlaylistEntry) next;
                                                        str17 = str43;
                                                        obj29 = obj24;
                                                        if (!Intrinsics.areEqual(iptvnatorPlaylistEntry3.getPortalType(), "stalker")) {
                                                            str17 = str17;
                                                            obj29 = obj29;
                                                            if (StringsKt.isBlank(macAddress)) {
                                                            }
                                                        }
                                                        obj24 = obj29;
                                                        str43 = str17;
                                                    } else {
                                                        str17 = str43;
                                                        obj29 = obj24;
                                                        next = null;
                                                    }
                                                }
                                                iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) next;
                                                if (iptvnatorPlaylistEntry != null) {
                                                    title = iptvnatorPlaylistEntry.getTitle();
                                                    if (StringsKt.isBlank(title)) {
                                                        title = ((Provider.Service) r1).getServiceProvider().getName();
                                                    }
                                                    String portalUrl3 = iptvnatorPlaylistEntry.getPortalUrl();
                                                    Intrinsics.checkNotNull(portalUrl3);
                                                    String macAddress3 = iptvnatorPlaylistEntry.getMacAddress();
                                                    Intrinsics.checkNotNull(macAddress3);
                                                    MacProvider macProvider3 = new MacProvider(title, portalUrl3, macAddress3, null, null, ((Provider.Service) r1).getServiceProvider().getUserAgent(), ((Provider.Service) r1).getServiceProvider().getReferer(), ((Provider.Service) r1).getServiceProvider().getOrigin(), ((Provider.Service) r1).getServiceProvider().getStableId(), ((Provider.Service) r1).getServiceProvider().getPosterUrl(), null, 1048, null);
                                                    Result.Companion companion21 = Result.INSTANCE;
                                                    c06022.L$0 = mainActivity6;
                                                    c06022.L$1 = r1;
                                                    c06022.L$2 = persistedLiveChannelCache8;
                                                    c06022.L$3 = map11;
                                                    c06022.L$4 = map4;
                                                    r41 = r1;
                                                    c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                    c06022.L$6 = str15;
                                                    c06022.L$7 = SpillingKt.nullOutSpilledVariable(iptvnatorBackup);
                                                    c06022.L$8 = SpillingKt.nullOutSpilledVariable(macProvider3);
                                                    c06022.L$9 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                    c06022.L$10 = iptvnatorPlaylistEntry;
                                                    c06022.J$0 = j5;
                                                    c06022.Z$0 = z12;
                                                    c06022.I$0 = r120 == true ? 1 : 0;
                                                    c06022.I$1 = r28;
                                                    c06022.I$2 = i;
                                                    c06022.I$3 = 0;
                                                    c06022.label = 3;
                                                    objFetchMacStbChannels2 = MainActivityMacStbKt.fetchMacStbChannels(mainActivity11, macProvider3, c06022);
                                                    obj31 = obj29;
                                                    obj51 = obj31;
                                                    if (objFetchMacStbChannels2 != obj31) {
                                                        map14 = map11;
                                                        map15 = map4;
                                                        iptvnatorPlaylistEntry2 = iptvnatorPlaylistEntry;
                                                        mainActivity13 = mainActivity6;
                                                        str19 = str15;
                                                        persistedLiveChannelCache12 = persistedLiveChannelCache8;
                                                        r35 = r41;
                                                        r38 = r28;
                                                        obj39 = obj31;
                                                        z19 = z12;
                                                        r131 = r120;
                                                        r130 = r50;
                                                        obj38 = obj25;
                                                        str23 = str17;
                                                        objM11376constructorimpl2 = Result.m11376constructorimpl((List) objFetchMacStbChannels2);
                                                        persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                                        r118 = r35;
                                                        map19 = map15;
                                                        r32 = r38;
                                                        map18 = map14;
                                                        obj37 = obj39;
                                                        z15 = z19;
                                                        r128 = r131;
                                                        r127 = r130;
                                                        mainActivity12 = mainActivity13;
                                                        obj36 = obj38;
                                                        str22 = str23;
                                                        str15 = str19;
                                                        j2 = j5;
                                                        r119 = map18;
                                                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                            objM11376constructorimpl2 = null;
                                                        }
                                                        channels3 = (List) objM11376constructorimpl2;
                                                        if (channels3 == null) {
                                                            channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                            break;
                                                        } else {
                                                            if (channels3.isEmpty()) {
                                                                channels3 = null;
                                                            }
                                                            if (channels3 == null) {
                                                                channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                                break;
                                                            }
                                                        }
                                                        map9 = map19;
                                                        r32 = r32;
                                                        obj37 = obj37;
                                                        z15 = z15;
                                                        r128 = r128;
                                                        r119 = r119;
                                                        r118 = r118;
                                                        r127 = r127;
                                                        mainActivity12 = mainActivity12;
                                                        obj36 = obj36;
                                                        str22 = str22;
                                                        if (channels3 == null) {
                                                            channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                                        }
                                                        if (!channels3.isEmpty()) {
                                                            channels3 = null;
                                                        }
                                                        if (channels3 != null) {
                                                            liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                                            r141 = r128;
                                                            r50 = persistedLiveChannelCache8;
                                                            coroutine_suspended = mainActivity12;
                                                            r49 = r32;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        } else {
                                                            r129 = r128;
                                                            persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                                            mainActivity9 = mainActivity12;
                                                            liveChannelCachePayload2 = null;
                                                            coroutine_suspended = mainActivity9;
                                                            r49 = r32;
                                                            r50 = persistedLiveChannelCache13;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r141 = r129;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        }
                                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                        r0 = r49;
                                                        obj6 = coroutine_suspended;
                                                        r20 = r50;
                                                        obj7 = obj68;
                                                        r14 = r51;
                                                        r13 = r52;
                                                        r12 = r141;
                                                        r113 = r15;
                                                        r112 = r17;
                                                        r111 = r18;
                                                        r22 = obj3;
                                                        str3 = str;
                                                    }
                                                } else {
                                                    obj28 = obj29;
                                                    str16 = str17;
                                                }
                                            } else {
                                                str16 = " providerId=";
                                                obj28 = obj24;
                                            }
                                            r118 = r1;
                                            mainActivity12 = mainActivity6;
                                            j2 = j5;
                                            channels3 = null;
                                            r119 = map11;
                                            r32 = r28;
                                            obj37 = obj28;
                                            z15 = z12;
                                            map9 = map4;
                                            r128 = r120;
                                            r127 = r50;
                                            obj36 = obj25;
                                            str22 = str16;
                                            if (channels3 == null) {
                                                channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                            }
                                            if (!channels3.isEmpty()) {
                                                channels3 = null;
                                            }
                                            if (channels3 != null) {
                                                liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                                r141 = r128;
                                                r50 = persistedLiveChannelCache8;
                                                coroutine_suspended = mainActivity12;
                                                r49 = r32;
                                                obj68 = obj37;
                                                r51 = z15;
                                                r52 = map9;
                                                r15 = r119;
                                                r17 = r118;
                                                r18 = r127;
                                                obj3 = obj36;
                                                str = str22;
                                            } else {
                                                r129 = r128;
                                                persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                                mainActivity9 = mainActivity12;
                                                liveChannelCachePayload2 = null;
                                                coroutine_suspended = mainActivity9;
                                                r49 = r32;
                                                r50 = persistedLiveChannelCache13;
                                                obj68 = obj37;
                                                r51 = z15;
                                                r52 = map9;
                                                r141 = r129;
                                                r15 = r119;
                                                r17 = r118;
                                                r18 = r127;
                                                obj3 = obj36;
                                                str = str22;
                                            }
                                            objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                            r0 = r49;
                                            obj6 = coroutine_suspended;
                                            r20 = r50;
                                            obj7 = obj68;
                                            r14 = r51;
                                            r13 = r52;
                                            r12 = r141;
                                            r113 = r15;
                                            r112 = r17;
                                            r111 = r18;
                                            r22 = obj3;
                                            str3 = str;
                                            break;
                                        }
                                        return obj51;
                                    }
                                    str4 = " providerId=";
                                    obj11 = " channels=";
                                    obj19 = obj10;
                                    persistedLiveChannelCache5 = persistedLiveChannelCache4;
                                    obj13 = "USER_M3U_SYNC";
                                    z7 = zIsFile;
                                    j2 = j4;
                                    if (r24 instanceof Provider.M3u8) {
                                        map5 = new HashMap();
                                        userAgent6 = ((Provider.M3u8) r24).getM3u8Provider().getUserAgent();
                                        if (userAgent6 != null) {
                                            map5.put("User-Agent", userAgent6);
                                            Unit unit119 = Unit.INSTANCE;
                                        }
                                        referer6 = ((Provider.M3u8) r24).getM3u8Provider().getReferer();
                                        if (referer6 != null) {
                                            map5.put(HttpHeaders.REFERER, referer6);
                                            Unit unit210 = Unit.INSTANCE;
                                        }
                                        origin6 = ((Provider.M3u8) r24).getM3u8Provider().getOrigin();
                                        if (origin6 != null) {
                                            map5.put(HttpHeaders.ORIGIN, origin6);
                                            Unit unit211 = Unit.INSTANCE;
                                        }
                                        c06022.L$0 = mainActivity5;
                                        c06022.L$1 = r24;
                                        c06022.L$2 = persistedLiveChannelCache5;
                                        c06022.L$3 = SpillingKt.nullOutSpilledVariable(map);
                                        c06022.L$4 = map3;
                                        c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                        c06022.L$6 = SpillingKt.nullOutSpilledVariable(map5);
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = z4;
                                        c06022.I$0 = z7 ? 1 : 0;
                                        c06022.I$1 = r25;
                                        c06022.I$2 = 0;
                                        c06022.label = 4;
                                        m3u8 = MainActivityChannelParsersKt.parseM3u8(mainActivity5, ((Provider.M3u8) r24).getM3u8Provider().getSource(), ((Provider.M3u8) r24).getM3u8Provider().isFile(), map5, c06022);
                                        obj20 = obj19;
                                        if (m3u8 != obj19) {
                                            z13 = z4;
                                            r115 = r24;
                                            persistedLiveChannelCache9 = persistedLiveChannelCache5;
                                            r29 = r25;
                                            i2 = z7 ? 1 : 0;
                                            map6 = map3;
                                            mainActivity7 = mainActivity5;
                                            j2 = j2;
                                            map7 = map;
                                            objFetchMacStbChannels2 = m3u8;
                                            obj42 = obj19;
                                            obj41 = obj11;
                                            obj40 = obj13;
                                            str24 = str4;
                                            m3u8Data = (M3u8Data) objFetchMacStbChannels2;
                                            if (m3u8Data.getChannels().isEmpty()) {
                                                r133 = i2;
                                                persistedLiveChannelCache15 = persistedLiveChannelCache9;
                                                mainActivity16 = mainActivity7;
                                                r39 = r29;
                                                obj44 = obj42;
                                                z20 = z13;
                                                map21 = map6;
                                                r136 = map7;
                                                r135 = r115;
                                                r134 = obj41;
                                                obj43 = obj40;
                                                str25 = str24;
                                                liveChannelCachePayload2 = null;
                                                mainActivity17 = mainActivity16;
                                                r42 = r39;
                                                obj46 = obj44;
                                                persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                                z21 = z20;
                                                map22 = map21;
                                                r132 = r133;
                                                r139 = r136;
                                                r138 = r135;
                                                r137 = r134;
                                                obj45 = obj43;
                                                str26 = str25;
                                            } else {
                                                map20 = new HashMap();
                                                if (map6 != null) {
                                                    map20.putAll(map6);
                                                    Unit unit212 = Unit.INSTANCE;
                                                }
                                                while (r5.hasNext()) {
                                                    map20.putIfAbsent(entry.getKey(), entry.getValue());
                                                }
                                                List<Channel> channels5 = m3u8Data.getChannels();
                                                if (map20.isEmpty()) {
                                                    map20 = null;
                                                }
                                                liveChannelCachePayload2 = new LiveChannelCachePayload(channels5, map20);
                                                r132 = i2;
                                                persistedLiveChannelCache14 = persistedLiveChannelCache9;
                                                mainActivity17 = mainActivity7;
                                                r42 = r29;
                                                obj46 = obj42;
                                                z21 = z13;
                                                map22 = map6;
                                                r139 = map7;
                                                r138 = r115;
                                                r137 = obj41;
                                                obj45 = obj40;
                                                str26 = str24;
                                            }
                                            obj68 = obj46;
                                            coroutine_suspended = mainActivity17;
                                            r49 = r42;
                                            r50 = persistedLiveChannelCache14;
                                            r51 = z21;
                                            r52 = map22;
                                            r141 = r132;
                                            r15 = r139;
                                            r17 = r138;
                                            r18 = r137;
                                            obj3 = obj45;
                                            str = str26;
                                            objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                            r0 = r49;
                                            obj6 = coroutine_suspended;
                                            r20 = r50;
                                            obj7 = obj68;
                                            r14 = r51;
                                            r13 = r52;
                                            r12 = r141;
                                            r113 = r15;
                                            r112 = r17;
                                            r111 = r18;
                                            r22 = obj3;
                                            str3 = str;
                                        }
                                    } else {
                                        provider = map;
                                        if (r24 instanceof Provider.Html) {
                                            if (((Provider.Html) r24).getHtmlProvider().isFile()) {
                                                if (StringsKt.startsWith$default(((Provider.Html) r24).getHtmlProvider().getSource(), "content://", false, 2, (Object) null)) {
                                                    inputStreamOpenInputStream = mainActivity5.getContentResolver().openInputStream(Uri.parse(((Provider.Html) r24).getHtmlProvider().getSource()));
                                                    if (inputStreamOpenInputStream != null) {
                                                        inputStreamReader = new InputStreamReader(inputStreamOpenInputStream, Charsets.UTF_8);
                                                        if (inputStreamReader instanceof BufferedReader) {
                                                            bufferedReader = (BufferedReader) inputStreamReader;
                                                        } else {
                                                            bufferedReader = new BufferedReader(inputStreamReader, 8192);
                                                        }
                                                        bufferedReader2 = bufferedReader;
                                                        text$default = TextStreamsKt.readText(bufferedReader2);
                                                        CloseableKt.closeFinally(bufferedReader2, null);
                                                    } else {
                                                        str7 = null;
                                                    }
                                                    r15 = provider;
                                                    mainActivity18 = mainActivity5;
                                                    r44 = r25;
                                                    obj47 = obj19;
                                                    persistedLiveChannelCache16 = persistedLiveChannelCache5;
                                                    r43 = z7;
                                                    z22 = z4;
                                                    map23 = map3;
                                                    r17 = r24;
                                                    r18 = obj11;
                                                    obj3 = obj13;
                                                    str = str4;
                                                } else {
                                                    text$default = FilesKt.readText$default(new File(((Provider.Html) r24).getHtmlProvider().getSource()), null, 1, null);
                                                }
                                                str7 = text$default;
                                                r15 = provider;
                                                mainActivity18 = mainActivity5;
                                                r44 = r25;
                                                obj47 = obj19;
                                                persistedLiveChannelCache16 = persistedLiveChannelCache5;
                                                r43 = z7;
                                                z22 = z4;
                                                map23 = map3;
                                                r17 = r24;
                                                r18 = obj11;
                                                obj3 = obj13;
                                                str = str4;
                                            } else {
                                                MainActivity mainActivity210 = mainActivity5;
                                                String source4 = ((Provider.Html) r24).getHtmlProvider().getSource();
                                                Map map211 = (Map) provider;
                                                c06022.L$0 = mainActivity5;
                                                c06022.L$1 = r24;
                                                c06022.L$2 = persistedLiveChannelCache5;
                                                r30 = provider;
                                                c06022.L$3 = r30;
                                                c06022.L$4 = map3;
                                                c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                c06022.J$0 = j2;
                                                c06022.Z$0 = z4;
                                                c06022.I$0 = z7 ? 1 : 0;
                                                c06022.I$1 = r25;
                                                c06022.I$2 = 0;
                                                c06022.label = 5;
                                                objExecuteCronetRequest = executeCronetRequest(mainActivity210, source4, map211, c06022);
                                                obj20 = obj19;
                                                if (objExecuteCronetRequest != obj19) {
                                                    r116 = r24;
                                                    persistedLiveChannelCache10 = persistedLiveChannelCache5;
                                                    r31 = r25;
                                                    i3 = z7 ? 1 : 0;
                                                    map8 = map3;
                                                    mainActivity8 = mainActivity5;
                                                    j2 = j2;
                                                    r117 = r30;
                                                    z14 = z4;
                                                    objFetchMacStbChannels2 = objExecuteCronetRequest;
                                                    obj50 = obj19;
                                                    obj49 = obj11;
                                                    obj48 = obj13;
                                                    str27 = str4;
                                                    persistedLiveChannelCache16 = persistedLiveChannelCache10;
                                                    str7 = (String) objFetchMacStbChannels2;
                                                    mainActivity18 = mainActivity8;
                                                    r44 = r31;
                                                    obj47 = obj50;
                                                    r43 = i3;
                                                    z22 = z14;
                                                    map23 = map8;
                                                    r15 = r117;
                                                    r17 = r116;
                                                    r18 = obj49;
                                                    obj3 = obj48;
                                                    str = str27;
                                                }
                                            }
                                            if (str7 != null) {
                                                htmlChannels = MainActivityChannelParsersKt.parseHtmlChannels(str7, ((Provider.Html) r17).getHtmlProvider().getName(), (Map) r15);
                                            } else {
                                                htmlChannels = null;
                                            }
                                            if (htmlChannels == null) {
                                                htmlChannels = CollectionsKt.emptyList();
                                            }
                                            if (htmlChannels.isEmpty()) {
                                                htmlChannels = null;
                                            }
                                            if (htmlChannels != null) {
                                                liveChannelCachePayload2 = new LiveChannelCachePayload(htmlChannels, map23);
                                                r132 = r43;
                                                mainActivity17 = mainActivity18;
                                                r42 = r44;
                                                obj46 = obj47;
                                                persistedLiveChannelCache14 = persistedLiveChannelCache16;
                                                z21 = z22;
                                                map22 = map23;
                                                r139 = r15;
                                                r138 = r17;
                                                r137 = r18;
                                                obj45 = obj3;
                                                str26 = str;
                                            } else {
                                                r133 = r43;
                                                mainActivity16 = mainActivity18;
                                                r39 = r44;
                                                obj44 = obj47;
                                                persistedLiveChannelCache15 = persistedLiveChannelCache16;
                                                z20 = z22;
                                                map21 = map23;
                                                r136 = r15;
                                                r135 = r17;
                                                r134 = r18;
                                                obj43 = obj3;
                                                str25 = str;
                                                liveChannelCachePayload2 = null;
                                                mainActivity17 = mainActivity16;
                                                r42 = r39;
                                                obj46 = obj44;
                                                persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                                z21 = z20;
                                                map22 = map21;
                                                r132 = r133;
                                                r139 = r136;
                                                r138 = r135;
                                                r137 = r134;
                                                obj45 = obj43;
                                                str26 = str25;
                                            }
                                            obj68 = obj46;
                                            coroutine_suspended = mainActivity17;
                                            r49 = r42;
                                            r50 = persistedLiveChannelCache14;
                                            r51 = z21;
                                            r52 = map22;
                                            r141 = r132;
                                            r15 = r139;
                                            r17 = r138;
                                            r18 = r137;
                                            obj3 = obj45;
                                            str = str26;
                                            objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                            r0 = r49;
                                            obj6 = coroutine_suspended;
                                            r20 = r50;
                                            obj7 = obj68;
                                            r14 = r51;
                                            r13 = r52;
                                            r12 = r141;
                                            r113 = r15;
                                            r112 = r17;
                                            r111 = r18;
                                            r22 = obj3;
                                            str3 = str;
                                        } else {
                                            r26 = provider;
                                            if (!(r24 instanceof Provider.Xtream)) {
                                                obj12 = obj19;
                                                if (r24 instanceof Provider.Mac) {
                                                    MacProvider macProvider4 = ((Provider.Mac) r24).getMacProvider();
                                                    c06022.L$0 = mainActivity5;
                                                    c06022.L$1 = r24;
                                                    c06022.L$2 = persistedLiveChannelCache5;
                                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r26);
                                                    c06022.L$4 = map3;
                                                    c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                    c06022.J$0 = j2;
                                                    c06022.Z$0 = z4;
                                                    c06022.I$0 = z7 ? 1 : 0;
                                                    c06022.I$1 = r25;
                                                    c06022.I$2 = 0;
                                                    c06022.label = 10;
                                                    objFetchMacStbChannels = MainActivityMacStbKt.fetchMacStbChannels(mainActivity5, macProvider4, c06022);
                                                    obj51 = obj12;
                                                    if (objFetchMacStbChannels != obj12) {
                                                        r118 = r24;
                                                        r32 = r25;
                                                        map9 = map3;
                                                        mainActivity9 = mainActivity5;
                                                        j2 = j2;
                                                        r119 = r26;
                                                        z15 = z4;
                                                        objFetchMacStbChannels2 = objFetchMacStbChannels;
                                                        persistedLiveChannelCache13 = persistedLiveChannelCache5;
                                                        obj37 = obj12;
                                                        r129 = z7;
                                                        r127 = obj11;
                                                        obj36 = obj13;
                                                        str22 = str4;
                                                        list = (List) objFetchMacStbChannels2;
                                                        if (list.isEmpty()) {
                                                            list = null;
                                                        }
                                                        if (list != null) {
                                                            liveChannelCachePayload2 = new LiveChannelCachePayload(list, map9);
                                                            coroutine_suspended = mainActivity9;
                                                            r49 = r32;
                                                            r50 = persistedLiveChannelCache13;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r141 = r129;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        } else {
                                                            liveChannelCachePayload2 = null;
                                                            coroutine_suspended = mainActivity9;
                                                            r49 = r32;
                                                            r50 = persistedLiveChannelCache13;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r141 = r129;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        }
                                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                        r0 = r49;
                                                        obj6 = coroutine_suspended;
                                                        r20 = r50;
                                                        obj7 = obj68;
                                                        r14 = r51;
                                                        r13 = r52;
                                                        r12 = r141;
                                                        r113 = r15;
                                                        r112 = r17;
                                                        r111 = r18;
                                                        r22 = obj3;
                                                        str3 = str;
                                                    }
                                                } else {
                                                    if (r24 instanceof Provider.MediaHub) {
                                                        throw new NoWhenBranchMatchedException();
                                                    }
                                                    c06022.L$0 = mainActivity5;
                                                    c06022.L$1 = r24;
                                                    c06022.L$2 = persistedLiveChannelCache5;
                                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r26);
                                                    c06022.L$4 = map3;
                                                    c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity5);
                                                    c06022.J$0 = j2;
                                                    c06022.Z$0 = z4;
                                                    c06022.I$0 = z7 ? 1 : 0;
                                                    c06022.I$1 = r25;
                                                    c06022.I$2 = 0;
                                                    c06022.label = 11;
                                                    objFetchChannels = MediaHubClient.INSTANCE.fetchChannels(((Provider.MediaHub) r24).getMediaHubProvider(), (Map) r26, c06022);
                                                    obj51 = obj12;
                                                    if (objFetchChannels != obj12) {
                                                        r118 = r24;
                                                        r32 = r25;
                                                        map9 = map3;
                                                        mainActivity9 = mainActivity5;
                                                        j2 = j2;
                                                        r119 = r26;
                                                        z15 = z4;
                                                        objFetchMacStbChannels2 = objFetchChannels;
                                                        persistedLiveChannelCache13 = persistedLiveChannelCache5;
                                                        obj37 = obj12;
                                                        r129 = z7;
                                                        r127 = obj11;
                                                        obj36 = obj13;
                                                        str22 = str4;
                                                        list2 = (List) objFetchMacStbChannels2;
                                                        if (list2.isEmpty()) {
                                                            list2 = null;
                                                        }
                                                        if (list2 != null) {
                                                            liveChannelCachePayload2 = new LiveChannelCachePayload(list2, map9);
                                                            coroutine_suspended = mainActivity9;
                                                            r49 = r32;
                                                            r50 = persistedLiveChannelCache13;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r141 = r129;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        } else {
                                                            liveChannelCachePayload2 = null;
                                                            coroutine_suspended = mainActivity9;
                                                            r49 = r32;
                                                            r50 = persistedLiveChannelCache13;
                                                            obj68 = obj37;
                                                            r51 = z15;
                                                            r52 = map9;
                                                            r141 = r129;
                                                            r15 = r119;
                                                            r17 = r118;
                                                            r18 = r127;
                                                            obj3 = obj36;
                                                            str = str22;
                                                        }
                                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                        r0 = r49;
                                                        obj6 = coroutine_suspended;
                                                        r20 = r50;
                                                        obj7 = obj68;
                                                        r14 = r51;
                                                        r13 = r52;
                                                        r12 = r141;
                                                        r113 = r15;
                                                        r112 = r17;
                                                        r111 = r18;
                                                        r22 = obj3;
                                                        str3 = str;
                                                    }
                                                }
                                                return obj51;
                                            }
                                            username = ((Provider.Xtream) r24).getXtreamProvider().getUsername();
                                            password = ((Provider.Xtream) r24).getXtreamProvider().getPassword();
                                            serverUrl = ((Provider.Xtream) r24).getXtreamProvider().getServerUrl();
                                            MainActivity mainActivity211 = mainActivity5;
                                            StringBuilder sb5 = new StringBuilder();
                                            sb5.append(serverUrl);
                                            sb5.append("/player_api.php?username=");
                                            sb5.append(username);
                                            str8 = "/player_api.php?username=";
                                            sb5.append("&password=");
                                            sb5.append(password);
                                            str9 = "&password=";
                                            sb5.append("&action=get_live_categories");
                                            c06022.L$0 = mainActivity5;
                                            c06022.L$1 = r24;
                                            c06022.L$2 = persistedLiveChannelCache5;
                                            c06022.L$3 = r26;
                                            c06022.L$4 = map3;
                                            c06022.L$5 = mainActivity5;
                                            c06022.L$6 = username;
                                            c06022.L$7 = password;
                                            c06022.L$8 = serverUrl;
                                            c06022.J$0 = j2;
                                            c06022.Z$0 = z4;
                                            c06022.I$0 = z7 ? 1 : 0;
                                            c06022.I$1 = r25;
                                            c06022.I$2 = 0;
                                            c06022.label = 6;
                                            objExecuteCronetRequest2 = executeCronetRequest(mainActivity211, sb5.toString(), (Map) r26, c06022);
                                            obj21 = obj19;
                                            obj20 = obj21;
                                            if (objExecuteCronetRequest2 != obj21) {
                                                obj22 = objExecuteCronetRequest2;
                                                r2 = r24;
                                                obj23 = obj21;
                                                r33 = r25;
                                                map10 = map3;
                                                MainActivity mainActivity212 = mainActivity5;
                                                i4 = 0;
                                                str10 = serverUrl;
                                                i5 = z7 ? 1 : 0;
                                                j2 = j2;
                                                str11 = password;
                                                persistedLiveChannelCache11 = persistedLiveChannelCache5;
                                                r34 = r26;
                                                z16 = z4;
                                                str12 = username;
                                                mainActivity10 = mainActivity212;
                                                mainActivity19 = mainActivity212;
                                                obj53 = obj11;
                                                obj52 = obj13;
                                                str28 = str4;
                                                str29 = (String) obj22;
                                                z23 = r33 == true ? 1 : 0;
                                                MainActivity mainActivity213 = mainActivity10;
                                                StringBuilder sb6 = new StringBuilder();
                                                sb6.append(str10);
                                                i6 = i5;
                                                String str410 = str8;
                                                sb6.append(str410);
                                                sb6.append(str12);
                                                str30 = str410;
                                                String str411 = str9;
                                                sb6.append(str411);
                                                sb6.append(str11);
                                                str31 = str411;
                                                sb6.append("&action=get_vod_categories");
                                                String string4 = sb6.toString();
                                                Map map212 = (Map) r34;
                                                c06022.L$0 = mainActivity19;
                                                c06022.L$1 = r2;
                                                c06022.L$2 = persistedLiveChannelCache11;
                                                c06022.L$3 = r34;
                                                c06022.L$4 = map10;
                                                c06022.L$5 = mainActivity10;
                                                c06022.L$6 = str12;
                                                c06022.L$7 = str11;
                                                c06022.L$8 = str10;
                                                c06022.L$9 = str29;
                                                c06022.J$0 = j2;
                                                c06022.Z$0 = z16;
                                                str32 = str12;
                                                c06022.I$0 = i6 == true ? 1 : 0;
                                                i6 = i6 == true ? 1 : 0;
                                                z25 = z23 ? 1 : 0;
                                                c06022.I$1 = z25 ? 1 : 0;
                                                mainActivity20 = mainActivity10;
                                                int i24 = i4;
                                                c06022.I$2 = i24;
                                                i7 = i24;
                                                c06022.label = 7;
                                                objExecuteCronetRequest3 = executeCronetRequest(mainActivity213, string4, map212, c06022);
                                                obj55 = obj23;
                                                obj51 = obj55;
                                                if (objExecuteCronetRequest3 != obj55) {
                                                    obj56 = objExecuteCronetRequest3;
                                                    i8 = z25 ? 1 : 0;
                                                    obj57 = obj55;
                                                    persistedLiveChannelCache17 = persistedLiveChannelCache11;
                                                    str33 = str32;
                                                    mainActivity21 = mainActivity20;
                                                    r46 = r2;
                                                    mainActivity22 = mainActivity19;
                                                    r140 = r34;
                                                    map24 = map10;
                                                    i9 = i6 == true ? 1 : 0;
                                                    z26 = z16;
                                                    obj59 = obj53;
                                                    obj58 = obj52;
                                                    str34 = str28;
                                                    str35 = (String) obj56;
                                                    i10 = i9;
                                                    MainActivity mainActivity33 = mainActivity21;
                                                    StringBuilder sb7 = new StringBuilder();
                                                    sb7.append(str10);
                                                    z28 = z26 ? 1 : 0;
                                                    String str412 = str30;
                                                    sb7.append(str412);
                                                    sb7.append(str33);
                                                    str36 = str412;
                                                    String str413 = str31;
                                                    sb7.append(str413);
                                                    sb7.append(str11);
                                                    str37 = str413;
                                                    sb7.append("&action=get_series_categories");
                                                    String string5 = sb7.toString();
                                                    Map map32 = (Map) r140;
                                                    c06022.L$0 = mainActivity22;
                                                    c06022.L$1 = r46;
                                                    c06022.L$2 = persistedLiveChannelCache17;
                                                    c06022.L$3 = r140;
                                                    c06022.L$4 = map24;
                                                    c06022.L$5 = mainActivity21;
                                                    c06022.L$6 = str33;
                                                    c06022.L$7 = str11;
                                                    c06022.L$8 = str10;
                                                    c06022.L$9 = str35;
                                                    c06022.L$10 = str29;
                                                    c06022.J$0 = j2;
                                                    str38 = str33;
                                                    c06022.Z$0 = z28;
                                                    z28 = z28 ? 1 : 0;
                                                    c06022.I$0 = i10 == true ? 1 : 0;
                                                    i10 = i10 == true ? 1 : 0;
                                                    i11 = i8;
                                                    c06022.I$1 = i11 == true ? 1 : 0;
                                                    mainActivity23 = mainActivity21;
                                                    int i25 = i7;
                                                    c06022.I$2 = i25;
                                                    i13 = i25;
                                                    c06022.label = 8;
                                                    objExecuteCronetRequest4 = executeCronetRequest(mainActivity33, string5, map32, c06022);
                                                    obj61 = obj57;
                                                    if (objExecuteCronetRequest4 == obj61) {
                                                        return obj61;
                                                    }
                                                    obj62 = objExecuteCronetRequest4;
                                                    i14 = i11 == true ? 1 : 0;
                                                    map25 = map24;
                                                    obj63 = obj61;
                                                    z29 = z28 ? 1 : 0;
                                                    str39 = str38;
                                                    persistedLiveChannelCache18 = persistedLiveChannelCache17;
                                                    r47 = r140;
                                                    str40 = str29;
                                                    str41 = str35;
                                                    mainActivity24 = mainActivity22;
                                                    r48 = r46;
                                                    i15 = i10 == true ? 1 : 0;
                                                    obj65 = obj59;
                                                    obj64 = obj58;
                                                    str42 = str34;
                                                    String str414 = (String) obj62;
                                                    i18 = i15;
                                                    xtreamCategories = MainActivityXtreamParserKt.parseXtreamCategories(str40, str41, str414);
                                                    MainActivity mainActivity34 = mainActivity23;
                                                    String str415 = str40;
                                                    StringBuilder sb8 = new StringBuilder();
                                                    sb8.append(str10);
                                                    String str51 = str41;
                                                    sb8.append(str36);
                                                    sb8.append(str39);
                                                    sb8.append(str37);
                                                    sb8.append(str11);
                                                    sb8.append("&action=get_live_streams");
                                                    String string6 = sb8.toString();
                                                    Map map33 = (Map) r47;
                                                    c06022.L$0 = mainActivity24;
                                                    c06022.L$1 = r48;
                                                    c06022.L$2 = persistedLiveChannelCache18;
                                                    c06022.L$3 = r47;
                                                    c06022.L$4 = map25;
                                                    c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity23);
                                                    c06022.L$6 = SpillingKt.nullOutSpilledVariable(str39);
                                                    c06022.L$7 = SpillingKt.nullOutSpilledVariable(str11);
                                                    c06022.L$8 = SpillingKt.nullOutSpilledVariable(str10);
                                                    c06022.L$9 = SpillingKt.nullOutSpilledVariable(str51);
                                                    c06022.L$10 = SpillingKt.nullOutSpilledVariable(str414);
                                                    c06022.L$11 = xtreamCategories;
                                                    c06022.L$12 = SpillingKt.nullOutSpilledVariable(str415);
                                                    c06022.J$0 = j2;
                                                    c06022.Z$0 = z29;
                                                    i16 = i18 == true ? 1 : 0;
                                                    c06022.I$0 = i16 == true ? 1 : 0;
                                                    i19 = i14;
                                                    c06022.I$1 = i19 == true ? 1 : 0;
                                                    c06022.I$2 = i13;
                                                    c06022.label = 9;
                                                    objExecuteCronetRequest5 = executeCronetRequest(mainActivity34, string6, map33, c06022);
                                                    obj66 = obj63;
                                                    if (objExecuteCronetRequest5 == obj66) {
                                                        return obj66;
                                                    }
                                                    r118 = r48;
                                                    r119 = r47;
                                                    map26 = xtreamCategories;
                                                    persistedLiveChannelCache19 = persistedLiveChannelCache18;
                                                    r32 = i19 == true ? 1 : 0;
                                                    i20 = i16 == true ? 1 : 0;
                                                    z15 = z29;
                                                    objFetchMacStbChannels2 = objExecuteCronetRequest5;
                                                    mainActivity25 = mainActivity24;
                                                    map9 = map25;
                                                    obj67 = obj66;
                                                    r127 = obj65;
                                                    obj36 = obj64;
                                                    str22 = str42;
                                                    xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                                    if (!xtreamAllStreams.isEmpty()) {
                                                        xtreamAllStreams = null;
                                                    }
                                                    if (xtreamAllStreams != null) {
                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                                        r50 = persistedLiveChannelCache19;
                                                        coroutine_suspended = mainActivity25;
                                                        r141 = i20;
                                                        obj68 = obj67;
                                                        r49 = r32;
                                                        r51 = z15;
                                                        r52 = map9;
                                                        r15 = r119;
                                                        r17 = r118;
                                                        r18 = r127;
                                                        obj3 = obj36;
                                                        str = str22;
                                                    } else {
                                                        persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                                        mainActivity9 = mainActivity25;
                                                        r129 = i20;
                                                        obj37 = obj67;
                                                        liveChannelCachePayload2 = null;
                                                        coroutine_suspended = mainActivity9;
                                                        r49 = r32;
                                                        r50 = persistedLiveChannelCache13;
                                                        obj68 = obj37;
                                                        r51 = z15;
                                                        r52 = map9;
                                                        r141 = r129;
                                                        r15 = r119;
                                                        r17 = r118;
                                                        r18 = r127;
                                                        obj3 = obj36;
                                                        str = str22;
                                                    }
                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                    r0 = r49;
                                                    obj6 = coroutine_suspended;
                                                    r20 = r50;
                                                    obj7 = obj68;
                                                    r14 = r51;
                                                    r13 = r52;
                                                    r12 = r141;
                                                    r113 = r15;
                                                    r112 = r17;
                                                    r111 = r18;
                                                    r22 = obj3;
                                                    str3 = str;
                                                }
                                                return obj51;
                                            }
                                            persistedLiveChannelCache6 = persistedLiveChannelCache5;
                                            obj16 = obj12;
                                            r27 = r26;
                                            z8 = z7;
                                            obj15 = obj11;
                                            obj14 = obj13;
                                            str5 = str4;
                                            r6 = r25;
                                            r8 = map3;
                                            obj4 = mainActivity5;
                                            j2 = j2;
                                            r16 = r27;
                                            r9 = z4;
                                            r5 = persistedLiveChannelCache6;
                                            obj2 = obj16;
                                            r11 = z8;
                                            r19 = r24;
                                            r110 = obj15;
                                            r21 = obj14;
                                            str2 = str5;
                                            Result.Companion companion112 = Result.INSTANCE;
                                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                            r0 = r6;
                                            obj6 = obj4;
                                            r20 = r5;
                                            obj7 = obj2;
                                            r14 = r9;
                                            r13 = r8;
                                            r12 = r11;
                                            r113 = r16;
                                            r112 = r19;
                                            r111 = r110;
                                            r22 = r21;
                                            str3 = str2;
                                        }
                                    }
                                    return obj20;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r519 = r22;
                                        Log.e(r519, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r519;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r5110 = r111;
                                        String name11 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name11 + r5110 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 2:
                                    int i26 = c06022.I$2;
                                    int i27 = c06022.I$1;
                                    int i28 = c06022.I$0;
                                    boolean z34 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    MainActivity mainActivity35 = (MainActivity) c06022.L$5;
                                    HashMap map34 = (HashMap) c06022.L$4;
                                    HashMap map35 = (HashMap) c06022.L$3;
                                    persistedLiveChannelCache8 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider3 = (Provider) c06022.L$1;
                                    MainActivity mainActivity36 = (MainActivity) c06022.L$0;
                                    try {
                                        ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                        obj24 = coroutine_suspended;
                                        map11 = map35;
                                        j5 = j2;
                                        mainActivity11 = mainActivity35;
                                        map4 = map34;
                                        r120 = i28;
                                        obj18 = objFetchMacStbChannels2;
                                        i = i26;
                                        r1 = provider3;
                                        mainActivity6 = mainActivity36;
                                        r28 = i27;
                                        z12 = z34;
                                        obj25 = "USER_M3U_SYNC";
                                        str15 = (String) obj18;
                                        if (IptvnatorParserKt.isIptvnatorBackup(str15)) {
                                            iptvnatorBackup = IptvnatorParserKt.parseIptvnatorBackup(str15);
                                            it = iptvnatorBackup.iterator();
                                            str43 = str43;
                                            obj24 = obj24;
                                            while (true) {
                                                if (it.hasNext()) {
                                                    next = it.next();
                                                    iptvnatorPlaylistEntry3 = (IptvnatorPlaylistEntry) next;
                                                    str17 = str43;
                                                    obj29 = obj24;
                                                    if (!Intrinsics.areEqual(iptvnatorPlaylistEntry3.getPortalType(), "stalker")) {
                                                        str17 = str17;
                                                        obj29 = obj29;
                                                        if (StringsKt.isBlank(macAddress)) {
                                                        }
                                                    }
                                                    obj24 = obj29;
                                                    str43 = str17;
                                                } else {
                                                    str17 = str43;
                                                    obj29 = obj24;
                                                    next = null;
                                                }
                                            }
                                            iptvnatorPlaylistEntry = (IptvnatorPlaylistEntry) next;
                                            if (iptvnatorPlaylistEntry != null) {
                                                title = iptvnatorPlaylistEntry.getTitle();
                                                if (StringsKt.isBlank(title)) {
                                                    title = ((Provider.Service) r1).getServiceProvider().getName();
                                                    break;
                                                }
                                                String portalUrl4 = iptvnatorPlaylistEntry.getPortalUrl();
                                                Intrinsics.checkNotNull(portalUrl4);
                                                String macAddress4 = iptvnatorPlaylistEntry.getMacAddress();
                                                Intrinsics.checkNotNull(macAddress4);
                                                MacProvider macProvider5 = new MacProvider(title, portalUrl4, macAddress4, null, null, ((Provider.Service) r1).getServiceProvider().getUserAgent(), ((Provider.Service) r1).getServiceProvider().getReferer(), ((Provider.Service) r1).getServiceProvider().getOrigin(), ((Provider.Service) r1).getServiceProvider().getStableId(), ((Provider.Service) r1).getServiceProvider().getPosterUrl(), null, 1048, null);
                                                Result.Companion companion22 = Result.INSTANCE;
                                                c06022.L$0 = mainActivity6;
                                                c06022.L$1 = r1;
                                                c06022.L$2 = persistedLiveChannelCache8;
                                                c06022.L$3 = map11;
                                                c06022.L$4 = map4;
                                                r41 = r1;
                                                c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                c06022.L$6 = str15;
                                                c06022.L$7 = SpillingKt.nullOutSpilledVariable(iptvnatorBackup);
                                                c06022.L$8 = SpillingKt.nullOutSpilledVariable(macProvider5);
                                                c06022.L$9 = SpillingKt.nullOutSpilledVariable(mainActivity11);
                                                c06022.L$10 = iptvnatorPlaylistEntry;
                                                c06022.J$0 = j5;
                                                c06022.Z$0 = z12;
                                                c06022.I$0 = r120 == true ? 1 : 0;
                                                c06022.I$1 = r28;
                                                c06022.I$2 = i;
                                                c06022.I$3 = 0;
                                                c06022.label = 3;
                                                objFetchMacStbChannels2 = MainActivityMacStbKt.fetchMacStbChannels(mainActivity11, macProvider5, c06022);
                                                obj31 = obj29;
                                                obj51 = obj31;
                                                if (objFetchMacStbChannels2 != obj31) {
                                                    map14 = map11;
                                                    map15 = map4;
                                                    iptvnatorPlaylistEntry2 = iptvnatorPlaylistEntry;
                                                    mainActivity13 = mainActivity6;
                                                    str19 = str15;
                                                    persistedLiveChannelCache12 = persistedLiveChannelCache8;
                                                    r35 = r41;
                                                    r38 = r28;
                                                    obj39 = obj31;
                                                    z19 = z12;
                                                    r131 = r120;
                                                    r130 = r50;
                                                    obj38 = obj25;
                                                    str23 = str17;
                                                    objM11376constructorimpl2 = Result.m11376constructorimpl((List) objFetchMacStbChannels2);
                                                    persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                                    r118 = r35;
                                                    map19 = map15;
                                                    r32 = r38;
                                                    map18 = map14;
                                                    obj37 = obj39;
                                                    z15 = z19;
                                                    r128 = r131;
                                                    r127 = r130;
                                                    mainActivity12 = mainActivity13;
                                                    obj36 = obj38;
                                                    str22 = str23;
                                                    str15 = str19;
                                                    j2 = j5;
                                                    r119 = map18;
                                                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                        objM11376constructorimpl2 = null;
                                                    }
                                                    channels3 = (List) objM11376constructorimpl2;
                                                    if (channels3 == null) {
                                                        channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                        break;
                                                    } else {
                                                        if (channels3.isEmpty()) {
                                                            channels3 = null;
                                                        }
                                                        if (channels3 == null) {
                                                            channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                            break;
                                                        }
                                                    }
                                                    map9 = map19;
                                                    r32 = r32;
                                                    obj37 = obj37;
                                                    z15 = z15;
                                                    r128 = r128;
                                                    r119 = r119;
                                                    r118 = r118;
                                                    r127 = r127;
                                                    mainActivity12 = mainActivity12;
                                                    obj36 = obj36;
                                                    str22 = str22;
                                                    if (channels3 == null) {
                                                        channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                                    }
                                                    if (!channels3.isEmpty()) {
                                                        channels3 = null;
                                                    }
                                                    if (channels3 != null) {
                                                        liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                                        r141 = r128;
                                                        r50 = persistedLiveChannelCache8;
                                                        coroutine_suspended = mainActivity12;
                                                        r49 = r32;
                                                        obj68 = obj37;
                                                        r51 = z15;
                                                        r52 = map9;
                                                        r15 = r119;
                                                        r17 = r118;
                                                        r18 = r127;
                                                        obj3 = obj36;
                                                        str = str22;
                                                    } else {
                                                        r129 = r128;
                                                        persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                                        mainActivity9 = mainActivity12;
                                                        liveChannelCachePayload2 = null;
                                                        coroutine_suspended = mainActivity9;
                                                        r49 = r32;
                                                        r50 = persistedLiveChannelCache13;
                                                        obj68 = obj37;
                                                        r51 = z15;
                                                        r52 = map9;
                                                        r141 = r129;
                                                        r15 = r119;
                                                        r17 = r118;
                                                        r18 = r127;
                                                        obj3 = obj36;
                                                        str = str22;
                                                    }
                                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                                    r0 = r49;
                                                    obj6 = coroutine_suspended;
                                                    r20 = r50;
                                                    obj7 = obj68;
                                                    r14 = r51;
                                                    r13 = r52;
                                                    r12 = r141;
                                                    r113 = r15;
                                                    r112 = r17;
                                                    r111 = r18;
                                                    r22 = obj3;
                                                    str3 = str;
                                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                    if (thM11379exceptionOrNullimpl != null) {
                                                        ?? r5111 = r22;
                                                        Log.e(r5111, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                                        r23 = r5111;
                                                    } else {
                                                        r23 = r22;
                                                    }
                                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                        objM11376constructorimpl = null;
                                                    }
                                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                                    if (liveChannelCachePayload != null) {
                                                        ?? r5112 = r111;
                                                        String name12 = r112.getName();
                                                        if (r20 != 0) {
                                                            size = 0;
                                                        } else {
                                                            size = 0;
                                                        }
                                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name12 + r5112 + size);
                                                        if (r20 != 0) {
                                                            return r20.getPayload();
                                                        }
                                                        return null;
                                                    }
                                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                                    id = r112.getId();
                                                    channels2 = liveChannelCachePayload.getChannels();
                                                    obj8 = obj7;
                                                    headers = liveChannelCachePayload.getHeaders();
                                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                                    c06022.L$5 = liveChannelCachePayload;
                                                    c06022.L$6 = null;
                                                    c06022.L$7 = null;
                                                    c06022.L$8 = null;
                                                    c06022.L$9 = null;
                                                    c06022.L$10 = null;
                                                    c06022.L$11 = null;
                                                    c06022.L$12 = null;
                                                    c06022.J$0 = j2;
                                                    c06022.Z$0 = r14;
                                                    c06022.I$0 = r12;
                                                    c06022.I$1 = r0;
                                                    c06022.label = 12;
                                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                                        return obj8;
                                                    }
                                                    return liveChannelCachePayload;
                                                }
                                                return obj51;
                                            }
                                            obj28 = obj29;
                                            str16 = str17;
                                        } else {
                                            str16 = " providerId=";
                                            obj28 = obj24;
                                        }
                                        r118 = r1;
                                        mainActivity12 = mainActivity6;
                                        j2 = j5;
                                        channels3 = null;
                                        r119 = map11;
                                        r32 = r28;
                                        obj37 = obj28;
                                        z15 = z12;
                                        map9 = map4;
                                        r128 = r120;
                                        r127 = r50;
                                        obj36 = obj25;
                                        str22 = str16;
                                        if (channels3 == null) {
                                            channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                        }
                                        if (!channels3.isEmpty()) {
                                            channels3 = null;
                                        }
                                        if (channels3 != null) {
                                            liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                            r141 = r128;
                                            r50 = persistedLiveChannelCache8;
                                            coroutine_suspended = mainActivity12;
                                            r49 = r32;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        } else {
                                            r129 = r128;
                                            persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                            mainActivity9 = mainActivity12;
                                            liveChannelCachePayload2 = null;
                                            coroutine_suspended = mainActivity9;
                                            r49 = r32;
                                            r50 = persistedLiveChannelCache13;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r141 = r129;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                        r0 = r49;
                                        obj6 = coroutine_suspended;
                                        r20 = r50;
                                        obj7 = obj68;
                                        r14 = r51;
                                        r13 = r52;
                                        r12 = r141;
                                        r113 = r15;
                                        r112 = r17;
                                        r111 = r18;
                                        r22 = obj3;
                                        str3 = str;
                                    } catch (Throwable th46) {
                                        th = th46;
                                        r53 = map34;
                                        r19 = provider3;
                                        mainActivity3 = mainActivity36;
                                        r10 = i28;
                                        persistedLiveChannelCache2 = persistedLiveChannelCache8;
                                        r3 = i27;
                                        r7 = z34;
                                        obj2 = coroutine_suspended;
                                        r6 = r3;
                                        obj4 = mainActivity3;
                                        r5 = persistedLiveChannelCache2;
                                        r9 = r7;
                                        r8 = r53;
                                        r11 = r10;
                                        r16 = map35;
                                        r110 = r50;
                                        r21 = r141;
                                        str2 = str43;
                                        break;
                                    }
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r5113 = r22;
                                        Log.e(r5113, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r5113;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r5114 = r111;
                                        String name13 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name13 + r5114 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 3:
                                    int i29 = c06022.I$3;
                                    int i30 = c06022.I$2;
                                    int i31 = c06022.I$1;
                                    int i32 = c06022.I$0;
                                    boolean z35 = c06022.Z$0;
                                    long j6 = c06022.J$0;
                                    iptvnatorPlaylistEntry2 = (IptvnatorPlaylistEntry) c06022.L$10;
                                    str19 = (String) c06022.L$6;
                                    HashMap map36 = (HashMap) c06022.L$4;
                                    HashMap map37 = (HashMap) c06022.L$3;
                                    persistedLiveChannelCache12 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider4 = (Provider) c06022.L$1;
                                    MainActivity mainActivity37 = (MainActivity) c06022.L$0;
                                    try {
                                        ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                        r130 = " channels=";
                                        r35 = provider4;
                                        str23 = " providerId=";
                                        obj38 = "USER_M3U_SYNC";
                                        map14 = map37;
                                        obj39 = coroutine_suspended;
                                        map15 = map36;
                                        j5 = j6;
                                        r131 = i32;
                                        r38 = i31;
                                        z19 = z35;
                                        mainActivity13 = mainActivity37;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl((List) objFetchMacStbChannels2);
                                        persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                        r118 = r35;
                                        map19 = map15;
                                        r32 = r38;
                                        map18 = map14;
                                        obj37 = obj39;
                                        z15 = z19;
                                        r128 = r131;
                                        r127 = r130;
                                        mainActivity12 = mainActivity13;
                                        obj36 = obj38;
                                        str22 = str23;
                                    } catch (Throwable th47) {
                                        th = th47;
                                        str21 = " providerId=";
                                        obj34 = "USER_M3U_SYNC";
                                        map16 = map37;
                                        obj35 = coroutine_suspended;
                                        map17 = map36;
                                        j5 = j6;
                                        persistedLiveChannelCache8 = persistedLiveChannelCache12;
                                        r125 = provider4;
                                        r124 = " channels=";
                                        r126 = i32;
                                        r37 = i31;
                                        z18 = z35;
                                        mainActivity15 = mainActivity37;
                                        mainActivity14 = mainActivity15;
                                        map13 = map17;
                                        r36 = r37;
                                        map12 = map16;
                                        obj33 = obj35;
                                        z17 = z18;
                                        r123 = r126;
                                        r121 = r125;
                                        r122 = r124;
                                        obj32 = obj34;
                                        str20 = str21;
                                        Result.Companion companion23 = Result.INSTANCE;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                        mainActivity12 = mainActivity14;
                                        map19 = map13;
                                        r32 = r36;
                                        map18 = map12;
                                        obj37 = obj33;
                                        z15 = z17;
                                        r128 = r123;
                                        r118 = r121;
                                        r127 = r122;
                                        obj36 = obj32;
                                        str22 = str20;
                                        str15 = str19;
                                        j2 = j5;
                                        r119 = map18;
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                            objM11376constructorimpl2 = null;
                                        }
                                        channels3 = (List) objM11376constructorimpl2;
                                        if (channels3 == null) {
                                            channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                            break;
                                        } else {
                                            if (channels3.isEmpty()) {
                                                channels3 = null;
                                            }
                                            if (channels3 == null) {
                                                channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                                break;
                                            }
                                        }
                                        map9 = map19;
                                        r32 = r32;
                                        obj37 = obj37;
                                        z15 = z15;
                                        r128 = r128;
                                        r119 = r119;
                                        r118 = r118;
                                        r127 = r127;
                                        mainActivity12 = mainActivity12;
                                        obj36 = obj36;
                                        str22 = str22;
                                        if (channels3 == null) {
                                            channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                        }
                                        if (!channels3.isEmpty()) {
                                            channels3 = null;
                                        }
                                        if (channels3 != null) {
                                            liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                            r141 = r128;
                                            r50 = persistedLiveChannelCache8;
                                            coroutine_suspended = mainActivity12;
                                            r49 = r32;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        } else {
                                            r129 = r128;
                                            persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                            mainActivity9 = mainActivity12;
                                            liveChannelCachePayload2 = null;
                                            coroutine_suspended = mainActivity9;
                                            r49 = r32;
                                            r50 = persistedLiveChannelCache13;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r141 = r129;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                        r0 = r49;
                                        obj6 = coroutine_suspended;
                                        r20 = r50;
                                        obj7 = obj68;
                                        r14 = r51;
                                        r13 = r52;
                                        r12 = r141;
                                        r113 = r15;
                                        r112 = r17;
                                        r111 = r18;
                                        r22 = obj3;
                                        str3 = str;
                                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                        if (thM11379exceptionOrNullimpl != null) {
                                            ?? r5115 = r22;
                                            Log.e(r5115, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                            r23 = r5115;
                                        } else {
                                            r23 = r22;
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                        if (liveChannelCachePayload != null) {
                                            ?? r5116 = r111;
                                            String name14 = r112.getName();
                                            if (r20 != 0) {
                                                size = 0;
                                            } else {
                                                size = 0;
                                            }
                                            Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name14 + r5116 + size);
                                            if (r20 != 0) {
                                                return r20.getPayload();
                                            }
                                            return null;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                        id = r112.getId();
                                        channels2 = liveChannelCachePayload.getChannels();
                                        obj8 = obj7;
                                        headers = liveChannelCachePayload.getHeaders();
                                        c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                        c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                        c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                        c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                        c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                        c06022.L$5 = liveChannelCachePayload;
                                        c06022.L$6 = null;
                                        c06022.L$7 = null;
                                        c06022.L$8 = null;
                                        c06022.L$9 = null;
                                        c06022.L$10 = null;
                                        c06022.L$11 = null;
                                        c06022.L$12 = null;
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = r14;
                                        c06022.I$0 = r12;
                                        c06022.I$1 = r0;
                                        c06022.label = 12;
                                        if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                            return obj8;
                                        }
                                        return liveChannelCachePayload;
                                    }
                                    str15 = str19;
                                    j2 = j5;
                                    r119 = map18;
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                        objM11376constructorimpl2 = null;
                                    }
                                    channels3 = (List) objM11376constructorimpl2;
                                    if (channels3 == null) {
                                        channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                        break;
                                    } else {
                                        if (channels3.isEmpty()) {
                                            channels3 = null;
                                        }
                                        if (channels3 == null) {
                                            channels3 = iptvnatorPlaylistEntry2.getFallbackChannels();
                                            break;
                                        }
                                    }
                                    map9 = map19;
                                    r32 = r32;
                                    obj37 = obj37;
                                    z15 = z15;
                                    r128 = r128;
                                    r119 = r119;
                                    r118 = r118;
                                    r127 = r127;
                                    mainActivity12 = mainActivity12;
                                    obj36 = obj36;
                                    str22 = str22;
                                    if (channels3 == null) {
                                        channels3 = MainActivityChannelParsersKt.parseChannels(str15, ((Provider.Service) r118).getServiceProvider().getUrl(), (Map) r119);
                                    }
                                    if (!channels3.isEmpty()) {
                                        channels3 = null;
                                    }
                                    if (channels3 != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(channels3, map9);
                                        r141 = r128;
                                        r50 = persistedLiveChannelCache8;
                                        coroutine_suspended = mainActivity12;
                                        r49 = r32;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    } else {
                                        r129 = r128;
                                        persistedLiveChannelCache13 = persistedLiveChannelCache8;
                                        mainActivity9 = mainActivity12;
                                        liveChannelCachePayload2 = null;
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r5117 = r22;
                                        Log.e(r5117, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r5117;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r5118 = r111;
                                        String name15 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name15 + r5118 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 4:
                                    int i33 = c06022.I$2;
                                    int i34 = c06022.I$1;
                                    i2 = c06022.I$0;
                                    boolean z36 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    HashMap map38 = (HashMap) c06022.L$4;
                                    HashMap map39 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache23 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider5 = (Provider) c06022.L$1;
                                    MainActivity mainActivity38 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    str24 = " providerId=";
                                    obj40 = "USER_M3U_SYNC";
                                    obj42 = coroutine_suspended;
                                    mainActivity7 = mainActivity38;
                                    obj41 = " channels=";
                                    r29 = i34;
                                    z13 = z36;
                                    map6 = map38;
                                    persistedLiveChannelCache9 = persistedLiveChannelCache23;
                                    map7 = map39;
                                    r115 = provider5;
                                    m3u8Data = (M3u8Data) objFetchMacStbChannels2;
                                    if (m3u8Data.getChannels().isEmpty()) {
                                        r133 = i2;
                                        persistedLiveChannelCache15 = persistedLiveChannelCache9;
                                        mainActivity16 = mainActivity7;
                                        r39 = r29;
                                        obj44 = obj42;
                                        z20 = z13;
                                        map21 = map6;
                                        r136 = map7;
                                        r135 = r115;
                                        r134 = obj41;
                                        obj43 = obj40;
                                        str25 = str24;
                                        liveChannelCachePayload2 = null;
                                        mainActivity17 = mainActivity16;
                                        r42 = r39;
                                        obj46 = obj44;
                                        persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                        z21 = z20;
                                        map22 = map21;
                                        r132 = r133;
                                        r139 = r136;
                                        r138 = r135;
                                        r137 = r134;
                                        obj45 = obj43;
                                        str26 = str25;
                                    } else {
                                        map20 = new HashMap();
                                        if (map6 != null) {
                                            map20.putAll(map6);
                                            Unit unit213 = Unit.INSTANCE;
                                        }
                                        while (r5.hasNext()) {
                                            map20.putIfAbsent(entry.getKey(), entry.getValue());
                                        }
                                        List<Channel> channels6 = m3u8Data.getChannels();
                                        if (map20.isEmpty()) {
                                            map20 = null;
                                        }
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(channels6, map20);
                                        r132 = i2;
                                        persistedLiveChannelCache14 = persistedLiveChannelCache9;
                                        mainActivity17 = mainActivity7;
                                        r42 = r29;
                                        obj46 = obj42;
                                        z21 = z13;
                                        map22 = map6;
                                        r139 = map7;
                                        r138 = r115;
                                        r137 = obj41;
                                        obj45 = obj40;
                                        str26 = str24;
                                    }
                                    obj68 = obj46;
                                    coroutine_suspended = mainActivity17;
                                    r49 = r42;
                                    r50 = persistedLiveChannelCache14;
                                    r51 = z21;
                                    r52 = map22;
                                    r141 = r132;
                                    r15 = r139;
                                    r17 = r138;
                                    r18 = r137;
                                    obj3 = obj45;
                                    str = str26;
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r5119 = r22;
                                        Log.e(r5119, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r5119;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r51110 = r111;
                                        String name16 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name16 + r51110 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 5:
                                    int i35 = c06022.I$2;
                                    int i36 = c06022.I$1;
                                    int i37 = c06022.I$0;
                                    boolean z37 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    HashMap map40 = (HashMap) c06022.L$4;
                                    HashMap map41 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache24 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider6 = (Provider) c06022.L$1;
                                    MainActivity mainActivity39 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    str27 = " providerId=";
                                    obj48 = "USER_M3U_SYNC";
                                    obj50 = coroutine_suspended;
                                    mainActivity8 = mainActivity39;
                                    obj49 = " channels=";
                                    r31 = i36;
                                    i3 = i37;
                                    z14 = z37;
                                    map8 = map40;
                                    persistedLiveChannelCache10 = persistedLiveChannelCache24;
                                    r117 = map41;
                                    r116 = provider6;
                                    persistedLiveChannelCache16 = persistedLiveChannelCache10;
                                    str7 = (String) objFetchMacStbChannels2;
                                    mainActivity18 = mainActivity8;
                                    r44 = r31;
                                    obj47 = obj50;
                                    r43 = i3;
                                    z22 = z14;
                                    map23 = map8;
                                    r15 = r117;
                                    r17 = r116;
                                    r18 = obj49;
                                    obj3 = obj48;
                                    str = str27;
                                    if (str7 != null) {
                                        htmlChannels = MainActivityChannelParsersKt.parseHtmlChannels(str7, ((Provider.Html) r17).getHtmlProvider().getName(), (Map) r15);
                                    } else {
                                        htmlChannels = null;
                                    }
                                    if (htmlChannels == null) {
                                        htmlChannels = CollectionsKt.emptyList();
                                    }
                                    if (htmlChannels.isEmpty()) {
                                        htmlChannels = null;
                                    }
                                    if (htmlChannels != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(htmlChannels, map23);
                                        r132 = r43;
                                        mainActivity17 = mainActivity18;
                                        r42 = r44;
                                        obj46 = obj47;
                                        persistedLiveChannelCache14 = persistedLiveChannelCache16;
                                        z21 = z22;
                                        map22 = map23;
                                        r139 = r15;
                                        r138 = r17;
                                        r137 = r18;
                                        obj45 = obj3;
                                        str26 = str;
                                    } else {
                                        r133 = r43;
                                        mainActivity16 = mainActivity18;
                                        r39 = r44;
                                        obj44 = obj47;
                                        persistedLiveChannelCache15 = persistedLiveChannelCache16;
                                        z20 = z22;
                                        map21 = map23;
                                        r136 = r15;
                                        r135 = r17;
                                        r134 = r18;
                                        obj43 = obj3;
                                        str25 = str;
                                        liveChannelCachePayload2 = null;
                                        mainActivity17 = mainActivity16;
                                        r42 = r39;
                                        obj46 = obj44;
                                        persistedLiveChannelCache14 = persistedLiveChannelCache15;
                                        z21 = z20;
                                        map22 = map21;
                                        r132 = r133;
                                        r139 = r136;
                                        r138 = r135;
                                        r137 = r134;
                                        obj45 = obj43;
                                        str26 = str25;
                                    }
                                    obj68 = obj46;
                                    coroutine_suspended = mainActivity17;
                                    r49 = r42;
                                    r50 = persistedLiveChannelCache14;
                                    r51 = z21;
                                    r52 = map22;
                                    r141 = r132;
                                    r15 = r139;
                                    r17 = r138;
                                    r18 = r137;
                                    obj3 = obj45;
                                    str = str26;
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r51111 = r22;
                                        Log.e(r51111, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r51111;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r51112 = r111;
                                        String name17 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name17 + r51112 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 6:
                                    int i38 = c06022.I$2;
                                    int i39 = c06022.I$1;
                                    int i40 = c06022.I$0;
                                    boolean z38 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    str10 = (String) c06022.L$8;
                                    str11 = (String) c06022.L$7;
                                    String str52 = (String) c06022.L$6;
                                    MainActivity mainActivity40 = (MainActivity) c06022.L$5;
                                    HashMap map42 = (HashMap) c06022.L$4;
                                    HashMap map43 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache25 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider7 = (Provider) c06022.L$1;
                                    MainActivity mainActivity41 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    str12 = str52;
                                    obj22 = objFetchMacStbChannels2;
                                    obj53 = " channels=";
                                    r34 = map43;
                                    str9 = "&password=";
                                    i5 = i40;
                                    map10 = map42;
                                    mainActivity10 = mainActivity40;
                                    str28 = " providerId=";
                                    mainActivity19 = mainActivity41;
                                    i4 = i38;
                                    obj23 = coroutine_suspended;
                                    r2 = provider7;
                                    obj52 = "USER_M3U_SYNC";
                                    persistedLiveChannelCache11 = persistedLiveChannelCache25;
                                    str8 = "/player_api.php?username=";
                                    z16 = z38;
                                    r33 = i39;
                                    str29 = (String) obj22;
                                    z23 = r33 == true ? 1 : 0;
                                    MainActivity mainActivity214 = mainActivity10;
                                    StringBuilder sb9 = new StringBuilder();
                                    sb9.append(str10);
                                    i6 = i5;
                                    String str416 = str8;
                                    sb9.append(str416);
                                    sb9.append(str12);
                                    str30 = str416;
                                    String str417 = str9;
                                    sb9.append(str417);
                                    sb9.append(str11);
                                    str31 = str417;
                                    sb9.append("&action=get_vod_categories");
                                    String string7 = sb9.toString();
                                    Map map213 = (Map) r34;
                                    c06022.L$0 = mainActivity19;
                                    c06022.L$1 = r2;
                                    c06022.L$2 = persistedLiveChannelCache11;
                                    c06022.L$3 = r34;
                                    c06022.L$4 = map10;
                                    c06022.L$5 = mainActivity10;
                                    c06022.L$6 = str12;
                                    c06022.L$7 = str11;
                                    c06022.L$8 = str10;
                                    c06022.L$9 = str29;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = z16;
                                    str32 = str12;
                                    c06022.I$0 = i6 == true ? 1 : 0;
                                    i6 = i6 == true ? 1 : 0;
                                    z25 = z23 ? 1 : 0;
                                    c06022.I$1 = z25 ? 1 : 0;
                                    mainActivity20 = mainActivity10;
                                    int i210 = i4;
                                    c06022.I$2 = i210;
                                    i7 = i210;
                                    c06022.label = 7;
                                    objExecuteCronetRequest3 = executeCronetRequest(mainActivity214, string7, map213, c06022);
                                    obj55 = obj23;
                                    obj51 = obj55;
                                    if (objExecuteCronetRequest3 != obj55) {
                                        obj56 = objExecuteCronetRequest3;
                                        i8 = z25 ? 1 : 0;
                                        obj57 = obj55;
                                        persistedLiveChannelCache17 = persistedLiveChannelCache11;
                                        str33 = str32;
                                        mainActivity21 = mainActivity20;
                                        r46 = r2;
                                        mainActivity22 = mainActivity19;
                                        r140 = r34;
                                        map24 = map10;
                                        i9 = i6 == true ? 1 : 0;
                                        z26 = z16;
                                        obj59 = obj53;
                                        obj58 = obj52;
                                        str34 = str28;
                                        str35 = (String) obj56;
                                        i10 = i9;
                                        MainActivity mainActivity310 = mainActivity21;
                                        StringBuilder sb10 = new StringBuilder();
                                        sb10.append(str10);
                                        z28 = z26 ? 1 : 0;
                                        String str418 = str30;
                                        sb10.append(str418);
                                        sb10.append(str33);
                                        str36 = str418;
                                        String str419 = str31;
                                        sb10.append(str419);
                                        sb10.append(str11);
                                        str37 = str419;
                                        sb10.append("&action=get_series_categories");
                                        String string8 = sb10.toString();
                                        Map map310 = (Map) r140;
                                        c06022.L$0 = mainActivity22;
                                        c06022.L$1 = r46;
                                        c06022.L$2 = persistedLiveChannelCache17;
                                        c06022.L$3 = r140;
                                        c06022.L$4 = map24;
                                        c06022.L$5 = mainActivity21;
                                        c06022.L$6 = str33;
                                        c06022.L$7 = str11;
                                        c06022.L$8 = str10;
                                        c06022.L$9 = str35;
                                        c06022.L$10 = str29;
                                        c06022.J$0 = j2;
                                        str38 = str33;
                                        c06022.Z$0 = z28;
                                        z28 = z28 ? 1 : 0;
                                        c06022.I$0 = i10 == true ? 1 : 0;
                                        i10 = i10 == true ? 1 : 0;
                                        i11 = i8;
                                        c06022.I$1 = i11 == true ? 1 : 0;
                                        mainActivity23 = mainActivity21;
                                        int i211 = i7;
                                        c06022.I$2 = i211;
                                        i13 = i211;
                                        c06022.label = 8;
                                        objExecuteCronetRequest4 = executeCronetRequest(mainActivity310, string8, map310, c06022);
                                        obj61 = obj57;
                                        if (objExecuteCronetRequest4 == obj61) {
                                            return obj61;
                                        }
                                        obj62 = objExecuteCronetRequest4;
                                        i14 = i11 == true ? 1 : 0;
                                        map25 = map24;
                                        obj63 = obj61;
                                        z29 = z28 ? 1 : 0;
                                        str39 = str38;
                                        persistedLiveChannelCache18 = persistedLiveChannelCache17;
                                        r47 = r140;
                                        str40 = str29;
                                        str41 = str35;
                                        mainActivity24 = mainActivity22;
                                        r48 = r46;
                                        i15 = i10 == true ? 1 : 0;
                                        obj65 = obj59;
                                        obj64 = obj58;
                                        str42 = str34;
                                        String str4110 = (String) obj62;
                                        i18 = i15;
                                        xtreamCategories = MainActivityXtreamParserKt.parseXtreamCategories(str40, str41, str4110);
                                        MainActivity mainActivity311 = mainActivity23;
                                        String str4111 = str40;
                                        StringBuilder sb11 = new StringBuilder();
                                        sb11.append(str10);
                                        String str53 = str41;
                                        sb11.append(str36);
                                        sb11.append(str39);
                                        sb11.append(str37);
                                        sb11.append(str11);
                                        sb11.append("&action=get_live_streams");
                                        String string9 = sb11.toString();
                                        Map map311 = (Map) r47;
                                        c06022.L$0 = mainActivity24;
                                        c06022.L$1 = r48;
                                        c06022.L$2 = persistedLiveChannelCache18;
                                        c06022.L$3 = r47;
                                        c06022.L$4 = map25;
                                        c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity23);
                                        c06022.L$6 = SpillingKt.nullOutSpilledVariable(str39);
                                        c06022.L$7 = SpillingKt.nullOutSpilledVariable(str11);
                                        c06022.L$8 = SpillingKt.nullOutSpilledVariable(str10);
                                        c06022.L$9 = SpillingKt.nullOutSpilledVariable(str53);
                                        c06022.L$10 = SpillingKt.nullOutSpilledVariable(str4110);
                                        c06022.L$11 = xtreamCategories;
                                        c06022.L$12 = SpillingKt.nullOutSpilledVariable(str4111);
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = z29;
                                        i16 = i18 == true ? 1 : 0;
                                        c06022.I$0 = i16 == true ? 1 : 0;
                                        i19 = i14;
                                        c06022.I$1 = i19 == true ? 1 : 0;
                                        c06022.I$2 = i13;
                                        c06022.label = 9;
                                        objExecuteCronetRequest5 = executeCronetRequest(mainActivity311, string9, map311, c06022);
                                        obj66 = obj63;
                                        if (objExecuteCronetRequest5 == obj66) {
                                            return obj66;
                                        }
                                        r118 = r48;
                                        r119 = r47;
                                        map26 = xtreamCategories;
                                        persistedLiveChannelCache19 = persistedLiveChannelCache18;
                                        r32 = i19 == true ? 1 : 0;
                                        i20 = i16 == true ? 1 : 0;
                                        z15 = z29;
                                        objFetchMacStbChannels2 = objExecuteCronetRequest5;
                                        mainActivity25 = mainActivity24;
                                        map9 = map25;
                                        obj67 = obj66;
                                        r127 = obj65;
                                        obj36 = obj64;
                                        str22 = str42;
                                        xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                        if (!xtreamAllStreams.isEmpty()) {
                                            xtreamAllStreams = null;
                                        }
                                        if (xtreamAllStreams != null) {
                                            liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                            r50 = persistedLiveChannelCache19;
                                            coroutine_suspended = mainActivity25;
                                            r141 = i20;
                                            obj68 = obj67;
                                            r49 = r32;
                                            r51 = z15;
                                            r52 = map9;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        } else {
                                            persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                            mainActivity9 = mainActivity25;
                                            r129 = i20;
                                            obj37 = obj67;
                                            liveChannelCachePayload2 = null;
                                            coroutine_suspended = mainActivity9;
                                            r49 = r32;
                                            r50 = persistedLiveChannelCache13;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r141 = r129;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                        r0 = r49;
                                        obj6 = coroutine_suspended;
                                        r20 = r50;
                                        obj7 = obj68;
                                        r14 = r51;
                                        r13 = r52;
                                        r12 = r141;
                                        r113 = r15;
                                        r112 = r17;
                                        r111 = r18;
                                        r22 = obj3;
                                        str3 = str;
                                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                        if (thM11379exceptionOrNullimpl != null) {
                                            ?? r51113 = r22;
                                            Log.e(r51113, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                            r23 = r51113;
                                        } else {
                                            r23 = r22;
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                        if (liveChannelCachePayload != null) {
                                            ?? r51114 = r111;
                                            String name18 = r112.getName();
                                            if (r20 != 0) {
                                                size = 0;
                                            } else {
                                                size = 0;
                                            }
                                            Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name18 + r51114 + size);
                                            if (r20 != 0) {
                                                return r20.getPayload();
                                            }
                                            return null;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                        id = r112.getId();
                                        channels2 = liveChannelCachePayload.getChannels();
                                        obj8 = obj7;
                                        headers = liveChannelCachePayload.getHeaders();
                                        c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                        c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                        c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                        c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                        c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                        c06022.L$5 = liveChannelCachePayload;
                                        c06022.L$6 = null;
                                        c06022.L$7 = null;
                                        c06022.L$8 = null;
                                        c06022.L$9 = null;
                                        c06022.L$10 = null;
                                        c06022.L$11 = null;
                                        c06022.L$12 = null;
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = r14;
                                        c06022.I$0 = r12;
                                        c06022.I$1 = r0;
                                        c06022.label = 12;
                                        if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                            return obj8;
                                        }
                                        return liveChannelCachePayload;
                                    }
                                    return obj51;
                                case 7:
                                    int i41 = c06022.I$2;
                                    int i42 = c06022.I$1;
                                    i9 = c06022.I$0;
                                    boolean z39 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    String str54 = (String) c06022.L$9;
                                    String str55 = (String) c06022.L$8;
                                    String str56 = (String) c06022.L$7;
                                    String str57 = (String) c06022.L$6;
                                    MainActivity mainActivity42 = (MainActivity) c06022.L$5;
                                    HashMap map44 = (HashMap) c06022.L$4;
                                    HashMap map45 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache26 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider8 = (Provider) c06022.L$1;
                                    MainActivity mainActivity43 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    obj57 = coroutine_suspended;
                                    mainActivity22 = mainActivity43;
                                    i7 = i41;
                                    obj59 = " channels=";
                                    map24 = map44;
                                    str31 = "&password=";
                                    r46 = provider8;
                                    obj58 = "USER_M3U_SYNC";
                                    r140 = map45;
                                    mainActivity21 = mainActivity42;
                                    i8 = i42;
                                    str34 = " providerId=";
                                    persistedLiveChannelCache17 = persistedLiveChannelCache26;
                                    str30 = "/player_api.php?username=";
                                    z26 = z39;
                                    str29 = str54;
                                    str10 = str55;
                                    str11 = str56;
                                    obj56 = objFetchMacStbChannels2;
                                    str33 = str57;
                                    str35 = (String) obj56;
                                    i10 = i9;
                                    MainActivity mainActivity312 = mainActivity21;
                                    StringBuilder sb12 = new StringBuilder();
                                    sb12.append(str10);
                                    z28 = z26 ? 1 : 0;
                                    String str4112 = str30;
                                    sb12.append(str4112);
                                    sb12.append(str33);
                                    str36 = str4112;
                                    String str4113 = str31;
                                    sb12.append(str4113);
                                    sb12.append(str11);
                                    str37 = str4113;
                                    sb12.append("&action=get_series_categories");
                                    String string10 = sb12.toString();
                                    Map map312 = (Map) r140;
                                    c06022.L$0 = mainActivity22;
                                    c06022.L$1 = r46;
                                    c06022.L$2 = persistedLiveChannelCache17;
                                    c06022.L$3 = r140;
                                    c06022.L$4 = map24;
                                    c06022.L$5 = mainActivity21;
                                    c06022.L$6 = str33;
                                    c06022.L$7 = str11;
                                    c06022.L$8 = str10;
                                    c06022.L$9 = str35;
                                    c06022.L$10 = str29;
                                    c06022.J$0 = j2;
                                    str38 = str33;
                                    c06022.Z$0 = z28;
                                    z28 = z28 ? 1 : 0;
                                    c06022.I$0 = i10 == true ? 1 : 0;
                                    i10 = i10 == true ? 1 : 0;
                                    i11 = i8;
                                    c06022.I$1 = i11 == true ? 1 : 0;
                                    mainActivity23 = mainActivity21;
                                    int i212 = i7;
                                    c06022.I$2 = i212;
                                    i13 = i212;
                                    c06022.label = 8;
                                    objExecuteCronetRequest4 = executeCronetRequest(mainActivity312, string10, map312, c06022);
                                    obj61 = obj57;
                                    if (objExecuteCronetRequest4 == obj61) {
                                        return obj61;
                                    }
                                    obj62 = objExecuteCronetRequest4;
                                    i14 = i11 == true ? 1 : 0;
                                    map25 = map24;
                                    obj63 = obj61;
                                    z29 = z28 ? 1 : 0;
                                    str39 = str38;
                                    persistedLiveChannelCache18 = persistedLiveChannelCache17;
                                    r47 = r140;
                                    str40 = str29;
                                    str41 = str35;
                                    mainActivity24 = mainActivity22;
                                    r48 = r46;
                                    i15 = i10 == true ? 1 : 0;
                                    obj65 = obj59;
                                    obj64 = obj58;
                                    str42 = str34;
                                    String str4114 = (String) obj62;
                                    i18 = i15;
                                    xtreamCategories = MainActivityXtreamParserKt.parseXtreamCategories(str40, str41, str4114);
                                    MainActivity mainActivity313 = mainActivity23;
                                    String str4115 = str40;
                                    StringBuilder sb13 = new StringBuilder();
                                    sb13.append(str10);
                                    String str58 = str41;
                                    sb13.append(str36);
                                    sb13.append(str39);
                                    sb13.append(str37);
                                    sb13.append(str11);
                                    sb13.append("&action=get_live_streams");
                                    String string11 = sb13.toString();
                                    Map map313 = (Map) r47;
                                    c06022.L$0 = mainActivity24;
                                    c06022.L$1 = r48;
                                    c06022.L$2 = persistedLiveChannelCache18;
                                    c06022.L$3 = r47;
                                    c06022.L$4 = map25;
                                    c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity23);
                                    c06022.L$6 = SpillingKt.nullOutSpilledVariable(str39);
                                    c06022.L$7 = SpillingKt.nullOutSpilledVariable(str11);
                                    c06022.L$8 = SpillingKt.nullOutSpilledVariable(str10);
                                    c06022.L$9 = SpillingKt.nullOutSpilledVariable(str58);
                                    c06022.L$10 = SpillingKt.nullOutSpilledVariable(str4114);
                                    c06022.L$11 = xtreamCategories;
                                    c06022.L$12 = SpillingKt.nullOutSpilledVariable(str4115);
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = z29;
                                    i16 = i18 == true ? 1 : 0;
                                    c06022.I$0 = i16 == true ? 1 : 0;
                                    i19 = i14;
                                    c06022.I$1 = i19 == true ? 1 : 0;
                                    c06022.I$2 = i13;
                                    c06022.label = 9;
                                    objExecuteCronetRequest5 = executeCronetRequest(mainActivity313, string11, map313, c06022);
                                    obj66 = obj63;
                                    if (objExecuteCronetRequest5 == obj66) {
                                        return obj66;
                                    }
                                    r118 = r48;
                                    r119 = r47;
                                    map26 = xtreamCategories;
                                    persistedLiveChannelCache19 = persistedLiveChannelCache18;
                                    r32 = i19 == true ? 1 : 0;
                                    i20 = i16 == true ? 1 : 0;
                                    z15 = z29;
                                    objFetchMacStbChannels2 = objExecuteCronetRequest5;
                                    mainActivity25 = mainActivity24;
                                    map9 = map25;
                                    obj67 = obj66;
                                    r127 = obj65;
                                    obj36 = obj64;
                                    str22 = str42;
                                    xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                    if (!xtreamAllStreams.isEmpty()) {
                                        xtreamAllStreams = null;
                                    }
                                    if (xtreamAllStreams != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                        r50 = persistedLiveChannelCache19;
                                        coroutine_suspended = mainActivity25;
                                        r141 = i20;
                                        obj68 = obj67;
                                        r49 = r32;
                                        r51 = z15;
                                        r52 = map9;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    } else {
                                        persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                        mainActivity9 = mainActivity25;
                                        r129 = i20;
                                        obj37 = obj67;
                                        liveChannelCachePayload2 = null;
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r51115 = r22;
                                        Log.e(r51115, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r51115;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r51116 = r111;
                                        String name19 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name19 + r51116 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 8:
                                    int i43 = c06022.I$2;
                                    int i44 = c06022.I$1;
                                    i21 = c06022.I$0;
                                    boolean z40 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    String str59 = (String) c06022.L$10;
                                    str41 = (String) c06022.L$9;
                                    String str60 = (String) c06022.L$8;
                                    String str61 = (String) c06022.L$7;
                                    String str62 = (String) c06022.L$6;
                                    MainActivity mainActivity44 = (MainActivity) c06022.L$5;
                                    HashMap map46 = (HashMap) c06022.L$4;
                                    HashMap map47 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache27 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider9 = (Provider) c06022.L$1;
                                    MainActivity mainActivity45 = (MainActivity) c06022.L$0;
                                    try {
                                        ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                        str36 = "/player_api.php?username=";
                                        persistedLiveChannelCache18 = persistedLiveChannelCache27;
                                        i14 = i44;
                                        str42 = " providerId=";
                                        r47 = map47;
                                        mainActivity24 = mainActivity45;
                                        str37 = "&password=";
                                        i15 = i21;
                                        i13 = i43;
                                        map25 = map46;
                                        obj63 = coroutine_suspended;
                                        obj65 = " channels=";
                                        z29 = z40;
                                        r48 = provider9;
                                        str10 = str60;
                                        obj62 = objFetchMacStbChannels2;
                                        obj64 = "USER_M3U_SYNC";
                                        str40 = str59;
                                        str11 = str61;
                                        str39 = str62;
                                        mainActivity23 = mainActivity44;
                                        String str4116 = (String) obj62;
                                        i18 = i15;
                                        xtreamCategories = MainActivityXtreamParserKt.parseXtreamCategories(str40, str41, str4116);
                                        MainActivity mainActivity314 = mainActivity23;
                                        String str4117 = str40;
                                        StringBuilder sb14 = new StringBuilder();
                                        sb14.append(str10);
                                        String str510 = str41;
                                        sb14.append(str36);
                                        sb14.append(str39);
                                        sb14.append(str37);
                                        sb14.append(str11);
                                        sb14.append("&action=get_live_streams");
                                        String string12 = sb14.toString();
                                        Map map314 = (Map) r47;
                                        c06022.L$0 = mainActivity24;
                                        c06022.L$1 = r48;
                                        c06022.L$2 = persistedLiveChannelCache18;
                                        c06022.L$3 = r47;
                                        c06022.L$4 = map25;
                                        c06022.L$5 = SpillingKt.nullOutSpilledVariable(mainActivity23);
                                        c06022.L$6 = SpillingKt.nullOutSpilledVariable(str39);
                                        c06022.L$7 = SpillingKt.nullOutSpilledVariable(str11);
                                        c06022.L$8 = SpillingKt.nullOutSpilledVariable(str10);
                                        c06022.L$9 = SpillingKt.nullOutSpilledVariable(str510);
                                        c06022.L$10 = SpillingKt.nullOutSpilledVariable(str4116);
                                        c06022.L$11 = xtreamCategories;
                                        c06022.L$12 = SpillingKt.nullOutSpilledVariable(str4117);
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = z29;
                                        i16 = i18 == true ? 1 : 0;
                                        c06022.I$0 = i16 == true ? 1 : 0;
                                        i19 = i14;
                                        c06022.I$1 = i19 == true ? 1 : 0;
                                        c06022.I$2 = i13;
                                        c06022.label = 9;
                                        objExecuteCronetRequest5 = executeCronetRequest(mainActivity314, string12, map314, c06022);
                                        obj66 = obj63;
                                        if (objExecuteCronetRequest5 == obj66) {
                                            return obj66;
                                        }
                                        r118 = r48;
                                        r119 = r47;
                                        map26 = xtreamCategories;
                                        persistedLiveChannelCache19 = persistedLiveChannelCache18;
                                        r32 = i19 == true ? 1 : 0;
                                        i20 = i16 == true ? 1 : 0;
                                        z15 = z29;
                                        objFetchMacStbChannels2 = objExecuteCronetRequest5;
                                        mainActivity25 = mainActivity24;
                                        map9 = map25;
                                        obj67 = obj66;
                                        r127 = obj65;
                                        obj36 = obj64;
                                        str22 = str42;
                                        xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                        if (!xtreamAllStreams.isEmpty()) {
                                            xtreamAllStreams = null;
                                        }
                                        if (xtreamAllStreams != null) {
                                            liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                            r50 = persistedLiveChannelCache19;
                                            coroutine_suspended = mainActivity25;
                                            r141 = i20;
                                            obj68 = obj67;
                                            r49 = r32;
                                            r51 = z15;
                                            r52 = map9;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        } else {
                                            persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                            mainActivity9 = mainActivity25;
                                            r129 = i20;
                                            obj37 = obj67;
                                            liveChannelCachePayload2 = null;
                                            coroutine_suspended = mainActivity9;
                                            r49 = r32;
                                            r50 = persistedLiveChannelCache13;
                                            obj68 = obj37;
                                            r51 = z15;
                                            r52 = map9;
                                            r141 = r129;
                                            r15 = r119;
                                            r17 = r118;
                                            r18 = r127;
                                            obj3 = obj36;
                                            str = str22;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                        r0 = r49;
                                        obj6 = coroutine_suspended;
                                        r20 = r50;
                                        obj7 = obj68;
                                        r14 = r51;
                                        r13 = r52;
                                        r12 = r141;
                                        r113 = r15;
                                        r112 = r17;
                                        r111 = r18;
                                        r22 = obj3;
                                        str3 = str;
                                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                        if (thM11379exceptionOrNullimpl != null) {
                                            ?? r51117 = r22;
                                            Log.e(r51117, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                            r23 = r51117;
                                        } else {
                                            r23 = r22;
                                        }
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                        if (liveChannelCachePayload != null) {
                                            ?? r51118 = r111;
                                            String name110 = r112.getName();
                                            if (r20 != 0) {
                                                size = 0;
                                            } else {
                                                size = 0;
                                            }
                                            Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name110 + r51118 + size);
                                            if (r20 != 0) {
                                                return r20.getPayload();
                                            }
                                            return null;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                        id = r112.getId();
                                        channels2 = liveChannelCachePayload.getChannels();
                                        obj8 = obj7;
                                        headers = liveChannelCachePayload.getHeaders();
                                        c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                        c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                        c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                        c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                        c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                        c06022.L$5 = liveChannelCachePayload;
                                        c06022.L$6 = null;
                                        c06022.L$7 = null;
                                        c06022.L$8 = null;
                                        c06022.L$9 = null;
                                        c06022.L$10 = null;
                                        c06022.L$11 = null;
                                        c06022.L$12 = null;
                                        c06022.J$0 = j2;
                                        c06022.Z$0 = r14;
                                        c06022.I$0 = r12;
                                        c06022.I$1 = r0;
                                        c06022.label = 12;
                                        if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                            return obj8;
                                        }
                                        return liveChannelCachePayload;
                                    } catch (Throwable th48) {
                                        th = th48;
                                        z3 = z40;
                                        r4 = i44;
                                        r16 = map47;
                                        r19 = provider9;
                                        obj4 = mainActivity45;
                                        r21 = "USER_M3U_SYNC";
                                        r11 = i21;
                                        r8 = map46;
                                        r110 = " channels=";
                                        r5 = persistedLiveChannelCache27;
                                        r6 = r4;
                                        obj2 = coroutine_suspended;
                                        r9 = z3;
                                        str2 = str43;
                                    }
                                    break;
                                case 9:
                                    int i45 = c06022.I$2;
                                    int i46 = c06022.I$1;
                                    i20 = c06022.I$0;
                                    boolean z41 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    Map<String, String> map48 = (Map) c06022.L$11;
                                    HashMap map49 = (HashMap) c06022.L$4;
                                    HashMap map50 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache28 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider10 = (Provider) c06022.L$1;
                                    MainActivity mainActivity46 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    map26 = map48;
                                    obj67 = coroutine_suspended;
                                    str22 = " providerId=";
                                    obj36 = "USER_M3U_SYNC";
                                    persistedLiveChannelCache19 = persistedLiveChannelCache28;
                                    mainActivity25 = mainActivity46;
                                    r127 = " channels=";
                                    r32 = i46;
                                    z15 = z41;
                                    map9 = map49;
                                    r119 = map50;
                                    r118 = provider10;
                                    xtreamAllStreams = MainActivityXtreamParserKt.parseXtreamAllStreams((String) objFetchMacStbChannels2, null, null, ((Provider.Xtream) r118).getXtreamProvider(), map26, (Map) r119);
                                    if (!xtreamAllStreams.isEmpty()) {
                                        xtreamAllStreams = null;
                                    }
                                    if (xtreamAllStreams != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(xtreamAllStreams, map9);
                                        r50 = persistedLiveChannelCache19;
                                        coroutine_suspended = mainActivity25;
                                        r141 = i20;
                                        obj68 = obj67;
                                        r49 = r32;
                                        r51 = z15;
                                        r52 = map9;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    } else {
                                        persistedLiveChannelCache13 = persistedLiveChannelCache19;
                                        mainActivity9 = mainActivity25;
                                        r129 = i20;
                                        obj37 = obj67;
                                        liveChannelCachePayload2 = null;
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r51119 = r22;
                                        Log.e(r51119, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r51119;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r511110 = r111;
                                        String name111 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name111 + r511110 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 10:
                                    int i47 = c06022.I$2;
                                    int i48 = c06022.I$1;
                                    int i49 = c06022.I$0;
                                    boolean z42 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    HashMap map51 = (HashMap) c06022.L$4;
                                    HashMap map52 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache29 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider11 = (Provider) c06022.L$1;
                                    MainActivity mainActivity47 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    str22 = " providerId=";
                                    obj36 = "USER_M3U_SYNC";
                                    r129 = i49;
                                    obj37 = coroutine_suspended;
                                    mainActivity9 = mainActivity47;
                                    r127 = " channels=";
                                    persistedLiveChannelCache13 = persistedLiveChannelCache29;
                                    r32 = i48;
                                    z15 = z42;
                                    map9 = map51;
                                    r119 = map52;
                                    r118 = provider11;
                                    list = (List) objFetchMacStbChannels2;
                                    if (list.isEmpty()) {
                                        list = null;
                                    }
                                    if (list != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(list, map9);
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    } else {
                                        liveChannelCachePayload2 = null;
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r511111 = r22;
                                        Log.e(r511111, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r511111;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r511112 = r111;
                                        String name112 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name112 + r511112 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 11:
                                    int i50 = c06022.I$2;
                                    int i51 = c06022.I$1;
                                    int i52 = c06022.I$0;
                                    boolean z43 = c06022.Z$0;
                                    j2 = c06022.J$0;
                                    HashMap map53 = (HashMap) c06022.L$4;
                                    HashMap map54 = (HashMap) c06022.L$3;
                                    PersistedLiveChannelCache persistedLiveChannelCache30 = (PersistedLiveChannelCache) c06022.L$2;
                                    Provider provider12 = (Provider) c06022.L$1;
                                    MainActivity mainActivity48 = (MainActivity) c06022.L$0;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    str22 = " providerId=";
                                    obj36 = "USER_M3U_SYNC";
                                    r129 = i52;
                                    obj37 = coroutine_suspended;
                                    mainActivity9 = mainActivity48;
                                    r127 = " channels=";
                                    persistedLiveChannelCache13 = persistedLiveChannelCache30;
                                    r32 = i51;
                                    z15 = z43;
                                    map9 = map53;
                                    r119 = map54;
                                    r118 = provider12;
                                    list2 = (List) objFetchMacStbChannels2;
                                    if (list2.isEmpty()) {
                                        list2 = null;
                                    }
                                    if (list2 != null) {
                                        liveChannelCachePayload2 = new LiveChannelCachePayload(list2, map9);
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    } else {
                                        liveChannelCachePayload2 = null;
                                        coroutine_suspended = mainActivity9;
                                        r49 = r32;
                                        r50 = persistedLiveChannelCache13;
                                        obj68 = obj37;
                                        r51 = z15;
                                        r52 = map9;
                                        r141 = r129;
                                        r15 = r119;
                                        r17 = r118;
                                        r18 = r127;
                                        obj3 = obj36;
                                        str = str22;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(liveChannelCachePayload2);
                                    r0 = r49;
                                    obj6 = coroutine_suspended;
                                    r20 = r50;
                                    obj7 = obj68;
                                    r14 = r51;
                                    r13 = r52;
                                    r12 = r141;
                                    r113 = r15;
                                    r112 = r17;
                                    r111 = r18;
                                    r22 = obj3;
                                    str3 = str;
                                    thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                    if (thM11379exceptionOrNullimpl != null) {
                                        ?? r511113 = r22;
                                        Log.e(r511113, "loadChannelsForManagedSync failed provider=" + r112.getName() + str3 + r112.getId() + ": " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
                                        r23 = r511113;
                                    } else {
                                        r23 = r22;
                                    }
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    liveChannelCachePayload = (LiveChannelCachePayload) objM11376constructorimpl;
                                    if (liveChannelCachePayload != null) {
                                        ?? r511114 = r111;
                                        String name113 = r112.getName();
                                        if (r20 != 0) {
                                            size = 0;
                                        } else {
                                            size = 0;
                                        }
                                        Log.d(r23, "loadChannelsForManagedSync falling back to persisted cache provider=" + name113 + r511114 + size);
                                        if (r20 != 0) {
                                            return r20.getPayload();
                                        }
                                        return null;
                                    }
                                    Log.d(r23, "loadChannelsForManagedSync fetched fresh provider=" + r112.getName() + r111 + liveChannelCachePayload.getChannels().size());
                                    id = r112.getId();
                                    channels2 = liveChannelCachePayload.getChannels();
                                    obj8 = obj7;
                                    headers = liveChannelCachePayload.getHeaders();
                                    c06022.L$0 = SpillingKt.nullOutSpilledVariable(obj6);
                                    c06022.L$1 = SpillingKt.nullOutSpilledVariable(r112);
                                    c06022.L$2 = SpillingKt.nullOutSpilledVariable(r20);
                                    c06022.L$3 = SpillingKt.nullOutSpilledVariable(r113);
                                    c06022.L$4 = SpillingKt.nullOutSpilledVariable(r13);
                                    c06022.L$5 = liveChannelCachePayload;
                                    c06022.L$6 = null;
                                    c06022.L$7 = null;
                                    c06022.L$8 = null;
                                    c06022.L$9 = null;
                                    c06022.L$10 = null;
                                    c06022.L$11 = null;
                                    c06022.L$12 = null;
                                    c06022.J$0 = j2;
                                    c06022.Z$0 = r14;
                                    c06022.I$0 = r12;
                                    c06022.I$1 = r0;
                                    c06022.label = 12;
                                    if (persistLiveChannelCache$default(obj6, id, channels2, headers, 0L, c06022, 8, null) == obj8) {
                                        return obj8;
                                    }
                                    return liveChannelCachePayload;
                                case 12:
                                    int i53 = c06022.I$1;
                                    int i54 = c06022.I$0;
                                    boolean z44 = c06022.Z$0;
                                    long j7 = c06022.J$0;
                                    LiveChannelCachePayload liveChannelCachePayload3 = (LiveChannelCachePayload) c06022.L$5;
                                    ResultKt.throwOnFailure(objFetchMacStbChannels2);
                                    return liveChannelCachePayload3;
                                default:
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                        } catch (Throwable th49) {
                            th = th49;
                            obj4 = coroutine_suspended;
                            r6 = r49;
                            r5 = r50;
                            obj2 = obj68;
                            r9 = r51;
                            r8 = r52;
                            r11 = r141;
                            r16 = r15;
                            r19 = r17;
                            r110 = r18;
                            r21 = obj3;
                            str2 = str;
                        }
                    } catch (Throwable th50) {
                        th = th50;
                        mainActivity3 = mainActivity4;
                        r10 = "&password=";
                        persistedLiveChannelCache2 = persistedLiveChannelCache3;
                        r3 = r49;
                        r7 = r51;
                    }
                } catch (Throwable th51) {
                    th = th51;
                    z3 = z2 ? 1 : 0;
                    r4 = r49;
                }
            } catch (Throwable th52) {
                th = th52;
                mainActivity3 = mainActivity2;
                r10 = "&password=";
                persistedLiveChannelCache2 = persistedLiveChannelCache;
                r3 = r49;
                r7 = r51;
            }
        } catch (Throwable th53) {
            th = th53;
            r141 = "&password=";
            r50 = obj;
            coroutine_suspended = coroutine_suspended;
            r49 = r49;
            obj5 = str43;
            r51 = r51;
        }
    }

    public static /* synthetic */ Object loadChannelsForManagedSync$default(MainActivity mainActivity, Provider provider, long j, boolean z, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            j = PeriodicWorkRequest.MIN_PERIODIC_INTERVAL_MILLIS;
        }
        long j2 = j;
        if ((i & 4) != 0) {
            z = false;
        }
        return loadChannelsForManagedSync(mainActivity, provider, j2, z, continuation);
    }

    private static final boolean isValidLegacyCachedChannel(Channel channel) {
        Object objM11376constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf((StringsKt.isBlank(channel.getId()) || StringsKt.isBlank(channel.getName()) || (StringsKt.isBlank(channel.getUrl()) && MainActivityKt.safeBackupSources(channel).isEmpty())) ? false : true));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    private static final boolean areHeadersEquivalent(HashMap<String, String> map, HashMap<String, String> map2) {
        if (map == map2) {
            return true;
        }
        if (map == null || map2 == null) {
            return map == null && map2 == null;
        }
        if (map.size() != map2.size()) {
            return false;
        }
        HashMap<String, String> map3 = map;
        if (map3.isEmpty()) {
            return true;
        }
        for (Map.Entry<String, String> entry : map3.entrySet()) {
            if (!Intrinsics.areEqual(map2.get(entry.getKey()), entry.getValue())) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean areChannelListsEquivalent(List<Channel> list, List<Channel> list2) {
        if (list.size() != list2.size()) {
            return false;
        }
        int size = list.size();
        for (int i = 0; i < size; i++) {
            Channel channel = list.get(i);
            Channel channel2 = list2.get(i);
            if (!Intrinsics.areEqual(channel.getId(), channel2.getId()) || !Intrinsics.areEqual(channel.getUrl(), channel2.getUrl()) || !Intrinsics.areEqual(channel.getName(), channel2.getName()) || !Intrinsics.areEqual(channel.getCategory(), channel2.getCategory()) || !Intrinsics.areEqual(channel.getCountry(), channel2.getCountry()) || !Intrinsics.areEqual(channel.getUserAgent(), channel2.getUserAgent()) || !Intrinsics.areEqual(channel.getReferrer(), channel2.getReferrer()) || !Intrinsics.areEqual(channel.getOrigin(), channel2.getOrigin()) || !Intrinsics.areEqual(channel.getCookie(), channel2.getCookie()) || !Intrinsics.areEqual(channel.getStream_type(), channel2.getStream_type()) || !Intrinsics.areEqual(channel.getYoutube_channel_id(), channel2.getYoutube_channel_id()) || !Intrinsics.areEqual(channel.getTvgId(), channel2.getTvgId()) || !Intrinsics.areEqual(channel.getDrmLicenseType(), channel2.getDrmLicenseType()) || !Intrinsics.areEqual(channel.getDrmLicenseUrl(), channel2.getDrmLicenseUrl()) || !Intrinsics.areEqual(channel.getDrmKeyRequestProperties(), channel2.getDrmKeyRequestProperties()) || !Intrinsics.areEqual(MainActivityKt.safeBackupSources(channel), MainActivityKt.safeBackupSources(channel2))) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean shouldApplyLiveUiUpdate(LiveChannelCachePayload liveChannelCachePayload, List<Channel> list, HashMap<String, String> map) {
        if (liveChannelCachePayload != null && areChannelListsEquivalent(liveChannelCachePayload.getChannels(), list)) {
            return !areHeadersEquivalent(liveChannelCachePayload.getHeaders(), map);
        }
        return true;
    }

    private static final File liveChannelCacheDir(MainActivity mainActivity) {
        File file = new File(mainActivity.getFilesDir(), "live_channel_cache");
        if (!file.exists()) {
            file.mkdirs();
        }
        return file;
    }

    private static final File liveChannelLegacyCacheFile(MainActivity mainActivity, String str) {
        return new File(liveChannelCacheDir(mainActivity), "live_channels_" + str + ".json.gz");
    }

    private static final File macChannelLegacyCacheFile(MainActivity mainActivity, String str) {
        return new File(liveChannelCacheDir(mainActivity), "mac_channels_" + str + ".json.gz");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object persistLiveChannelCache(MainActivity mainActivity, String str, List<Channel> list, HashMap<String, String> map, long j, Continuation<? super Unit> continuation) {
        C06041 c06041;
        if (continuation instanceof C06041) {
            c06041 = (C06041) continuation;
            if ((c06041.label & Integer.MIN_VALUE) != 0) {
                c06041.label -= Integer.MIN_VALUE;
            } else {
                c06041 = new C06041(continuation);
            }
        } else {
            c06041 = new C06041(continuation);
        }
        C06041 c06042 = c06041;
        Object obj = c06042.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06042.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            LIVE_CHANNEL_MEMORY_CACHE.put(str, new LiveChannelCachePayload(list, map));
            c06042.L$0 = mainActivity;
            c06042.L$1 = str;
            c06042.L$2 = list;
            c06042.L$3 = map;
            c06042.J$0 = j;
            c06042.label = 1;
            if (LiveChannelCacheStoreKt.writePersistedLiveChannelCache(mainActivity, str, list, map, j, c06042) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j2 = c06042.J$0;
            map = (HashMap) c06042.L$3;
            list = (List) c06042.L$2;
            str = (String) c06042.L$1;
            mainActivity = (MainActivity) c06042.L$0;
            ResultKt.throwOnFailure(obj);
        }
        ChannelStreamHealthManager.INSTANCE.scheduleProviderHealthAudit(mainActivity, str, list, map);
        return Unit.INSTANCE;
    }

    static /* synthetic */ Object persistLiveChannelCache$default(MainActivity mainActivity, String str, List list, HashMap map, long j, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            j = System.currentTimeMillis();
        }
        return persistLiveChannelCache(mainActivity, str, list, map, j, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object loadPersistedLiveChannelCache(MainActivity mainActivity, String str, Continuation<? super PersistedLiveChannelCache> continuation) {
        C06031 c06031;
        File file;
        List<Channel> list;
        long j;
        File file2;
        LiveChannelCachePayload liveChannelCachePayload;
        long j2;
        if (continuation instanceof C06031) {
            c06031 = (C06031) continuation;
            if ((c06031.label & Integer.MIN_VALUE) != 0) {
                c06031.label -= Integer.MIN_VALUE;
            } else {
                c06031 = new C06031(continuation);
            }
        } else {
            c06031 = new C06031(continuation);
        }
        C06031 c06032 = c06031;
        Object persistedLiveChannelCache = c06032.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06032.label;
        if (i == 0) {
            ResultKt.throwOnFailure(persistedLiveChannelCache);
            c06032.L$0 = mainActivity;
            c06032.L$1 = str;
            c06032.label = 1;
            persistedLiveChannelCache = LiveChannelCacheStoreKt.readPersistedLiveChannelCache(mainActivity, str, c06032);
            if (persistedLiveChannelCache != coroutine_suspended) {
            }
            return coroutine_suspended;
        }
        if (i != 1) {
            if (i == 2) {
                j2 = c06032.J$0;
                int i2 = c06032.I$0;
                liveChannelCachePayload = (LiveChannelCachePayload) c06032.L$3;
                file2 = (File) c06032.L$2;
                ResultKt.throwOnFailure(persistedLiveChannelCache);
                file2.delete();
                return new PersistedLiveChannelCache(liveChannelCachePayload, j2);
            }
            if (i != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            j = c06032.J$0;
            int i3 = c06032.I$0;
            list = (List) c06032.L$4;
            file = (File) c06032.L$3;
            ResultKt.throwOnFailure(persistedLiveChannelCache);
            file.delete();
            return new PersistedLiveChannelCache(new LiveChannelCachePayload(list, null), j);
        }
        str = (String) c06032.L$1;
        mainActivity = (MainActivity) c06032.L$0;
        ResultKt.throwOnFailure(persistedLiveChannelCache);
        MainActivity mainActivity2 = mainActivity;
        PersistedLiveChannelCache persistedLiveChannelCache2 = (PersistedLiveChannelCache) persistedLiveChannelCache;
        if (persistedLiveChannelCache2 != null) {
            LIVE_CHANNEL_MEMORY_CACHE.put(str, persistedLiveChannelCache2.getPayload());
            return persistedLiveChannelCache2;
        }
        File fileLiveChannelLegacyCacheFile = liveChannelLegacyCacheFile(mainActivity2, str);
        LiveChannelCachePayload liveChannelCachePayloadLoadLegacyLiveChannelCache = loadLegacyLiveChannelCache(mainActivity2, fileLiveChannelLegacyCacheFile);
        if (liveChannelCachePayloadLoadLegacyLiveChannelCache != null) {
            Long lBoxLong = Boxing.boxLong(fileLiveChannelLegacyCacheFile.lastModified());
            Long l = lBoxLong.longValue() > 0 ? lBoxLong : null;
            long jLongValue = l != null ? l.longValue() : System.currentTimeMillis();
            List<Channel> channels = liveChannelCachePayloadLoadLegacyLiveChannelCache.getChannels();
            long j3 = jLongValue;
            HashMap<String, String> headers = liveChannelCachePayloadLoadLegacyLiveChannelCache.getHeaders();
            c06032.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
            c06032.L$1 = SpillingKt.nullOutSpilledVariable(str);
            c06032.L$2 = fileLiveChannelLegacyCacheFile;
            c06032.L$3 = liveChannelCachePayloadLoadLegacyLiveChannelCache;
            c06032.I$0 = 0;
            c06032.J$0 = j3;
            c06032.label = 2;
            if (persistLiveChannelCache(mainActivity2, str, channels, headers, j3, c06032) != coroutine_suspended) {
                file2 = fileLiveChannelLegacyCacheFile;
                liveChannelCachePayload = liveChannelCachePayloadLoadLegacyLiveChannelCache;
                j2 = j3;
                file2.delete();
                return new PersistedLiveChannelCache(liveChannelCachePayload, j2);
            }
        } else {
            String str2 = str;
            File fileMacChannelLegacyCacheFile = macChannelLegacyCacheFile(mainActivity2, str2);
            List<Channel> listLoadMacChannelCache = MainActivityMacStbKt.loadMacChannelCache(mainActivity2, fileMacChannelLegacyCacheFile);
            if (listLoadMacChannelCache != null) {
                if (listLoadMacChannelCache.isEmpty()) {
                    listLoadMacChannelCache = null;
                }
                if (listLoadMacChannelCache != null) {
                    Long lBoxLong2 = Boxing.boxLong(fileMacChannelLegacyCacheFile.lastModified());
                    if (lBoxLong2.longValue() <= 0) {
                        lBoxLong2 = null;
                    }
                    long jLongValue2 = lBoxLong2 != null ? lBoxLong2.longValue() : System.currentTimeMillis();
                    c06032.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                    c06032.L$1 = SpillingKt.nullOutSpilledVariable(str2);
                    c06032.L$2 = SpillingKt.nullOutSpilledVariable(fileLiveChannelLegacyCacheFile);
                    c06032.L$3 = fileMacChannelLegacyCacheFile;
                    c06032.L$4 = listLoadMacChannelCache;
                    c06032.I$0 = 0;
                    c06032.J$0 = jLongValue2;
                    c06032.label = 3;
                    if (persistLiveChannelCache(mainActivity2, str2, listLoadMacChannelCache, null, jLongValue2, c06032) != coroutine_suspended) {
                        file = fileMacChannelLegacyCacheFile;
                        list = listLoadMacChannelCache;
                        j = jLongValue2;
                        file.delete();
                        return new PersistedLiveChannelCache(new LiveChannelCachePayload(list, null), j);
                    }
                }
            }
            return null;
        }
        return coroutine_suspended;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object publishPersistentLiveCacheIfPresent(MainActivity mainActivity, String str, IListFragment iListFragment, HashMap<String, String> map, Continuation<? super PersistedLiveChannelCache> continuation) {
        C06051 c06051;
        String str2;
        MainActivity mainActivity2;
        PersistedLiveChannelCache persistedLiveChannelCache;
        HashMap<String, String> map2;
        if (continuation instanceof C06051) {
            c06051 = (C06051) continuation;
            if ((c06051.label & Integer.MIN_VALUE) != 0) {
                c06051.label -= Integer.MIN_VALUE;
            } else {
                c06051 = new C06051(continuation);
            }
        } else {
            c06051 = new C06051(continuation);
        }
        Object objLoadPersistedLiveChannelCache = c06051.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06051.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objLoadPersistedLiveChannelCache);
            c06051.L$0 = mainActivity;
            c06051.L$1 = str;
            c06051.L$2 = iListFragment;
            c06051.L$3 = map;
            c06051.label = 1;
            objLoadPersistedLiveChannelCache = loadPersistedLiveChannelCache(mainActivity, str, c06051);
            if (objLoadPersistedLiveChannelCache != coroutine_suspended) {
            }
            return coroutine_suspended;
        }
        if (i == 1) {
            map = (HashMap) c06051.L$3;
            iListFragment = (IListFragment) c06051.L$2;
            str = (String) c06051.L$1;
            mainActivity = (MainActivity) c06051.L$0;
            ResultKt.throwOnFailure(objLoadPersistedLiveChannelCache);
        } else {
            if (i != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            map2 = (HashMap) c06051.L$5;
            persistedLiveChannelCache = (PersistedLiveChannelCache) c06051.L$4;
            str2 = (String) c06051.L$1;
            mainActivity2 = (MainActivity) c06051.L$0;
            ResultKt.throwOnFailure(objLoadPersistedLiveChannelCache);
        }
        ChannelStreamHealthManager.INSTANCE.scheduleProviderHealthAudit(mainActivity2, str2, persistedLiveChannelCache.getPayload().getChannels(), map2);
        Log.d("LIVE_CACHE", "Kalici Room cache'den " + persistedLiveChannelCache.getPayload().getChannels().size() + " kanal yuklendi (provider=" + str2 + ")");
        return persistedLiveChannelCache;
        MainActivity mainActivity3 = mainActivity;
        IListFragment iListFragment2 = iListFragment;
        PersistedLiveChannelCache persistedLiveChannelCache2 = (PersistedLiveChannelCache) objLoadPersistedLiveChannelCache;
        if (persistedLiveChannelCache2 == null || persistedLiveChannelCache2.getPayload().getChannels().isEmpty()) {
            return null;
        }
        HashMap<String, String> headers = persistedLiveChannelCache2.getPayload().getHeaders();
        HashMap<String, String> map3 = headers == null ? map : headers;
        MainCoroutineDispatcher main = Dispatchers.getMain();
        C06062 c06062 = new C06062(mainActivity3, persistedLiveChannelCache2, iListFragment2, map3, null);
        c06051.L$0 = mainActivity3;
        c06051.L$1 = str;
        c06051.L$2 = SpillingKt.nullOutSpilledVariable(iListFragment2);
        c06051.L$3 = SpillingKt.nullOutSpilledVariable(map);
        c06051.L$4 = persistedLiveChannelCache2;
        c06051.L$5 = map3;
        c06051.label = 2;
        if (BuildersKt.withContext(main, c06062, c06051) != coroutine_suspended) {
            str2 = str;
            mainActivity2 = mainActivity3;
            persistedLiveChannelCache = persistedLiveChannelCache2;
            map2 = map3;
            ChannelStreamHealthManager.INSTANCE.scheduleProviderHealthAudit(mainActivity2, str2, persistedLiveChannelCache.getPayload().getChannels(), map2);
            Log.d("LIVE_CACHE", "Kalici Room cache'den " + persistedLiveChannelCache.getPayload().getChannels().size() + " kanal yuklendi (provider=" + str2 + ")");
            return persistedLiveChannelCache;
        }
        return coroutine_suspended;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityChannelFetchKt$publishPersistentLiveCacheIfPresent$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityChannelFetch.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityChannelFetchKt$publishPersistentLiveCacheIfPresent$2", f = "MainActivityChannelFetch.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06062 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ PersistedLiveChannelCache $cached;
        final /* synthetic */ HashMap<String, String> $effectiveHeaders;
        final /* synthetic */ IListFragment $listFragment;
        final /* synthetic */ MainActivity $this_publishPersistentLiveCacheIfPresent;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06062(MainActivity mainActivity, PersistedLiveChannelCache persistedLiveChannelCache, IListFragment iListFragment, HashMap<String, String> map, Continuation<? super C06062> continuation) {
            super(2, continuation);
            this.$this_publishPersistentLiveCacheIfPresent = mainActivity;
            this.$cached = persistedLiveChannelCache;
            this.$listFragment = iListFragment;
            this.$effectiveHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06062(this.$this_publishPersistentLiveCacheIfPresent, this.$cached, this.$listFragment, this.$effectiveHeaders, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06062) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            this.$this_publishPersistentLiveCacheIfPresent.setAllChannels(this.$cached.getPayload().getChannels());
            this.$listFragment.updateChannels(this.$cached.getPayload().getChannels(), this.$effectiveHeaders);
            this.$listFragment.showRefreshIndicator(true);
            return Unit.INSTANCE;
        }
    }

    private static final LiveChannelCachePayload loadLegacyLiveChannelCache(MainActivity mainActivity, File file) {
        if (file.exists() && file.length() != 0) {
            try {
                GZIPInputStream gZIPInputStream = new GZIPInputStream(new FileInputStream(file));
                try {
                    String str = new String(ByteStreamsKt.readBytes(gZIPInputStream), Charsets.UTF_8);
                    CloseableKt.closeFinally(gZIPInputStream, null);
                    LiveChannelCachePayload legacyLiveChannelCachePayload = parseLegacyLiveChannelCachePayload(mainActivity.getGson(), str);
                    if (legacyLiveChannelCachePayload != null) {
                        return legacyLiveChannelCachePayload;
                    }
                    file.delete();
                    return null;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(gZIPInputStream, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.w("LIVE_CACHE", "Cache okunamadı, siliniyor: " + e.getMessage());
                file.delete();
            }
        }
        return null;
    }
}
