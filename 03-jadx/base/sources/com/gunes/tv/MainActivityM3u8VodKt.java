package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.media3.exoplayer.upstream.CmcdData;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import j$.util.DesugarTimeZone;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.security.NoSuchAlgorithmException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collection;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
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
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: MainActivityM3u8Vod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\\\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a\u0016\u0010\u0002\u001a\u0004\u0018\u00010\u0003*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0002\u001a(\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\b\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0002\u001a.\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u00112\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00030\u0013H\u0002\u001a\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0002\u001a\u0018\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\u001cH\u0002\u001a\"\u0010\u001d\u001a\u00020\u001e*\u00020\u001f2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0010\u001a\u00020\u0011H\u0081@¢\u0006\u0002\u0010 \u001a\u0019\u0010!\u001a\u0004\u0018\u00010\u000b2\b\u0010\"\u001a\u0004\u0018\u00010\u0003H\u0000¢\u0006\u0002\u0010#\u001a\u0019\u0010$\u001a\u0004\u0018\u00010\u000b2\b\u0010\"\u001a\u0004\u0018\u00010\u0003H\u0000¢\u0006\u0002\u0010#\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006%"}, d2 = {"M3U8_VOD_BATCH_SIZE", "", "extractM3u8Value", "", "key", "buildM3u8VodItem", "Lcom/gunes/tv/VodItem;", "sourceId", "extinfLine", "urlLine", "addedTimestamp", "", "parseAndInsertM3u8VodStreaming", "Lcom/gunes/tv/M3u8VodStreamParseResult;", "reader", "Ljava/io/BufferedReader;", "dao", "Lcom/gunes/tv/VodDao;", "existingStreamIds", "", "buildM3u8VodRequest", "Lokhttp3/Request;", "source", "Lcom/gunes/tv/VodSource;", "logM3u8VodResponse", "", ImagesContract.URL, "response", "Lokhttp3/Response;", "fetchM3u8Vod", "", "Lcom/gunes/tv/MainActivity;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseTurkishDate", "dateStr", "(Ljava/lang/String;)Ljava/lang/Long;", "parseAddedDate", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityM3u8VodKt {
    private static final int M3U8_VOD_BATCH_SIZE = 500;

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityM3u8VodKt$fetchM3u8Vod$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityM3u8Vod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityM3u8VodKt", f = "MainActivityM3u8Vod.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2}, l = {169, 170, 173}, m = "fetchM3u8Vod", n = {"$this$fetchM3u8Vod", "source", "dao", "updatedSource", "isUrlExplicitJson", "$this$fetchM3u8Vod", "source", "dao", "updatedSource", "isUrlExplicitJson", "$this$fetchM3u8Vod", "source", "dao", "isUrlExplicitJson"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "I$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityM3u8VodKt.fetchM3u8Vod(null, null, null, this);
        }
    }

    private static final String extractM3u8Value(String str, String str2) {
        List<String> groupValues;
        String str3;
        MatchResult matchResultFind$default = Regex.find$default(new Regex(Regex.INSTANCE.escape(str2) + "\\s*=\\s*\"([^\"]*)\""), str, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str3 = (String) CollectionsKt.getOrNull(groupValues, 1)) == null) {
            return null;
        }
        return StringsKt.trim((CharSequence) str3).toString();
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00a9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:43:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:45:0x00bb  */
    private static final VodItem buildM3u8VodItem(int i, String str, String str2, long j) throws NoSuchAlgorithmException {
        String string;
        int i2;
        String strExtractM3u8Value = extractM3u8Value(str, "tvg-name");
        String strExtractM3u8Value2 = extractM3u8Value(str, "tvg-logo");
        String strExtractM3u8Value3 = extractM3u8Value(str, "tvg-imdb");
        if (strExtractM3u8Value3 == null) {
            strExtractM3u8Value3 = extractM3u8Value(str, "imdb-id");
        }
        String strExtractM3u8Value4 = extractM3u8Value(str, "tvg-tmdb");
        if (strExtractM3u8Value4 == null && (strExtractM3u8Value4 = extractM3u8Value(str, "tmdb-id")) == null) {
            strExtractM3u8Value4 = extractM3u8Value(str, "tmdb");
        }
        if (strExtractM3u8Value3 == null) {
            String str3 = strExtractM3u8Value4;
            if (str3 == null || StringsKt.isBlank(str3)) {
                strExtractM3u8Value3 = null;
            } else {
                strExtractM3u8Value3 = "tmdb_" + strExtractM3u8Value4;
            }
        }
        String str4 = strExtractM3u8Value3;
        String strExtractM3u8Value5 = extractM3u8Value(str, "group-title");
        if (strExtractM3u8Value5 == null) {
            strExtractM3u8Value5 = "Diğer";
        }
        int iLastIndexOf$default = StringsKt.lastIndexOf$default((CharSequence) str, AbstractJsonLexerKt.COMMA, 0, false, 6, (Object) null);
        if (iLastIndexOf$default == -1 || str.length() <= (i2 = iLastIndexOf$default + 1)) {
            string = null;
        } else {
            String strSubstring = str.substring(i2);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            string = StringsKt.trim((CharSequence) strSubstring).toString();
        }
        if (string == null) {
            if (strExtractM3u8Value != null) {
                if (strExtractM3u8Value.length() <= 0) {
                    strExtractM3u8Value = null;
                }
                string = strExtractM3u8Value;
            } else {
                string = null;
            }
            if (string == null) {
                string = "Isimsiz Kanal";
            }
        } else {
            if (string.length() <= 0) {
                string = null;
            }
            if (string == null) {
                if (strExtractM3u8Value != null) {
                    if (strExtractM3u8Value.length() <= 0) {
                        strExtractM3u8Value = null;
                    }
                    string = strExtractM3u8Value;
                } else {
                    string = null;
                }
                if (string == null) {
                    string = "Isimsiz Kanal";
                }
            }
        }
        String strNormalizeVodCategory = VodStreamIdsKt.normalizeVodCategory(strExtractM3u8Value5);
        String strBuildM3u8VodStreamId = VodStreamIdsKt.buildM3u8VodStreamId(str2, strNormalizeVodCategory);
        int iHashCode = str2.hashCode();
        String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(str2, '.', (String) null, 2, (Object) null);
        return new VodItem(0, i, strBuildM3u8VodStreamId, iHashCode, string, strExtractM3u8Value2, "movie", strNormalizeVodCategory, "M3U8 kaynagindan eklendi.", str2, strSubstringAfterLast$default.length() <= 4 ? strSubstringAfterLast$default : null, j, null, null, null, null, null, str4, null, 389121, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final M3u8VodStreamParseResult parseAndInsertM3u8VodStreaming(BufferedReader bufferedReader, int i, VodDao vodDao, Set<String> set) {
        String string;
        ArrayList arrayList = new ArrayList(500);
        long jCurrentTimeMillis = System.currentTimeMillis();
        Ref.IntRef intRef = new Ref.IntRef();
        long j = 0;
        while (true) {
            String str = null;
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line != null) {
                        string = StringsKt.trim((CharSequence) line).toString();
                        if (string.length() != 0) {
                            if (intRef.element == 0 && str == null && (StringsKt.startsWith$default(string, "[", false, 2, (Object) null) || StringsKt.startsWith$default(string, "{", false, 2, (Object) null))) {
                                Log.i("M3u8Vod", "M3U8 ayrıştırıcı akışın başında JSON formatı tespit etti: " + StringsKt.take(string, 40));
                                return new M3u8VodStreamParseResult(0, false, true);
                            }
                            if (!StringsKt.startsWith$default(string, "#EXTINF", false, 2, (Object) null)) {
                                if (str != null && !StringsKt.startsWith$default(string, "#", false, 2, (Object) null)) {
                                    break;
                                }
                            } else {
                                str = string;
                            }
                        }
                    } else {
                        parseAndInsertM3u8VodStreaming$flushBatch(arrayList, vodDao, intRef);
                        return new M3u8VodStreamParseResult(intRef.element, true, false, 4, null);
                    }
                } catch (Exception e) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        parseAndInsertM3u8VodStreaming$flushBatch(arrayList, vodDao, intRef);
                        Result.m11376constructorimpl(Unit.INSTANCE);
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    Log.e("M3u8Vod", "Streaming parse hatasi: " + e.getMessage(), e);
                    return new M3u8VodStreamParseResult(intRef.element, false, false, 4, null);
                }
            }
            VodItem vodItemBuildM3u8VodItem = buildM3u8VodItem(i, str, string, jCurrentTimeMillis + j);
            j++;
            set.remove(vodItemBuildM3u8VodItem.getStreamId());
            arrayList.add(vodItemBuildM3u8VodItem);
            if (arrayList.size() >= 500) {
                parseAndInsertM3u8VodStreaming$flushBatch(arrayList, vodDao, intRef);
            }
        }
    }

    private static final void parseAndInsertM3u8VodStreaming$flushBatch(ArrayList<VodItem> arrayList, VodDao vodDao, Ref.IntRef intRef) {
        if (arrayList.isEmpty()) {
            return;
        }
        vodDao.insertAllItemsSync(arrayList);
        intRef.element += arrayList.size();
        arrayList.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Request buildM3u8VodRequest(VodSource vodSource) {
        Request.Builder builderUrl = new Request.Builder().url(vodSource.getServerUrl());
        String userAgent = vodSource.getUserAgent();
        if (userAgent != null) {
            if (StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent != null) {
                builderUrl.addHeader("User-Agent", userAgent);
            }
        }
        String referer = vodSource.getReferer();
        if (referer != null) {
            if (StringsKt.isBlank(referer)) {
                referer = null;
            }
            if (referer != null) {
                builderUrl.addHeader(HttpHeaders.REFERER, referer);
            }
        }
        String origin = vodSource.getOrigin();
        if (origin != null) {
            String str = StringsKt.isBlank(origin) ? null : origin;
            if (str != null) {
                builderUrl.addHeader(HttpHeaders.ORIGIN, str);
            }
        }
        builderUrl.addHeader("Accept", "*/*");
        builderUrl.addHeader(HttpHeaders.ACCEPT_LANGUAGE, "en-US,en;q=0.5");
        builderUrl.addHeader("Cache-Control", "no-cache");
        builderUrl.addHeader(HttpHeaders.PRAGMA, "no-cache");
        return builderUrl.build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void logM3u8VodResponse(String str, Response response) {
        Log.d("API_HEADERS", "ISTEK YAPILDI: " + str);
        Log.d("API_HEADERS", "   Durum Kodu: " + response.code());
        Log.d("API_HEADERS", "   Gelen Basliklar (Sunucudan):");
        for (Pair<? extends String, ? extends String> pair : response.headers()) {
            Log.d("API_HEADERS", "      - " + pair.component1() + ": " + pair.component2());
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object fetchM3u8Vod(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super Boolean> continuation) {
        AnonymousClass1 anonymousClass1;
        int i;
        VodSource vodSourceCopy$default;
        VodSource vodSource2;
        MainActivity mainActivity2 = mainActivity;
        VodDao vodDao2 = vodDao;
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
        int i2 = anonymousClass1.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            i = (StringsKt.endsWith(vodSource.getServerUrl(), ".json", true) || StringsKt.contains((CharSequence) vodSource.getServerUrl(), (CharSequence) ".json?", true)) ? 1 : 0;
            if (i != 0) {
                Log.i("M3u8Vod", "URL uzantısı JSON tespit edildi, DIZIPAL olarak güncelleniyor (sourceId=" + vodSource.getId() + ")");
                vodSourceCopy$default = VodSource.copy$default(vodSource, 0, null, VodSource.SourceType.DIZIPAL, null, null, null, null, null, null, null, null, null, 4091, null);
                anonymousClass1.L$0 = mainActivity2;
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(vodSource);
                anonymousClass1.L$2 = vodDao2;
                anonymousClass1.L$3 = vodSourceCopy$default;
                anonymousClass1.I$0 = i;
                anonymousClass1.label = 1;
                if (vodDao2.updateVodSource(vodSourceCopy$default, anonymousClass1) != coroutine_suspended) {
                    vodSource2 = vodSource;
                }
            } else {
                CoroutineDispatcher io2 = Dispatchers.getIO();
                AnonymousClass2 anonymousClass2 = new AnonymousClass2(vodDao2, vodSource, mainActivity2, null);
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(vodSource);
                anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
                anonymousClass1.I$0 = i;
                anonymousClass1.label = 3;
                Object objWithContext = BuildersKt.withContext(io2, anonymousClass2, anonymousClass1);
                if (objWithContext != coroutine_suspended) {
                    return objWithContext;
                }
            }
        }
        if (i2 != 1) {
            if (i2 == 2) {
                int i3 = anonymousClass1.I$0;
            } else {
                if (i2 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                int i4 = anonymousClass1.I$0;
            }
            ResultKt.throwOnFailure(obj);
            return obj;
        }
        int i5 = anonymousClass1.I$0;
        VodSource vodSource3 = (VodSource) anonymousClass1.L$3;
        VodDao vodDao3 = (VodDao) anonymousClass1.L$2;
        vodSource2 = (VodSource) anonymousClass1.L$1;
        MainActivity mainActivity3 = (MainActivity) anonymousClass1.L$0;
        ResultKt.throwOnFailure(obj);
        vodSourceCopy$default = vodSource3;
        vodDao2 = vodDao3;
        i = i5;
        mainActivity2 = mainActivity3;
        anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity2);
        anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(vodSource2);
        anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(vodDao2);
        anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(vodSourceCopy$default);
        anonymousClass1.I$0 = i;
        anonymousClass1.label = 2;
        Object objFetchDizipalVod = MainActivityDizipalVodKt.fetchDizipalVod(mainActivity2, vodSourceCopy$default, vodDao2, anonymousClass1);
        return objFetchDizipalVod == coroutine_suspended ? coroutine_suspended : objFetchDizipalVod;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityM3u8VodKt$fetchM3u8Vod$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityM3u8Vod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityM3u8VodKt$fetchM3u8Vod$2", f = "MainActivityM3u8Vod.kt", i = {1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3}, l = {175, 217, 218, 228}, m = "invokeSuspend", n = {"existingStreamIds", "detectedJson", "parseResult", "updatedSource", "existingStreamIds", "detectedJson", "parseResult", "updatedSource", "existingStreamIds", "detectedJson", "parseResult", "$this$forEach$iv", "element$iv", "chunk", "$i$f$forEach", "$i$a$-forEach-MainActivityM3u8VodKt$fetchM3u8Vod$2$1"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$7", "L$8", "I$0", "I$1"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchM3u8Vod;
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(VodDao vodDao, VodSource vodSource, MainActivity mainActivity, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$dao = vodDao;
            this.$source = vodSource;
            this.$this_fetchM3u8Vod = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$dao, this.$source, this.$this_fetchM3u8Vod, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x024e  */
        /* JADX WARN: Code duplicated, block: B:110:0x0260 A[Catch: Exception -> 0x0302, TRY_ENTER, TryCatch #14 {Exception -> 0x0302, blocks: (B:122:0x02b8, B:124:0x02be, B:107:0x025a, B:110:0x0260, B:113:0x0268, B:115:0x026e, B:117:0x028d, B:119:0x0293, B:121:0x029d, B:106:0x0257), top: B:187:0x0257 }] */
        /* JADX WARN: Code duplicated, block: B:124:0x02be A[Catch: Exception -> 0x0302, TRY_LEAVE, TryCatch #14 {Exception -> 0x0302, blocks: (B:122:0x02b8, B:124:0x02be, B:107:0x025a, B:110:0x0260, B:113:0x0268, B:115:0x026e, B:117:0x028d, B:119:0x0293, B:121:0x029d, B:106:0x0257), top: B:187:0x0257 }] */
        /* JADX WARN: Code duplicated, block: B:136:0x038c  */
        /* JADX WARN: Code duplicated, block: B:137:0x038d  */
        /* JADX WARN: Code duplicated, block: B:141:0x03b9 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:189:0x02fd A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:191:? A[LOOP:0: B:122:0x02b8->B:191:?, LOOP_END, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:76:0x01d9  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object allStreamIdsForSource;
            Throwable th;
            String lowerCase;
            HashSet hashSet;
            boolean z;
            boolean z2;
            M3u8VodStreamParseResult m3u8VodStreamParseResult;
            M3u8VodStreamParseResult andInsertM3u8VodStreaming;
            VodSource vodSourceCopy$default;
            Ref.BooleanRef booleanRef;
            HashSet hashSet2;
            VodDao vodDao;
            Iterator it;
            Ref.BooleanRef booleanRef2;
            HashSet hashSet3;
            Iterable iterable;
            VodSource vodSource;
            M3u8VodStreamParseResult m3u8VodStreamParseResult2;
            int i;
            Object objFetchDizipalVod;
            List<String> list;
            int id;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i2 = this.label;
            boolean z3 = true;
            try {
                try {
                    if (i2 == 0) {
                        ResultKt.throwOnFailure(obj);
                        this.label = 1;
                        allStreamIdsForSource = this.$dao.getAllStreamIdsForSource(this.$source.getId(), this);
                        if (allStreamIdsForSource == coroutine_suspended) {
                        }
                        return coroutine_suspended;
                    }
                    if (i2 != 1) {
                        if (i2 == 2) {
                            vodSourceCopy$default = (VodSource) this.L$3;
                            m3u8VodStreamParseResult = (M3u8VodStreamParseResult) this.L$2;
                            booleanRef = (Ref.BooleanRef) this.L$1;
                            hashSet2 = (HashSet) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet2);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef);
                            this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                            this.L$3 = SpillingKt.nullOutSpilledVariable(vodSourceCopy$default);
                            this.label = 3;
                            objFetchDizipalVod = MainActivityDizipalVodKt.fetchDizipalVod(this.$this_fetchM3u8Vod, vodSourceCopy$default, this.$dao, this);
                            if (objFetchDizipalVod != coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            return objFetchDizipalVod;
                        }
                        if (i2 == 3) {
                            ResultKt.throwOnFailure(obj);
                            return obj;
                        }
                        if (i2 != 4) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        int i3 = this.I$0;
                        Iterator it2 = (Iterator) this.L$6;
                        vodSource = (VodSource) this.L$5;
                        vodDao = (VodDao) this.L$4;
                        iterable = (Iterable) this.L$3;
                        M3u8VodStreamParseResult m3u8VodStreamParseResult3 = (M3u8VodStreamParseResult) this.L$2;
                        booleanRef2 = (Ref.BooleanRef) this.L$1;
                        hashSet3 = (HashSet) this.L$0;
                        ResultKt.throwOnFailure(obj);
                        m3u8VodStreamParseResult2 = m3u8VodStreamParseResult3;
                        it = it2;
                        i = i3;
                        z2 = true;
                        while (it.hasNext()) {
                            Object next = it.next();
                            list = (List) next;
                            id = vodSource.getId();
                            this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet3);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef2);
                            this.L$2 = m3u8VodStreamParseResult2;
                            this.L$3 = SpillingKt.nullOutSpilledVariable(iterable);
                            this.L$4 = vodDao;
                            this.L$5 = vodSource;
                            this.L$6 = it;
                            this.L$7 = SpillingKt.nullOutSpilledVariable(next);
                            this.L$8 = SpillingKt.nullOutSpilledVariable(list);
                            this.I$0 = i;
                            this.I$1 = 0;
                            this.label = 4;
                            if (vodDao.deleteItemsByStreamIds(id, list, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                        m3u8VodStreamParseResult = m3u8VodStreamParseResult2;
                        Log.d("M3u8Vod", "Streaming parse tamamlandi: inserted=" + m3u8VodStreamParseResult.getInsertedCount() + ", completed=" + m3u8VodStreamParseResult.getCompleted());
                        z3 = z2;
                        return Boxing.boxBoolean(z3);
                    }
                    ResultKt.throwOnFailure(obj);
                    allStreamIdsForSource = obj;
                    HashSet hashSet4 = new HashSet((Collection) allStreamIdsForSource);
                    Ref.BooleanRef booleanRef3 = new Ref.BooleanRef();
                    if (StringsKt.startsWith$default(this.$source.getServerUrl(), "content://", false, 2, (Object) null)) {
                        InputStream inputStreamOpenInputStream = this.$this_fetchM3u8Vod.getApplicationContext().getContentResolver().openInputStream(Uri.parse(this.$source.getServerUrl()));
                        if (inputStreamOpenInputStream != null) {
                            Reader inputStreamReader = new InputStreamReader(inputStreamOpenInputStream, Charsets.UTF_8);
                            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                            try {
                                andInsertM3u8VodStreaming = MainActivityM3u8VodKt.parseAndInsertM3u8VodStreaming(bufferedReader, this.$source.getId(), this.$dao, hashSet4);
                                CloseableKt.closeFinally(bufferedReader, null);
                                if (andInsertM3u8VodStreaming != null) {
                                    m3u8VodStreamParseResult = andInsertM3u8VodStreaming;
                                    z2 = true;
                                    hashSet = hashSet4;
                                }
                                if (!booleanRef3.element || m3u8VodStreamParseResult.isJsonFormat()) {
                                    Log.i("M3u8Vod", "İçerik JSON formatında tespit edildi, kaynak tipi DIZIPAL olarak güncelleniyor (sourceId=" + this.$source.getId() + ")");
                                    vodSourceCopy$default = VodSource.copy$default(this.$source, 0, null, VodSource.SourceType.DIZIPAL, null, null, null, null, null, null, null, null, null, 4091, null);
                                    this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet);
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef3);
                                    this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                                    this.L$3 = vodSourceCopy$default;
                                    this.label = 2;
                                    if (this.$dao.updateVodSource(vodSourceCopy$default, this) != coroutine_suspended) {
                                        booleanRef = booleanRef3;
                                        hashSet2 = hashSet;
                                        this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet2);
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef);
                                        this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                                        this.L$3 = SpillingKt.nullOutSpilledVariable(vodSourceCopy$default);
                                        this.label = 3;
                                        objFetchDizipalVod = MainActivityDizipalVodKt.fetchDizipalVod(this.$this_fetchM3u8Vod, vodSourceCopy$default, this.$dao, this);
                                        if (objFetchDizipalVod != coroutine_suspended) {
                                            return objFetchDizipalVod;
                                        }
                                    }
                                } else {
                                    if (m3u8VodStreamParseResult.getInsertedCount() <= 0) {
                                        Log.w("M3u8Vod", "Bos liste geldi, mevcut DB korunuyor (sourceId=" + this.$source.getId() + ")");
                                        return Boxing.boxBoolean(false);
                                    }
                                    if (m3u8VodStreamParseResult.getCompleted() && !hashSet.isEmpty()) {
                                        List listChunked = CollectionsKt.chunked(hashSet, 500);
                                        vodDao = this.$dao;
                                        VodSource vodSource2 = this.$source;
                                        it = listChunked.iterator();
                                        booleanRef2 = booleanRef3;
                                        hashSet3 = hashSet;
                                        iterable = listChunked;
                                        vodSource = vodSource2;
                                        m3u8VodStreamParseResult2 = m3u8VodStreamParseResult;
                                        i = 0;
                                        while (it.hasNext()) {
                                            Object next2 = it.next();
                                            list = (List) next2;
                                            id = vodSource.getId();
                                            this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet3);
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef2);
                                            this.L$2 = m3u8VodStreamParseResult2;
                                            this.L$3 = SpillingKt.nullOutSpilledVariable(iterable);
                                            this.L$4 = vodDao;
                                            this.L$5 = vodSource;
                                            this.L$6 = it;
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(next2);
                                            this.L$8 = SpillingKt.nullOutSpilledVariable(list);
                                            this.I$0 = i;
                                            this.I$1 = 0;
                                            this.label = 4;
                                            if (vodDao.deleteItemsByStreamIds(id, list, this) == coroutine_suspended) {
                                            }
                                        }
                                        m3u8VodStreamParseResult = m3u8VodStreamParseResult2;
                                    }
                                    Log.d("M3u8Vod", "Streaming parse tamamlandi: inserted=" + m3u8VodStreamParseResult.getInsertedCount() + ", completed=" + m3u8VodStreamParseResult.getCompleted());
                                    z3 = z2;
                                }
                                return coroutine_suspended;
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    CloseableKt.closeFinally(bufferedReader, th2);
                                    throw th3;
                                }
                            }
                        }
                        z2 = true;
                        hashSet = hashSet4;
                        m3u8VodStreamParseResult = new M3u8VodStreamParseResult(0, false, false, 4, null);
                        if (!booleanRef3.element) {
                        }
                        Log.i("M3u8Vod", "İçerik JSON formatında tespit edildi, kaynak tipi DIZIPAL olarak güncelleniyor (sourceId=" + this.$source.getId() + ")");
                        vodSourceCopy$default = VodSource.copy$default(this.$source, 0, null, VodSource.SourceType.DIZIPAL, null, null, null, null, null, null, null, null, null, 4091, null);
                        this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef3);
                        this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                        this.L$3 = vodSourceCopy$default;
                        this.label = 2;
                        if (this.$dao.updateVodSource(vodSourceCopy$default, this) != coroutine_suspended) {
                            booleanRef = booleanRef3;
                            hashSet2 = hashSet;
                            this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet2);
                            this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef);
                            this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                            this.L$3 = SpillingKt.nullOutSpilledVariable(vodSourceCopy$default);
                            this.label = 3;
                            objFetchDizipalVod = MainActivityDizipalVodKt.fetchDizipalVod(this.$this_fetchM3u8Vod, vodSourceCopy$default, this.$dao, this);
                            if (objFetchDizipalVod != coroutine_suspended) {
                                return objFetchDizipalVod;
                            }
                        }
                        return coroutine_suspended;
                    }
                    if (StringsKt.startsWith$default(this.$source.getServerUrl(), "http://", false, 2, (Object) null) || StringsKt.startsWith$default(this.$source.getServerUrl(), "https://", false, 2, (Object) null)) {
                        Response responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(MainActivityM3u8VodKt.buildM3u8VodRequest(this.$source)).execute();
                        VodSource vodSource3 = this.$source;
                        VodDao vodDao2 = this.$dao;
                        try {
                            Response response = responseExecute;
                            try {
                                MainActivityM3u8VodKt.logM3u8VodResponse(vodSource3.getServerUrl(), response);
                                if (!response.getIsSuccessful()) {
                                    z3 = false;
                                    try {
                                        throw new IOException("HTTP error " + response.code() + ": " + response.message());
                                    } catch (Throwable th4) {
                                        th = th4;
                                    }
                                } else {
                                    String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                                    if (strHeader$default != null) {
                                        try {
                                            lowerCase = strHeader$default.toLowerCase(Locale.ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            if (lowerCase == null) {
                                                lowerCase = "";
                                            }
                                            String str = lowerCase;
                                            hashSet = hashSet4;
                                            z = false;
                                            try {
                                                if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "application/json", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "text/json", false, 2, (Object) null)) {
                                                    z2 = true;
                                                    booleanRef3.element = true;
                                                    z = false;
                                                    m3u8VodStreamParseResult = new M3u8VodStreamParseResult(0, false, true);
                                                } else {
                                                    ResponseBody responseBodyBody = response.body();
                                                    if (responseBodyBody == null) {
                                                        throw new IOException("Empty body for " + vodSource3.getServerUrl());
                                                    }
                                                    Reader readerCharStream = responseBodyBody.charStream();
                                                    BufferedReader bufferedReader2 = readerCharStream instanceof BufferedReader ? (BufferedReader) readerCharStream : new BufferedReader(readerCharStream, 8192);
                                                    try {
                                                        M3u8VodStreamParseResult andInsertM3u8VodStreaming2 = MainActivityM3u8VodKt.parseAndInsertM3u8VodStreaming(bufferedReader2, vodSource3.getId(), vodDao2, hashSet);
                                                        CloseableKt.closeFinally(bufferedReader2, null);
                                                        m3u8VodStreamParseResult = andInsertM3u8VodStreaming2;
                                                        z2 = true;
                                                    } catch (Throwable th5) {
                                                        try {
                                                            throw th5;
                                                        } catch (Throwable th6) {
                                                            CloseableKt.closeFinally(bufferedReader2, th5);
                                                            throw th6;
                                                        }
                                                    }
                                                }
                                                try {
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                } catch (Exception e) {
                                                    e = e;
                                                    z3 = false;
                                                    Log.e("M3u8Vod", "fetchM3u8Vod hatasi: " + e.getMessage(), e);
                                                }
                                            } catch (Throwable th7) {
                                                th = th7;
                                                z3 = z;
                                                th = th;
                                                throw th;
                                            }
                                        } catch (Throwable th8) {
                                            th = th8;
                                            z3 = false;
                                            throw th;
                                        }
                                    } else {
                                        lowerCase = "";
                                        String str2 = lowerCase;
                                        hashSet = hashSet4;
                                        z = false;
                                        if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "application/json", false, 2, (Object) null)) {
                                            z2 = true;
                                            booleanRef3.element = true;
                                            z = false;
                                            m3u8VodStreamParseResult = new M3u8VodStreamParseResult(0, false, true);
                                        } else {
                                            z2 = true;
                                            booleanRef3.element = true;
                                            z = false;
                                            m3u8VodStreamParseResult = new M3u8VodStreamParseResult(0, false, true);
                                        }
                                        CloseableKt.closeFinally(responseExecute, null);
                                    }
                                }
                            } catch (Throwable th9) {
                                th = th9;
                                z3 = false;
                            }
                        } catch (Throwable th10) {
                            th = th10;
                            z3 = false;
                        }
                        th = th;
                        try {
                            throw th;
                        } catch (Throwable th11) {
                            CloseableKt.closeFinally(responseExecute, th);
                            throw th11;
                        }
                    }
                    Reader inputStreamReader2 = new InputStreamReader(new FileInputStream(new File(this.$source.getServerUrl())), Charsets.UTF_8);
                    BufferedReader bufferedReader3 = inputStreamReader2 instanceof BufferedReader ? (BufferedReader) inputStreamReader2 : new BufferedReader(inputStreamReader2, 8192);
                    try {
                        andInsertM3u8VodStreaming = MainActivityM3u8VodKt.parseAndInsertM3u8VodStreaming(bufferedReader3, this.$source.getId(), this.$dao, hashSet4);
                        CloseableKt.closeFinally(bufferedReader3, null);
                        m3u8VodStreamParseResult = andInsertM3u8VodStreaming;
                        z2 = true;
                        hashSet = hashSet4;
                    } catch (Throwable th12) {
                        try {
                            throw th12;
                        } catch (Throwable th13) {
                            CloseableKt.closeFinally(bufferedReader3, th12);
                            throw th13;
                        }
                    }
                    if (!booleanRef3.element) {
                    }
                    Log.i("M3u8Vod", "İçerik JSON formatında tespit edildi, kaynak tipi DIZIPAL olarak güncelleniyor (sourceId=" + this.$source.getId() + ")");
                    vodSourceCopy$default = VodSource.copy$default(this.$source, 0, null, VodSource.SourceType.DIZIPAL, null, null, null, null, null, null, null, null, null, 4091, null);
                    this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef3);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                    this.L$3 = vodSourceCopy$default;
                    this.label = 2;
                    if (this.$dao.updateVodSource(vodSourceCopy$default, this) != coroutine_suspended) {
                        booleanRef = booleanRef3;
                        hashSet2 = hashSet;
                        this.L$0 = SpillingKt.nullOutSpilledVariable(hashSet2);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(booleanRef);
                        this.L$2 = SpillingKt.nullOutSpilledVariable(m3u8VodStreamParseResult);
                        this.L$3 = SpillingKt.nullOutSpilledVariable(vodSourceCopy$default);
                        this.label = 3;
                        objFetchDizipalVod = MainActivityDizipalVodKt.fetchDizipalVod(this.$this_fetchM3u8Vod, vodSourceCopy$default, this.$dao, this);
                        if (objFetchDizipalVod != coroutine_suspended) {
                            return objFetchDizipalVod;
                        }
                    }
                    return coroutine_suspended;
                } catch (Exception e2) {
                    e = e2;
                    Log.e("M3u8Vod", "fetchM3u8Vod hatasi: " + e.getMessage(), e);
                    return Boxing.boxBoolean(z3);
                }
            } catch (Exception e3) {
                e = e3;
                z3 = false;
                Log.e("M3u8Vod", "fetchM3u8Vod hatasi: " + e.getMessage(), e);
            }
            return Boxing.boxBoolean(z3);
        }
    }

    public static final Long parseTurkishDate(String str) {
        String str2;
        Integer intOrNull;
        String str3 = str;
        if (str3 != null && !StringsKt.isBlank(str3)) {
            try {
                Map mapMapOf = MapsKt.mapOf(TuplesKt.to("ocak", 1), TuplesKt.to("subat", 2), TuplesKt.to("mart", 3), TuplesKt.to("nisan", 4), TuplesKt.to("mayis", 5), TuplesKt.to("haziran", 6), TuplesKt.to("temmuz", 7), TuplesKt.to("agustos", 8), TuplesKt.to("eylul", 9), TuplesKt.to("ekim", 10), TuplesKt.to("kasim", 11), TuplesKt.to("aralik", 12));
                str2 = str;
                try {
                    List<String> listSplit = new Regex("\\s+").split(StringsKt.trim((CharSequence) StringsKt.replace$default(str2, ",", "", false, 4, (Object) null)).toString(), 0);
                    if (listSplit.size() >= 3 && (intOrNull = StringsKt.toIntOrNull(listSplit.get(0))) != null) {
                        int iIntValue = intOrNull.intValue();
                        String lowerCase = listSplit.get(1).toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                        Integer num = (Integer) mapMapOf.get(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(lowerCase, "ş", CmcdData.STREAMING_FORMAT_SS, false, 4, (Object) null), "ı", CmcdData.OBJECT_TYPE_INIT_SEGMENT, false, 4, (Object) null), "ğ", "g", false, 4, (Object) null), "ü", "u", false, 4, (Object) null), "ö", "o", false, 4, (Object) null), "ç", "c", false, 4, (Object) null));
                        if (num != null) {
                            int iIntValue2 = num.intValue();
                            Integer intOrNull2 = StringsKt.toIntOrNull(listSplit.get(2));
                            if (intOrNull2 != null) {
                                int iIntValue3 = intOrNull2.intValue();
                                Calendar calendar = Calendar.getInstance();
                                calendar.set(iIntValue3, iIntValue2 - 1, iIntValue, 0, 0, 0);
                                calendar.set(14, 0);
                                return Long.valueOf(calendar.getTimeInMillis());
                            }
                        }
                    }
                    return null;
                } catch (Exception e) {
                    e = e;
                    Log.w("M3u8Vod", "Tarih parse hatasi: " + str2 + " - " + e.getMessage());
                }
            } catch (Exception e2) {
                e = e2;
                str2 = str;
            }
        }
        return null;
    }

    public static final Long parseAddedDate(String str) {
        String str2 = str;
        if (str2 != null && !StringsKt.isBlank(str2)) {
            Long longOrNull = StringsKt.toLongOrNull(StringsKt.trim((CharSequence) str2).toString());
            if (longOrNull != null) {
                long jLongValue = longOrNull.longValue();
                if (jLongValue > 0) {
                    return Long.valueOf(jLongValue * 1000);
                }
            }
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US);
                simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                Date date = simpleDateFormat.parse(StringsKt.trim((CharSequence) str).toString());
                if (date != null) {
                    return Long.valueOf(date.getTime());
                }
            } catch (Exception unused) {
            }
            try {
                SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                simpleDateFormat2.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                Date date2 = simpleDateFormat2.parse(StringsKt.trim((CharSequence) str).toString());
                if (date2 != null) {
                    return Long.valueOf(date2.getTime());
                }
            } catch (Exception unused2) {
            }
        }
        return null;
    }
}
