package com.gunes.tv;

import android.content.Context;
import android.net.Uri;
import android.util.Log;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.crashlytics.internal.common.IdManager;
import com.google.gson.Gson;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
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
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0096\u0001\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\u001a\f\u0010\t\u001a\u00020\n*\u00020\u000bH\u0002\u001a\u0014\u0010\f\u001a\u00020\n*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0003H\u0002\u001a\u0014\u0010\u000e\u001a\u00020\n*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0003H\u0002\u001a\u0014\u0010\u000f\u001a\u00020\n*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0003H\u0002\u001a\u001c\u0010\u0010\u001a\u00020\n*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0001H\u0002\u001a(\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u00012\u0006\u0010\u0015\u001a\u00020\u0016H\u0002\u001a\"\u0010\u0017\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0001H\u0002\u001a\u0016\u0010\u0018\u001a\u0004\u0018\u00010\u0001*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u0003H\u0002\u001a\u001c\u0010\u0019\u001a\u00020\u0013*\u00020\u000b2\u0006\u0010\r\u001a\u00020\u00032\u0006\u0010\u001a\u001a\u00020\u0001H\u0002\u001a\u0018\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\n2\u0006\u0010\u001d\u001a\u00020\nH\u0002\u001a\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001f*\u00020 2\u0006\u0010!\u001a\u00020\"H\u0083@¢\u0006\u0002\u0010#\u001a\u001e\u0010$\u001a\u00020%2\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\"H\u0082@¢\u0006\u0002\u0010&\u001a\u001c\u0010'\u001a\u0004\u0018\u00010(*\u00020 2\u0006\u0010!\u001a\u00020\"H\u0083@¢\u0006\u0002\u0010#\u001a\u0016\u0010)\u001a\u0004\u0018\u00010(*\u00020 2\u0006\u0010!\u001a\u00020\"H\u0002\u001a\u0016\u0010*\u001a\b\u0012\u0004\u0012\u00020\u00010\u00052\u0006\u0010+\u001a\u00020,H\u0002\u001a\u0016\u0010-\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010+\u001a\u00020,H\u0002\u001a\u0010\u0010.\u001a\u00020\u00162\u0006\u0010+\u001a\u00020,H\u0002\u001a\u0010\u0010/\u001a\u00020\u00162\u0006\u0010+\u001a\u00020,H\u0002\u001a\u000e\u00100\u001a\u0004\u0018\u00010\u0001*\u00020\u0016H\u0002\u001a\u000e\u00101\u001a\u0004\u0018\u00010\u0001*\u00020\u0016H\u0002\u001a\u0014\u00102\u001a\u0004\u0018\u00010\u00012\b\u00103\u001a\u0004\u0018\u00010\u0001H\u0002\u001a*\u00104\u001a\u0004\u0018\u00010\u00012\b\u00105\u001a\u0004\u0018\u00010\u00012\b\u00103\u001a\u0004\u0018\u00010\u00012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u000bH\u0002\u001a.\u00106\u001a\u000207*\u00020\u00162\b\u0010\u0014\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\r\u001a\u00020\u00032\u0006\u00108\u001a\u0002092\u0006\u0010:\u001a\u00020\u0003H\u0002\u001a6\u0010;\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010<\u001a\u00020(2\u0006\u0010!\u001a\u00020\"2\u0006\u0010=\u001a\u00020>2\f\u0010?\u001a\b\u0012\u0004\u0012\u00020\u00010@H\u0002\u001a\u001a\u0010A\u001a\u0004\u0018\u00010\u00162\u0006\u0010<\u001a\u00020(2\u0006\u0010B\u001a\u00020\u0001H\u0002\u001a\"\u0010C\u001a\u00020D*\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010=\u001a\u00020>H\u0081@¢\u0006\u0002\u0010E\u001a$\u0010F\u001a\u0004\u0018\u00010G*\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010H\u001a\u00020\u0001H\u0081@¢\u0006\u0002\u0010I\u001a$\u0010J\u001a\u0004\u0018\u00010K*\u00020 2\u0006\u0010!\u001a\u00020\"2\u0006\u0010H\u001a\u00020\u0001H\u0081@¢\u0006\u0002\u0010I\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006L"}, d2 = {"PREFS_DIZIPAL", "", "DIZIPAL_VOD_BATCH_SIZE", "", "DIZIPAL_EPISODE_MARKER", "", "Lcom/gunes/tv/DizipalEpisode;", "dizipalGson", "Lcom/google/gson/Gson;", "dizipalCacheDirectory", "Ljava/io/File;", "Landroid/content/Context;", "dizipalLegacyCacheFile", "sourceId", "dizipalCacheFile", "dizipalSeriesCacheDirectory", "dizipalSeriesCacheFile", "streamId", "saveDizipalSeriesCache", "", "context", "series", "Lcom/gunes/tv/DizipalSeries;", "loadDizipalSeriesCache", "dizipalSavedEtag", "saveDizipalEtag", "etag", "commitDizipalTempCache", "tempFile", "cacheFile", "openDizipalVodStream", "Lcom/gunes/tv/DizipalVodStreamHandle;", "Lcom/gunes/tv/MainActivity;", "source", "Lcom/gunes/tv/VodSource;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "downloadDizipalJsonToFile", "Lcom/gunes/tv/DizipalDownloadResult;", "(Landroid/content/Context;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getDizipalInputStream", "Ljava/io/InputStream;", "getDizipalCachedInputStream", "readStringArray", "reader", "Lcom/google/gson/stream/JsonReader;", "readEpisodes", "readOneSeriesForListing", "readOneSeries", "resolveCategory", "resolveStreamScopeCategory", "extractDizipalOEmbedTargetUrl", "candidateUrl", "normalizeDizipalMoviePlaybackUrl", "pageUrl", "toVodItem", "Lcom/gunes/tv/VodItem;", "baseTimestamp", "", FirebaseAnalytics.Param.INDEX, "parseAndInsertStreaming", "stream", "dao", "Lcom/gunes/tv/VodDao;", "seenStreamIds", "", "findSeriesById", "targetStreamId", "fetchDizipalVod", "", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchDizipalSeriesInfo", "Lcom/gunes/tv/ParsedSeriesData;", "itemStreamId", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchDizipalMovieInfo", "Lcom/gunes/tv/MovieInfo;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityDizipalVodKt {
    private static final int DIZIPAL_VOD_BATCH_SIZE = 500;
    private static final String PREFS_DIZIPAL = "dizipal_etag_cache";
    private static final List<DizipalEpisode> DIZIPAL_EPISODE_MARKER = CollectionsKt.listOf(new DizipalEpisode(null, null, null, null, null, null, 63, null));
    private static final Gson dizipalGson = new Gson();

    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.STRING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[JsonToken.NUMBER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$getDizipalInputStream$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt", f = "MainActivityDizipalVod.kt", i = {0, 0, 0}, l = {295}, m = "getDizipalInputStream", n = {"$this$getDizipalInputStream", "source", ImagesContract.URL}, s = {"L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityDizipalVodKt.getDizipalInputStream(null, null, this);
        }
    }

    private static final File dizipalCacheDirectory(Context context) {
        File file = new File(context.getFilesDir(), "dizipal_cache");
        file.mkdirs();
        return file;
    }

    private static final File dizipalLegacyCacheFile(Context context, int i) {
        return new File(context.getCacheDir(), "dz_cache_" + i + ".json");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final File dizipalCacheFile(Context context, int i) {
        Object objM11376constructorimpl;
        File file = new File(dizipalCacheDirectory(context), "dz_cache_" + i + ".json");
        File fileDizipalLegacyCacheFile = dizipalLegacyCacheFile(context, i);
        if (!file.exists() && fileDizipalLegacyCacheFile.exists()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                File parentFile = file.getParentFile();
                if (parentFile != null) {
                    parentFile.mkdirs();
                }
                objM11376constructorimpl = Result.m11376constructorimpl(FilesKt.copyTo$default(fileDizipalLegacyCacheFile, file, true, 0, 4, null));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w("DizipalVod", "Eski cache dosyası taşınamadı: " + thM11379exceptionOrNullimpl.getMessage());
            }
        }
        return file;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final File dizipalSeriesCacheDirectory(Context context, int i) {
        File file = new File(dizipalCacheDirectory(context), "series_" + i);
        file.mkdirs();
        return file;
    }

    private static final File dizipalSeriesCacheFile(Context context, int i, String str) {
        return new File(dizipalSeriesCacheDirectory(context, i), "s_" + Math.abs(str.hashCode()) + ".json");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void saveDizipalSeriesCache(Context context, int i, String str, DizipalSeries dizipalSeries) {
        List<DizipalEpisode> episodes = dizipalSeries.getEpisodes();
        if (episodes == null || episodes.isEmpty()) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            File fileDizipalSeriesCacheFile = dizipalSeriesCacheFile(context, i, str);
            String json = dizipalGson.toJson(dizipalSeries);
            Intrinsics.checkNotNull(json);
            FilesKt.writeText(fileDizipalSeriesCacheFile, json, Charsets.UTF_8);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DizipalSeries loadDizipalSeriesCache(Context context, int i, String str) {
        Object objM11376constructorimpl;
        File fileDizipalSeriesCacheFile = dizipalSeriesCacheFile(context, i, str);
        if (!fileDizipalSeriesCacheFile.exists()) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl((DizipalSeries) dizipalGson.fromJson(FilesKt.readText(fileDizipalSeriesCacheFile, Charsets.UTF_8), DizipalSeries.class));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (DizipalSeries) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String dizipalSavedEtag(Context context, int i) {
        return context.getSharedPreferences(PREFS_DIZIPAL, 0).getString("etag_" + i, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void saveDizipalEtag(Context context, int i, String str) {
        context.getSharedPreferences(PREFS_DIZIPAL, 0).edit().putString("etag_" + i, str).apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void commitDizipalTempCache(File file, File file2) {
        if (file.exists()) {
            if (file2.exists()) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Result.m11376constructorimpl(Boolean.valueOf(file2.delete()));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            }
            if (file.renameTo(file2)) {
                return;
            }
            FilesKt.copyTo$default(file, file2, true, 0, 4, null);
            file.delete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object openDizipalVodStream(MainActivity mainActivity, VodSource vodSource, Continuation<? super DizipalVodStreamHandle> continuation) throws FileNotFoundException {
        String serverUrl = vodSource.getServerUrl();
        if (StringsKt.startsWith$default(serverUrl, "content://", false, 2, (Object) null)) {
            InputStream inputStreamOpenInputStream = mainActivity.getApplicationContext().getContentResolver().openInputStream(Uri.parse(serverUrl));
            if (inputStreamOpenInputStream == null) {
                return null;
            }
            return new DizipalVodStreamHandle(inputStreamOpenInputStream, null, null, 6, null);
        }
        if (!StringsKt.startsWith$default(serverUrl, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(serverUrl, "https://", false, 2, (Object) null)) {
            return new DizipalVodStreamHandle(new FileInputStream(new File(serverUrl)), null, null, 6, null);
        }
        Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C06122(mainActivity, vodSource, serverUrl, null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : (DizipalVodStreamHandle) objWithContext;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/DizipalVodStreamHandle;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2", f = "MainActivityDizipalVod.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06122 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super DizipalVodStreamHandle>, Object> {
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_openDizipalVodStream;
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06122(MainActivity mainActivity, VodSource vodSource, String str, Continuation<? super C06122> continuation) {
            super(2, continuation);
            this.$this_openDizipalVodStream = mainActivity;
            this.$source = vodSource;
            this.$url = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06122(this.$this_openDizipalVodStream, this.$source, this.$url, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super DizipalVodStreamHandle> continuation) {
            return ((C06122) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            final Context applicationContext = this.$this_openDizipalVodStream.getApplicationContext();
            Intrinsics.checkNotNull(applicationContext);
            final File fileDizipalCacheFile = MainActivityDizipalVodKt.dizipalCacheFile(applicationContext, this.$source.getId());
            File parentFile = fileDizipalCacheFile.getParentFile();
            if (parentFile != null) {
                Boxing.boxBoolean(parentFile.mkdirs());
            }
            String strDizipalSavedEtag = MainActivityDizipalVodKt.dizipalSavedEtag(applicationContext, this.$source.getId());
            if (strDizipalSavedEtag == null || !fileDizipalCacheFile.exists()) {
                strDizipalSavedEtag = null;
            }
            Request.Builder builderAddHeader = new Request.Builder().url(this.$url).addHeader("Accept", "application/json, text/plain, */*").addHeader("Cache-Control", "no-cache, no-store").addHeader(HttpHeaders.PRAGMA, "no-cache");
            String userAgent = this.$source.getUserAgent();
            if (userAgent != null) {
                if (StringsKt.isBlank(userAgent)) {
                    userAgent = null;
                }
                if (userAgent != null) {
                    builderAddHeader.addHeader("User-Agent", userAgent);
                }
            }
            String referer = this.$source.getReferer();
            if (referer != null) {
                if (StringsKt.isBlank(referer)) {
                    referer = null;
                }
                if (referer != null) {
                    builderAddHeader.addHeader(HttpHeaders.REFERER, referer);
                }
            }
            String origin = this.$source.getOrigin();
            if (origin != null) {
                if (StringsKt.isBlank(origin)) {
                    origin = null;
                }
                if (origin != null) {
                    builderAddHeader.addHeader(HttpHeaders.ORIGIN, origin);
                }
            }
            if (strDizipalSavedEtag != null) {
                builderAddHeader.addHeader(HttpHeaders.IF_NONE_MATCH, strDizipalSavedEtag);
            }
            final Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
            Log.d("DizipalVod", "HTTP " + responseExecute.code() + " ← " + this.$url);
            int iCode = responseExecute.code();
            if (iCode == 304) {
                responseExecute.close();
                if (!fileDizipalCacheFile.exists()) {
                    throw new IOException("304 dondu ama cache dosyasi yok");
                }
                Log.d("DizipalVod", "304 → cache kullaniliyor: " + fileDizipalCacheFile.getName());
                return new DizipalVodStreamHandle(new FileInputStream(fileDizipalCacheFile), null, null, 6, null);
            }
            if (200 <= iCode && iCode < 300) {
                final String strHeader$default = Response.header$default(responseExecute, HttpHeaders.ETAG, null, 2, null);
                ResponseBody responseBodyBody = responseExecute.body();
                if (responseBodyBody == null) {
                    throw new IOException("Empty body for " + this.$url);
                }
                final File file = new File(fileDizipalCacheFile.getParentFile(), fileDizipalCacheFile.getName() + ".part");
                TeeInputStream teeInputStream = new TeeInputStream(responseBodyBody.byteStream(), new FileOutputStream(file), new Function0() { // from class: com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityDizipalVodKt.C06122.invokeSuspend$lambda$7(responseExecute);
                    }
                });
                final VodSource vodSource = this.$source;
                return new DizipalVodStreamHandle(teeInputStream, new Function0() { // from class: com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityDizipalVodKt.C06122.invokeSuspend$lambda$8(file, fileDizipalCacheFile, strHeader$default, applicationContext, vodSource);
                    }
                }, new Function0() { // from class: com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda2
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityDizipalVodKt.C06122.invokeSuspend$lambda$9(file);
                    }
                });
            }
            responseExecute.close();
            throw new IOException("HTTP " + responseExecute.code() + " for " + this.$url);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$7(Response response) {
            response.close();
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$8(File file, File file2, String str, Context context, VodSource vodSource) {
            MainActivityDizipalVodKt.commitDizipalTempCache(file, file2);
            if (str != null) {
                Intrinsics.checkNotNull(context);
                MainActivityDizipalVodKt.saveDizipalEtag(context, vodSource.getId(), str);
            }
            Log.d("DizipalVod", "Streaming cache kaydedildi: " + file2.getName());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$9(File file) {
            if (file.exists()) {
                file.delete();
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$downloadDizipalJsonToFile$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/DizipalDownloadResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt$downloadDizipalJsonToFile$2", f = "MainActivityDizipalVod.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super DizipalDownloadResult>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ VodSource $source;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(VodSource vodSource, Context context, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$source = vodSource;
            this.$context = context;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$source, this.$context, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super DizipalDownloadResult> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String serverUrl = this.$source.getServerUrl();
            int id = this.$source.getId();
            File fileDizipalCacheFile = MainActivityDizipalVodKt.dizipalCacheFile(this.$context, id);
            File parentFile = fileDizipalCacheFile.getParentFile();
            if (parentFile != null) {
                Boxing.boxBoolean(parentFile.mkdirs());
            }
            String strDizipalSavedEtag = MainActivityDizipalVodKt.dizipalSavedEtag(this.$context, id);
            if (strDizipalSavedEtag == null || !fileDizipalCacheFile.exists()) {
                strDizipalSavedEtag = null;
            }
            Request.Builder builderAddHeader = new Request.Builder().url(serverUrl).addHeader("Accept", "application/json, text/plain, */*").addHeader("Cache-Control", "no-cache, no-store").addHeader(HttpHeaders.PRAGMA, "no-cache");
            String userAgent = this.$source.getUserAgent();
            if (userAgent != null) {
                if (StringsKt.isBlank(userAgent)) {
                    userAgent = null;
                }
                if (userAgent != null) {
                    builderAddHeader.addHeader("User-Agent", userAgent);
                }
            }
            String referer = this.$source.getReferer();
            if (referer != null) {
                if (StringsKt.isBlank(referer)) {
                    referer = null;
                }
                if (referer != null) {
                    builderAddHeader.addHeader(HttpHeaders.REFERER, referer);
                }
            }
            String origin = this.$source.getOrigin();
            if (origin != null) {
                if (StringsKt.isBlank(origin)) {
                    origin = null;
                }
                if (origin != null) {
                    builderAddHeader.addHeader(HttpHeaders.ORIGIN, origin);
                }
            }
            if (strDizipalSavedEtag != null) {
                builderAddHeader.addHeader(HttpHeaders.IF_NONE_MATCH, strDizipalSavedEtag);
            }
            Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(builderAddHeader.build()).execute();
            Log.d("DizipalVod", "HTTP " + responseExecute.code() + " ← " + serverUrl);
            int iCode = responseExecute.code();
            if (iCode == 304) {
                ResponseBody responseBodyBody = responseExecute.body();
                if (responseBodyBody != null) {
                    responseBodyBody.close();
                }
                return new DizipalDownloadResult.NotModified(fileDizipalCacheFile);
            }
            if (200 <= iCode && iCode < 300) {
                String strHeader$default = Response.header$default(responseExecute, HttpHeaders.ETAG, null, 2, null);
                ResponseBody responseBodyBody2 = responseExecute.body();
                if (responseBodyBody2 == null) {
                    throw new IOException("Empty body for " + serverUrl);
                }
                InputStream inputStreamByteStream = responseBodyBody2.byteStream();
                try {
                    InputStream inputStream = inputStreamByteStream;
                    FileOutputStream fileOutputStream = new FileOutputStream(fileDizipalCacheFile);
                    try {
                        ByteStreamsKt.copyTo$default(inputStream, fileOutputStream, 0, 2, null);
                        CloseableKt.closeFinally(fileOutputStream, null);
                        CloseableKt.closeFinally(inputStreamByteStream, null);
                        return new DizipalDownloadResult.Downloaded(fileDizipalCacheFile, strHeader$default);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(fileOutputStream, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        CloseableKt.closeFinally(inputStreamByteStream, th3);
                        throw th4;
                    }
                }
            }
            ResponseBody responseBodyBody3 = responseExecute.body();
            if (responseBodyBody3 != null) {
                responseBodyBody3.close();
            }
            throw new IOException("HTTP " + responseExecute.code() + " for " + serverUrl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object downloadDizipalJsonToFile(Context context, VodSource vodSource, Continuation<? super DizipalDownloadResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(vodSource, context, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public static final Object getDizipalInputStream(MainActivity mainActivity, VodSource vodSource, Continuation<? super InputStream> continuation) {
        AnonymousClass1 anonymousClass1;
        FileInputStream fileInputStream;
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
        Object objDownloadDizipalJsonToFile = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objDownloadDizipalJsonToFile);
                String serverUrl = vodSource.getServerUrl();
                if (StringsKt.startsWith$default(serverUrl, "content://", false, 2, (Object) null)) {
                    return mainActivity.getApplicationContext().getContentResolver().openInputStream(Uri.parse(serverUrl));
                }
                if (!StringsKt.startsWith$default(serverUrl, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(serverUrl, "https://", false, 2, (Object) null)) {
                    return new FileInputStream(new File(serverUrl));
                }
                Context applicationContext = mainActivity.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                anonymousClass1.L$0 = mainActivity;
                anonymousClass1.L$1 = vodSource;
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(serverUrl);
                anonymousClass1.label = 1;
                objDownloadDizipalJsonToFile = downloadDizipalJsonToFile(applicationContext, vodSource, anonymousClass1);
                if (objDownloadDizipalJsonToFile == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                vodSource = (VodSource) anonymousClass1.L$1;
                mainActivity = (MainActivity) anonymousClass1.L$0;
                ResultKt.throwOnFailure(objDownloadDizipalJsonToFile);
            }
            DizipalDownloadResult dizipalDownloadResult = (DizipalDownloadResult) objDownloadDizipalJsonToFile;
            if (dizipalDownloadResult instanceof DizipalDownloadResult.Downloaded) {
                String etag = ((DizipalDownloadResult.Downloaded) dizipalDownloadResult).getEtag();
                if (etag != null) {
                    Context applicationContext2 = mainActivity.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext2, "getApplicationContext(...)");
                    saveDizipalEtag(applicationContext2, vodSource.getId(), etag);
                }
                Log.d("DizipalVod", "İndirildi (" + (((DizipalDownloadResult.Downloaded) dizipalDownloadResult).getFile().length() / ((long) 1024)) + "KB), ETag: " + ((DizipalDownloadResult.Downloaded) dizipalDownloadResult).getEtag());
                fileInputStream = new FileInputStream(((DizipalDownloadResult.Downloaded) dizipalDownloadResult).getFile());
            } else {
                if (!(dizipalDownloadResult instanceof DizipalDownloadResult.NotModified)) {
                    throw new NoWhenBranchMatchedException();
                }
                Log.d("DizipalVod", "304 → cache kullanılıyor: " + ((DizipalDownloadResult.NotModified) dizipalDownloadResult).getCachedFile().getName());
                fileInputStream = new FileInputStream(((DizipalDownloadResult.NotModified) dizipalDownloadResult).getCachedFile());
            }
            return fileInputStream;
        } catch (Exception e) {
            Log.e("DizipalVod", "InputStream alınamadı: " + e.getMessage(), e);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final InputStream getDizipalCachedInputStream(MainActivity mainActivity, VodSource vodSource) {
        String serverUrl = vodSource.getServerUrl();
        try {
            if (StringsKt.startsWith$default(serverUrl, "content://", false, 2, (Object) null)) {
                return mainActivity.getApplicationContext().getContentResolver().openInputStream(Uri.parse(serverUrl));
            }
            if (!StringsKt.startsWith$default(serverUrl, "http://", false, 2, (Object) null) && !StringsKt.startsWith$default(serverUrl, "https://", false, 2, (Object) null)) {
                return new FileInputStream(new File(serverUrl));
            }
            Context applicationContext = mainActivity.getApplicationContext();
            Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
            File fileDizipalCacheFile = dizipalCacheFile(applicationContext, vodSource.getId());
            return fileDizipalCacheFile.exists() ? new FileInputStream(fileDizipalCacheFile) : null;
        } catch (Exception e) {
            Log.e("DizipalVod", "Cache InputStream alınamadı: " + e.getMessage(), e);
            return null;
        }
    }

    private static final List<String> readStringArray(JsonReader jsonReader) throws IOException {
        ArrayList arrayList = new ArrayList();
        jsonReader.beginArray();
        while (jsonReader.hasNext()) {
            JsonToken jsonTokenPeek = jsonReader.peek();
            int i = jsonTokenPeek == null ? -1 : WhenMappings.$EnumSwitchMapping$0[jsonTokenPeek.ordinal()];
            if (i == 1 || i == 2) {
                String strNextString = jsonReader.nextString();
                Intrinsics.checkNotNullExpressionValue(strNextString, "nextString(...)");
                arrayList.add(strNextString);
            } else {
                jsonReader.skipValue();
            }
        }
        jsonReader.endArray();
        return arrayList;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static final List<DizipalEpisode> readEpisodes(JsonReader jsonReader) throws IOException {
        ArrayList arrayList = new ArrayList();
        jsonReader.beginArray();
        while (jsonReader.hasNext()) {
            jsonReader.beginObject();
            String strNextStringOrNull = null;
            String strNextStringOrNull2 = null;
            String strNextStringOrNull3 = null;
            String strNextStringOrNull4 = null;
            String strNextStringOrNull5 = null;
            String strNextStringOrNull6 = null;
            while (jsonReader.hasNext()) {
                String strNextName = jsonReader.nextName();
                if (strNextName != null) {
                    switch (strNextName.hashCode()) {
                        case -1231062515:
                            if (strNextName.equals(TvContractCompat.Programs.COLUMN_EPISODE_NUMBER)) {
                                strNextStringOrNull6 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        case 116079:
                            if (strNextName.equals(ImagesContract.URL)) {
                                strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        case 155743:
                            if (strNextName.equals("video_source")) {
                                strNextStringOrNull4 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        case 110371416:
                            if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_TITLE)) {
                                strNextStringOrNull2 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        case 1151378164:
                            if (strNextName.equals("videoUrl")) {
                                strNextStringOrNull5 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        case 1330532588:
                            if (strNextName.equals("thumbnail")) {
                                strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            }
                            break;
                        default:
                            break;
                    }
                }
                jsonReader.skipValue();
            }
            jsonReader.endObject();
            arrayList.add(new DizipalEpisode(strNextStringOrNull, strNextStringOrNull2, strNextStringOrNull3, strNextStringOrNull4, strNextStringOrNull5, strNextStringOrNull6));
        }
        jsonReader.endArray();
        return arrayList;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static final DizipalSeries readOneSeriesForListing(JsonReader jsonReader) throws IOException {
        List<String> list;
        List listSplit$default;
        jsonReader.beginObject();
        ArrayList arrayList = null;
        String str = "";
        String str2 = str;
        List<String> stringArray = null;
        String strNextStringOrNull = null;
        String strNextStringOrNull2 = null;
        String strNextStringOrNull3 = null;
        String strNextStringOrNull4 = null;
        String strNextStringOrNull5 = null;
        String strNextStringOrNull6 = null;
        String strNextStringOrNull7 = null;
        String strNextStringOrNull8 = null;
        List<DizipalEpisode> episodes = null;
        String strNextStringOrNull9 = null;
        String strNextStringOrNull10 = null;
        String strNextStringOrNull11 = null;
        String strNextStringOrNull12 = null;
        String strNextStringOrNull13 = null;
        String strNextStringOrNull14 = null;
        String strNextStringOrNull15 = null;
        String strNextStringOrNull16 = null;
        while (jsonReader.hasNext()) {
            String strNextName = jsonReader.nextName();
            if (strNextName != null) {
                switch (strNextName.hashCode()) {
                    case -1724546052:
                        if (strNextName.equals("description")) {
                            strNextStringOrNull5 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1654102131:
                        if (strNextName.equals("added_date")) {
                            strNextStringOrNull13 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1419994348:
                        if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE)) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1249499312:
                        if (strNextName.equals("genres")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                                stringArray = null;
                            } else {
                                stringArray = readStringArray(jsonReader);
                            }
                        }
                        break;
                    case -1207811677:
                        if (strNextName.equals("tmdb_id")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1185167011:
                        if (strNextName.equals("imdbId")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1067215565:
                        if (strNextName.equals("trailer")) {
                            strNextStringOrNull14 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -982450867:
                        if (strNextName.equals("poster")) {
                            strNextStringOrNull6 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -870246350:
                        if (strNextName.equals("tmdbId")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -632946216:
                        if (strNextName.equals("episodes")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                                episodes = null;
                            } else {
                                episodes = readEpisodes(jsonReader);
                            }
                        }
                        break;
                    case 100648:
                        if (strNextName.equals("eps")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 116079:
                        if (strNextName.equals(ImagesContract.URL)) {
                            String strNextStringOrNull17 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            str = strNextStringOrNull17 == null ? "" : strNextStringOrNull17;
                        }
                        break;
                    case 3046207:
                        if (strNextName.equals("cast")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                            } else {
                                jsonReader.skipValue();
                            }
                        }
                        break;
                    case 3236002:
                        if (strNextName.equals("imdb")) {
                            strNextStringOrNull8 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3563703:
                        if (strNextName.equals("tmdb")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3575610:
                        if (strNextName.equals("type")) {
                            strNextStringOrNull11 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3704893:
                        if (strNextName.equals("year")) {
                            strNextStringOrNull4 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 7437635:
                        if (strNextName.equals("latest_episode")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 50511102:
                        if (strNextName.equals("category")) {
                            strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 100313435:
                        if (strNextName.equals("image")) {
                            strNextStringOrNull9 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 110371416:
                        if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_TITLE)) {
                            String strNextStringOrNull18 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            str2 = strNextStringOrNull18 == null ? "" : strNextStringOrNull18;
                        }
                        break;
                    case 172522195:
                        if (strNextName.equals("cover_image")) {
                            strNextStringOrNull7 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 371298420:
                        if (strNextName.equals("latestEpisode")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 647384906:
                        if (strNextName.equals("tvg-imdb")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 647712607:
                        if (strNextName.equals("tvg-tmdb")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1151378164:
                        if (strNextName.equals("videoUrl")) {
                            strNextStringOrNull10 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1874684019:
                        if (strNextName.equals("platform")) {
                            strNextStringOrNull12 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1914549720:
                        if (strNextName.equals("imdb_id")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1930341994:
                        if (strNextName.equals("original_title")) {
                            strNextStringOrNull2 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    default:
                        break;
                }
            }
            jsonReader.skipValue();
        }
        jsonReader.endObject();
        List<String> list2 = stringArray;
        if (list2 == null || list2.isEmpty()) {
            if (strNextStringOrNull != null && (listSplit$default = StringsKt.split$default((CharSequence) strNextStringOrNull, new String[]{","}, false, 0, 6, (Object) null)) != null) {
                List list3 = listSplit$default;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
                Iterator it = list3.iterator();
                while (it.hasNext()) {
                    arrayList2.add(StringsKt.trim((CharSequence) it.next()).toString());
                }
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (((String) obj).length() > 0) {
                        arrayList3.add(obj);
                    }
                }
                arrayList = arrayList3;
            }
            list = arrayList;
        } else {
            list = stringArray;
        }
        return new DizipalSeries(str, str2, strNextStringOrNull2, strNextStringOrNull3, strNextStringOrNull4, strNextStringOrNull5, strNextStringOrNull6, strNextStringOrNull7, strNextStringOrNull8, list, episodes, strNextStringOrNull9, strNextStringOrNull10, null, strNextStringOrNull11, strNextStringOrNull12, strNextStringOrNull13, strNextStringOrNull14, strNextStringOrNull15, strNextStringOrNull16);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static final DizipalSeries readOneSeries(JsonReader jsonReader) throws IOException {
        List<String> list;
        List listSplit$default;
        jsonReader.beginObject();
        ArrayList arrayList = null;
        String str = "";
        String str2 = str;
        List<String> stringArray = null;
        String strNextStringOrNull = null;
        String strNextStringOrNull2 = null;
        String strNextStringOrNull3 = null;
        String strNextStringOrNull4 = null;
        String strNextStringOrNull5 = null;
        String strNextStringOrNull6 = null;
        String strNextStringOrNull7 = null;
        String strNextStringOrNull8 = null;
        List<DizipalEpisode> episodes = null;
        String strNextStringOrNull9 = null;
        String strNextStringOrNull10 = null;
        List<String> stringArray2 = null;
        String strNextStringOrNull11 = null;
        String strNextStringOrNull12 = null;
        String strNextStringOrNull13 = null;
        String strNextStringOrNull14 = null;
        String strNextStringOrNull15 = null;
        String strNextStringOrNull16 = null;
        while (jsonReader.hasNext()) {
            String strNextName = jsonReader.nextName();
            if (strNextName != null) {
                switch (strNextName.hashCode()) {
                    case -1724546052:
                        if (strNextName.equals("description")) {
                            strNextStringOrNull5 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1654102131:
                        if (strNextName.equals("added_date")) {
                            strNextStringOrNull13 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1419994348:
                        if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_EPISODE_TITLE)) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1249499312:
                        if (strNextName.equals("genres")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                                stringArray = null;
                            } else {
                                stringArray = readStringArray(jsonReader);
                            }
                        }
                        break;
                    case -1207811677:
                        if (strNextName.equals("tmdb_id")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1185167011:
                        if (strNextName.equals("imdbId")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -1067215565:
                        if (strNextName.equals("trailer")) {
                            strNextStringOrNull14 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -982450867:
                        if (strNextName.equals("poster")) {
                            strNextStringOrNull6 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -870246350:
                        if (strNextName.equals("tmdbId")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case -632946216:
                        if (strNextName.equals("episodes")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                                episodes = null;
                            } else {
                                episodes = readEpisodes(jsonReader);
                            }
                        }
                        break;
                    case 100648:
                        if (strNextName.equals("eps")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 116079:
                        if (strNextName.equals(ImagesContract.URL)) {
                            String strNextStringOrNull17 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            str = strNextStringOrNull17 == null ? "" : strNextStringOrNull17;
                        }
                        break;
                    case 3046207:
                        if (strNextName.equals("cast")) {
                            if (jsonReader.peek() == JsonToken.NULL) {
                                jsonReader.nextNull();
                                stringArray2 = null;
                            } else {
                                stringArray2 = readStringArray(jsonReader);
                            }
                        }
                        break;
                    case 3236002:
                        if (strNextName.equals("imdb")) {
                            strNextStringOrNull8 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3563703:
                        if (strNextName.equals("tmdb")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3575610:
                        if (strNextName.equals("type")) {
                            strNextStringOrNull11 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 3704893:
                        if (strNextName.equals("year")) {
                            strNextStringOrNull4 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 7437635:
                        if (strNextName.equals("latest_episode")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 50511102:
                        if (strNextName.equals("category")) {
                            strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 100313435:
                        if (strNextName.equals("image")) {
                            strNextStringOrNull9 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 110371416:
                        if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_TITLE)) {
                            String strNextStringOrNull18 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                            str2 = strNextStringOrNull18 == null ? "" : strNextStringOrNull18;
                        }
                        break;
                    case 172522195:
                        if (strNextName.equals("cover_image")) {
                            strNextStringOrNull7 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 371298420:
                        if (strNextName.equals("latestEpisode")) {
                            strNextStringOrNull16 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 647384906:
                        if (strNextName.equals("tvg-imdb")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 647712607:
                        if (strNextName.equals("tvg-tmdb")) {
                            strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1151378164:
                        if (strNextName.equals("videoUrl")) {
                            strNextStringOrNull10 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1874684019:
                        if (strNextName.equals("platform")) {
                            strNextStringOrNull12 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1914549720:
                        if (strNextName.equals("imdb_id")) {
                            strNextStringOrNull15 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    case 1930341994:
                        if (strNextName.equals("original_title")) {
                            strNextStringOrNull2 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                        }
                        break;
                    default:
                        break;
                }
            }
            jsonReader.skipValue();
        }
        jsonReader.endObject();
        List<String> list2 = stringArray;
        if (list2 == null || list2.isEmpty()) {
            if (strNextStringOrNull != null && (listSplit$default = StringsKt.split$default((CharSequence) strNextStringOrNull, new String[]{","}, false, 0, 6, (Object) null)) != null) {
                List list3 = listSplit$default;
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list3, 10));
                Iterator it = list3.iterator();
                while (it.hasNext()) {
                    arrayList2.add(StringsKt.trim((CharSequence) it.next()).toString());
                }
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayList2) {
                    if (((String) obj).length() > 0) {
                        arrayList3.add(obj);
                    }
                }
                arrayList = arrayList3;
            }
            list = arrayList;
        } else {
            list = stringArray;
        }
        return new DizipalSeries(str, str2, strNextStringOrNull2, strNextStringOrNull3, strNextStringOrNull4, strNextStringOrNull5, strNextStringOrNull6, strNextStringOrNull7, strNextStringOrNull8, list, episodes, strNextStringOrNull9, strNextStringOrNull10, stringArray2, strNextStringOrNull11, strNextStringOrNull12, strNextStringOrNull13, strNextStringOrNull14, strNextStringOrNull15, strNextStringOrNull16);
    }

    private static final String resolveCategory(DizipalSeries dizipalSeries) {
        List listEmptyList;
        List<String> genres = dizipalSeries.getGenres();
        if (genres != null) {
            ArrayList arrayList = new ArrayList();
            Iterator<T> it = genres.iterator();
            while (it.hasNext()) {
                String strNormalizeVodCategory = VodStreamIdsKt.normalizeVodCategory((String) it.next());
                if (strNormalizeVodCategory != null) {
                    arrayList.add(strNormalizeVodCategory);
                }
            }
            listEmptyList = CollectionsKt.distinct(arrayList);
        } else {
            listEmptyList = null;
        }
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        if (listEmptyList.isEmpty()) {
            listEmptyList = null;
        }
        if (listEmptyList != null) {
            return CollectionsKt.joinToString$default(listEmptyList, ", ", null, null, 0, null, null, 62, null);
        }
        return null;
    }

    private static final String resolveStreamScopeCategory(DizipalSeries dizipalSeries) {
        String strNormalizeVodCategory = VodStreamIdsKt.normalizeVodCategory(dizipalSeries.getPlatform());
        return strNormalizeVodCategory == null ? resolveCategory(dizipalSeries) : strNormalizeVodCategory;
    }

    private static final String extractDizipalOEmbedTargetUrl(String str) {
        Object objM11376constructorimpl;
        String string;
        String string2 = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string2 == null) {
            string2 = "";
        }
        String str2 = string2;
        if (StringsKt.isBlank(str2) || !StringsKt.contains((CharSequence) str2, (CharSequence) "/wp-json/oembed/1.0/embed", true)) {
            return null;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            String queryParameter = Uri.parse(string2).getQueryParameter(ImagesContract.URL);
            if (queryParameter == null || (string = StringsKt.trim((CharSequence) queryParameter).toString()) == null || (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true))) {
                string = null;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(string);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
    }

    static /* synthetic */ String normalizeDizipalMoviePlaybackUrl$default(String str, String str2, Context context, int i, Object obj) {
        if ((i & 4) != 0) {
            context = null;
        }
        return normalizeDizipalMoviePlaybackUrl(str, str2, context);
    }

    private static final String normalizeDizipalMoviePlaybackUrl(String str, String str2, Context context) {
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string == null) {
            string = "";
        }
        String str3 = string;
        if (StringsKt.isBlank(str3)) {
            str3 = null;
        }
        String str4 = str3;
        String string2 = str2 != null ? StringsKt.trim((CharSequence) str2).toString() : null;
        String str5 = string2 != null ? string2 : "";
        String str6 = StringsKt.isBlank(str5) ? null : str5;
        String strExtractDizipalOEmbedTargetUrl = extractDizipalOEmbedTargetUrl(str6);
        if (strExtractDizipalOEmbedTargetUrl != null) {
            str6 = strExtractDizipalOEmbedTargetUrl;
        }
        if (str6 != null) {
            str4 = str6;
        }
        return DomainSequenceManager.INSTANCE.migrateUrl(context, str4);
    }

    /* JADX WARN: Code duplicated, block: B:106:0x019c  */
    /* JADX WARN: Code duplicated, block: B:111:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:113:0x01af  */
    /* JADX WARN: Code duplicated, block: B:115:0x01b5  */
    /* JADX WARN: Code duplicated, block: B:116:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:118:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:119:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:121:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:123:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:128:0x020e  */
    /* JADX WARN: Code duplicated, block: B:130:0x021f  */
    /* JADX WARN: Code duplicated, block: B:137:0x0250  */
    /* JADX WARN: Code duplicated, block: B:141:0x025b  */
    /* JADX WARN: Code duplicated, block: B:148:0x0274  */
    /* JADX WARN: Code duplicated, block: B:151:0x027b  */
    /* JADX WARN: Code duplicated, block: B:152:0x027e  */
    /* JADX WARN: Code duplicated, block: B:155:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:156:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:69:0x011b  */
    /* JADX WARN: Code duplicated, block: B:79:0x0146  */
    /* JADX WARN: Code duplicated, block: B:91:0x016f  */
    /* JADX WARN: Code duplicated, block: B:94:0x0173  */
    private static final VodItem toVodItem(DizipalSeries dizipalSeries, Context context, int i, long j, int i2) throws NoSuchAlgorithmException {
        String type;
        String type2;
        String type3;
        String str;
        String strMigrateUrl;
        String imdb;
        String str2;
        String imdb2;
        String string;
        String imdb_id;
        String tmdb_id;
        String string2;
        MatchResult matchResultFind$default;
        List<String> groupValues;
        String str3;
        String str4;
        MatchResult matchResultFind$default2;
        List<String> groupValues2;
        String str5;
        StringBuilder sb;
        String latest_episode;
        String str6;
        String cover_image;
        String str7;
        List<DizipalEpisode> episodes;
        DizipalEpisode dizipalEpisode;
        String string3;
        String string4;
        String imdb3;
        String string5;
        List<DizipalEpisode> episodes2 = dizipalSeries.getEpisodes();
        boolean z = episodes2 == null || episodes2.isEmpty();
        String type4 = dizipalSeries.getType();
        String str8 = ((type4 == null || !StringsKt.equals(type4, "movie", true)) && (((type = dizipalSeries.getType()) != null && StringsKt.equals(type, "series", true)) || (((type2 = dizipalSeries.getType()) != null && StringsKt.equals(type2, "dizi", true)) || (((type3 = dizipalSeries.getType()) == null || !StringsKt.equals(type3, "film", true)) && !z)))) ? "series" : "movie";
        String poster = dizipalSeries.getPoster();
        if (poster == null && (poster = dizipalSeries.getImage()) == null) {
            poster = dizipalSeries.getCover_image();
        }
        String str9 = poster;
        String url = dizipalSeries.getUrl();
        if (StringsKt.isBlank(url)) {
            String title = dizipalSeries.getTitle();
            String videoUrl = dizipalSeries.getVideoUrl();
            if (videoUrl == null) {
                videoUrl = "";
            }
            url = title + "_" + videoUrl;
        }
        String str10 = url;
        String strResolveCategory = resolveCategory(dizipalSeries);
        String strResolveStreamScopeCategory = resolveStreamScopeCategory(dizipalSeries);
        long j2 = j - (((long) i2) * 1000);
        if (!Intrinsics.areEqual(str8, "movie")) {
            if (StringsKt.isBlank(dizipalSeries.getUrl())) {
                str = null;
            } else {
                strMigrateUrl = DomainSequenceManager.INSTANCE.migrateUrl(context, dizipalSeries.getUrl());
            }
            imdb = dizipalSeries.getImdb();
            if (imdb != null || (string5 = StringsKt.trim((CharSequence) imdb).toString()) == null) {
                str2 = "";
            } else {
                if (StringsKt.isBlank(string5) || StringsKt.startsWith(string5, "tt", true) || Intrinsics.areEqual(string5, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string5, IdManager.DEFAULT_VERSION_NAME) || Intrinsics.areEqual(string5, AbstractJsonLexerKt.NULL)) {
                    string5 = null;
                }
                if (string5 == null) {
                    str2 = "";
                } else {
                    str2 = string5;
                }
            }
            imdb2 = dizipalSeries.getImdb();
            if (imdb2 != null || (string4 = StringsKt.trim((CharSequence) imdb2).toString()) == null || !StringsKt.startsWith(string4, "tt", true) || (imdb3 = dizipalSeries.getImdb()) == null) {
                string = null;
            } else {
                string = StringsKt.trim((CharSequence) imdb3).toString();
            }
            imdb_id = dizipalSeries.getImdb_id();
            if (imdb_id != null && (string3 = StringsKt.trim((CharSequence) imdb_id).toString()) != null) {
                if (StringsKt.isBlank(string3) || Intrinsics.areEqual(string3, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string3, AbstractJsonLexerKt.NULL)) {
                    string3 = null;
                }
                if (string3 != null) {
                    string = string3;
                }
            }
            tmdb_id = dizipalSeries.getTmdb_id();
            if (tmdb_id != null || (string2 = StringsKt.trim((CharSequence) tmdb_id).toString()) == null || StringsKt.isBlank(string2) || Intrinsics.areEqual(string2, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string2, AbstractJsonLexerKt.NULL)) {
                string2 = null;
            }
            if (string == null && StringsKt.startsWith(string, "tt", true)) {
                str4 = string;
            } else {
                if (string2 != null) {
                    if (Intrinsics.areEqual(str8, "series")) {
                        sb = new StringBuilder("tmdb_tv_");
                    } else {
                        sb = new StringBuilder("tmdb_movie_");
                    }
                    sb.append(string2);
                    string = sb.toString();
                } else if (string == null) {
                    if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-tv-", true)) {
                        matchResultFind$default2 = Regex.find$default(new Regex("tmdb-tv-(\\d+)", RegexOption.IGNORE_CASE), dizipalSeries.getUrl(), 0, 2, null);
                        if (matchResultFind$default2 != null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null || (str5 = groupValues2.get(1)) == null) {
                            str4 = null;
                        } else {
                            string = "tmdb_tv_" + str5;
                        }
                    } else if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-movie-", true) || (matchResultFind$default = Regex.find$default(new Regex("tmdb-movie-(\\d+)", RegexOption.IGNORE_CASE), dizipalSeries.getUrl(), 0, 2, null)) == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str3 = groupValues.get(1)) == null) {
                        str4 = null;
                    } else {
                        string = "tmdb_movie_" + str3;
                    }
                }
                str4 = string;
            }
            latest_episode = dizipalSeries.getLatest_episode();
            if (latest_episode == null) {
                if (Intrinsics.areEqual(str8, "series") || (episodes = dizipalSeries.getEpisodes()) == null || (dizipalEpisode = (DizipalEpisode) CollectionsKt.lastOrNull((List) episodes)) == null) {
                    latest_episode = null;
                } else {
                    latest_episode = dizipalEpisode.getTitle();
                }
            }
            if (Intrinsics.areEqual(str8, "series")) {
                str6 = latest_episode;
            } else {
                str6 = null;
            }
            String strBuildDizipalVodStreamId = VodStreamIdsKt.buildDizipalVodStreamId(str10, strResolveStreamScopeCategory);
            int iHashCode = str10.hashCode();
            String title2 = dizipalSeries.getTitle();
            String description = dizipalSeries.getDescription();
            String year = dizipalSeries.getYear();
            String platform = dizipalSeries.getPlatform();
            String trailer = dizipalSeries.getTrailer();
            cover_image = dizipalSeries.getCover_image();
            if (cover_image == null) {
                str7 = str9;
            } else {
                str7 = cover_image;
            }
            return new VodItem(0, i, strBuildDizipalVodStreamId, iHashCode, title2, str9, str8, strResolveCategory, description, str, str6, j2, year, str2, platform, trailer, str7, str4, null, 262145, null);
        }
        strMigrateUrl = normalizeDizipalMoviePlaybackUrl(dizipalSeries.getUrl(), dizipalSeries.getVideoUrl(), context);
        str = strMigrateUrl;
        imdb = dizipalSeries.getImdb();
        if (imdb != null) {
            str2 = "";
        } else {
            str2 = "";
        }
        imdb2 = dizipalSeries.getImdb();
        if (imdb2 != null) {
            string = null;
        } else {
            string = null;
        }
        imdb_id = dizipalSeries.getImdb_id();
        if (imdb_id != null) {
            if (StringsKt.isBlank(string3)) {
                string3 = null;
            } else {
                string3 = null;
            }
            if (string3 != null) {
                string = string3;
            }
        }
        tmdb_id = dizipalSeries.getTmdb_id();
        if (tmdb_id != null) {
            string2 = null;
        } else {
            string2 = null;
        }
        if (string == null) {
            if (string2 != null) {
                if (Intrinsics.areEqual(str8, "series")) {
                    sb = new StringBuilder("tmdb_tv_");
                } else {
                    sb = new StringBuilder("tmdb_movie_");
                }
                sb.append(string2);
                string = sb.toString();
            } else if (string == null) {
                if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-tv-", true)) {
                    matchResultFind$default2 = Regex.find$default(new Regex("tmdb-tv-(\\d+)", RegexOption.IGNORE_CASE), dizipalSeries.getUrl(), 0, 2, null);
                    if (matchResultFind$default2 != null) {
                    }
                    str4 = null;
                } else {
                    if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-movie-", true)) {
                    }
                    str4 = null;
                }
            }
            str4 = string;
        } else {
            if (string2 != null) {
                if (Intrinsics.areEqual(str8, "series")) {
                    sb = new StringBuilder("tmdb_tv_");
                } else {
                    sb = new StringBuilder("tmdb_movie_");
                }
                sb.append(string2);
                string = sb.toString();
            } else if (string == null) {
                if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-tv-", true)) {
                    matchResultFind$default2 = Regex.find$default(new Regex("tmdb-tv-(\\d+)", RegexOption.IGNORE_CASE), dizipalSeries.getUrl(), 0, 2, null);
                    if (matchResultFind$default2 != null) {
                    }
                    str4 = null;
                } else {
                    if (StringsKt.contains((CharSequence) dizipalSeries.getUrl(), (CharSequence) "tmdb-movie-", true)) {
                    }
                    str4 = null;
                }
            }
            str4 = string;
        }
        latest_episode = dizipalSeries.getLatest_episode();
        if (latest_episode == null) {
            if (Intrinsics.areEqual(str8, "series")) {
                latest_episode = null;
            } else {
                latest_episode = null;
            }
        }
        if (Intrinsics.areEqual(str8, "series")) {
            str6 = latest_episode;
        } else {
            str6 = null;
        }
        String strBuildDizipalVodStreamId2 = VodStreamIdsKt.buildDizipalVodStreamId(str10, strResolveStreamScopeCategory);
        int iHashCode2 = str10.hashCode();
        String title3 = dizipalSeries.getTitle();
        String description2 = dizipalSeries.getDescription();
        String year2 = dizipalSeries.getYear();
        String platform2 = dizipalSeries.getPlatform();
        String trailer2 = dizipalSeries.getTrailer();
        cover_image = dizipalSeries.getCover_image();
        if (cover_image == null) {
            str7 = str9;
        } else {
            str7 = cover_image;
        }
        return new VodItem(0, i, strBuildDizipalVodStreamId2, iHashCode2, title3, str9, str8, strResolveCategory, description2, str, str6, j2, year2, str2, platform2, trailer2, str7, str4, null, 262145, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int parseAndInsertStreaming(Context context, InputStream inputStream, VodSource vodSource, VodDao vodDao, Set<String> set) throws IOException {
        JsonReader jsonReader = new JsonReader(new InputStreamReader(inputStream, "UTF-8"));
        ArrayList arrayList = new ArrayList(500);
        long jCurrentTimeMillis = System.currentTimeMillis();
        try {
            jsonReader.beginArray();
            int i = 0;
            while (jsonReader.hasNext()) {
                DizipalSeries oneSeriesForListing = readOneSeriesForListing(jsonReader);
                DomainSequenceManager.INSTANCE.registerObservedUrl(context, oneSeriesForListing.getUrl());
                int i2 = i + 1;
                Context context2 = context;
                VodItem vodItem = toVodItem(oneSeriesForListing, context2, vodSource.getId(), jCurrentTimeMillis, i);
                set.add(vodItem.getStreamId());
                arrayList.add(vodItem);
                if (arrayList.size() >= 500) {
                    vodDao.insertAllItemsSync(arrayList);
                    arrayList.clear();
                }
                context = context2;
                i = i2;
            }
            jsonReader.endArray();
            if (!arrayList.isEmpty()) {
                vodDao.insertAllItemsSync(arrayList);
                arrayList.clear();
            }
            return i;
        } finally {
            jsonReader.close();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DizipalSeries findSeriesById(InputStream inputStream, String str) throws IOException {
        JsonReader jsonReader = new JsonReader(new InputStreamReader(inputStream, "UTF-8"));
        try {
            jsonReader.beginArray();
            while (jsonReader.hasNext()) {
                DizipalSeries oneSeries = readOneSeries(jsonReader);
                String url = oneSeries.getUrl();
                if (StringsKt.isBlank(url)) {
                    String title = oneSeries.getTitle();
                    String videoUrl = oneSeries.getVideoUrl();
                    if (videoUrl == null) {
                        videoUrl = "";
                    }
                    url = title + "_" + videoUrl;
                }
                if (VodStreamIdsKt.isSameVodStreamFamily(VodStreamIdsKt.buildDizipalVodStreamId(StringsKt.trim((CharSequence) url).toString(), resolveStreamScopeCategory(oneSeries)), str)) {
                    return oneSeries;
                }
            }
            return null;
        } finally {
            jsonReader.close();
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalVod$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalVod$2", f = "MainActivityDizipalVod.kt", i = {0, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {647, 648, 658}, m = "invokeSuspend", n = {"cacheCommitted", "streamHandle", "cacheCommitted", "streamHandle", "existingIds", "seenStreamIds", "staleStreamIds", "$this$forEach$iv", "element$iv", "chunk", "cacheCommitted", "count", "$i$f$forEach", "$i$a$-forEach-MainActivityDizipalVodKt$fetchDizipalVod$2$1"}, s = {"I$0", "L$0", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$8", "L$9", "I$0", "I$1", "I$2", "I$3"}, v = 1)
    static final class C06112 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchDizipalVod;
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        Object L$0;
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
        C06112(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super C06112> continuation) {
            super(2, continuation);
            this.$this_fetchDizipalVod = mainActivity;
            this.$source = vodSource;
            this.$dao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06112(this.$this_fetchDizipalVod, this.$source, this.$dao, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C06112) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:48:0x011e A[Catch: Exception -> 0x017a, TRY_LEAVE, TryCatch #9 {Exception -> 0x017a, blocks: (B:46:0x0118, B:48:0x011e), top: B:122:0x0118 }] */
        /* JADX WARN: Code duplicated, block: B:53:0x0169  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:53:0x0169 -> B:54:0x016b). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r21) {
            /*
                Method dump skipped, instruction units count: 579
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityDizipalVodKt.C06112.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final Object fetchDizipalVod(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06112(mainActivity, vodSource, vodDao, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ParsedSeriesData;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2", f = "MainActivityDizipalVod.kt", i = {0}, l = {692}, m = "invokeSuspend", n = {"series"}, s = {"L$0"}, v = 1)
    static final class C06102 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ParsedSeriesData>, Object> {
        final /* synthetic */ String $itemStreamId;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchDizipalSeriesInfo;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06102(MainActivity mainActivity, VodSource vodSource, String str, Continuation<? super C06102> continuation) {
            super(2, continuation);
            this.$this_fetchDizipalSeriesInfo = mainActivity;
            this.$source = vodSource;
            this.$itemStreamId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06102(this.$this_fetchDizipalSeriesInfo, this.$source, this.$itemStreamId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ParsedSeriesData> continuation) {
            return ((C06102) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x01bd  */
        /* JADX WARN: Code duplicated, block: B:108:0x01f1 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x01fb A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:113:0x0205 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:116:0x022c A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:123:0x0247 A[Catch: Exception -> 0x0474, PHI: r11
          0x0247: PHI (r11v4 java.lang.String) = (r11v3 java.lang.String), (r11v7 java.lang.String), (r11v8 java.lang.String) binds: [B:117:0x0236, B:119:0x023c, B:121:0x0242] A[DONT_GENERATE, DONT_INLINE], TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:125:0x024d  */
        /* JADX WARN: Code duplicated, block: B:128:0x025a A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:135:0x0273 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:137:0x0279 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:144:0x029d  */
        /* JADX WARN: Code duplicated, block: B:146:0x02a0 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:148:0x02a7  */
        /* JADX WARN: Code duplicated, block: B:151:0x02af A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:153:0x02bf A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:158:0x02d3  */
        /* JADX WARN: Code duplicated, block: B:160:0x02d6  */
        /* JADX WARN: Code duplicated, block: B:163:0x02e0 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:168:0x02f4  */
        /* JADX WARN: Code duplicated, block: B:171:0x02fb A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:178:0x0320  */
        /* JADX WARN: Code duplicated, block: B:181:0x0324 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:182:0x0329 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:183:0x032b A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:184:0x0330 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:185:0x0332 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:186:0x0337  */
        /* JADX WARN: Code duplicated, block: B:189:0x035f A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:192:0x038b A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:197:0x03a9 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:199:0x03be A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:204:0x03e7 A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:207:0x0435 A[Catch: Exception -> 0x0474, LOOP:3: B:205:0x042f->B:207:0x0435, LOOP_END, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:221:0x038e A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:224:0x03c8 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:27:0x007c A[Catch: Exception -> 0x0474, TRY_LEAVE, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:37:0x00a1 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:38:0x00a2 A[Catch: Exception -> 0x0474, TRY_LEAVE, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:50:0x00d3  */
        /* JADX WARN: Code duplicated, block: B:61:0x0108  */
        /* JADX WARN: Code duplicated, block: B:77:0x013b  */
        /* JADX WARN: Code duplicated, block: B:93:0x0177  */
        /* JADX WARN: Code duplicated, block: B:96:0x018c A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:99:0x019f A[Catch: Exception -> 0x0474, TryCatch #2 {Exception -> 0x0474, blocks: (B:6:0x0014, B:19:0x0062, B:23:0x0068, B:25:0x0073, B:27:0x007c, B:35:0x009d, B:38:0x00a2, B:41:0x00b0, B:43:0x00bc, B:45:0x00c5, B:47:0x00cb, B:51:0x00d4, B:54:0x00e1, B:56:0x00ed, B:58:0x00f3, B:60:0x00fd, B:62:0x0109, B:64:0x0113, B:66:0x011f, B:68:0x0128, B:70:0x012e, B:78:0x013c, B:80:0x0146, B:82:0x0152, B:84:0x015b, B:86:0x0161, B:88:0x0167, B:90:0x016f, B:94:0x0178, B:96:0x018c, B:97:0x0194, B:99:0x019f, B:101:0x01be, B:103:0x01d0, B:105:0x01da, B:106:0x01e2, B:108:0x01f1, B:109:0x01f5, B:111:0x01fb, B:113:0x0205, B:114:0x0226, B:116:0x022c, B:118:0x0238, B:120:0x023e, B:192:0x038b, B:123:0x0247, B:126:0x024f, B:128:0x025a, B:130:0x0260, B:132:0x0268, B:134:0x026e, B:149:0x02a9, B:151:0x02af, B:153:0x02bf, B:155:0x02c5, B:157:0x02ce, B:161:0x02d7, B:163:0x02e0, B:165:0x02e6, B:167:0x02ef, B:169:0x02f5, B:171:0x02fb, B:173:0x030c, B:175:0x0312, B:177:0x031b, B:181:0x0324, B:187:0x0338, B:189:0x035f, B:190:0x0370, B:183:0x032b, B:185:0x0332, B:135:0x0273, B:137:0x0279, B:139:0x0289, B:141:0x028f, B:143:0x0298, B:146:0x02a0, B:194:0x0394, B:195:0x03a3, B:197:0x03a9, B:199:0x03be, B:200:0x03c8, B:201:0x03ce, B:202:0x03e1, B:204:0x03e7, B:205:0x042f, B:207:0x0435, B:208:0x0443, B:209:0x045f, B:33:0x0099, B:34:0x009c, B:11:0x0025, B:13:0x0045, B:15:0x004f, B:24:0x006c, B:31:0x0097), top: B:218:0x000c, inners: #0, #1 }] */
        /* JADX WARN: Instruction removed from duplicated block: B:189:0x035f, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:204:0x03e7, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v76, types: [T, com.gunes.tv.DizipalSeries] */
        /* JADX WARN: Type inference failed for: r6v2, types: [T, com.gunes.tv.DizipalSeries] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Ref.ObjectRef objectRef;
            InputStream dizipalCachedInputStream;
            Object dizipalInputStream;
            Ref.ObjectRef objectRef2;
            String tmdb_id;
            String str;
            String imdb;
            String string;
            String imdb_id;
            String str2;
            String imdb2;
            String str3;
            SeriesInfo seriesInfo;
            String poster;
            List<String> cast;
            String strJoinToString$default;
            String cover_image;
            List<DizipalEpisode> episodes;
            Regex regex;
            Regex regex2;
            MainActivity mainActivity;
            ArrayList arrayList;
            LinkedHashMap linkedHashMap;
            ArrayList arrayList2;
            ArrayList arrayList3;
            Iterator it;
            Integer numBoxInt;
            Object obj2;
            String video_source;
            String title;
            MatchResult matchResultFind$default;
            String url;
            Integer intOrNull;
            int i;
            int iIntValue;
            MatchResult matchResultFind$default2;
            List<String> groupValues;
            String str4;
            String episode_number;
            Integer num;
            MatchResult matchResultFind$default3;
            Integer intOrNull2;
            String url2;
            int i2;
            Integer intOrNull3;
            int iIntValue2;
            String episode_number2;
            MatchResult matchResultFind$default4;
            List<String> groupValues2;
            List<String> groupValues3;
            String str5;
            MatchResult matchResultFind$default5;
            Integer intOrNull4;
            List<String> groupValues4;
            String str6;
            List<String> groupValues5;
            String str7;
            Integer intOrNull5;
            String string2;
            String string3;
            String string4;
            String imdb3;
            String string5;
            InputStream inputStream;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i3 = this.label;
            int i4 = 1;
            ParsedEpisode parsedEpisode = null;
            try {
                if (i3 == 0) {
                    ResultKt.throwOnFailure(obj);
                    objectRef = new Ref.ObjectRef();
                    Context applicationContext = this.$this_fetchDizipalSeriesInfo.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                    objectRef.element = MainActivityDizipalVodKt.loadDizipalSeriesCache(applicationContext, this.$source.getId(), this.$itemStreamId);
                    if (objectRef.element == 0) {
                        dizipalCachedInputStream = MainActivityDizipalVodKt.getDizipalCachedInputStream(this.$this_fetchDizipalSeriesInfo, this.$source);
                        if (dizipalCachedInputStream == null) {
                            this.L$0 = objectRef;
                            this.label = 1;
                            dizipalInputStream = MainActivityDizipalVodKt.getDizipalInputStream(this.$this_fetchDizipalSeriesInfo, this.$source, this);
                            if (dizipalInputStream == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            objectRef2 = objectRef;
                        }
                        inputStream = dizipalCachedInputStream;
                        try {
                            ?? FindSeriesById = MainActivityDizipalVodKt.findSeriesById(inputStream, this.$itemStreamId);
                            CloseableKt.closeFinally(inputStream, null);
                            objectRef.element = FindSeriesById;
                            if (objectRef.element != 0) {
                                Context applicationContext2 = this.$this_fetchDizipalSeriesInfo.getApplicationContext();
                                Intrinsics.checkNotNullExpressionValue(applicationContext2, "getApplicationContext(...)");
                                MainActivityDizipalVodKt.saveDizipalSeriesCache(applicationContext2, this.$source.getId(), this.$itemStreamId, (DizipalSeries) objectRef.element);
                            }
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(inputStream, th);
                                throw th2;
                            }
                        }
                    }
                    if (objectRef.element == 0) {
                        return null;
                    }
                    tmdb_id = ((DizipalSeries) objectRef.element).getTmdb_id();
                    if (tmdb_id != null || (string5 = StringsKt.trim((CharSequence) tmdb_id).toString()) == null || StringsKt.isBlank(string5) || Intrinsics.areEqual(string5, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string5, AbstractJsonLexerKt.NULL)) {
                        str = null;
                    } else {
                        str = string5;
                    }
                    imdb = ((DizipalSeries) objectRef.element).getImdb();
                    if (imdb != null || (string4 = StringsKt.trim((CharSequence) imdb).toString()) == null || !StringsKt.startsWith(string4, "tt", true) || (imdb3 = ((DizipalSeries) objectRef.element).getImdb()) == null) {
                        string = null;
                    } else {
                        string = StringsKt.trim((CharSequence) imdb3).toString();
                    }
                    imdb_id = ((DizipalSeries) objectRef.element).getImdb_id();
                    if (imdb_id != null || (string3 = StringsKt.trim((CharSequence) imdb_id).toString()) == null) {
                        str2 = string;
                    } else {
                        if (StringsKt.isBlank(string3) || Intrinsics.areEqual(string3, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string3, AbstractJsonLexerKt.NULL)) {
                            string3 = null;
                        }
                        if (string3 == null) {
                            str2 = string;
                        } else {
                            str2 = string3;
                        }
                    }
                    imdb2 = ((DizipalSeries) objectRef.element).getImdb();
                    if (imdb2 != null || (string2 = StringsKt.trim((CharSequence) imdb2).toString()) == null || StringsKt.isBlank(string2) || StringsKt.startsWith(string2, "tt", true) || Intrinsics.areEqual(string2, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string2, IdManager.DEFAULT_VERSION_NAME) || Intrinsics.areEqual(string2, AbstractJsonLexerKt.NULL)) {
                        str3 = null;
                    } else {
                        str3 = string2;
                    }
                    String description = ((DizipalSeries) objectRef.element).getDescription();
                    poster = ((DizipalSeries) objectRef.element).getPoster();
                    if (poster == null) {
                        poster = ((DizipalSeries) objectRef.element).getImage();
                    }
                    String str8 = poster;
                    cast = ((DizipalSeries) objectRef.element).getCast();
                    if (cast != null) {
                        strJoinToString$default = CollectionsKt.joinToString$default(cast, ", ", null, null, 0, null, null, 62, null);
                    } else {
                        strJoinToString$default = null;
                    }
                    String trailer = ((DizipalSeries) objectRef.element).getTrailer();
                    cover_image = ((DizipalSeries) objectRef.element).getCover_image();
                    if (cover_image == null && (cover_image = ((DizipalSeries) objectRef.element).getPoster()) == null) {
                        cover_image = ((DizipalSeries) objectRef.element).getImage();
                    }
                    seriesInfo = new SeriesInfo(description, str8, strJoinToString$default, null, str3, trailer, cover_image, str, str2);
                    episodes = ((DizipalSeries) objectRef.element).getEpisodes();
                    if (episodes == null) {
                        episodes = CollectionsKt.emptyList();
                    }
                    if (episodes.isEmpty()) {
                        return new ParsedSeriesData(seriesInfo, CollectionsKt.emptyList());
                    }
                    regex = new Regex("(\\d+)\\.\\s*Sezon", RegexOption.IGNORE_CASE);
                    regex2 = new Regex("(\\d+)\\.\\s*Bölüm", RegexOption.IGNORE_CASE);
                    mainActivity = this.$this_fetchDizipalSeriesInfo;
                    arrayList = new ArrayList();
                    for (DizipalEpisode dizipalEpisode : episodes) {
                        video_source = dizipalEpisode.getVideo_source();
                        if (video_source != null && (video_source = dizipalEpisode.getVideoUrl()) == null && (video_source = dizipalEpisode.getUrl()) == null) {
                            i2 = i4;
                        } else {
                            title = dizipalEpisode.getTitle();
                            if (title == null) {
                                title = "";
                            }
                            matchResultFind$default = Regex.find$default(regex, title, 0, 2, parsedEpisode);
                            if (matchResultFind$default != null || (groupValues5 = matchResultFind$default.getGroupValues()) == null || (str7 = groupValues5.get(i4)) == null || (intOrNull5 = StringsKt.toIntOrNull(str7)) == null) {
                                url = dizipalEpisode.getUrl();
                                if (url != null || (matchResultFind$default2 = Regex.find$default(new Regex("(\\d+)-sezon"), url, 0, 2, null)) == null || (groupValues = matchResultFind$default2.getGroupValues()) == null || (str4 = groupValues.get(1)) == null) {
                                    intOrNull = null;
                                } else {
                                    intOrNull = StringsKt.toIntOrNull(str4);
                                }
                                if (intOrNull != null) {
                                    iIntValue = intOrNull.intValue();
                                } else {
                                    i = 1;
                                }
                                episode_number = dizipalEpisode.getEpisode_number();
                                if (episode_number != null) {
                                    matchResultFind$default5 = Regex.find$default(new Regex("(\\d+)"), episode_number, 0, 2, null);
                                    if (matchResultFind$default5 != null || (groupValues4 = matchResultFind$default5.getGroupValues()) == null || (str6 = groupValues4.get(1)) == null) {
                                        intOrNull4 = null;
                                    } else {
                                        intOrNull4 = StringsKt.toIntOrNull(str6);
                                    }
                                    num = intOrNull4;
                                } else {
                                    num = null;
                                }
                                matchResultFind$default3 = Regex.find$default(regex2, title, 0, 2, null);
                                if (matchResultFind$default3 != null || (groupValues3 = matchResultFind$default3.getGroupValues()) == null || (str5 = groupValues3.get(1)) == null) {
                                    intOrNull2 = null;
                                } else {
                                    intOrNull2 = StringsKt.toIntOrNull(str5);
                                }
                                url2 = dizipalEpisode.getUrl();
                                if (url2 != null || (matchResultFind$default4 = Regex.find$default(new Regex("(\\d+)-bolum"), url2, 0, 2, null)) == null || (groupValues2 = matchResultFind$default4.getGroupValues()) == null) {
                                    i2 = 1;
                                } else {
                                    i2 = 1;
                                    String str9 = groupValues2.get(1);
                                    intOrNull3 = str9 != null ? StringsKt.toIntOrNull(str9) : null;
                                    if (num != null) {
                                        iIntValue2 = num.intValue();
                                    } else if (intOrNull2 != null) {
                                        iIntValue2 = intOrNull2.intValue();
                                    } else if (intOrNull3 != null) {
                                        iIntValue2 = intOrNull3.intValue();
                                    } else {
                                        iIntValue2 = i2;
                                    }
                                    String strMigrateUrl = DomainSequenceManager.INSTANCE.migrateUrl(mainActivity.getApplicationContext(), video_source);
                                    int iHashCode = strMigrateUrl.hashCode();
                                    mainActivity.getDizipalEpisodeUrlCache$app_release().put(String.valueOf(iHashCode), strMigrateUrl);
                                    String strValueOf = String.valueOf(iHashCode);
                                    episode_number2 = dizipalEpisode.getEpisode_number();
                                    if (episode_number2 == null) {
                                        episode_number2 = iIntValue2 + ". Bölüm";
                                    }
                                    parsedEpisode = new ParsedEpisode(i, iIntValue2, new Episode(strValueOf, episode_number2, iHashCode, null, null, dizipalEpisode.getThumbnail(), null, iIntValue2, i));
                                }
                                if (num != null) {
                                    iIntValue2 = num.intValue();
                                } else if (intOrNull2 != null) {
                                    iIntValue2 = intOrNull2.intValue();
                                } else if (intOrNull3 != null) {
                                    iIntValue2 = intOrNull3.intValue();
                                } else {
                                    iIntValue2 = i2;
                                }
                                String strMigrateUrl2 = DomainSequenceManager.INSTANCE.migrateUrl(mainActivity.getApplicationContext(), video_source);
                                int iHashCode2 = strMigrateUrl2.hashCode();
                                mainActivity.getDizipalEpisodeUrlCache$app_release().put(String.valueOf(iHashCode2), strMigrateUrl2);
                                String strValueOf2 = String.valueOf(iHashCode2);
                                episode_number2 = dizipalEpisode.getEpisode_number();
                                if (episode_number2 == null) {
                                    episode_number2 = iIntValue2 + ". Bölüm";
                                }
                                parsedEpisode = new ParsedEpisode(i, iIntValue2, new Episode(strValueOf2, episode_number2, iHashCode2, null, null, dizipalEpisode.getThumbnail(), null, iIntValue2, i));
                            } else {
                                iIntValue = intOrNull5.intValue();
                            }
                            i = iIntValue;
                            episode_number = dizipalEpisode.getEpisode_number();
                            if (episode_number != null) {
                                matchResultFind$default5 = Regex.find$default(new Regex("(\\d+)"), episode_number, 0, 2, null);
                                if (matchResultFind$default5 != null) {
                                    intOrNull4 = null;
                                } else {
                                    intOrNull4 = null;
                                }
                                num = intOrNull4;
                            } else {
                                num = null;
                            }
                            matchResultFind$default3 = Regex.find$default(regex2, title, 0, 2, null);
                            if (matchResultFind$default3 != null) {
                                intOrNull2 = null;
                            } else {
                                intOrNull2 = null;
                            }
                            url2 = dizipalEpisode.getUrl();
                            if (url2 != null) {
                                i2 = 1;
                            } else {
                                i2 = 1;
                            }
                            if (num != null) {
                                iIntValue2 = num.intValue();
                            } else if (intOrNull2 != null) {
                                iIntValue2 = intOrNull2.intValue();
                            } else if (intOrNull3 != null) {
                                iIntValue2 = intOrNull3.intValue();
                            } else {
                                iIntValue2 = i2;
                            }
                            String strMigrateUrl3 = DomainSequenceManager.INSTANCE.migrateUrl(mainActivity.getApplicationContext(), video_source);
                            int iHashCode3 = strMigrateUrl3.hashCode();
                            mainActivity.getDizipalEpisodeUrlCache$app_release().put(String.valueOf(iHashCode3), strMigrateUrl3);
                            String strValueOf3 = String.valueOf(iHashCode3);
                            episode_number2 = dizipalEpisode.getEpisode_number();
                            if (episode_number2 == null) {
                                episode_number2 = iIntValue2 + ". Bölüm";
                            }
                            parsedEpisode = new ParsedEpisode(i, iIntValue2, new Episode(strValueOf3, episode_number2, iHashCode3, null, null, dizipalEpisode.getThumbnail(), null, iIntValue2, i));
                        }
                        if (parsedEpisode != null) {
                            arrayList.add(parsedEpisode);
                        }
                        i4 = i2;
                        parsedEpisode = null;
                    }
                    linkedHashMap = new LinkedHashMap();
                    for (Object obj3 : arrayList) {
                        numBoxInt = Boxing.boxInt(((ParsedEpisode) obj3).getSeasonNumber());
                        obj2 = linkedHashMap.get(numBoxInt);
                        if (obj2 == null) {
                            obj2 = (List) new ArrayList();
                            linkedHashMap.put(numBoxInt, obj2);
                        }
                        ((List) obj2).add(obj3);
                    }
                    arrayList2 = new ArrayList(linkedHashMap.size());
                    for (Map.Entry entry : linkedHashMap.entrySet()) {
                        int iIntValue3 = ((Number) entry.getKey()).intValue();
                        List list = (List) entry.getValue();
                        String str10 = iIntValue3 + ". Sezon";
                        List listSortedWith = CollectionsKt.sortedWith(list, new Comparator() { // from class: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$lambda$6$$inlined$sortedBy$1
                            /* JADX WARN: Multi-variable type inference failed */
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                return ComparisonsKt.compareValues(Integer.valueOf(((MainActivityDizipalVodKt.C06102.ParsedEpisode) t).getEpisodeNumber()), Integer.valueOf(((MainActivityDizipalVodKt.C06102.ParsedEpisode) t2).getEpisodeNumber()));
                            }
                        });
                        arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith, 10));
                        it = listSortedWith.iterator();
                        while (it.hasNext()) {
                            arrayList3.add(((ParsedEpisode) it.next()).getEpisode());
                        }
                        arrayList2.add(new Season(iIntValue3, str10, arrayList3, ((DizipalSeries) objectRef.element).getCover_image(), String.valueOf(list.size())));
                    }
                    return new ParsedSeriesData(seriesInfo, CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((Season) t).getSeasonNumber()), Integer.valueOf(((Season) t2).getSeasonNumber()));
                        }
                    }));
                }
                if (i3 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                objectRef2 = (Ref.ObjectRef) this.L$0;
                ResultKt.throwOnFailure(obj);
                dizipalInputStream = obj;
                dizipalCachedInputStream = (InputStream) dizipalInputStream;
                if (dizipalCachedInputStream == null) {
                    return null;
                }
                objectRef = objectRef2;
                inputStream = dizipalCachedInputStream;
                ?? FindSeriesById2 = MainActivityDizipalVodKt.findSeriesById(inputStream, this.$itemStreamId);
                CloseableKt.closeFinally(inputStream, null);
                objectRef.element = FindSeriesById2;
                if (objectRef.element != 0) {
                    Context applicationContext3 = this.$this_fetchDizipalSeriesInfo.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext3, "getApplicationContext(...)");
                    MainActivityDizipalVodKt.saveDizipalSeriesCache(applicationContext3, this.$source.getId(), this.$itemStreamId, (DizipalSeries) objectRef.element);
                }
                if (objectRef.element == 0) {
                    return null;
                }
                tmdb_id = ((DizipalSeries) objectRef.element).getTmdb_id();
                if (tmdb_id != null) {
                    str = null;
                } else {
                    str = null;
                }
                imdb = ((DizipalSeries) objectRef.element).getImdb();
                if (imdb != null) {
                    string = null;
                } else {
                    string = null;
                }
                imdb_id = ((DizipalSeries) objectRef.element).getImdb_id();
                if (imdb_id != null) {
                    str2 = string;
                } else {
                    str2 = string;
                }
                imdb2 = ((DizipalSeries) objectRef.element).getImdb();
                if (imdb2 != null) {
                    str3 = null;
                } else {
                    str3 = null;
                }
                String description2 = ((DizipalSeries) objectRef.element).getDescription();
                poster = ((DizipalSeries) objectRef.element).getPoster();
                if (poster == null) {
                    poster = ((DizipalSeries) objectRef.element).getImage();
                }
                String str11 = poster;
                cast = ((DizipalSeries) objectRef.element).getCast();
                if (cast != null) {
                    strJoinToString$default = CollectionsKt.joinToString$default(cast, ", ", null, null, 0, null, null, 62, null);
                } else {
                    strJoinToString$default = null;
                }
                String trailer2 = ((DizipalSeries) objectRef.element).getTrailer();
                cover_image = ((DizipalSeries) objectRef.element).getCover_image();
                if (cover_image == null) {
                    cover_image = ((DizipalSeries) objectRef.element).getImage();
                }
                seriesInfo = new SeriesInfo(description2, str11, strJoinToString$default, null, str3, trailer2, cover_image, str, str2);
                episodes = ((DizipalSeries) objectRef.element).getEpisodes();
                if (episodes == null) {
                    episodes = CollectionsKt.emptyList();
                }
                if (episodes.isEmpty()) {
                    return new ParsedSeriesData(seriesInfo, CollectionsKt.emptyList());
                }
                regex = new Regex("(\\d+)\\.\\s*Sezon", RegexOption.IGNORE_CASE);
                regex2 = new Regex("(\\d+)\\.\\s*Bölüm", RegexOption.IGNORE_CASE);
                mainActivity = this.$this_fetchDizipalSeriesInfo;
                arrayList = new ArrayList();
                while (r0.hasNext()) {
                    video_source = dizipalEpisode.getVideo_source();
                    if (video_source != null) {
                        title = dizipalEpisode.getTitle();
                        if (title == null) {
                            title = "";
                        }
                        matchResultFind$default = Regex.find$default(regex, title, 0, 2, parsedEpisode);
                        if (matchResultFind$default != null) {
                            url = dizipalEpisode.getUrl();
                            if (url != null) {
                                intOrNull = null;
                            } else {
                                intOrNull = null;
                            }
                            if (intOrNull != null) {
                                iIntValue = intOrNull.intValue();
                                i = iIntValue;
                            } else {
                                i = 1;
                            }
                        } else {
                            url = dizipalEpisode.getUrl();
                            if (url != null) {
                                intOrNull = null;
                            } else {
                                intOrNull = null;
                            }
                            if (intOrNull != null) {
                                iIntValue = intOrNull.intValue();
                                i = iIntValue;
                            } else {
                                i = 1;
                            }
                        }
                        episode_number = dizipalEpisode.getEpisode_number();
                        if (episode_number != null) {
                            matchResultFind$default5 = Regex.find$default(new Regex("(\\d+)"), episode_number, 0, 2, null);
                            if (matchResultFind$default5 != null) {
                                intOrNull4 = null;
                            } else {
                                intOrNull4 = null;
                            }
                            num = intOrNull4;
                        } else {
                            num = null;
                        }
                        matchResultFind$default3 = Regex.find$default(regex2, title, 0, 2, null);
                        if (matchResultFind$default3 != null) {
                            intOrNull2 = null;
                        } else {
                            intOrNull2 = null;
                        }
                        url2 = dizipalEpisode.getUrl();
                        if (url2 != null) {
                            i2 = 1;
                        } else {
                            i2 = 1;
                        }
                        if (num != null) {
                            iIntValue2 = num.intValue();
                        } else if (intOrNull2 != null) {
                            iIntValue2 = intOrNull2.intValue();
                        } else if (intOrNull3 != null) {
                            iIntValue2 = intOrNull3.intValue();
                        } else {
                            iIntValue2 = i2;
                        }
                        String strMigrateUrl4 = DomainSequenceManager.INSTANCE.migrateUrl(mainActivity.getApplicationContext(), video_source);
                        int iHashCode4 = strMigrateUrl4.hashCode();
                        mainActivity.getDizipalEpisodeUrlCache$app_release().put(String.valueOf(iHashCode4), strMigrateUrl4);
                        String strValueOf4 = String.valueOf(iHashCode4);
                        episode_number2 = dizipalEpisode.getEpisode_number();
                        if (episode_number2 == null) {
                            episode_number2 = iIntValue2 + ". Bölüm";
                        }
                        parsedEpisode = new ParsedEpisode(i, iIntValue2, new Episode(strValueOf4, episode_number2, iHashCode4, null, null, dizipalEpisode.getThumbnail(), null, iIntValue2, i));
                    } else {
                        title = dizipalEpisode.getTitle();
                        if (title == null) {
                            title = "";
                        }
                        matchResultFind$default = Regex.find$default(regex, title, 0, 2, parsedEpisode);
                        if (matchResultFind$default != null) {
                            url = dizipalEpisode.getUrl();
                            if (url != null) {
                                intOrNull = null;
                            } else {
                                intOrNull = null;
                            }
                            if (intOrNull != null) {
                                iIntValue = intOrNull.intValue();
                                i = iIntValue;
                            } else {
                                i = 1;
                            }
                        } else {
                            url = dizipalEpisode.getUrl();
                            if (url != null) {
                                intOrNull = null;
                            } else {
                                intOrNull = null;
                            }
                            if (intOrNull != null) {
                                iIntValue = intOrNull.intValue();
                                i = iIntValue;
                            } else {
                                i = 1;
                            }
                        }
                        episode_number = dizipalEpisode.getEpisode_number();
                        if (episode_number != null) {
                            matchResultFind$default5 = Regex.find$default(new Regex("(\\d+)"), episode_number, 0, 2, null);
                            if (matchResultFind$default5 != null) {
                                intOrNull4 = null;
                            } else {
                                intOrNull4 = null;
                            }
                            num = intOrNull4;
                        } else {
                            num = null;
                        }
                        matchResultFind$default3 = Regex.find$default(regex2, title, 0, 2, null);
                        if (matchResultFind$default3 != null) {
                            intOrNull2 = null;
                        } else {
                            intOrNull2 = null;
                        }
                        url2 = dizipalEpisode.getUrl();
                        if (url2 != null) {
                            i2 = 1;
                        } else {
                            i2 = 1;
                        }
                        if (num != null) {
                            iIntValue2 = num.intValue();
                        } else if (intOrNull2 != null) {
                            iIntValue2 = intOrNull2.intValue();
                        } else if (intOrNull3 != null) {
                            iIntValue2 = intOrNull3.intValue();
                        } else {
                            iIntValue2 = i2;
                        }
                        String strMigrateUrl5 = DomainSequenceManager.INSTANCE.migrateUrl(mainActivity.getApplicationContext(), video_source);
                        int iHashCode5 = strMigrateUrl5.hashCode();
                        mainActivity.getDizipalEpisodeUrlCache$app_release().put(String.valueOf(iHashCode5), strMigrateUrl5);
                        String strValueOf5 = String.valueOf(iHashCode5);
                        episode_number2 = dizipalEpisode.getEpisode_number();
                        if (episode_number2 == null) {
                            episode_number2 = iIntValue2 + ". Bölüm";
                        }
                        parsedEpisode = new ParsedEpisode(i, iIntValue2, new Episode(strValueOf5, episode_number2, iHashCode5, null, null, dizipalEpisode.getThumbnail(), null, iIntValue2, i));
                    }
                    if (parsedEpisode != null) {
                        arrayList.add(parsedEpisode);
                    }
                    i4 = i2;
                    parsedEpisode = null;
                }
                linkedHashMap = new LinkedHashMap();
                while (r1.hasNext()) {
                    numBoxInt = Boxing.boxInt(((ParsedEpisode) obj3).getSeasonNumber());
                    obj2 = linkedHashMap.get(numBoxInt);
                    if (obj2 == null) {
                        obj2 = (List) new ArrayList();
                        linkedHashMap.put(numBoxInt, obj2);
                    }
                    ((List) obj2).add(obj3);
                }
                arrayList2 = new ArrayList(linkedHashMap.size());
                while (r0.hasNext()) {
                    int iIntValue4 = ((Number) entry.getKey()).intValue();
                    List list2 = (List) entry.getValue();
                    String str12 = iIntValue4 + ". Sezon";
                    List listSortedWith2 = CollectionsKt.sortedWith(list2, new Comparator() { // from class: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$lambda$6$$inlined$sortedBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(Integer.valueOf(((MainActivityDizipalVodKt.C06102.ParsedEpisode) t).getEpisodeNumber()), Integer.valueOf(((MainActivityDizipalVodKt.C06102.ParsedEpisode) t2).getEpisodeNumber()));
                        }
                    });
                    arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listSortedWith2, 10));
                    it = listSortedWith2.iterator();
                    while (it.hasNext()) {
                        arrayList3.add(((ParsedEpisode) it.next()).getEpisode());
                    }
                    arrayList2.add(new Season(iIntValue4, str12, arrayList3, ((DizipalSeries) objectRef.element).getCover_image(), String.valueOf(list2.size())));
                }
                return new ParsedSeriesData(seriesInfo, CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$invokeSuspend$$inlined$sortedBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Integer.valueOf(((Season) t).getSeasonNumber()), Integer.valueOf(((Season) t2).getSeasonNumber()));
                    }
                }));
            } catch (Exception e) {
                Log.e("DizipalVod", "fetchDizipalSeriesInfo hatası: " + e.getMessage(), e);
                return null;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode */
        /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
        @Metadata(d1 = {"\u0000)\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J,\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001¢\u0006\u0002\u0010\u0012J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0019"}, d2 = {"com/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode", "", "seasonNumber", "", "episodeNumber", "episode", "Lcom/gunes/tv/Episode;", "<init>", "(IILcom/gunes/tv/Episode;)V", "getSeasonNumber", "()I", "getEpisodeNumber", "getEpisode", "()Lcom/gunes/tv/Episode;", "component1", "component2", "component3", "copy", "(IILcom/gunes/tv/Episode;)Lcom/gunes/tv/MainActivityDizipalVodKt$fetchDizipalSeriesInfo$2$ParsedEpisode;", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class ParsedEpisode {
            private final Episode episode;
            private final int episodeNumber;
            private final int seasonNumber;

            public static /* synthetic */ ParsedEpisode copy$default(ParsedEpisode parsedEpisode, int i, int i2, Episode episode, int i3, Object obj) {
                if ((i3 & 1) != 0) {
                    i = parsedEpisode.seasonNumber;
                }
                if ((i3 & 2) != 0) {
                    i2 = parsedEpisode.episodeNumber;
                }
                if ((i3 & 4) != 0) {
                    episode = parsedEpisode.episode;
                }
                return parsedEpisode.copy(i, i2, episode);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final int getSeasonNumber() {
                return this.seasonNumber;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final int getEpisodeNumber() {
                return this.episodeNumber;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final Episode getEpisode() {
                return this.episode;
            }

            public final ParsedEpisode copy(int seasonNumber, int episodeNumber, Episode episode) {
                Intrinsics.checkNotNullParameter(episode, "episode");
                return new ParsedEpisode(seasonNumber, episodeNumber, episode);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof ParsedEpisode)) {
                    return false;
                }
                ParsedEpisode parsedEpisode = (ParsedEpisode) other;
                return this.seasonNumber == parsedEpisode.seasonNumber && this.episodeNumber == parsedEpisode.episodeNumber && Intrinsics.areEqual(this.episode, parsedEpisode.episode);
            }

            public int hashCode() {
                return (((Integer.hashCode(this.seasonNumber) * 31) + Integer.hashCode(this.episodeNumber)) * 31) + this.episode.hashCode();
            }

            public String toString() {
                return "ParsedEpisode(seasonNumber=" + this.seasonNumber + ", episodeNumber=" + this.episodeNumber + ", episode=" + this.episode + ")";
            }

            public ParsedEpisode(int i, int i2, Episode episode) {
                Intrinsics.checkNotNullParameter(episode, "episode");
                this.seasonNumber = i;
                this.episodeNumber = i2;
                this.episode = episode;
            }

            public final Episode getEpisode() {
                return this.episode;
            }

            public final int getEpisodeNumber() {
                return this.episodeNumber;
            }

            public final int getSeasonNumber() {
                return this.seasonNumber;
            }
        }
    }

    public static final Object fetchDizipalSeriesInfo(MainActivity mainActivity, VodSource vodSource, String str, Continuation<? super ParsedSeriesData> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06102(mainActivity, vodSource, str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalMovieInfo$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MovieInfo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityDizipalVodKt$fetchDizipalMovieInfo$2", f = "MainActivityDizipalVod.kt", i = {}, l = {786}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06092 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MovieInfo>, Object> {
        final /* synthetic */ String $itemStreamId;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchDizipalMovieInfo;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06092(MainActivity mainActivity, VodSource vodSource, String str, Continuation<? super C06092> continuation) {
            super(2, continuation);
            this.$this_fetchDizipalMovieInfo = mainActivity;
            this.$source = vodSource;
            this.$itemStreamId = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06092(this.$this_fetchDizipalMovieInfo, this.$source, this.$itemStreamId, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MovieInfo> continuation) {
            return ((C06092) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:24:0x0051 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:25:0x0052 A[Catch: Exception -> 0x0014, TRY_LEAVE, TryCatch #2 {Exception -> 0x0014, blocks: (B:5:0x000e, B:17:0x003c, B:20:0x0041, B:22:0x004c, B:25:0x0052, B:28:0x005c, B:30:0x0068, B:32:0x0071, B:34:0x0077, B:38:0x0080, B:41:0x0089, B:43:0x0095, B:45:0x009b, B:47:0x00a1, B:49:0x00ad, B:51:0x00b3, B:53:0x00bf, B:55:0x00c8, B:57:0x00ce, B:65:0x00dc, B:67:0x00e2, B:69:0x00ee, B:71:0x00f7, B:73:0x00fd, B:75:0x0103, B:77:0x010b, B:81:0x0114, B:83:0x0120, B:84:0x0124, B:86:0x012b, B:88:0x0149, B:90:0x0153, B:92:0x0159, B:93:0x015d, B:99:0x0167, B:100:0x016a, B:12:0x0022, B:14:0x002c, B:21:0x0045, B:97:0x0165), top: B:107:0x000a, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:37:0x007f  */
        /* JADX WARN: Code duplicated, block: B:48:0x00ac  */
        /* JADX WARN: Code duplicated, block: B:64:0x00db  */
        /* JADX WARN: Code duplicated, block: B:80:0x0113  */
        /* JADX WARN: Code duplicated, block: B:83:0x0120 A[Catch: Exception -> 0x0014, TryCatch #2 {Exception -> 0x0014, blocks: (B:5:0x000e, B:17:0x003c, B:20:0x0041, B:22:0x004c, B:25:0x0052, B:28:0x005c, B:30:0x0068, B:32:0x0071, B:34:0x0077, B:38:0x0080, B:41:0x0089, B:43:0x0095, B:45:0x009b, B:47:0x00a1, B:49:0x00ad, B:51:0x00b3, B:53:0x00bf, B:55:0x00c8, B:57:0x00ce, B:65:0x00dc, B:67:0x00e2, B:69:0x00ee, B:71:0x00f7, B:73:0x00fd, B:75:0x0103, B:77:0x010b, B:81:0x0114, B:83:0x0120, B:84:0x0124, B:86:0x012b, B:88:0x0149, B:90:0x0153, B:92:0x0159, B:93:0x015d, B:99:0x0167, B:100:0x016a, B:12:0x0022, B:14:0x002c, B:21:0x0045, B:97:0x0165), top: B:107:0x000a, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:86:0x012b A[Catch: Exception -> 0x0014, TryCatch #2 {Exception -> 0x0014, blocks: (B:5:0x000e, B:17:0x003c, B:20:0x0041, B:22:0x004c, B:25:0x0052, B:28:0x005c, B:30:0x0068, B:32:0x0071, B:34:0x0077, B:38:0x0080, B:41:0x0089, B:43:0x0095, B:45:0x009b, B:47:0x00a1, B:49:0x00ad, B:51:0x00b3, B:53:0x00bf, B:55:0x00c8, B:57:0x00ce, B:65:0x00dc, B:67:0x00e2, B:69:0x00ee, B:71:0x00f7, B:73:0x00fd, B:75:0x0103, B:77:0x010b, B:81:0x0114, B:83:0x0120, B:84:0x0124, B:86:0x012b, B:88:0x0149, B:90:0x0153, B:92:0x0159, B:93:0x015d, B:99:0x0167, B:100:0x016a, B:12:0x0022, B:14:0x002c, B:21:0x0045, B:97:0x0165), top: B:107:0x000a, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:87:0x0148  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            InputStream dizipalCachedInputStream;
            Object dizipalInputStream;
            InputStream inputStream;
            DizipalSeries dizipalSeriesFindSeriesById;
            String tmdb_id;
            String str;
            String imdb;
            String string;
            String imdb_id;
            String str2;
            String imdb2;
            String str3;
            String poster;
            List<String> cast;
            String strJoinToString$default;
            String cover_image;
            String string2;
            String string3;
            String string4;
            String imdb3;
            String string5;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                try {
                    if (i == 0) {
                        ResultKt.throwOnFailure(obj);
                        dizipalCachedInputStream = MainActivityDizipalVodKt.getDizipalCachedInputStream(this.$this_fetchDizipalMovieInfo, this.$source);
                        if (dizipalCachedInputStream == null) {
                            this.label = 1;
                            dizipalInputStream = MainActivityDizipalVodKt.getDizipalInputStream(this.$this_fetchDizipalMovieInfo, this.$source, this);
                            if (dizipalInputStream == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } else {
                            inputStream = dizipalCachedInputStream;
                            dizipalSeriesFindSeriesById = MainActivityDizipalVodKt.findSeriesById(inputStream, this.$itemStreamId);
                            CloseableKt.closeFinally(inputStream, null);
                            if (dizipalSeriesFindSeriesById == null) {
                                return null;
                            }
                            tmdb_id = dizipalSeriesFindSeriesById.getTmdb_id();
                            if (tmdb_id != null || (string5 = StringsKt.trim((CharSequence) tmdb_id).toString()) == null || StringsKt.isBlank(string5) || Intrinsics.areEqual(string5, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string5, AbstractJsonLexerKt.NULL)) {
                                str = null;
                            } else {
                                str = string5;
                            }
                            imdb = dizipalSeriesFindSeriesById.getImdb();
                            if (imdb != null || (string4 = StringsKt.trim((CharSequence) imdb).toString()) == null || !StringsKt.startsWith(string4, "tt", true) || (imdb3 = dizipalSeriesFindSeriesById.getImdb()) == null) {
                                string = null;
                            } else {
                                string = StringsKt.trim((CharSequence) imdb3).toString();
                            }
                            imdb_id = dizipalSeriesFindSeriesById.getImdb_id();
                            if (imdb_id != null || (string3 = StringsKt.trim((CharSequence) imdb_id).toString()) == null) {
                                str2 = string;
                            } else {
                                if (StringsKt.isBlank(string3) || Intrinsics.areEqual(string3, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string3, AbstractJsonLexerKt.NULL)) {
                                    string3 = null;
                                }
                                if (string3 == null) {
                                    str2 = string;
                                } else {
                                    str2 = string3;
                                }
                            }
                            imdb2 = dizipalSeriesFindSeriesById.getImdb();
                            if (imdb2 != null || (string2 = StringsKt.trim((CharSequence) imdb2).toString()) == null || StringsKt.isBlank(string2) || StringsKt.startsWith(string2, "tt", true) || Intrinsics.areEqual(string2, SessionDescription.SUPPORTED_SDP_VERSION) || Intrinsics.areEqual(string2, IdManager.DEFAULT_VERSION_NAME) || Intrinsics.areEqual(string2, AbstractJsonLexerKt.NULL)) {
                                str3 = null;
                            } else {
                                str3 = string2;
                            }
                            String description = dizipalSeriesFindSeriesById.getDescription();
                            poster = dizipalSeriesFindSeriesById.getPoster();
                            if (poster == null) {
                                poster = dizipalSeriesFindSeriesById.getImage();
                            }
                            String str4 = poster;
                            cast = dizipalSeriesFindSeriesById.getCast();
                            if (cast != null) {
                                strJoinToString$default = CollectionsKt.joinToString$default(cast, ", ", null, null, 0, null, null, 62, null);
                            } else {
                                strJoinToString$default = null;
                            }
                            String trailer = dizipalSeriesFindSeriesById.getTrailer();
                            cover_image = dizipalSeriesFindSeriesById.getCover_image();
                            if (cover_image == null && (cover_image = dizipalSeriesFindSeriesById.getImage()) == null) {
                                cover_image = dizipalSeriesFindSeriesById.getPoster();
                            }
                            return new MovieInfo(description, str4, strJoinToString$default, null, str3, trailer, cover_image, str, str2);
                        }
                        Log.e("DizipalVod", "fetchDizipalMovieInfo hatası: " + e.getMessage(), e);
                        return null;
                    }
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                    dizipalInputStream = obj;
                    dizipalSeriesFindSeriesById = MainActivityDizipalVodKt.findSeriesById(inputStream, this.$itemStreamId);
                    CloseableKt.closeFinally(inputStream, null);
                    if (dizipalSeriesFindSeriesById == null) {
                        return null;
                    }
                    tmdb_id = dizipalSeriesFindSeriesById.getTmdb_id();
                    if (tmdb_id != null) {
                        str = null;
                    } else {
                        str = null;
                    }
                    imdb = dizipalSeriesFindSeriesById.getImdb();
                    if (imdb != null) {
                        string = null;
                    } else {
                        string = null;
                    }
                    imdb_id = dizipalSeriesFindSeriesById.getImdb_id();
                    if (imdb_id != null) {
                        str2 = string;
                    } else {
                        str2 = string;
                    }
                    imdb2 = dizipalSeriesFindSeriesById.getImdb();
                    if (imdb2 != null) {
                        str3 = null;
                    } else {
                        str3 = null;
                    }
                    String description2 = dizipalSeriesFindSeriesById.getDescription();
                    poster = dizipalSeriesFindSeriesById.getPoster();
                    if (poster == null) {
                        poster = dizipalSeriesFindSeriesById.getImage();
                    }
                    String str5 = poster;
                    cast = dizipalSeriesFindSeriesById.getCast();
                    if (cast != null) {
                        strJoinToString$default = CollectionsKt.joinToString$default(cast, ", ", null, null, 0, null, null, 62, null);
                    } else {
                        strJoinToString$default = null;
                    }
                    String trailer2 = dizipalSeriesFindSeriesById.getTrailer();
                    cover_image = dizipalSeriesFindSeriesById.getCover_image();
                    if (cover_image == null) {
                        cover_image = dizipalSeriesFindSeriesById.getPoster();
                    }
                    return new MovieInfo(description2, str5, strJoinToString$default, null, str3, trailer2, cover_image, str, str2);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(inputStream, th);
                        throw th2;
                    }
                }
                dizipalCachedInputStream = (InputStream) dizipalInputStream;
                if (dizipalCachedInputStream == null) {
                    return null;
                }
                inputStream = dizipalCachedInputStream;
            } catch (Exception e) {
                Log.e("DizipalVod", "fetchDizipalMovieInfo hatası: " + e.getMessage(), e);
                return null;
            }
        }
    }

    public static final Object fetchDizipalMovieInfo(MainActivity mainActivity, VodSource vodSource, String str, Continuation<? super MovieInfo> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06092(mainActivity, vodSource, str, null), continuation);
    }
}
