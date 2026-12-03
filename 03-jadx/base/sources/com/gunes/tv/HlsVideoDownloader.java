package com.gunes.tv;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.provider.MediaStore;
import android.util.Log;
import android.webkit.CookieManager;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.media3.exoplayer.audio.SilenceSkippingAudioProcessor;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.window.core.layout.WindowSizeClass;
import androidx.work.PeriodicWorkRequest;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.io.File;
import java.io.FileDescriptor;
import java.io.FileFilter;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;
import java.net.URL;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.sequences.SequencesKt;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import okhttp3.ConnectionPool;
import okhttp3.Dispatcher;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: HlsVideoDownloader.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000þ\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0012\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u000e\bÇ\u0002\u0018\u00002\u00020\u0001:\u001a\u0092\u0001\u0093\u0001\u0094\u0001\u0095\u0001\u0096\u0001\u0097\u0001\u0098\u0001\u0099\u0001\u009a\u0001\u009b\u0001\u009c\u0001\u009d\u0001\u009e\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u0005J\u000e\u0010\u001f\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\u0005J\u009d\u0001\u0010 \u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010#\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010&\u001a\u00020\u00052\u000e\b\u0002\u0010'\u001a\b\u0012\u0004\u0012\u00020)0(2\n\b\u0002\u0010*\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010+\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010,\u001a\u0004\u0018\u00010-2\n\b\u0002\u0010.\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010/\u001a\u0004\u0018\u00010\u00052\u0010\b\u0002\u00100\u001a\n\u0012\u0004\u0012\u00020\u001d\u0018\u000101¢\u0006\u0002\u00102J>\u00103\u001a\u00020\u001d2\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\u00052\u0006\u00107\u001a\u0002082\f\u00109\u001a\b\u0012\u0004\u0012\u00020:0(2\u0006\u0010;\u001a\u00020\u00052\u0006\u0010<\u001a\u00020-H\u0002J\u0018\u0010=\u001a\u00020\u00052\u0006\u0010>\u001a\u00020\u00052\u0006\u0010?\u001a\u000208H\u0002J\u0010\u0010@\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"H\u0002J\u0082\u0001\u0010A\u001a\u0002082\u0006\u0010B\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010C\u001a\u00020D2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010E\u001a\u00020\u00072\u0006\u0010F\u001a\u00020G26\u0010H\u001a2\u0012\u0013\u0012\u00110\u0007¢\u0006\f\bJ\u0012\b\bK\u0012\u0004\b\b(L\u0012\u0013\u0012\u00110\u0007¢\u0006\f\bJ\u0012\b\bK\u0012\u0004\b\b(M\u0012\u0004\u0012\u00020\u001d0IH\u0082@¢\u0006\u0002\u0010NJ\"\u0010O\u001a\u00020\u00132\u0006\u0010P\u001a\u00020\u00052\b\u0010Q\u001a\u0004\u0018\u00010\u00052\u0006\u0010R\u001a\u00020-H\u0002J\u0089\u0001\u0010S\u001a\u00020\u001d2\u0006\u0010T\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010C\u001a\u00020D2\u0006\u0010\u001e\u001a\u00020\u00052\u0006\u0010F\u001a\u00020G2K\u0010H\u001aG\u0012\u0013\u0012\u00110\u0007¢\u0006\f\bJ\u0012\b\bK\u0012\u0004\b\b(V\u0012\u0013\u0012\u00110\u0007¢\u0006\f\bJ\u0012\b\bK\u0012\u0004\b\b(W\u0012\u0013\u0012\u00110\u0007¢\u0006\f\bJ\u0012\b\bK\u0012\u0004\b\b(X\u0012\u0004\u0012\u00020\u001d0UH\u0002J\"\u0010Y\u001a\u00020Z2\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%J\u0018\u0010[\u001a\u00020\u00072\u0006\u0010\\\u001a\u00020\u00072\u0006\u0010]\u001a\u00020\u0007H\u0002J\u0017\u0010^\u001a\u0004\u0018\u00010\u00072\u0006\u0010P\u001a\u00020\u0005H\u0002¢\u0006\u0002\u0010_J\u0010\u0010`\u001a\u00020\u00072\u0006\u0010a\u001a\u00020-H\u0002J\u0010\u0010b\u001a\u00020-2\u0006\u0010]\u001a\u00020\u0007H\u0002J\u0010\u0010c\u001a\u00020\u00052\u0006\u0010]\u001a\u00020\u0007H\u0002J4\u0010d\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050e2\u0006\u0010f\u001a\u00020\u00052\u0006\u0010g\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u0006\u0010h\u001a\u00020\u0007H\u0002JP\u0010i\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\f\u0010j\u001a\b\u0012\u0004\u0012\u00020k0(2\f\u0010l\u001a\b\u0012\u0004\u0012\u00020)0(2\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\u0006\u0010m\u001a\u00020\u00052\u0006\u00104\u001a\u000205H\u0002JB\u0010n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050e2\u0006\u0010o\u001a\u00020p2\u0006\u0010f\u001a\u00020\u00052\u0006\u0010q\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\f\u0010r\u001a\b\u0012\u0004\u0012\u00020s0(H\u0002J(\u0010t\u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u0006\u0010m\u001a\u00020\u00052\u0006\u0010u\u001a\u00020p2\u0006\u00104\u001a\u000205H\u0002J\u0010\u0010v\u001a\u00020\u00052\u0006\u0010w\u001a\u00020-H\u0002J\u0018\u0010x\u001a\u00020y2\u0006\u0010!\u001a\u00020\"2\u0006\u0010&\u001a\u00020\u0005H\u0002J\u001a\u0010z\u001a\u0004\u0018\u00010\u00052\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u0005H\u0002J\u001e\u0010|\u001a\b\u0012\u0004\u0012\u00020}0(2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u0005H\u0002J.\u0010~\u001a\u0004\u0018\u00010\u007f2\u0006\u0010B\u001a\u00020\u00052\u0006\u0010{\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%H\u0002J$\u0010\u0080\u0001\u001a\u00020p2\u0007\u0010\u0081\u0001\u001a\u00020p2\u0007\u0010\u0082\u0001\u001a\u00020\u007f2\u0007\u0010\u0083\u0001\u001a\u00020\u0007H\u0002J\u0012\u0010\u0084\u0001\u001a\u00020p2\u0007\u0010\u0085\u0001\u001a\u00020\u0007H\u0002J\u0012\u0010\u0086\u0001\u001a\u00020p2\u0007\u0010\u0087\u0001\u001a\u00020\u0005H\u0002J\u001b\u0010\u0088\u0001\u001a\u00020\u00052\u0007\u0010\u0089\u0001\u001a\u00020\u00052\u0007\u0010\u008a\u0001\u001a\u00020\u0005H\u0002J1\u0010\u008b\u0001\u001a\u00030\u008c\u00012\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\b\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J0\u0010\u008e\u0001\u001a\u00020\u00052\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\b\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J0\u0010\u008f\u0001\u001a\u00020p2\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%2\t\b\u0002\u0010\u008d\u0001\u001a\u00020\u0007H\u0002J&\u0010\u0090\u0001\u001a\u00030\u0091\u00012\u0006\u0010P\u001a\u00020\u00052\u0012\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050%H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00110\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00130\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00150\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u0016\u001a\u00020\u00178BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u001a\u0010\u001b\u001a\u0004\b\u0018\u0010\u0019¨\u0006\u009f\u0001"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader;", "", "<init>", "()V", "TAG", "", "CONCURRENT_SINGLE_STREAM_WORKERS", "", "CONCURRENT_VIDEO_WORKERS", "CONCURRENT_AUDIO_WORKERS", "MAX_WINDOW_SEGMENTS", "scope", "Lkotlinx/coroutines/CoroutineScope;", "notificationIdGen", "Ljava/util/concurrent/atomic/AtomicInteger;", "activeJobs", "Ljava/util/concurrent/ConcurrentHashMap;", "Lkotlinx/coroutines/Job;", "cancellationFlags", "", "manifestAnalysisCache", "Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;", "httpClient", "Lokhttp3/OkHttpClient;", "getHttpClient", "()Lokhttp3/OkHttpClient;", "httpClient$delegate", "Lkotlin/Lazy;", "cancel", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "isDownloading", "downloadHls", "context", "Landroid/content/Context;", "m3u8Url", "headers", "", "fileName", "subtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "selectedVideoPlaylistUrl", "selectedVideoCodec", "selectedBandwidth", "", "posterUrl", "selectedQualityLabel", "onComplete", "Lkotlin/Function0;", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V", "writeLocalOfflineHlsPackage", "offlineDir", "Ljava/io/File;", "videoMediaUri", "videoResult", "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;", "downloadedAudios", "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;", "videoCodec", "bandwidth", "buildByteRangeMediaPlaylist", "mediaUri", "result", "cleanOrphanTempFiles", "downloadPlaylistToStream", "playlistUrl", "outStream", "Ljava/io/OutputStream;", "workerCount", "bytesCounter", "Ljava/util/concurrent/atomic/AtomicLong;", "onProgress", "Lkotlin/Function2;", "Lkotlin/ParameterName;", "name", "completedCount", "totalCount", "(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "isDirectProgressiveContent", ImagesContract.URL, "contentType", "contentLength", "downloadProgressiveToStream", "videoUrl", "Lkotlin/Function3;", "percent", "downloadedMb", "totalMb", "analyzeMasterManifest", "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;", "normalizeResolutionHeight", "width", "height", "extractResolutionFromUrl", "(Ljava/lang/String;)Ljava/lang/Integer;", "inferHeightFromBandwidth", "bw", "defaultBitrateForHeight", "formatQualityLabel", "normalizeAudioLanguageAndName", "Lkotlin/Pair;", "rawLang", "rawName", FirebaseAnalytics.Param.INDEX, "downloadAndSaveAllSubtitles", "hlsSubtitleTracks", "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;", "externalSubtitles", "baseName", "refineSubtitleLanguageAndLabel", "rawBytes", "", "rawLabel", "existing", "Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;", "savePrimarySubtitleFile", "subtitleContent", "formatSpeed", "bytesPerSec", "openOutputTarget", "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;", "parseInitSegmentUrl", FirebaseAnalytics.Param.CONTENT, "parseMediaSegments", "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;", "parseEncryptionInfo", "Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;", "decryptSegment", "encrypted", "enc", "seqNumber", "ByteBufferAllocate16", "seq", "hexStringToByteArray", CmcdData.STREAMING_FORMAT_SS, "resolveAbsoluteUrl", "baseUrl", "relativeOrAbsolute", "fetchResponse", "Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;", "maxRetries", "fetchText", "fetchBytes", "buildRequest", "Lokhttp3/Request;", "CachedManifestAnalysis", "HttpResponseText", "VideoQualityOption", "AudioTrackOption", "SubtitleTrackOption", "HlsManifestAnalysis", "HlsSegment", "WrittenSegmentRecord", "PlaylistDownloadResult", "DownloadedAudioTrackResult", "SavedSubtitleMeta", "OutputTarget", "HlsEncryption", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class HlsVideoDownloader {
    private static final int CONCURRENT_AUDIO_WORKERS = 4;
    private static final int CONCURRENT_SINGLE_STREAM_WORKERS = 16;
    private static final int CONCURRENT_VIDEO_WORKERS = 12;
    private static final int MAX_WINDOW_SEGMENTS = 24;
    private static final String TAG = "HlsVideoDownloader";
    public static final HlsVideoDownloader INSTANCE = new HlsVideoDownloader();
    private static final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
    private static final AtomicInteger notificationIdGen = new AtomicInteger(1000);
    private static final ConcurrentHashMap<String, Job> activeJobs = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Boolean> cancellationFlags = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, CachedManifestAnalysis> manifestAnalysisCache = new ConcurrentHashMap<>();

    /* JADX INFO: renamed from: httpClient$delegate, reason: from kotlin metadata */
    private static final Lazy httpClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.HlsVideoDownloader$$ExternalSyntheticLambda2
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return HlsVideoDownloader.httpClient_delegate$lambda$0();
        }
    });
    public static final int $stable = 8;

    /* JADX INFO: renamed from: com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$1, reason: invalid class name */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader", f = "HlsVideoDownloader.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {735}, m = "downloadPlaylistToStream", n = {"playlistUrl", "headers", "outStream", TvContractCompat.ProgramColumns.COLUMN_TITLE, "bytesCounter", "onProgress", "cached", "playlistContent", "effectivePlaylistUrl", "segments", "initSegmentUrl", "encryptionInfo", "currentOffset", "bufferMap", "nextFetchIndex", "nextWriteIndex", "writtenRecords", "workerCount", "total", "initLength"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "I$0", "I$1", "J$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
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
            return HlsVideoDownloader.this.downloadPlaylistToStream(null, null, null, null, 0, null, null, this);
        }
    }

    private final long defaultBitrateForHeight(int height) {
        if (height >= 2160) {
            return 6000000L;
        }
        if (height >= 1440) {
            return 3800000L;
        }
        if (height >= 1080) {
            return 2200000L;
        }
        if (height >= 720) {
            return 1150000L;
        }
        return height >= 480 ? 620000L : 380000L;
    }

    private final int inferHeightFromBandwidth(long bw) {
        if (bw >= 2200000) {
            return 1080;
        }
        if (bw >= PeriodicWorkRequest.MIN_PERIODIC_INTERVAL_MILLIS) {
            return 720;
        }
        if (bw >= 450000) {
            return WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND;
        }
        return bw > 0 ? 360 : 720;
    }

    private HlsVideoDownloader() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0007HÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;", "", "timestamp", "", "analysis", "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;", "rawContent", "", "finalUrl", "<init>", "(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V", "getTimestamp", "()J", "getAnalysis", "()Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;", "getRawContent", "()Ljava/lang/String;", "getFinalUrl", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class CachedManifestAnalysis {
        private final HlsManifestAnalysis analysis;
        private final String finalUrl;
        private final String rawContent;
        private final long timestamp;

        public static /* synthetic */ CachedManifestAnalysis copy$default(CachedManifestAnalysis cachedManifestAnalysis, long j, HlsManifestAnalysis hlsManifestAnalysis, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                j = cachedManifestAnalysis.timestamp;
            }
            long j2 = j;
            if ((i & 2) != 0) {
                hlsManifestAnalysis = cachedManifestAnalysis.analysis;
            }
            HlsManifestAnalysis hlsManifestAnalysis2 = hlsManifestAnalysis;
            if ((i & 4) != 0) {
                str = cachedManifestAnalysis.rawContent;
            }
            String str3 = str;
            if ((i & 8) != 0) {
                str2 = cachedManifestAnalysis.finalUrl;
            }
            return cachedManifestAnalysis.copy(j2, hlsManifestAnalysis2, str3, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getTimestamp() {
            return this.timestamp;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final HlsManifestAnalysis getAnalysis() {
            return this.analysis;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getRawContent() {
            return this.rawContent;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getFinalUrl() {
            return this.finalUrl;
        }

        public final CachedManifestAnalysis copy(long timestamp, HlsManifestAnalysis analysis, String rawContent, String finalUrl) {
            Intrinsics.checkNotNullParameter(analysis, "analysis");
            Intrinsics.checkNotNullParameter(rawContent, "rawContent");
            Intrinsics.checkNotNullParameter(finalUrl, "finalUrl");
            return new CachedManifestAnalysis(timestamp, analysis, rawContent, finalUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CachedManifestAnalysis)) {
                return false;
            }
            CachedManifestAnalysis cachedManifestAnalysis = (CachedManifestAnalysis) other;
            return this.timestamp == cachedManifestAnalysis.timestamp && Intrinsics.areEqual(this.analysis, cachedManifestAnalysis.analysis) && Intrinsics.areEqual(this.rawContent, cachedManifestAnalysis.rawContent) && Intrinsics.areEqual(this.finalUrl, cachedManifestAnalysis.finalUrl);
        }

        public int hashCode() {
            return (((((Long.hashCode(this.timestamp) * 31) + this.analysis.hashCode()) * 31) + this.rawContent.hashCode()) * 31) + this.finalUrl.hashCode();
        }

        public String toString() {
            return "CachedManifestAnalysis(timestamp=" + this.timestamp + ", analysis=" + this.analysis + ", rawContent=" + this.rawContent + ", finalUrl=" + this.finalUrl + ")";
        }

        public CachedManifestAnalysis(long j, HlsManifestAnalysis analysis, String rawContent, String finalUrl) {
            Intrinsics.checkNotNullParameter(analysis, "analysis");
            Intrinsics.checkNotNullParameter(rawContent, "rawContent");
            Intrinsics.checkNotNullParameter(finalUrl, "finalUrl");
            this.timestamp = j;
            this.analysis = analysis;
            this.rawContent = rawContent;
            this.finalUrl = finalUrl;
        }

        public final long getTimestamp() {
            return this.timestamp;
        }

        public final HlsManifestAnalysis getAnalysis() {
            return this.analysis;
        }

        public final String getRawContent() {
            return this.rawContent;
        }

        public final String getFinalUrl() {
            return this.finalUrl;
        }
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0014\u001a\u00020\bHÆ\u0003J1\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00062\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$HttpResponseText;", "", "body", "", "finalUrl", "isProgressive", "", "contentLength", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;ZJ)V", "getBody", "()Ljava/lang/String;", "getFinalUrl", "()Z", "getContentLength", "()J", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class HttpResponseText {
        private final String body;
        private final long contentLength;
        private final String finalUrl;
        private final boolean isProgressive;

        public static /* synthetic */ HttpResponseText copy$default(HttpResponseText httpResponseText, String str, String str2, boolean z, long j, int i, Object obj) {
            if ((i & 1) != 0) {
                str = httpResponseText.body;
            }
            if ((i & 2) != 0) {
                str2 = httpResponseText.finalUrl;
            }
            if ((i & 4) != 0) {
                z = httpResponseText.isProgressive;
            }
            if ((i & 8) != 0) {
                j = httpResponseText.contentLength;
            }
            boolean z2 = z;
            return httpResponseText.copy(str, str2, z2, j);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getBody() {
            return this.body;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getFinalUrl() {
            return this.finalUrl;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getIsProgressive() {
            return this.isProgressive;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getContentLength() {
            return this.contentLength;
        }

        public final HttpResponseText copy(String body, String finalUrl, boolean isProgressive, long contentLength) {
            Intrinsics.checkNotNullParameter(body, "body");
            Intrinsics.checkNotNullParameter(finalUrl, "finalUrl");
            return new HttpResponseText(body, finalUrl, isProgressive, contentLength);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HttpResponseText)) {
                return false;
            }
            HttpResponseText httpResponseText = (HttpResponseText) other;
            return Intrinsics.areEqual(this.body, httpResponseText.body) && Intrinsics.areEqual(this.finalUrl, httpResponseText.finalUrl) && this.isProgressive == httpResponseText.isProgressive && this.contentLength == httpResponseText.contentLength;
        }

        public int hashCode() {
            return (((((this.body.hashCode() * 31) + this.finalUrl.hashCode()) * 31) + Boolean.hashCode(this.isProgressive)) * 31) + Long.hashCode(this.contentLength);
        }

        public String toString() {
            return "HttpResponseText(body=" + this.body + ", finalUrl=" + this.finalUrl + ", isProgressive=" + this.isProgressive + ", contentLength=" + this.contentLength + ")";
        }

        public HttpResponseText(String body, String finalUrl, boolean z, long j) {
            Intrinsics.checkNotNullParameter(body, "body");
            Intrinsics.checkNotNullParameter(finalUrl, "finalUrl");
            this.body = body;
            this.finalUrl = finalUrl;
            this.isProgressive = z;
            this.contentLength = j;
        }

        public /* synthetic */ HttpResponseText(String str, String str2, boolean z, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? false : z, (i & 8) != 0 ? -1L : j);
        }

        public final String getBody() {
            return this.body;
        }

        public final String getFinalUrl() {
            return this.finalUrl;
        }

        public final boolean isProgressive() {
            return this.isProgressive;
        }

        public final long getContentLength() {
            return this.contentLength;
        }
    }

    private final OkHttpClient getHttpClient() {
        return (OkHttpClient) httpClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final OkHttpClient httpClient_delegate$lambda$0() {
        Dispatcher dispatcher = new Dispatcher();
        dispatcher.setMaxRequests(64);
        dispatcher.setMaxRequestsPerHost(24);
        return AppHttpSecurityKt.newAppOkHttpBuilder().dispatcher(dispatcher).connectionPool(new ConnectionPool(24, 60L, TimeUnit.SECONDS)).connectTimeout(20L, TimeUnit.SECONDS).readTimeout(45L, TimeUnit.SECONDS).writeTimeout(30L, TimeUnit.SECONDS).followRedirects(true).followSslRedirects(true).addInterceptor(new ObfuscatedPngHlsInterceptor()).addInterceptor(new CronetBridgeInterceptor(null, 1, 0 == true ? 1 : 0)).build();
    }

    public final void cancel(String title) {
        Intrinsics.checkNotNullParameter(title, "title");
        cancellationFlags.put(title, true);
        ConcurrentHashMap<String, Job> concurrentHashMap = activeJobs;
        Job job = concurrentHashMap.get(title);
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        concurrentHashMap.remove(title);
        Log.i(TAG, "🛑 İndirme iptal edildi: " + title);
    }

    public final boolean isDownloading(String title) {
        Intrinsics.checkNotNullParameter(title, "title");
        Job job = activeJobs.get(title);
        return job != null && job.isActive();
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\f\u001a\u00020\u0005¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001d\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0005HÆ\u0003J]\u0010\"\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\f\u001a\u00020\u0005HÆ\u0001J\u0013\u0010#\u001a\u00020$2\b\u0010%\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010&\u001a\u00020\u0005HÖ\u0001J\t\u0010'\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0010R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0010R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0010R\u0011\u0010\f\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012¨\u0006("}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;", "", Constants.ScionAnalytics.PARAM_LABEL, "", "height", "", "bandwidth", "", "codecs", "playlistUrl", "audioGroup", "subtitleGroup", "estimatedSizeMb", "<init>", "(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V", "getLabel", "()Ljava/lang/String;", "getHeight", "()I", "getBandwidth", "()J", "getCodecs", "getPlaylistUrl", "getAudioGroup", "getSubtitleGroup", "getEstimatedSizeMb", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class VideoQualityOption {
        public static final int $stable = 0;
        private final String audioGroup;
        private final long bandwidth;
        private final String codecs;
        private final int estimatedSizeMb;
        private final int height;
        private final String label;
        private final String playlistUrl;
        private final String subtitleGroup;

        public static /* synthetic */ VideoQualityOption copy$default(VideoQualityOption videoQualityOption, String str, int i, long j, String str2, String str3, String str4, String str5, int i2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                str = videoQualityOption.label;
            }
            if ((i3 & 2) != 0) {
                i = videoQualityOption.height;
            }
            if ((i3 & 4) != 0) {
                j = videoQualityOption.bandwidth;
            }
            if ((i3 & 8) != 0) {
                str2 = videoQualityOption.codecs;
            }
            if ((i3 & 16) != 0) {
                str3 = videoQualityOption.playlistUrl;
            }
            if ((i3 & 32) != 0) {
                str4 = videoQualityOption.audioGroup;
            }
            if ((i3 & 64) != 0) {
                str5 = videoQualityOption.subtitleGroup;
            }
            if ((i3 & 128) != 0) {
                i2 = videoQualityOption.estimatedSizeMb;
            }
            int i4 = i2;
            String str6 = str4;
            String str7 = str2;
            long j2 = j;
            return videoQualityOption.copy(str, i, j2, str7, str3, str6, str5, i4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getHeight() {
            return this.height;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getBandwidth() {
            return this.bandwidth;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCodecs() {
            return this.codecs;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getPlaylistUrl() {
            return this.playlistUrl;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getAudioGroup() {
            return this.audioGroup;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final String getSubtitleGroup() {
            return this.subtitleGroup;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final int getEstimatedSizeMb() {
            return this.estimatedSizeMb;
        }

        public final VideoQualityOption copy(String label, int height, long bandwidth, String codecs, String playlistUrl, String audioGroup, String subtitleGroup, int estimatedSizeMb) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(codecs, "codecs");
            Intrinsics.checkNotNullParameter(playlistUrl, "playlistUrl");
            return new VideoQualityOption(label, height, bandwidth, codecs, playlistUrl, audioGroup, subtitleGroup, estimatedSizeMb);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof VideoQualityOption)) {
                return false;
            }
            VideoQualityOption videoQualityOption = (VideoQualityOption) other;
            return Intrinsics.areEqual(this.label, videoQualityOption.label) && this.height == videoQualityOption.height && this.bandwidth == videoQualityOption.bandwidth && Intrinsics.areEqual(this.codecs, videoQualityOption.codecs) && Intrinsics.areEqual(this.playlistUrl, videoQualityOption.playlistUrl) && Intrinsics.areEqual(this.audioGroup, videoQualityOption.audioGroup) && Intrinsics.areEqual(this.subtitleGroup, videoQualityOption.subtitleGroup) && this.estimatedSizeMb == videoQualityOption.estimatedSizeMb;
        }

        public int hashCode() {
            int iHashCode = ((((((((this.label.hashCode() * 31) + Integer.hashCode(this.height)) * 31) + Long.hashCode(this.bandwidth)) * 31) + this.codecs.hashCode()) * 31) + this.playlistUrl.hashCode()) * 31;
            String str = this.audioGroup;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.subtitleGroup;
            return ((iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31) + Integer.hashCode(this.estimatedSizeMb);
        }

        public String toString() {
            return "VideoQualityOption(label=" + this.label + ", height=" + this.height + ", bandwidth=" + this.bandwidth + ", codecs=" + this.codecs + ", playlistUrl=" + this.playlistUrl + ", audioGroup=" + this.audioGroup + ", subtitleGroup=" + this.subtitleGroup + ", estimatedSizeMb=" + this.estimatedSizeMb + ")";
        }

        public VideoQualityOption(String label, int i, long j, String codecs, String playlistUrl, String str, String str2, int i2) {
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(codecs, "codecs");
            Intrinsics.checkNotNullParameter(playlistUrl, "playlistUrl");
            this.label = label;
            this.height = i;
            this.bandwidth = j;
            this.codecs = codecs;
            this.playlistUrl = playlistUrl;
            this.audioGroup = str;
            this.subtitleGroup = str2;
            this.estimatedSizeMb = i2;
        }

        public final String getLabel() {
            return this.label;
        }

        public final int getHeight() {
            return this.height;
        }

        public final long getBandwidth() {
            return this.bandwidth;
        }

        public final String getCodecs() {
            return this.codecs;
        }

        public final String getPlaylistUrl() {
            return this.playlistUrl;
        }

        public final String getAudioGroup() {
            return this.audioGroup;
        }

        public final String getSubtitleGroup() {
            return this.subtitleGroup;
        }

        public final int getEstimatedSizeMb() {
            return this.estimatedSizeMb;
        }
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0003¢\u0006\u0004\b\t\u0010\nJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J=\u0010\u0016\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00072\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u000fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\f¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;", "", "groupId", "", "name", TranslationsController.RuntimeTranslation.LANGUAGE, "isDefault", "", ImagesContract.URL, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V", "getGroupId", "()Ljava/lang/String;", "getName", "getLanguage", "()Z", "getUrl", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AudioTrackOption {
        public static final int $stable = 0;
        private final String groupId;
        private final boolean isDefault;
        private final String language;
        private final String name;
        private final String url;

        public static /* synthetic */ AudioTrackOption copy$default(AudioTrackOption audioTrackOption, String str, String str2, String str3, boolean z, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = audioTrackOption.groupId;
            }
            if ((i & 2) != 0) {
                str2 = audioTrackOption.name;
            }
            if ((i & 4) != 0) {
                str3 = audioTrackOption.language;
            }
            if ((i & 8) != 0) {
                z = audioTrackOption.isDefault;
            }
            if ((i & 16) != 0) {
                str4 = audioTrackOption.url;
            }
            String str5 = str4;
            String str6 = str3;
            return audioTrackOption.copy(str, str2, str6, z, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getGroupId() {
            return this.groupId;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getIsDefault() {
            return this.isDefault;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final AudioTrackOption copy(String groupId, String name, String language, boolean isDefault, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            return new AudioTrackOption(groupId, name, language, isDefault, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AudioTrackOption)) {
                return false;
            }
            AudioTrackOption audioTrackOption = (AudioTrackOption) other;
            return Intrinsics.areEqual(this.groupId, audioTrackOption.groupId) && Intrinsics.areEqual(this.name, audioTrackOption.name) && Intrinsics.areEqual(this.language, audioTrackOption.language) && this.isDefault == audioTrackOption.isDefault && Intrinsics.areEqual(this.url, audioTrackOption.url);
        }

        public int hashCode() {
            String str = this.groupId;
            return ((((((((str == null ? 0 : str.hashCode()) * 31) + this.name.hashCode()) * 31) + this.language.hashCode()) * 31) + Boolean.hashCode(this.isDefault)) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "AudioTrackOption(groupId=" + this.groupId + ", name=" + this.name + ", language=" + this.language + ", isDefault=" + this.isDefault + ", url=" + this.url + ")";
        }

        public AudioTrackOption(String str, String name, String language, boolean z, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            this.groupId = str;
            this.name = name;
            this.language = language;
            this.isDefault = z;
            this.url = url;
        }

        public final String getGroupId() {
            return this.groupId;
        }

        public final String getName() {
            return this.name;
        }

        public final String getLanguage() {
            return this.language;
        }

        public final boolean isDefault() {
            return this.isDefault;
        }

        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;", "", "name", "", TranslationsController.RuntimeTranslation.LANGUAGE, ImagesContract.URL, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getName", "()Ljava/lang/String;", "getLanguage", "getUrl", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SubtitleTrackOption {
        public static final int $stable = 0;
        private final String language;
        private final String name;
        private final String url;

        public static /* synthetic */ SubtitleTrackOption copy$default(SubtitleTrackOption subtitleTrackOption, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = subtitleTrackOption.name;
            }
            if ((i & 2) != 0) {
                str2 = subtitleTrackOption.language;
            }
            if ((i & 4) != 0) {
                str3 = subtitleTrackOption.url;
            }
            return subtitleTrackOption.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        public final SubtitleTrackOption copy(String name, String language, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            return new SubtitleTrackOption(name, language, url);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SubtitleTrackOption)) {
                return false;
            }
            SubtitleTrackOption subtitleTrackOption = (SubtitleTrackOption) other;
            return Intrinsics.areEqual(this.name, subtitleTrackOption.name) && Intrinsics.areEqual(this.language, subtitleTrackOption.language) && Intrinsics.areEqual(this.url, subtitleTrackOption.url);
        }

        public int hashCode() {
            return (((this.name.hashCode() * 31) + this.language.hashCode()) * 31) + this.url.hashCode();
        }

        public String toString() {
            return "SubtitleTrackOption(name=" + this.name + ", language=" + this.language + ", url=" + this.url + ")";
        }

        public SubtitleTrackOption(String name, String language, String url) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(language, "language");
            Intrinsics.checkNotNullParameter(url, "url");
            this.name = name;
            this.language = language;
            this.url = url;
        }

        public final String getName() {
            return this.name;
        }

        public final String getLanguage() {
            return this.language;
        }

        public final String getUrl() {
            return this.url;
        }
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0015\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005\u0012\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0005\u0012\u0006\u0010\u000b\u001a\u00020\f\u0012\b\b\u0002\u0010\r\u001a\u00020\u000e¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\u000f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\b0\u0005HÆ\u0003J\u000f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\n0\u0005HÆ\u0003J\t\u0010\u001e\u001a\u00020\fHÆ\u0003J\t\u0010\u001f\u001a\u00020\u000eHÆ\u0003JW\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u00052\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u00052\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\u000eHÆ\u0001J\u0013\u0010!\u001a\u00020\u000e2\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020$HÖ\u0001J\t\u0010%\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\n0\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0014R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\r\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u0019¨\u0006&"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;", "", "masterUrl", "", "qualities", "", "Lcom/gunes/tv/HlsVideoDownloader$VideoQualityOption;", "audioTracks", "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;", "subtitleTracks", "Lcom/gunes/tv/HlsVideoDownloader$SubtitleTrackOption;", "durationSec", "", "isProgressive", "", "<init>", "(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;DZ)V", "getMasterUrl", "()Ljava/lang/String;", "getQualities", "()Ljava/util/List;", "getAudioTracks", "getSubtitleTracks", "getDurationSec", "()D", "()Z", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class HlsManifestAnalysis {
        public static final int $stable = 8;
        private final List<AudioTrackOption> audioTracks;
        private final double durationSec;
        private final boolean isProgressive;
        private final String masterUrl;
        private final List<VideoQualityOption> qualities;
        private final List<SubtitleTrackOption> subtitleTracks;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ HlsManifestAnalysis copy$default(HlsManifestAnalysis hlsManifestAnalysis, String str, List list, List list2, List list3, double d, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = hlsManifestAnalysis.masterUrl;
            }
            if ((i & 2) != 0) {
                list = hlsManifestAnalysis.qualities;
            }
            if ((i & 4) != 0) {
                list2 = hlsManifestAnalysis.audioTracks;
            }
            if ((i & 8) != 0) {
                list3 = hlsManifestAnalysis.subtitleTracks;
            }
            if ((i & 16) != 0) {
                d = hlsManifestAnalysis.durationSec;
            }
            if ((i & 32) != 0) {
                z = hlsManifestAnalysis.isProgressive;
            }
            boolean z2 = z;
            double d2 = d;
            return hlsManifestAnalysis.copy(str, list, list2, list3, d2, z2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getMasterUrl() {
            return this.masterUrl;
        }

        public final List<VideoQualityOption> component2() {
            return this.qualities;
        }

        public final List<AudioTrackOption> component3() {
            return this.audioTracks;
        }

        public final List<SubtitleTrackOption> component4() {
            return this.subtitleTracks;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final double getDurationSec() {
            return this.durationSec;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final boolean getIsProgressive() {
            return this.isProgressive;
        }

        public final HlsManifestAnalysis copy(String masterUrl, List<VideoQualityOption> qualities, List<AudioTrackOption> audioTracks, List<SubtitleTrackOption> subtitleTracks, double durationSec, boolean isProgressive) {
            Intrinsics.checkNotNullParameter(masterUrl, "masterUrl");
            Intrinsics.checkNotNullParameter(qualities, "qualities");
            Intrinsics.checkNotNullParameter(audioTracks, "audioTracks");
            Intrinsics.checkNotNullParameter(subtitleTracks, "subtitleTracks");
            return new HlsManifestAnalysis(masterUrl, qualities, audioTracks, subtitleTracks, durationSec, isProgressive);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HlsManifestAnalysis)) {
                return false;
            }
            HlsManifestAnalysis hlsManifestAnalysis = (HlsManifestAnalysis) other;
            return Intrinsics.areEqual(this.masterUrl, hlsManifestAnalysis.masterUrl) && Intrinsics.areEqual(this.qualities, hlsManifestAnalysis.qualities) && Intrinsics.areEqual(this.audioTracks, hlsManifestAnalysis.audioTracks) && Intrinsics.areEqual(this.subtitleTracks, hlsManifestAnalysis.subtitleTracks) && Double.compare(this.durationSec, hlsManifestAnalysis.durationSec) == 0 && this.isProgressive == hlsManifestAnalysis.isProgressive;
        }

        public int hashCode() {
            return (((((((((this.masterUrl.hashCode() * 31) + this.qualities.hashCode()) * 31) + this.audioTracks.hashCode()) * 31) + this.subtitleTracks.hashCode()) * 31) + Double.hashCode(this.durationSec)) * 31) + Boolean.hashCode(this.isProgressive);
        }

        public String toString() {
            return "HlsManifestAnalysis(masterUrl=" + this.masterUrl + ", qualities=" + this.qualities + ", audioTracks=" + this.audioTracks + ", subtitleTracks=" + this.subtitleTracks + ", durationSec=" + this.durationSec + ", isProgressive=" + this.isProgressive + ")";
        }

        public HlsManifestAnalysis(String masterUrl, List<VideoQualityOption> qualities, List<AudioTrackOption> audioTracks, List<SubtitleTrackOption> subtitleTracks, double d, boolean z) {
            Intrinsics.checkNotNullParameter(masterUrl, "masterUrl");
            Intrinsics.checkNotNullParameter(qualities, "qualities");
            Intrinsics.checkNotNullParameter(audioTracks, "audioTracks");
            Intrinsics.checkNotNullParameter(subtitleTracks, "subtitleTracks");
            this.masterUrl = masterUrl;
            this.qualities = qualities;
            this.audioTracks = audioTracks;
            this.subtitleTracks = subtitleTracks;
            this.durationSec = d;
            this.isProgressive = z;
        }

        public /* synthetic */ HlsManifestAnalysis(String str, List list, List list2, List list3, double d, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, list, list2, list3, d, (i & 32) != 0 ? false : z);
        }

        public final String getMasterUrl() {
            return this.masterUrl;
        }

        public final List<VideoQualityOption> getQualities() {
            return this.qualities;
        }

        public final List<AudioTrackOption> getAudioTracks() {
            return this.audioTracks;
        }

        public final List<SubtitleTrackOption> getSubtitleTracks() {
            return this.subtitleTracks;
        }

        public final double getDurationSec() {
            return this.durationSec;
        }

        public final boolean isProgressive() {
            return this.isProgressive;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0014\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0017\u001a\u00020\tHÆ\u0003J1\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u00072\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\tHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;", "", ImagesContract.URL, "", "durationSec", "", "hasDiscontinuity", "", "sequenceNumber", "", "<init>", "(Ljava/lang/String;DZI)V", "getUrl", "()Ljava/lang/String;", "getDurationSec", "()D", "getHasDiscontinuity", "()Z", "getSequenceNumber", "()I", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class HlsSegment {
        private final double durationSec;
        private final boolean hasDiscontinuity;
        private final int sequenceNumber;
        private final String url;

        public static /* synthetic */ HlsSegment copy$default(HlsSegment hlsSegment, String str, double d, boolean z, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = hlsSegment.url;
            }
            if ((i2 & 2) != 0) {
                d = hlsSegment.durationSec;
            }
            if ((i2 & 4) != 0) {
                z = hlsSegment.hasDiscontinuity;
            }
            if ((i2 & 8) != 0) {
                i = hlsSegment.sequenceNumber;
            }
            return hlsSegment.copy(str, d, z, i);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final double getDurationSec() {
            return this.durationSec;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getHasDiscontinuity() {
            return this.hasDiscontinuity;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getSequenceNumber() {
            return this.sequenceNumber;
        }

        public final HlsSegment copy(String url, double durationSec, boolean hasDiscontinuity, int sequenceNumber) {
            Intrinsics.checkNotNullParameter(url, "url");
            return new HlsSegment(url, durationSec, hasDiscontinuity, sequenceNumber);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HlsSegment)) {
                return false;
            }
            HlsSegment hlsSegment = (HlsSegment) other;
            return Intrinsics.areEqual(this.url, hlsSegment.url) && Double.compare(this.durationSec, hlsSegment.durationSec) == 0 && this.hasDiscontinuity == hlsSegment.hasDiscontinuity && this.sequenceNumber == hlsSegment.sequenceNumber;
        }

        public int hashCode() {
            return (((((this.url.hashCode() * 31) + Double.hashCode(this.durationSec)) * 31) + Boolean.hashCode(this.hasDiscontinuity)) * 31) + Integer.hashCode(this.sequenceNumber);
        }

        public String toString() {
            return "HlsSegment(url=" + this.url + ", durationSec=" + this.durationSec + ", hasDiscontinuity=" + this.hasDiscontinuity + ", sequenceNumber=" + this.sequenceNumber + ")";
        }

        public HlsSegment(String url, double d, boolean z, int i) {
            Intrinsics.checkNotNullParameter(url, "url");
            this.url = url;
            this.durationSec = d;
            this.hasDiscontinuity = z;
            this.sequenceNumber = i;
        }

        public final String getUrl() {
            return this.url;
        }

        public final double getDurationSec() {
            return this.durationSec;
        }

        public final boolean getHasDiscontinuity() {
            return this.hasDiscontinuity;
        }

        public final int getSequenceNumber() {
            return this.sequenceNumber;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0015\u001a\u00020\bHÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0017\u001a\u00020\b2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;", "", TypedValues.CycleType.S_WAVE_OFFSET, "", SessionDescription.ATTR_LENGTH, "durationSec", "", "hasDiscontinuity", "", "<init>", "(JJDZ)V", "getOffset", "()J", "getLength", "getDurationSec", "()D", "getHasDiscontinuity", "()Z", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class WrittenSegmentRecord {
        private final double durationSec;
        private final boolean hasDiscontinuity;
        private final long length;
        private final long offset;

        public static /* synthetic */ WrittenSegmentRecord copy$default(WrittenSegmentRecord writtenSegmentRecord, long j, long j2, double d, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                j = writtenSegmentRecord.offset;
            }
            long j3 = j;
            if ((i & 2) != 0) {
                j2 = writtenSegmentRecord.length;
            }
            long j4 = j2;
            if ((i & 4) != 0) {
                d = writtenSegmentRecord.durationSec;
            }
            double d2 = d;
            if ((i & 8) != 0) {
                z = writtenSegmentRecord.hasDiscontinuity;
            }
            return writtenSegmentRecord.copy(j3, j4, d2, z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getOffset() {
            return this.offset;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getLength() {
            return this.length;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final double getDurationSec() {
            return this.durationSec;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getHasDiscontinuity() {
            return this.hasDiscontinuity;
        }

        public final WrittenSegmentRecord copy(long offset, long length, double durationSec, boolean hasDiscontinuity) {
            return new WrittenSegmentRecord(offset, length, durationSec, hasDiscontinuity);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof WrittenSegmentRecord)) {
                return false;
            }
            WrittenSegmentRecord writtenSegmentRecord = (WrittenSegmentRecord) other;
            return this.offset == writtenSegmentRecord.offset && this.length == writtenSegmentRecord.length && Double.compare(this.durationSec, writtenSegmentRecord.durationSec) == 0 && this.hasDiscontinuity == writtenSegmentRecord.hasDiscontinuity;
        }

        public int hashCode() {
            return (((((Long.hashCode(this.offset) * 31) + Long.hashCode(this.length)) * 31) + Double.hashCode(this.durationSec)) * 31) + Boolean.hashCode(this.hasDiscontinuity);
        }

        public String toString() {
            return "WrittenSegmentRecord(offset=" + this.offset + ", length=" + this.length + ", durationSec=" + this.durationSec + ", hasDiscontinuity=" + this.hasDiscontinuity + ")";
        }

        public WrittenSegmentRecord(long j, long j2, double d, boolean z) {
            this.offset = j;
            this.length = j2;
            this.durationSec = d;
            this.hasDiscontinuity = z;
        }

        public final long getOffset() {
            return this.offset;
        }

        public final long getLength() {
            return this.length;
        }

        public final double getDurationSec() {
            return this.durationSec;
        }

        public final boolean getHasDiscontinuity() {
            return this.hasDiscontinuity;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\b\u001a\u00020\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J7\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\b\b\u0002\u0010\b\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\f¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;", "", "initOffset", "", "initLength", "segments", "", "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;", "totalBytesWritten", "<init>", "(JJLjava/util/List;J)V", "getInitOffset", "()J", "getInitLength", "getSegments", "()Ljava/util/List;", "getTotalBytesWritten", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class PlaylistDownloadResult {
        private final long initLength;
        private final long initOffset;
        private final List<WrittenSegmentRecord> segments;
        private final long totalBytesWritten;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ PlaylistDownloadResult copy$default(PlaylistDownloadResult playlistDownloadResult, long j, long j2, List list, long j3, int i, Object obj) {
            if ((i & 1) != 0) {
                j = playlistDownloadResult.initOffset;
            }
            long j4 = j;
            if ((i & 2) != 0) {
                j2 = playlistDownloadResult.initLength;
            }
            long j5 = j2;
            if ((i & 4) != 0) {
                list = playlistDownloadResult.segments;
            }
            List list2 = list;
            if ((i & 8) != 0) {
                j3 = playlistDownloadResult.totalBytesWritten;
            }
            return playlistDownloadResult.copy(j4, j5, list2, j3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getInitOffset() {
            return this.initOffset;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getInitLength() {
            return this.initLength;
        }

        public final List<WrittenSegmentRecord> component3() {
            return this.segments;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final long getTotalBytesWritten() {
            return this.totalBytesWritten;
        }

        public final PlaylistDownloadResult copy(long initOffset, long initLength, List<WrittenSegmentRecord> segments, long totalBytesWritten) {
            Intrinsics.checkNotNullParameter(segments, "segments");
            return new PlaylistDownloadResult(initOffset, initLength, segments, totalBytesWritten);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof PlaylistDownloadResult)) {
                return false;
            }
            PlaylistDownloadResult playlistDownloadResult = (PlaylistDownloadResult) other;
            return this.initOffset == playlistDownloadResult.initOffset && this.initLength == playlistDownloadResult.initLength && Intrinsics.areEqual(this.segments, playlistDownloadResult.segments) && this.totalBytesWritten == playlistDownloadResult.totalBytesWritten;
        }

        public int hashCode() {
            return (((((Long.hashCode(this.initOffset) * 31) + Long.hashCode(this.initLength)) * 31) + this.segments.hashCode()) * 31) + Long.hashCode(this.totalBytesWritten);
        }

        public String toString() {
            return "PlaylistDownloadResult(initOffset=" + this.initOffset + ", initLength=" + this.initLength + ", segments=" + this.segments + ", totalBytesWritten=" + this.totalBytesWritten + ")";
        }

        public PlaylistDownloadResult(long j, long j2, List<WrittenSegmentRecord> segments, long j3) {
            Intrinsics.checkNotNullParameter(segments, "segments");
            this.initOffset = j;
            this.initLength = j2;
            this.segments = segments;
            this.totalBytesWritten = j3;
        }

        public final long getInitOffset() {
            return this.initOffset;
        }

        public final long getInitLength() {
            return this.initLength;
        }

        public final List<WrittenSegmentRecord> getSegments() {
            return this.segments;
        }

        public final long getTotalBytesWritten() {
            return this.totalBytesWritten;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;", "", "track", "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;", "file", "Ljava/io/File;", "result", "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;", "<init>", "(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)V", "getTrack", "()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;", "getFile", "()Ljava/io/File;", "getResult", "()Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class DownloadedAudioTrackResult {
        private final File file;
        private final PlaylistDownloadResult result;
        private final AudioTrackOption track;

        public static /* synthetic */ DownloadedAudioTrackResult copy$default(DownloadedAudioTrackResult downloadedAudioTrackResult, AudioTrackOption audioTrackOption, File file, PlaylistDownloadResult playlistDownloadResult, int i, Object obj) {
            if ((i & 1) != 0) {
                audioTrackOption = downloadedAudioTrackResult.track;
            }
            if ((i & 2) != 0) {
                file = downloadedAudioTrackResult.file;
            }
            if ((i & 4) != 0) {
                playlistDownloadResult = downloadedAudioTrackResult.result;
            }
            return downloadedAudioTrackResult.copy(audioTrackOption, file, playlistDownloadResult);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final AudioTrackOption getTrack() {
            return this.track;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final File getFile() {
            return this.file;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final PlaylistDownloadResult getResult() {
            return this.result;
        }

        public final DownloadedAudioTrackResult copy(AudioTrackOption track, File file, PlaylistDownloadResult result) {
            Intrinsics.checkNotNullParameter(track, "track");
            Intrinsics.checkNotNullParameter(file, "file");
            Intrinsics.checkNotNullParameter(result, "result");
            return new DownloadedAudioTrackResult(track, file, result);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DownloadedAudioTrackResult)) {
                return false;
            }
            DownloadedAudioTrackResult downloadedAudioTrackResult = (DownloadedAudioTrackResult) other;
            return Intrinsics.areEqual(this.track, downloadedAudioTrackResult.track) && Intrinsics.areEqual(this.file, downloadedAudioTrackResult.file) && Intrinsics.areEqual(this.result, downloadedAudioTrackResult.result);
        }

        public int hashCode() {
            return (((this.track.hashCode() * 31) + this.file.hashCode()) * 31) + this.result.hashCode();
        }

        public String toString() {
            return "DownloadedAudioTrackResult(track=" + this.track + ", file=" + this.file + ", result=" + this.result + ")";
        }

        public DownloadedAudioTrackResult(AudioTrackOption track, File file, PlaylistDownloadResult result) {
            Intrinsics.checkNotNullParameter(track, "track");
            Intrinsics.checkNotNullParameter(file, "file");
            Intrinsics.checkNotNullParameter(result, "result");
            this.track = track;
            this.file = file;
            this.result = result;
        }

        public final AudioTrackOption getTrack() {
            return this.track;
        }

        public final File getFile() {
            return this.file;
        }

        public final PlaylistDownloadResult getResult() {
            return this.result;
        }
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$SavedSubtitleMeta;", "", "fileName", "", Constants.ScionAnalytics.PARAM_LABEL, TranslationsController.RuntimeTranslation.LANGUAGE, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getFileName", "()Ljava/lang/String;", "getLabel", "getLanguage", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class SavedSubtitleMeta {
        public static final int $stable = 0;
        private final String fileName;
        private final String label;
        private final String language;

        public static /* synthetic */ SavedSubtitleMeta copy$default(SavedSubtitleMeta savedSubtitleMeta, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = savedSubtitleMeta.fileName;
            }
            if ((i & 2) != 0) {
                str2 = savedSubtitleMeta.label;
            }
            if ((i & 4) != 0) {
                str3 = savedSubtitleMeta.language;
            }
            return savedSubtitleMeta.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getFileName() {
            return this.fileName;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getLabel() {
            return this.label;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getLanguage() {
            return this.language;
        }

        public final SavedSubtitleMeta copy(String fileName, String label, String language) {
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(language, "language");
            return new SavedSubtitleMeta(fileName, label, language);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof SavedSubtitleMeta)) {
                return false;
            }
            SavedSubtitleMeta savedSubtitleMeta = (SavedSubtitleMeta) other;
            return Intrinsics.areEqual(this.fileName, savedSubtitleMeta.fileName) && Intrinsics.areEqual(this.label, savedSubtitleMeta.label) && Intrinsics.areEqual(this.language, savedSubtitleMeta.language);
        }

        public int hashCode() {
            return (((this.fileName.hashCode() * 31) + this.label.hashCode()) * 31) + this.language.hashCode();
        }

        public String toString() {
            return "SavedSubtitleMeta(fileName=" + this.fileName + ", label=" + this.label + ", language=" + this.language + ")";
        }

        public SavedSubtitleMeta(String fileName, String label, String language) {
            Intrinsics.checkNotNullParameter(fileName, "fileName");
            Intrinsics.checkNotNullParameter(label, "label");
            Intrinsics.checkNotNullParameter(language, "language");
            this.fileName = fileName;
            this.label = label;
            this.language = language;
        }

        public final String getFileName() {
            return this.fileName;
        }

        public final String getLabel() {
            return this.label;
        }

        public final String getLanguage() {
            return this.language;
        }
    }

    public final void downloadHls(Context context, String title, String m3u8Url, Map<String, String> headers, String fileName, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String selectedVideoPlaylistUrl, String selectedVideoCodec, Long selectedBandwidth, String posterUrl, String selectedQualityLabel, Function0<Unit> onComplete) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(m3u8Url, "m3u8Url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        cancellationFlags.put(title, false);
        int iIncrementAndGet = notificationIdGen.incrementAndGet();
        NotificationManagerCompat notificationManagerCompatFrom = NotificationManagerCompat.from(context);
        Intrinsics.checkNotNullExpressionValue(notificationManagerCompatFrom, "from(...)");
        NotificationCompat.Builder builderAddAction = new NotificationCompat.Builder(context, VideoDownloadManager.DOWNLOAD_CHANNEL_ID).setContentTitle("İndiriliyor: " + title).setContentText("Akış manifestosu çözümleniyor...").setSmallIcon(R.drawable.ic_file_download).setOngoing(true).setOnlyAlertOnce(true).setProgress(100, 0, true).addAction(R.drawable.ic_close, "İptal Et", HlsDownloadService.INSTANCE.createCancelPendingIntent(context, title));
        Intrinsics.checkNotNullExpressionValue(builderAddAction, "addAction(...)");
        try {
            notificationManagerCompatFrom.notify(iIncrementAndGet, builderAddAction.build());
        } catch (SecurityException e) {
            Log.w(TAG, "Bildirim izni verilmemiş olabilir: " + e.getMessage());
        }
        VideoDownloadManager.INSTANCE.updateStatus(title, new VideoDownloadManager.DownloadStatus.Connecting(title));
        activeJobs.put(title, BuildersKt__Builders_commonKt.launch$default(scope, null, null, new HlsVideoDownloader$downloadHls$job$1(context, title, selectedVideoPlaylistUrl, m3u8Url, selectedVideoCodec, selectedBandwidth, subtitles, fileName, headers, notificationManagerCompatFrom, iIncrementAndGet, onComplete, builderAddAction, selectedQualityLabel, posterUrl, null), 3, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void writeLocalOfflineHlsPackage(File offlineDir, String videoMediaUri, PlaylistDownloadResult videoResult, List<DownloadedAudioTrackResult> downloadedAudios, String videoCodec, long bandwidth) {
        int i;
        int iIntValue;
        if (!offlineDir.exists()) {
            offlineDir.mkdirs();
        }
        FilesKt.writeText(new File(offlineDir, "video.m3u8"), buildByteRangeMediaPlaylist(videoMediaUri, videoResult), Charsets.UTF_8);
        boolean zIsEmpty = downloadedAudios.isEmpty();
        List<DownloadedAudioTrackResult> list = downloadedAudios;
        int i2 = 0;
        for (DownloadedAudioTrackResult downloadedAudioTrackResult : list) {
            int i3 = i2 + 1;
            File file = new File(offlineDir, "audio_" + i2 + ".m3u8");
            String string = Uri.fromFile(downloadedAudioTrackResult.getFile()).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            FilesKt.writeText(file, buildByteRangeMediaPlaylist(string, downloadedAudioTrackResult.getResult()), Charsets.UTF_8);
            i2 = i3;
        }
        String str = !StringsKt.isBlank(videoCodec) ? videoCodec : null;
        if (str == null) {
            str = "avc1.64001f,mp4a.40.2";
        }
        if (!zIsEmpty) {
            String str2 = str;
            if (!StringsKt.contains((CharSequence) str2, (CharSequence) "mp4a", true) && !StringsKt.contains((CharSequence) str2, (CharSequence) "ac-3", true) && !StringsKt.contains((CharSequence) str2, (CharSequence) "ec-3", true)) {
                str = str + ",mp4a.40.2";
            }
        }
        Long lValueOf = Long.valueOf(bandwidth);
        if (lValueOf.longValue() <= 0) {
            lValueOf = null;
        }
        long jLongValue = lValueOf != null ? lValueOf.longValue() : 2500000L;
        StringBuilder sb = new StringBuilder("#EXTM3U\n#EXT-X-VERSION:4\n#EXT-X-INDEPENDENT-SEGMENTS\n");
        if (zIsEmpty) {
            sb.append("#EXT-X-STREAM-INF:BANDWIDTH=" + jLongValue + ",CODECS=\"" + str + "\"\n");
        } else {
            Iterator<DownloadedAudioTrackResult> it = downloadedAudios.iterator();
            int i4 = 0;
            while (true) {
                i = -1;
                if (!it.hasNext()) {
                    i4 = -1;
                    break;
                } else if (Intrinsics.areEqual(it.next().getTrack().getLanguage(), "tr")) {
                    break;
                } else {
                    i4++;
                }
            }
            Integer numValueOf = Integer.valueOf(i4);
            if (numValueOf.intValue() < 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                iIntValue = numValueOf.intValue();
            } else {
                Iterator<DownloadedAudioTrackResult> it2 = downloadedAudios.iterator();
                int i5 = 0;
                while (it2.hasNext()) {
                    if (it2.next().getTrack().isDefault()) {
                        i = i5;
                        break;
                    }
                    i5++;
                }
                Integer numValueOf2 = Integer.valueOf(i);
                Integer num = numValueOf2.intValue() >= 0 ? numValueOf2 : null;
                iIntValue = num != null ? num.intValue() : 0;
            }
            int i6 = 0;
            for (DownloadedAudioTrackResult downloadedAudioTrackResult2 : list) {
                int i7 = i6 + 1;
                String strReplace$default = StringsKt.replace$default(downloadedAudioTrackResult2.getTrack().getName(), "\"", "'", false, 4, (Object) null);
                String strReplace$default2 = StringsKt.replace$default(downloadedAudioTrackResult2.getTrack().getLanguage(), "\"", "", false, 4, (Object) null);
                if (StringsKt.isBlank(strReplace$default2)) {
                    strReplace$default2 = "und";
                }
                sb.append("#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"audio\",NAME=\"" + strReplace$default + "\",LANGUAGE=\"" + strReplace$default2 + "\",DEFAULT=" + (i6 == iIntValue ? "YES" : "NO") + ",AUTOSELECT=YES,URI=\"audio_" + i6 + ".m3u8\"\n");
                i6 = i7;
                iIntValue = iIntValue;
            }
            sb.append("#EXT-X-STREAM-INF:BANDWIDTH=" + jLongValue + ",CODECS=\"" + str + "\",AUDIO=\"audio\"\n");
        }
        sb.append("video.m3u8\n");
        File file2 = new File(offlineDir, "master.m3u8");
        String string2 = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
        FilesKt.writeText(file2, string2, Charsets.UTF_8);
        Log.i(TAG, "⚡ Yerel #EXT-X-BYTERANGE HLS paketi oluşturuldu: " + file2.getAbsolutePath() + " (Ses Dili Sayısı: " + downloadedAudios.size() + ")");
    }

    private final String buildByteRangeMediaPlaylist(String mediaUri, PlaylistDownloadResult result) {
        Double dValueOf;
        Iterator<T> it = result.getSegments().iterator();
        if (it.hasNext()) {
            double durationSec = ((WrittenSegmentRecord) it.next()).getDurationSec();
            while (it.hasNext()) {
                durationSec = Math.max(durationSec, ((WrittenSegmentRecord) it.next()).getDurationSec());
            }
            dValueOf = Double.valueOf(durationSec);
        } else {
            dValueOf = null;
        }
        int iCoerceAtLeast = RangesKt.coerceAtLeast((int) Math.ceil(dValueOf != null ? dValueOf.doubleValue() : 10.0d), 1);
        StringBuilder sb = new StringBuilder((result.getSegments().size() * 96) + 256);
        sb.append("#EXTM3U\n#EXT-X-VERSION:4\n");
        sb.append("#EXT-X-TARGETDURATION:" + iCoerceAtLeast + "\n");
        sb.append("#EXT-X-MEDIA-SEQUENCE:0\n#EXT-X-PLAYLIST-TYPE:VOD\n#EXT-X-INDEPENDENT-SEGMENTS\n");
        if (result.getInitLength() > 0) {
            sb.append("#EXT-X-MAP:URI=\"" + mediaUri + "\",BYTERANGE=\"" + result.getInitLength() + "@" + result.getInitOffset() + "\"\n");
        }
        for (WrittenSegmentRecord writtenSegmentRecord : result.getSegments()) {
            if (writtenSegmentRecord.getHasDiscontinuity()) {
                sb.append("#EXT-X-DISCONTINUITY\n");
            }
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "#EXTINF:%.6f,\n", Arrays.copyOf(new Object[]{Double.valueOf(writtenSegmentRecord.getDurationSec())}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            sb.append(str);
            sb.append("#EXT-X-BYTERANGE:" + writtenSegmentRecord.getLength() + "@" + writtenSegmentRecord.getOffset() + "\n");
            sb.append(mediaUri);
            sb.append('\n');
        }
        sb.append("#EXT-X-ENDLIST\n");
        String string = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void cleanOrphanTempFiles(Context context) {
        Iterator it = CollectionsKt.listOfNotNull((Object[]) new File[]{context.getExternalCacheDir(), context.getCacheDir()}).iterator();
        while (it.hasNext()) {
            File[] fileArrListFiles = ((File) it.next()).listFiles(new FileFilter() { // from class: com.gunes.tv.HlsVideoDownloader$$ExternalSyntheticLambda1
                @Override // java.io.FileFilter
                public final boolean accept(File file) {
                    return HlsVideoDownloader.cleanOrphanTempFiles$lambda$0(file);
                }
            });
            if (fileArrListFiles != null) {
                for (File file : fileArrListFiles) {
                    try {
                        if (file.delete()) {
                            Log.d(TAG, "Temizlenen eski artık dosya: " + file.getName());
                        }
                    } catch (Exception unused) {
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean cleanOrphanTempFiles$lambda$0(File file) {
        String name = file.getName();
        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
        if (StringsKt.startsWith$default(name, "dl_", false, 2, (Object) null)) {
            return true;
        }
        String name2 = file.getName();
        Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
        return StringsKt.startsWith$default(name2, "temp_", false, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public final Object downloadPlaylistToStream(String str, Map<String, String> map, OutputStream outputStream, String str2, int i, AtomicLong atomicLong, Function2<? super Integer, ? super Integer, Unit> function2, Continuation<? super PlaylistDownloadResult> continuation) throws IOException {
        AnonymousClass1 anonymousClass1;
        Pair pair;
        OutputStream outputStream2;
        AtomicLong atomicLong2;
        int i2;
        long length;
        ArrayList arrayList;
        Ref.LongRef longRef;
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
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object obj = anonymousClass2.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i3 = anonymousClass2.label;
        if (i3 == 0) {
            ResultKt.throwOnFailure(obj);
            CachedManifestAnalysis cachedManifestAnalysis = manifestAnalysisCache.get(str);
            if (cachedManifestAnalysis != null && !StringsKt.isBlank(cachedManifestAnalysis.getRawContent())) {
                Log.d(TAG, "⚡ Playlist içeriği önbellekten alındı (0ms): " + str);
                pair = new Pair(cachedManifestAnalysis.getRawContent(), cachedManifestAnalysis.getFinalUrl());
            } else {
                HttpResponseText httpResponseTextFetchResponse$default = fetchResponse$default(this, str, map, 0, 4, null);
                pair = new Pair(httpResponseTextFetchResponse$default.getBody(), httpResponseTextFetchResponse$default.getFinalUrl());
            }
            String str3 = (String) pair.component1();
            String str4 = (String) pair.component2();
            List<HlsSegment> mediaSegments = parseMediaSegments(str4, str3);
            if (mediaSegments.isEmpty()) {
                throw new IllegalStateException("Playlist içinde indirilecek parça bulunamadı: " + str4);
            }
            String initSegmentUrl = parseInitSegmentUrl(str4, str3);
            HlsEncryption encryptionInfo = parseEncryptionInfo(str4, str3, map);
            int size = mediaSegments.size();
            Ref.LongRef longRef2 = new Ref.LongRef();
            String str5 = initSegmentUrl;
            if (str5 == null || StringsKt.isBlank(str5)) {
                outputStream2 = outputStream;
                atomicLong2 = atomicLong;
                i2 = 0;
                length = 0;
            } else {
                Log.d(TAG, "📦 Init Segment (#EXT-X-MAP) indiriliyor: " + initSegmentUrl);
                i2 = 0;
                byte[] bArrFetchBytes$default = fetchBytes$default(this, initSegmentUrl, map, 0, 4, null);
                if (encryptionInfo != null) {
                    if (!(bArrFetchBytes$default.length == 0)) {
                        bArrFetchBytes$default = decryptSegment(bArrFetchBytes$default, encryptionInfo, 0);
                    }
                }
                outputStream2 = outputStream;
                outputStream2.write(bArrFetchBytes$default);
                length = bArrFetchBytes$default.length;
                longRef2.element += length;
                atomicLong2 = atomicLong;
                atomicLong2.addAndGet(length);
            }
            ConcurrentHashMap concurrentHashMap = new ConcurrentHashMap();
            AtomicInteger atomicInteger = new AtomicInteger(i2);
            AtomicInteger atomicInteger2 = new AtomicInteger(i2);
            ArrayList arrayList2 = new ArrayList(size);
            AnonymousClass2 anonymousClass3 = new AnonymousClass2(i, size, atomicInteger2, str2, concurrentHashMap, mediaSegments, outputStream2, arrayList2, longRef2, function2, atomicInteger, map, encryptionInfo, atomicLong2, null);
            anonymousClass2.L$0 = SpillingKt.nullOutSpilledVariable(str);
            anonymousClass2.L$1 = SpillingKt.nullOutSpilledVariable(map);
            anonymousClass2.L$2 = SpillingKt.nullOutSpilledVariable(outputStream);
            anonymousClass2.L$3 = SpillingKt.nullOutSpilledVariable(str2);
            anonymousClass2.L$4 = SpillingKt.nullOutSpilledVariable(atomicLong);
            anonymousClass2.L$5 = SpillingKt.nullOutSpilledVariable(function2);
            anonymousClass2.L$6 = SpillingKt.nullOutSpilledVariable(cachedManifestAnalysis);
            anonymousClass2.L$7 = SpillingKt.nullOutSpilledVariable(str3);
            anonymousClass2.L$8 = SpillingKt.nullOutSpilledVariable(str4);
            anonymousClass2.L$9 = SpillingKt.nullOutSpilledVariable(mediaSegments);
            anonymousClass2.L$10 = SpillingKt.nullOutSpilledVariable(initSegmentUrl);
            anonymousClass2.L$11 = SpillingKt.nullOutSpilledVariable(encryptionInfo);
            anonymousClass2.L$12 = longRef2;
            anonymousClass2.L$13 = SpillingKt.nullOutSpilledVariable(concurrentHashMap);
            anonymousClass2.L$14 = SpillingKt.nullOutSpilledVariable(atomicInteger);
            anonymousClass2.L$15 = SpillingKt.nullOutSpilledVariable(atomicInteger2);
            anonymousClass2.L$16 = arrayList2;
            anonymousClass2.I$0 = i;
            anonymousClass2.I$1 = size;
            anonymousClass2.J$0 = length;
            anonymousClass2.label = 1;
            if (CoroutineScopeKt.coroutineScope(anonymousClass3, anonymousClass2) == coroutine_suspended) {
                return coroutine_suspended;
            }
            arrayList = arrayList2;
            longRef = longRef2;
        } else {
            if (i3 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            length = anonymousClass2.J$0;
            int i4 = anonymousClass2.I$1;
            int i5 = anonymousClass2.I$0;
            arrayList = (ArrayList) anonymousClass2.L$16;
            longRef = (Ref.LongRef) anonymousClass2.L$12;
            ResultKt.throwOnFailure(obj);
        }
        return new PlaylistDownloadResult(0L, length, arrayList, longRef.element);
    }

    /* JADX INFO: renamed from: com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$2, reason: invalid class name */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$2", f = "HlsVideoDownloader.kt", i = {0, 0, 0, 0, 1, 1}, l = {790, 794}, m = "invokeSuspend", n = {"$this$coroutineScope", "workers", "segBytes", "currentIdx", "$this$coroutineScope", "workers"}, s = {"L$0", "L$1", "L$2", "I$0", "L$0", "L$1"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ConcurrentHashMap<Integer, byte[]> $bufferMap;
        final /* synthetic */ AtomicLong $bytesCounter;
        final /* synthetic */ Ref.LongRef $currentOffset;
        final /* synthetic */ HlsEncryption $encryptionInfo;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ AtomicInteger $nextFetchIndex;
        final /* synthetic */ AtomicInteger $nextWriteIndex;
        final /* synthetic */ Function2<Integer, Integer, Unit> $onProgress;
        final /* synthetic */ OutputStream $outStream;
        final /* synthetic */ List<HlsSegment> $segments;
        final /* synthetic */ String $title;
        final /* synthetic */ int $total;
        final /* synthetic */ int $workerCount;
        final /* synthetic */ ArrayList<WrittenSegmentRecord> $writtenRecords;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(int i, int i2, AtomicInteger atomicInteger, String str, ConcurrentHashMap<Integer, byte[]> concurrentHashMap, List<HlsSegment> list, OutputStream outputStream, ArrayList<WrittenSegmentRecord> arrayList, Ref.LongRef longRef, Function2<? super Integer, ? super Integer, Unit> function2, AtomicInteger atomicInteger2, Map<String, String> map, HlsEncryption hlsEncryption, AtomicLong atomicLong, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$workerCount = i;
            this.$total = i2;
            this.$nextWriteIndex = atomicInteger;
            this.$title = str;
            this.$bufferMap = concurrentHashMap;
            this.$segments = list;
            this.$outStream = outputStream;
            this.$writtenRecords = arrayList;
            this.$currentOffset = longRef;
            this.$onProgress = function2;
            this.$nextFetchIndex = atomicInteger2;
            this.$headers = map;
            this.$encryptionInfo = hlsEncryption;
            this.$bytesCounter = atomicLong;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$workerCount, this.$total, this.$nextWriteIndex, this.$title, this.$bufferMap, this.$segments, this.$outStream, this.$writtenRecords, this.$currentOffset, this.$onProgress, this.$nextFetchIndex, this.$headers, this.$encryptionInfo, this.$bytesCounter, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:36:0x0167, code lost:
        
            if (kotlinx.coroutines.AwaitKt.awaitAll(r3, r22) == r1) goto L37;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r23) throws java.io.IOException {
            /*
                Method dump skipped, instruction units count: 370
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HlsVideoDownloader.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    private final boolean isDirectProgressiveContent(String url, String contentType, long contentLength) {
        String lowerCase;
        if (contentType != null) {
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            lowerCase = contentType.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        } else {
            lowerCase = null;
        }
        if (lowerCase == null) {
            lowerCase = "";
        }
        String str = lowerCase;
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "mpegurl", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "x-mpegurl", false, 2, (Object) null)) {
            if ((StringsKt.startsWith$default(lowerCase, "video/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "mp2t", false, 2, (Object) null)) || contentLength > 8388608) {
                return true;
            }
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            String lowerCase2 = url.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            String strSubstringBefore$default = StringsKt.substringBefore$default(lowerCase2, '?', (String) null, 2, (Object) null);
            String str2 = strSubstringBefore$default;
            if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) ".m3u8", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "/hls/", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.txt", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "playlist.txt", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase, "text/", false, 2, (Object) null) && (StringsKt.endsWith$default(strSubstringBefore$default, ".mp4", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".mkv", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".webm", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".mov", false, 2, (Object) null) || StringsKt.endsWith$default(strSubstringBefore$default, ".avi", false, 2, (Object) null))) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void downloadProgressiveToStream(String videoUrl, Map<String, String> headers, OutputStream outStream, String title, AtomicLong bytesCounter, Function3<? super Integer, ? super Integer, ? super Integer, Unit> onProgress) throws IOException {
        int i;
        int iCoerceIn;
        Response responseExecute = getHttpClient().newCall(buildRequest(videoUrl, headers)).execute();
        try {
            Response response = responseExecute;
            if (!response.getIsSuccessful()) {
                throw new IllegalStateException("HTTP " + response.code() + ": " + videoUrl);
            }
            ResponseBody responseBodyBody = response.body();
            if (responseBodyBody == null) {
                throw new IOException("Boş video yanıtı: " + videoUrl);
            }
            long contentLength = responseBodyBody.getContentLength();
            long j = 0;
            boolean z = true;
            long j2 = 1048576;
            int i2 = 0;
            int iCoerceAtLeast = contentLength > 0 ? RangesKt.coerceAtLeast((int) (contentLength / 1048576), 1) : 0;
            byte[] bArr = new byte[65536];
            InputStream inputStreamByteStream = responseBodyBody.byteStream();
            try {
                InputStream inputStream = inputStreamByteStream;
                while (true) {
                    z = z;
                    if (Intrinsics.areEqual(cancellationFlags.get(title), Boolean.valueOf(z))) {
                        throw new CancellationException("Kullanıcı tarafından iptal edildi");
                    }
                    int i3 = inputStream.read(bArr);
                    if (i3 == -1) {
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(inputStreamByteStream, null);
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(responseExecute, null);
                        return;
                    }
                    if (i3 > 0) {
                        outStream.write(bArr, i2, i3);
                        long j3 = j2;
                        long j4 = i3;
                        j += j4;
                        bytesCounter.addAndGet(j4);
                        int i4 = (int) (j / j3);
                        if (contentLength > 0) {
                            int i5 = (int) ((99 * j) / contentLength);
                            i = 0;
                            iCoerceIn = RangesKt.coerceIn(i5, 0, 99);
                        } else {
                            i = i2;
                            iCoerceIn = i;
                        }
                        onProgress.invoke(Integer.valueOf(iCoerceIn), Integer.valueOf(i4), Integer.valueOf(iCoerceAtLeast));
                        i2 = i;
                        iCoerceAtLeast = iCoerceAtLeast;
                        j2 = j3;
                        contentLength = contentLength;
                    } else {
                        iCoerceAtLeast = iCoerceAtLeast;
                        j2 = j2;
                    }
                }
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(inputStreamByteStream, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                CloseableKt.closeFinally(responseExecute, th3);
                throw th4;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:135:0x038c  */
    /* JADX WARN: Code duplicated, block: B:147:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:148:0x03c0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:149:0x03c2  */
    /* JADX WARN: Code duplicated, block: B:150:0x03c4  */
    /* JADX WARN: Code duplicated, block: B:152:0x03cd  */
    /* JADX WARN: Code duplicated, block: B:153:0x03df  */
    /* JADX WARN: Code duplicated, block: B:156:0x03ec  */
    /* JADX WARN: Code duplicated, block: B:157:0x03ef A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:158:0x03f1  */
    /* JADX WARN: Code duplicated, block: B:159:0x03f4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:160:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:161:0x03fa  */
    /* JADX WARN: Code duplicated, block: B:197:0x04e3  */
    /* JADX WARN: Code duplicated, block: B:199:0x04e6  */
    /* JADX WARN: Code duplicated, block: B:205:0x050b  */
    /* JADX WARN: Code duplicated, block: B:211:0x052f  */
    /* JADX WARN: Code duplicated, block: B:215:0x055b  */
    /* JADX WARN: Code duplicated, block: B:217:0x0574 A[LOOP:5: B:213:0x0555->B:217:0x0574, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:225:0x0593  */
    /* JADX WARN: Code duplicated, block: B:227:0x0599  */
    /* JADX WARN: Code duplicated, block: B:229:0x05aa  */
    /* JADX WARN: Code duplicated, block: B:230:0x05af  */
    /* JADX WARN: Code duplicated, block: B:233:0x05c1  */
    /* JADX WARN: Code duplicated, block: B:234:0x05c6  */
    /* JADX WARN: Code duplicated, block: B:236:0x05cc  */
    /* JADX WARN: Code duplicated, block: B:238:0x05cf  */
    /* JADX WARN: Code duplicated, block: B:240:0x05e0  */
    /* JADX WARN: Code duplicated, block: B:241:0x05e5  */
    /* JADX WARN: Code duplicated, block: B:242:0x05e8  */
    /* JADX WARN: Code duplicated, block: B:244:0x05ee  */
    /* JADX WARN: Code duplicated, block: B:245:0x05f3  */
    /* JADX WARN: Code duplicated, block: B:249:0x0603  */
    /* JADX WARN: Code duplicated, block: B:251:0x0618  */
    /* JADX WARN: Code duplicated, block: B:398:0x0585 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:399:0x0577 A[SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:161:0x03fa, please report this as an issue */
    public final HlsManifestAnalysis analyzeMasterManifest(String url, Map<String, String> headers) {
        String str;
        String str2;
        String str3;
        Object objM11376constructorimpl;
        Object next;
        String str4;
        int i;
        int i2;
        long j;
        long jLongValue;
        MatchResult matchResultFind$default;
        String str5;
        String str6;
        MatchResult matchResultFind$default2;
        String str7;
        MatchResult matchResultFind$default3;
        String str8;
        MatchResult matchResultFind$default4;
        MatchResult matchResultFind$default5;
        int i3;
        MatchResult matchResult;
        int i4;
        String string;
        String strResolveAbsoluteUrl;
        Integer numExtractResolutionFromUrl;
        int iInferHeightFromBandwidth;
        Integer intOrNull;
        int i5;
        String str9;
        Integer intOrNull2;
        int iIntValue;
        Integer intOrNull3;
        int iIntValue2;
        List<String> groupValues;
        List<String> groupValues2;
        List<String> groupValues3;
        List<String> groupValues4;
        String str10;
        List<String> groupValues5;
        String str11;
        boolean z;
        String str12;
        String str13;
        boolean z2;
        String lowerCase;
        String str14;
        List<String> groupValues6;
        List<String> groupValues7;
        List<String> groupValues8;
        List<String> groupValues9;
        List<String> groupValues10;
        List<String> groupValues11;
        List<String> groupValues12;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(headers, "headers");
        ConcurrentHashMap<String, CachedManifestAnalysis> concurrentHashMap = manifestAnalysisCache;
        CachedManifestAnalysis cachedManifestAnalysis = concurrentHashMap.get(url);
        if (cachedManifestAnalysis != null && System.currentTimeMillis() - cachedManifestAnalysis.getTimestamp() < 120000) {
            Log.d(TAG, "⚡ Master manifesto önbellekten (cache) alındı (0ms): " + url);
            return cachedManifestAnalysis.getAnalysis();
        }
        HttpResponseText httpResponseTextFetchResponse$default = fetchResponse$default(this, url, headers, 0, 4, null);
        String body = httpResponseTextFetchResponse$default.getBody();
        String finalUrl = httpResponseTextFetchResponse$default.getFinalUrl();
        boolean z3 = true;
        if (!httpResponseTextFetchResponse$default.isProgressive()) {
            String str15 = body;
            if (StringsKt.contains((CharSequence) str15, (CharSequence) "#EXTM3U", true) || httpResponseTextFetchResponse$default.getContentLength() <= 524288) {
                String str16 = "#EXT-X-STREAM-INF";
                boolean zContains = StringsKt.contains((CharSequence) str15, (CharSequence) "#EXT-X-STREAM-INF", true);
                double d = 60.0d;
                double durationSec = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
                double dDoubleValue = 5400.0d;
                if (!zContains) {
                    Iterator<T> it = parseMediaSegments(finalUrl, body).iterator();
                    while (it.hasNext()) {
                        durationSec += ((HlsSegment) it.next()).getDurationSec();
                    }
                    Double dValueOf = Double.valueOf(durationSec);
                    Double d2 = dValueOf.doubleValue() > 60.0d ? dValueOf : null;
                    double dDoubleValue2 = d2 != null ? d2.doubleValue() : 5400.0d;
                    Integer numExtractResolutionFromUrl2 = extractResolutionFromUrl(finalUrl);
                    int iIntValue3 = (numExtractResolutionFromUrl2 == null && (numExtractResolutionFromUrl2 = extractResolutionFromUrl(url)) == null) ? 720 : numExtractResolutionFromUrl2.intValue();
                    long jDefaultBitrateForHeight = defaultBitrateForHeight(iIntValue3);
                    HlsManifestAnalysis hlsManifestAnalysis = new HlsManifestAnalysis(url, CollectionsKt.listOf(new VideoQualityOption(formatQualityLabel(iIntValue3), iIntValue3, jDefaultBitrateForHeight, "avc1.64001f,mp4a.40.2", finalUrl, null, null, RangesKt.coerceAtLeast((int) ((jDefaultBitrateForHeight * dDoubleValue2) / 8388608.0d), 50))), CollectionsKt.emptyList(), CollectionsKt.emptyList(), dDoubleValue2, false, 32, null);
                    manifestAnalysisCache.put(url, new CachedManifestAnalysis(System.currentTimeMillis(), hlsManifestAnalysis, body, finalUrl));
                    return hlsManifestAnalysis;
                }
                List<String> listLines = StringsKt.lines(str15);
                ArrayList arrayList = new ArrayList();
                Iterator<String> it2 = listLines.iterator();
                while (true) {
                    str = "LANGUAGE=[\"']([^\"']+)[\"']";
                    str2 = "NAME=[\"']([^\"']+)[\"']";
                    str3 = "URI=[\"']([^\"']+)[\"']";
                    d = d;
                    if (!it2.hasNext()) {
                        break;
                    }
                    String string2 = StringsKt.trim((CharSequence) it2.next()).toString();
                    if (StringsKt.startsWith(string2, "#EXT-X-MEDIA", z3)) {
                        String str17 = string2;
                        if (StringsKt.contains(str17, "TYPE=AUDIO", z3)) {
                            MatchResult matchResultFind$default6 = Regex.find$default(new Regex("URI=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                            String str18 = (matchResultFind$default6 == null || (groupValues12 = matchResultFind$default6.getGroupValues()) == null) ? null : groupValues12.get(1);
                            String str19 = str18;
                            if (str19 != null && !StringsKt.isBlank(str19)) {
                                MatchResult matchResultFind$default7 = Regex.find$default(new Regex("GROUP-ID=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                                String str20 = (matchResultFind$default7 == null || (groupValues11 = matchResultFind$default7.getGroupValues()) == null) ? null : groupValues11.get(1);
                                MatchResult matchResultFind$default8 = Regex.find$default(new Regex("NAME=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                                String str21 = (matchResultFind$default8 == null || (groupValues10 = matchResultFind$default8.getGroupValues()) == null) ? null : groupValues10.get(1);
                                if (str21 == null) {
                                    str21 = "";
                                }
                                String string3 = StringsKt.trim((CharSequence) str21).toString();
                                MatchResult matchResultFind$default9 = Regex.find$default(new Regex("LANGUAGE=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str17, 0, 2, null);
                                String str22 = (matchResultFind$default9 == null || (groupValues9 = matchResultFind$default9.getGroupValues()) == null) ? null : groupValues9.get(1);
                                String string4 = StringsKt.trim((CharSequence) (str22 != null ? str22 : "")).toString();
                                boolean z4 = StringsKt.contains((CharSequence) str17, (CharSequence) "DEFAULT=YES", true) || StringsKt.contains((CharSequence) str17, (CharSequence) "AUTOSELECT=YES", true);
                                String strResolveAbsoluteUrl2 = resolveAbsoluteUrl(finalUrl, str18);
                                Pair<String, String> pairNormalizeAudioLanguageAndName = normalizeAudioLanguageAndName(string4, string3, strResolveAbsoluteUrl2, arrayList.size());
                                arrayList.add(new AudioTrackOption(str20, pairNormalizeAudioLanguageAndName.component2(), pairNormalizeAudioLanguageAndName.component1(), z4, strResolveAbsoluteUrl2));
                            }
                            z3 = true;
                        }
                    }
                }
                HashSet hashSet = new HashSet();
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : arrayList) {
                    if (hashSet.add(((AudioTrackOption) obj).getUrl())) {
                        arrayList2.add(obj);
                    }
                }
                List listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.HlsVideoDownloader$analyzeMasterManifest$$inlined$compareBy$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Integer numValueOf;
                        Integer numValueOf2;
                        HlsVideoDownloader.AudioTrackOption audioTrackOption = (HlsVideoDownloader.AudioTrackOption) t;
                        String language = audioTrackOption.getLanguage();
                        if (Intrinsics.areEqual(language, "tr")) {
                            numValueOf = (Comparable) 0;
                        } else if (Intrinsics.areEqual(language, "en")) {
                            numValueOf = (Comparable) 1;
                        } else {
                            numValueOf = Integer.valueOf(audioTrackOption.isDefault() ? 2 : 3);
                        }
                        HlsVideoDownloader.AudioTrackOption audioTrackOption2 = (HlsVideoDownloader.AudioTrackOption) t2;
                        String language2 = audioTrackOption2.getLanguage();
                        if (Intrinsics.areEqual(language2, "tr")) {
                            numValueOf2 = (Comparable) 0;
                        } else if (Intrinsics.areEqual(language2, "en")) {
                            numValueOf2 = (Comparable) 1;
                        } else {
                            numValueOf2 = Integer.valueOf(audioTrackOption2.isDefault() ? 2 : 3);
                        }
                        return ComparisonsKt.compareValues(numValueOf, numValueOf2);
                    }
                });
                ArrayList arrayList3 = new ArrayList();
                Iterator<String> it3 = listLines.iterator();
                while (it3.hasNext()) {
                    String string5 = StringsKt.trim((CharSequence) it3.next()).toString();
                    if (StringsKt.startsWith(string5, "#EXT-X-MEDIA", true)) {
                        String str23 = string5;
                        Iterator<String> it4 = it3;
                        if (StringsKt.contains((CharSequence) str23, (CharSequence) "TYPE=SUBTITLES", true)) {
                            String str24 = str3;
                            List list = listSortedWith;
                            MatchResult matchResultFind$default10 = Regex.find$default(new Regex(str3, RegexOption.IGNORE_CASE), str23, 0, 2, null);
                            String str25 = (matchResultFind$default10 == null || (groupValues8 = matchResultFind$default10.getGroupValues()) == null) ? null : groupValues8.get(1);
                            String str26 = str25;
                            if (str26 != null && !StringsKt.isBlank(str26)) {
                                MatchResult matchResultFind$default11 = Regex.find$default(new Regex(str2, RegexOption.IGNORE_CASE), str23, 0, 2, null);
                                String str27 = (matchResultFind$default11 == null || (groupValues7 = matchResultFind$default11.getGroupValues()) == null) ? null : groupValues7.get(1);
                                if (str27 == null) {
                                    str27 = "";
                                }
                                String string6 = StringsKt.trim((CharSequence) str27).toString();
                                MatchResult matchResultFind$default12 = Regex.find$default(new Regex(str, RegexOption.IGNORE_CASE), str23, 0, 2, null);
                                String str28 = (matchResultFind$default12 == null || (groupValues6 = matchResultFind$default12.getGroupValues()) == null) ? null : groupValues6.get(1);
                                if (str28 == null) {
                                    str28 = "";
                                }
                                String string7 = StringsKt.trim((CharSequence) str28).toString();
                                if (StringsKt.equals(string7, "tr", true)) {
                                    z = true;
                                } else {
                                    String str29 = string6;
                                    if (StringsKt.contains((CharSequence) str29, (CharSequence) "türk", true) || StringsKt.contains((CharSequence) str29, (CharSequence) "turk", true)) {
                                        z = true;
                                    } else {
                                        z = false;
                                    }
                                }
                                if (!StringsKt.equals(string7, "en", true)) {
                                    String str30 = string6;
                                    str12 = string6;
                                    str13 = "tr";
                                    if (!StringsKt.contains((CharSequence) str30, (CharSequence) "eng", true) && !StringsKt.contains((CharSequence) str30, (CharSequence) "ingiliz", true)) {
                                        z2 = false;
                                    }
                                    if (z) {
                                        lowerCase = str13;
                                    } else if (z2) {
                                        lowerCase = "en";
                                    } else if (StringsKt.isBlank(string7)) {
                                        lowerCase = "und";
                                    } else {
                                        Locale ROOT = Locale.ROOT;
                                        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                        lowerCase = string7.toLowerCase(ROOT);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                    }
                                    if (!StringsKt.isBlank(str12)) {
                                        str14 = str12;
                                    } else if (z) {
                                        str14 = "Türkçe";
                                    } else if (z2) {
                                        str14 = "İngilizce";
                                    } else {
                                        str14 = "Altyazı #" + (arrayList3.size() + 1);
                                    }
                                    arrayList3.add(new SubtitleTrackOption(str14, lowerCase, resolveAbsoluteUrl(finalUrl, str25)));
                                } else {
                                    str12 = string6;
                                    str13 = "tr";
                                }
                                z2 = true;
                                if (z) {
                                    lowerCase = str13;
                                } else if (z2) {
                                    lowerCase = "en";
                                } else if (StringsKt.isBlank(string7)) {
                                    Locale ROOT2 = Locale.ROOT;
                                    Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                                    lowerCase = string7.toLowerCase(ROOT2);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                } else {
                                    lowerCase = "und";
                                }
                                if (!StringsKt.isBlank(str12)) {
                                    str14 = str12;
                                } else if (z) {
                                    str14 = "Türkçe";
                                } else if (z2) {
                                    str14 = "İngilizce";
                                } else {
                                    str14 = "Altyazı #" + (arrayList3.size() + 1);
                                }
                                arrayList3.add(new SubtitleTrackOption(str14, lowerCase, resolveAbsoluteUrl(finalUrl, str25)));
                            }
                            str3 = str24;
                            it3 = it4;
                            listSortedWith = list;
                            str2 = str2;
                            str = str;
                        } else {
                            it3 = it4;
                        }
                    }
                }
                List list2 = listSortedWith;
                ArrayList arrayList4 = new ArrayList();
                int size = listLines.size();
                int i6 = 0;
                while (i6 < size) {
                    String string8 = StringsKt.trim((CharSequence) listLines.get(i6)).toString();
                    if (StringsKt.startsWith(string8, str16, true)) {
                        String str31 = string8;
                        MatchResult matchResultFind$default13 = Regex.find$default(new Regex("AVERAGE-BANDWIDTH=(\\d+)", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        Long longOrNull = (matchResultFind$default13 == null || (groupValues5 = matchResultFind$default13.getGroupValues()) == null || (str11 = groupValues5.get(1)) == null) ? null : StringsKt.toLongOrNull(str11);
                        i = size;
                        MatchResult matchResultFind$default14 = Regex.find$default(new Regex("(?<!AVERAGE-)BANDWIDTH=(\\d+)", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        Long longOrNull2 = (matchResultFind$default14 == null || (groupValues4 = matchResultFind$default14.getGroupValues()) == null || (str10 = groupValues4.get(1)) == null) ? null : StringsKt.toLongOrNull(str10);
                        if (longOrNull != null) {
                            jLongValue = longOrNull.longValue();
                        } else {
                            if (longOrNull2 != null) {
                                jLongValue = longOrNull2.longValue();
                            } else {
                                j = 0;
                            }
                            i2 = i6;
                            matchResultFind$default = Regex.find$default(new Regex("CODECS=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                            if (matchResultFind$default != null || (groupValues3 = matchResultFind$default.getGroupValues()) == null) {
                                str5 = null;
                            } else {
                                str5 = groupValues3.get(1);
                            }
                            if (str5 == null) {
                                str5 = "";
                            }
                            str6 = str5;
                            matchResultFind$default2 = Regex.find$default(new Regex("AUDIO=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                            if (matchResultFind$default2 != null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null) {
                                str7 = null;
                            } else {
                                str7 = groupValues2.get(1);
                            }
                            matchResultFind$default3 = Regex.find$default(new Regex("SUBTITLES=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                            if (matchResultFind$default3 != null || (groupValues = matchResultFind$default3.getGroupValues()) == null) {
                                str8 = null;
                            } else {
                                str8 = groupValues.get(1);
                            }
                            matchResultFind$default4 = Regex.find$default(new Regex("RESOLUTION=(\\d+)x(\\d+)", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                            str4 = str16;
                            matchResultFind$default5 = Regex.find$default(new Regex("NAME=[\"']?(\\d{3,4})p?[\"']?", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                            i3 = i2 + 1;
                            while (true) {
                                if (i3 < listLines.size()) {
                                    string = StringsKt.trim((CharSequence) listLines.get(i3)).toString();
                                    if (string.length() == 0) {
                                        matchResult = matchResultFind$default4;
                                        i4 = 0;
                                        if (StringsKt.startsWith$default(string, "#", false, 2, (Object) null)) {
                                            break;
                                        }
                                        break;
                                    }
                                    i3++;
                                } else {
                                    matchResult = matchResultFind$default4;
                                    i4 = 0;
                                }
                                string = "";
                                break;
                            }
                            if (!StringsKt.isBlank(string)) {
                                strResolveAbsoluteUrl = resolveAbsoluteUrl(finalUrl, string);
                                if (matchResult != null) {
                                    intOrNull2 = StringsKt.toIntOrNull(matchResult.getGroupValues().get(1));
                                    if (intOrNull2 != null) {
                                        iIntValue = intOrNull2.intValue();
                                    } else {
                                        iIntValue = i4;
                                    }
                                    intOrNull3 = StringsKt.toIntOrNull(matchResult.getGroupValues().get(2));
                                    if (intOrNull3 != null) {
                                        iIntValue2 = intOrNull3.intValue();
                                    } else {
                                        iIntValue2 = i4;
                                    }
                                    iInferHeightFromBandwidth = normalizeResolutionHeight(iIntValue, iIntValue2);
                                } else if (matchResultFind$default5 != null) {
                                    intOrNull = StringsKt.toIntOrNull(matchResultFind$default5.getGroupValues().get(1));
                                    if (intOrNull != null) {
                                        iInferHeightFromBandwidth = intOrNull.intValue();
                                    } else {
                                        i5 = 720;
                                    }
                                    str9 = str6;
                                    if (StringsKt.isBlank(str9)) {
                                        str9 = "avc1.64001f,mp4a.40.2";
                                    }
                                    arrayList4.add(new RawVariant(strResolveAbsoluteUrl, i5, j, str9, str7, str8));
                                } else {
                                    numExtractResolutionFromUrl = extractResolutionFromUrl(strResolveAbsoluteUrl);
                                    if (numExtractResolutionFromUrl != null) {
                                        iInferHeightFromBandwidth = numExtractResolutionFromUrl.intValue();
                                    } else {
                                        iInferHeightFromBandwidth = inferHeightFromBandwidth(j);
                                    }
                                }
                                i5 = iInferHeightFromBandwidth;
                                str9 = str6;
                                if (StringsKt.isBlank(str9)) {
                                    str9 = "avc1.64001f,mp4a.40.2";
                                }
                                arrayList4.add(new RawVariant(strResolveAbsoluteUrl, i5, j, str9, str7, str8));
                            }
                        }
                        j = jLongValue;
                        i2 = i6;
                        matchResultFind$default = Regex.find$default(new Regex("CODECS=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        if (matchResultFind$default != null) {
                            str5 = null;
                        } else {
                            str5 = null;
                        }
                        if (str5 == null) {
                            str5 = "";
                        }
                        str6 = str5;
                        matchResultFind$default2 = Regex.find$default(new Regex("AUDIO=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        if (matchResultFind$default2 != null) {
                            str7 = null;
                        } else {
                            str7 = null;
                        }
                        matchResultFind$default3 = Regex.find$default(new Regex("SUBTITLES=[\"']([^\"']+)[\"']", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        if (matchResultFind$default3 != null) {
                            str8 = null;
                        } else {
                            str8 = null;
                        }
                        matchResultFind$default4 = Regex.find$default(new Regex("RESOLUTION=(\\d+)x(\\d+)", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        str4 = str16;
                        matchResultFind$default5 = Regex.find$default(new Regex("NAME=[\"']?(\\d{3,4})p?[\"']?", RegexOption.IGNORE_CASE), str31, 0, 2, null);
                        i3 = i2 + 1;
                        while (true) {
                            if (i3 < listLines.size()) {
                                string = StringsKt.trim((CharSequence) listLines.get(i3)).toString();
                                if (string.length() == 0) {
                                    matchResult = matchResultFind$default4;
                                    i4 = 0;
                                    if (StringsKt.startsWith$default(string, "#", false, 2, (Object) null)) {
                                        break;
                                    }
                                    break;
                                }
                                i3++;
                            } else {
                                matchResult = matchResultFind$default4;
                                i4 = 0;
                            }
                            string = "";
                            break;
                        }
                        if (!StringsKt.isBlank(string)) {
                            strResolveAbsoluteUrl = resolveAbsoluteUrl(finalUrl, string);
                            if (matchResult != null) {
                                intOrNull2 = StringsKt.toIntOrNull(matchResult.getGroupValues().get(1));
                                if (intOrNull2 != null) {
                                    iIntValue = intOrNull2.intValue();
                                } else {
                                    iIntValue = i4;
                                }
                                intOrNull3 = StringsKt.toIntOrNull(matchResult.getGroupValues().get(2));
                                if (intOrNull3 != null) {
                                    iIntValue2 = intOrNull3.intValue();
                                } else {
                                    iIntValue2 = i4;
                                }
                                iInferHeightFromBandwidth = normalizeResolutionHeight(iIntValue, iIntValue2);
                            } else if (matchResultFind$default5 != null) {
                                intOrNull = StringsKt.toIntOrNull(matchResultFind$default5.getGroupValues().get(1));
                                if (intOrNull != null) {
                                    iInferHeightFromBandwidth = intOrNull.intValue();
                                } else {
                                    i5 = 720;
                                }
                                str9 = str6;
                                if (StringsKt.isBlank(str9)) {
                                    str9 = "avc1.64001f,mp4a.40.2";
                                }
                                arrayList4.add(new RawVariant(strResolveAbsoluteUrl, i5, j, str9, str7, str8));
                            } else {
                                numExtractResolutionFromUrl = extractResolutionFromUrl(strResolveAbsoluteUrl);
                                if (numExtractResolutionFromUrl != null) {
                                    iInferHeightFromBandwidth = numExtractResolutionFromUrl.intValue();
                                } else {
                                    iInferHeightFromBandwidth = inferHeightFromBandwidth(j);
                                }
                            }
                            i5 = iInferHeightFromBandwidth;
                            str9 = str6;
                            if (StringsKt.isBlank(str9)) {
                                str9 = "avc1.64001f,mp4a.40.2";
                            }
                            arrayList4.add(new RawVariant(strResolveAbsoluteUrl, i5, j, str9, str7, str8));
                        }
                    } else {
                        str4 = str16;
                        i = size;
                        i2 = i6;
                    }
                    i6 = i2 + 1;
                    size = i;
                    str16 = str4;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (Object obj2 : arrayList4) {
                    Integer numValueOf = Integer.valueOf(((RawVariant) obj2).getHeight());
                    Object obj3 = linkedHashMap.get(numValueOf);
                    if (obj3 == null) {
                        obj3 = (List) new ArrayList();
                        linkedHashMap.put(numValueOf, obj3);
                    }
                    ((List) obj3).add(obj2);
                }
                ArrayList arrayList5 = new ArrayList(linkedHashMap.size());
                Iterator it5 = linkedHashMap.entrySet().iterator();
                while (it5.hasNext()) {
                    List list3 = (List) ((Map.Entry) it5.next()).getValue();
                    ArrayList arrayList6 = new ArrayList();
                    for (Object obj4 : list3) {
                        RawVariant rawVariant = (RawVariant) obj4;
                        if (StringsKt.contains((CharSequence) rawVariant.getCodecs(), (CharSequence) "avc", true) || StringsKt.contains((CharSequence) rawVariant.getCodecs(), (CharSequence) "h264", true)) {
                            arrayList6.add(obj4);
                        }
                    }
                    ArrayList arrayList7 = arrayList6;
                    if (!arrayList7.isEmpty()) {
                        Iterator it6 = arrayList7.iterator();
                        if (it6.hasNext()) {
                            next = it6.next();
                            if (it6.hasNext()) {
                                long bandwidth = ((RawVariant) next).getBandwidth();
                                do {
                                    Object next2 = it6.next();
                                    long bandwidth2 = ((RawVariant) next2).getBandwidth();
                                    if (bandwidth < bandwidth2) {
                                        next = next2;
                                        bandwidth = bandwidth2;
                                    }
                                } while (it6.hasNext());
                            }
                        } else {
                            next = null;
                        }
                        Intrinsics.checkNotNull(next);
                    } else {
                        Iterator it7 = list3.iterator();
                        if (it7.hasNext()) {
                            next = it7.next();
                            if (it7.hasNext()) {
                                long bandwidth3 = ((RawVariant) next).getBandwidth();
                                do {
                                    Object next3 = it7.next();
                                    long bandwidth4 = ((RawVariant) next3).getBandwidth();
                                    if (bandwidth3 < bandwidth4) {
                                        next = next3;
                                        bandwidth3 = bandwidth4;
                                    }
                                } while (it7.hasNext());
                            }
                        } else {
                            next = null;
                        }
                        Intrinsics.checkNotNull(next);
                    }
                    arrayList5.add((RawVariant) next);
                }
                final Comparator comparator = new Comparator() { // from class: com.gunes.tv.HlsVideoDownloader$analyzeMasterManifest$$inlined$compareByDescending$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        return ComparisonsKt.compareValues(Integer.valueOf(((HlsVideoDownloader.RawVariant) t2).getHeight()), Integer.valueOf(((HlsVideoDownloader.RawVariant) t).getHeight()));
                    }
                };
                List listSortedWith2 = CollectionsKt.sortedWith(arrayList5, new Comparator() { // from class: com.gunes.tv.HlsVideoDownloader$analyzeMasterManifest$$inlined$thenByDescending$1
                    /* JADX WARN: Multi-variable type inference failed */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        int iCompare = comparator.compare(t, t2);
                        return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(Long.valueOf(((HlsVideoDownloader.RawVariant) t2).getBandwidth()), Long.valueOf(((HlsVideoDownloader.RawVariant) t).getBandwidth()));
                    }
                });
                RawVariant rawVariant2 = (RawVariant) CollectionsKt.firstOrNull(listSortedWith2);
                String url2 = rawVariant2 != null ? rawVariant2.getUrl() : null;
                String str32 = url2;
                if (str32 != null && !StringsKt.isBlank(str32)) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        HlsVideoDownloader hlsVideoDownloader = this;
                        try {
                            Iterator<T> it8 = parseMediaSegments(url2, fetchText$default(this, url2, headers, 0, 4, null)).iterator();
                            while (it8.hasNext()) {
                                durationSec += ((HlsSegment) it8.next()).getDurationSec();
                            }
                            Double dValueOf2 = Double.valueOf(durationSec);
                            if (dValueOf2.doubleValue() <= d) {
                                dValueOf2 = null;
                            }
                            objM11376constructorimpl = Result.m11376constructorimpl(dValueOf2);
                        } catch (Throwable th) {
                            th = th;
                            Result.Companion companion2 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                        }
                    } catch (Throwable th2) {
                        th = th2;
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        objM11376constructorimpl = null;
                    }
                    Double d3 = (Double) objM11376constructorimpl;
                    if (d3 != null) {
                        dDoubleValue = d3.doubleValue();
                    }
                }
                double d4 = dDoubleValue;
                long size2 = ((long) list2.size()) * 128000;
                List<RawVariant> list4 = listSortedWith2;
                ArrayList arrayList8 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list4, 10));
                for (RawVariant rawVariant3 : list4) {
                    Long lValueOf = Long.valueOf(rawVariant3.getBandwidth());
                    if (lValueOf.longValue() <= SilenceSkippingAudioProcessor.DEFAULT_MINIMUM_SILENCE_DURATION_US) {
                        lValueOf = null;
                    }
                    long jLongValue2 = lValueOf != null ? lValueOf.longValue() : INSTANCE.defaultBitrateForHeight(rawVariant3.getHeight());
                    arrayList8.add(new VideoQualityOption(INSTANCE.formatQualityLabel(rawVariant3.getHeight()), rawVariant3.getHeight(), jLongValue2, rawVariant3.getCodecs(), rawVariant3.getUrl(), rawVariant3.getAudioGroup(), rawVariant3.getSubtitleGroup(), RangesKt.coerceAtLeast((int) (((jLongValue2 + size2) * d4) / 8388608.0d), 25)));
                }
                ArrayList arrayList9 = arrayList8;
                Log.d(TAG, "🎬 HLS Manifest Analizi Tamamlandı:");
                int size3 = arrayList9.size();
                ArrayList<VideoQualityOption> arrayList10 = arrayList9;
                ArrayList arrayList11 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList10, 10));
                for (VideoQualityOption videoQualityOption : arrayList10) {
                    arrayList11.add(videoQualityOption.getLabel() + " (~" + videoQualityOption.getEstimatedSizeMb() + " MB)");
                }
                Log.d(TAG, "  -> Kaliteler (" + size3 + "): " + arrayList11);
                int size4 = list2.size();
                List<AudioTrackOption> list5 = list2;
                ArrayList arrayList12 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list5, 10));
                for (AudioTrackOption audioTrackOption : list5) {
                    arrayList12.add(audioTrackOption.getName() + " [" + audioTrackOption.getLanguage() + "]");
                }
                Log.d(TAG, "  -> Ses Dilleri (" + size4 + "): " + arrayList12);
                int size5 = arrayList3.size();
                ArrayList arrayList13 = arrayList3;
                ArrayList arrayList14 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList13, 10));
                Iterator it9 = arrayList13.iterator();
                while (it9.hasNext()) {
                    arrayList14.add(((SubtitleTrackOption) it9.next()).getName());
                }
                Log.d(TAG, "  -> Gömülü Altyazılar (" + size5 + "): " + arrayList14);
                HlsManifestAnalysis hlsManifestAnalysis2 = new HlsManifestAnalysis(url, arrayList9, list2, arrayList3, d4, false, 32, null);
                manifestAnalysisCache.put(url, new CachedManifestAnalysis(System.currentTimeMillis(), hlsManifestAnalysis2, body, finalUrl));
                return hlsManifestAnalysis2;
            }
        }
        Integer numExtractResolutionFromUrl3 = extractResolutionFromUrl(finalUrl);
        HlsManifestAnalysis hlsManifestAnalysis3 = new HlsManifestAnalysis(url, CollectionsKt.listOf(new VideoQualityOption("Doğrudan Video", (numExtractResolutionFromUrl3 == null && (numExtractResolutionFromUrl3 = extractResolutionFromUrl(url)) == null) ? 720 : numExtractResolutionFromUrl3.intValue(), 0L, "avc1.64001f,mp4a.40.2", finalUrl, null, null, httpResponseTextFetchResponse$default.getContentLength() > 0 ? RangesKt.coerceAtLeast((int) (httpResponseTextFetchResponse$default.getContentLength() / 1048576), 1) : 0)), CollectionsKt.emptyList(), CollectionsKt.emptyList(), FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, true);
        concurrentHashMap.put(url, new CachedManifestAnalysis(System.currentTimeMillis(), hlsManifestAnalysis3, "", finalUrl));
        return hlsManifestAnalysis3;
    }

    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000'\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\u0017\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003JN\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\u001f2\b\u0010 \u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010!\u001a\u00020\u0005HÖ\u0001J\t\u0010\"\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000eR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000e¨\u0006#"}, d2 = {"com/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant", "", ImagesContract.URL, "", "height", "", "bandwidth", "", "codecs", "audioGroup", "subtitleGroup", "<init>", "(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getHeight", "()I", "getBandwidth", "()J", "getCodecs", "getAudioGroup", "getSubtitleGroup", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/lang/String;IJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$analyzeMasterManifest$RawVariant;", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class RawVariant {
        private final String audioGroup;
        private final long bandwidth;
        private final String codecs;
        private final int height;
        private final String subtitleGroup;
        private final String url;

        public static /* synthetic */ RawVariant copy$default(RawVariant rawVariant, String str, int i, long j, String str2, String str3, String str4, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = rawVariant.url;
            }
            if ((i2 & 2) != 0) {
                i = rawVariant.height;
            }
            if ((i2 & 4) != 0) {
                j = rawVariant.bandwidth;
            }
            if ((i2 & 8) != 0) {
                str2 = rawVariant.codecs;
            }
            if ((i2 & 16) != 0) {
                str3 = rawVariant.audioGroup;
            }
            if ((i2 & 32) != 0) {
                str4 = rawVariant.subtitleGroup;
            }
            String str5 = str4;
            String str6 = str2;
            long j2 = j;
            return rawVariant.copy(str, i, j2, str6, str3, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getHeight() {
            return this.height;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getBandwidth() {
            return this.bandwidth;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getCodecs() {
            return this.codecs;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getAudioGroup() {
            return this.audioGroup;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getSubtitleGroup() {
            return this.subtitleGroup;
        }

        public final RawVariant copy(String url, int height, long bandwidth, String codecs, String audioGroup, String subtitleGroup) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(codecs, "codecs");
            return new RawVariant(url, height, bandwidth, codecs, audioGroup, subtitleGroup);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof RawVariant)) {
                return false;
            }
            RawVariant rawVariant = (RawVariant) other;
            return Intrinsics.areEqual(this.url, rawVariant.url) && this.height == rawVariant.height && this.bandwidth == rawVariant.bandwidth && Intrinsics.areEqual(this.codecs, rawVariant.codecs) && Intrinsics.areEqual(this.audioGroup, rawVariant.audioGroup) && Intrinsics.areEqual(this.subtitleGroup, rawVariant.subtitleGroup);
        }

        public int hashCode() {
            int iHashCode = ((((((this.url.hashCode() * 31) + Integer.hashCode(this.height)) * 31) + Long.hashCode(this.bandwidth)) * 31) + this.codecs.hashCode()) * 31;
            String str = this.audioGroup;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.subtitleGroup;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "RawVariant(url=" + this.url + ", height=" + this.height + ", bandwidth=" + this.bandwidth + ", codecs=" + this.codecs + ", audioGroup=" + this.audioGroup + ", subtitleGroup=" + this.subtitleGroup + ")";
        }

        public RawVariant(String url, int i, long j, String codecs, String str, String str2) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(codecs, "codecs");
            this.url = url;
            this.height = i;
            this.bandwidth = j;
            this.codecs = codecs;
            this.audioGroup = str;
            this.subtitleGroup = str2;
        }

        public final String getUrl() {
            return this.url;
        }

        public final int getHeight() {
            return this.height;
        }

        public final long getBandwidth() {
            return this.bandwidth;
        }

        public final String getCodecs() {
            return this.codecs;
        }

        public final String getAudioGroup() {
            return this.audioGroup;
        }

        public final String getSubtitleGroup() {
            return this.subtitleGroup;
        }
    }

    private final int normalizeResolutionHeight(int width, int height) {
        int iMax = Math.max(width, height);
        int iMin = Math.min(width, height);
        if (iMax >= 3800 || iMin >= 2000) {
            return 2160;
        }
        if (iMax >= 2500 || iMin >= 1350) {
            return 1440;
        }
        if (iMax >= 1880 || iMin >= 1000) {
            return 1080;
        }
        if (iMax >= 1240 || iMin >= 680) {
            return 720;
        }
        if (iMax >= 940 || iMin >= 520) {
            return 540;
        }
        if (iMax >= 820 || iMin >= 450) {
            return WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND;
        }
        if (iMax >= 600 || iMin >= 340) {
            return 360;
        }
        if (iMax >= 400 || iMin >= 220) {
            return 240;
        }
        Integer numValueOf = Integer.valueOf(iMin);
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            return numValueOf.intValue();
        }
        return 720;
    }

    private final Integer extractResolutionFromUrl(String url) {
        List<String> groupValues;
        String str;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("(?:b|_|/|-|res|q)(2160|1440|1080|720|540|480|360|240)p?(?:$|[/?._&-]|l\\d)", RegexOption.IGNORE_CASE), url, 0, 2, null);
        if (matchResultFind$default == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = (String) CollectionsKt.getOrNull(groupValues, 1)) == null) {
            return null;
        }
        return StringsKt.toIntOrNull(str);
    }

    private final String formatQualityLabel(int height) {
        if (height == 240) {
            return "240p Çok Düşük Boyut";
        }
        if (height == 360) {
            return "360p Düşük Boyut";
        }
        if (height == 480) {
            return "480p SD (Daha Az Yer Kaplar)";
        }
        if (height == 540) {
            return "540p qHD";
        }
        if (height == 720) {
            return "720p HD";
        }
        if (height == 1080) {
            return "1080p Full HD";
        }
        if (height == 1440) {
            return "2K QHD (1440p)";
        }
        if (height == 2160) {
            return "4K Ultra HD (2160p)";
        }
        return height + "p";
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0088  */
    /* JADX WARN: Code duplicated, block: B:41:0x00e8  */
    private final Pair<String, String> normalizeAudioLanguageAndName(String rawLang, String rawName, String url, int index) {
        boolean z;
        boolean z2;
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = rawLang.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = rawName.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String lowerCase3 = url.toLowerCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        if (StringsKt.startsWith$default(lowerCase, "tr", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "tur", false, 2, (Object) null)) {
            z = true;
        } else {
            String str = lowerCase2;
            if (StringsKt.contains$default((CharSequence) str, (CharSequence) "türk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "turk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "dublaj", false, 2, (Object) null)) {
                z = true;
            } else {
                String str2 = lowerCase3;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "tra1", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tra0", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "_tr", false, 2, (Object) null)) {
                    z = true;
                } else {
                    z = false;
                }
            }
        }
        if (StringsKt.startsWith$default(lowerCase, "en", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase, "eng", false, 2, (Object) null)) {
            z2 = true;
        } else {
            String str3 = lowerCase2;
            if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "ingiliz", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "english", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "orijinal", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "original", false, 2, (Object) null)) {
                z2 = true;
            } else {
                String str4 = lowerCase3;
                if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "ena1", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "ena0", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "_en", false, 2, (Object) null)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
        }
        if (z) {
            if (StringsKt.isBlank(rawName) || StringsKt.equals(rawName, "tr", true)) {
                rawName = "Türkçe Dublaj";
            }
            return TuplesKt.to("tr", rawName);
        }
        if (z2) {
            if (StringsKt.isBlank(rawName) || StringsKt.equals(rawName, "en", true) || StringsKt.equals(rawName, "english", true)) {
                rawName = "İngilizce (Orijinal)";
            }
            return TuplesKt.to("en", rawName);
        }
        if (!StringsKt.startsWith$default(lowerCase, "de", false, 2, (Object) null)) {
            String str5 = lowerCase2;
            if (!StringsKt.contains$default((CharSequence) str5, (CharSequence) "german", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str5, (CharSequence) "almanca", false, 2, (Object) null)) {
                if (StringsKt.startsWith$default(lowerCase, "fr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "french", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "fransız", false, 2, (Object) null)) {
                    return TuplesKt.to("fr", "Fransızca");
                }
                if (StringsKt.startsWith$default(lowerCase, "es", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "spanish", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "ispanyol", false, 2, (Object) null)) {
                    return TuplesKt.to("es", "İspanyolca");
                }
                if (StringsKt.startsWith$default(lowerCase, "ru", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "russian", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "rusça", false, 2, (Object) null)) {
                    return TuplesKt.to("ru", "Rusça");
                }
                if (StringsKt.startsWith$default(lowerCase, TranslateLanguage.ARABIC, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "arabic", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "arapça", false, 2, (Object) null)) {
                    return TuplesKt.to(TranslateLanguage.ARABIC, "Arapça");
                }
                String str6 = lowerCase;
                if (StringsKt.isBlank(str6)) {
                    str6 = "und";
                }
                String str7 = str6;
                String str8 = rawName;
                if (StringsKt.isBlank(str8)) {
                    str8 = "Ses Kanalı #" + (index + 1);
                }
                return TuplesKt.to(str7, str8);
            }
        }
        return TuplesKt.to("de", "Almanca");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:119:0x039b  */
    /* JADX WARN: Code duplicated, block: B:42:0x0198  */
    /* JADX WARN: Code duplicated, block: B:98:0x0337  */
    /* JADX WARN: Instruction removed from duplicated block: B:119:0x039b, please report this as an issue */
    public final void downloadAndSaveAllSubtitles(Context context, List<SubtitleTrackOption> hlsSubtitleTracks, List<IframeVideoExtractor.ExtractedSubtitle> externalSubtitles, Map<String, String> headers, String baseName, File offlineDir) throws JSONException {
        String str;
        String str2;
        Iterator it;
        IframeVideoExtractor.ExtractedSubtitle extractedSubtitle;
        byte[] bArr;
        byte[] bArr2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        ArrayList arrayList;
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        String str8;
        String str9;
        String str10;
        ArrayList arrayList2;
        Iterator<SubtitleTrackOption> it2;
        Object objM11376constructorimpl2;
        if (!offlineDir.exists()) {
            offlineDir.mkdirs();
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator<SubtitleTrackOption> it3 = hlsSubtitleTracks.iterator();
        byte[] bArr3 = null;
        byte[] bArr4 = null;
        while (true) {
            boolean zHasNext = it3.hasNext();
            str = DefaultHlsExtractorFactory.VTT_FILE_EXTENSION;
            str2 = "): ";
            if (!zHasNext) {
                break;
            }
            SubtitleTrackOption next = it3.next();
            try {
                Result.Companion companion = Result.INSTANCE;
                HlsVideoDownloader hlsVideoDownloader = this;
                String url = next.getUrl();
                ArrayList arrayList4 = arrayList3;
                it2 = it3;
                str10 = TAG;
                str9 = "): ";
                HlsVideoDownloader hlsVideoDownloader2 = this;
                try {
                    HttpResponseText httpResponseTextFetchResponse$default = fetchResponse$default(hlsVideoDownloader2, url, headers, 0, 4, null);
                    List<HlsSegment> mediaSegments = hlsVideoDownloader2.parseMediaSegments(httpResponseTextFetchResponse$default.getFinalUrl(), httpResponseTextFetchResponse$default.getBody());
                    if (mediaSegments.isEmpty()) {
                        arrayList2 = arrayList4;
                    } else {
                        StringBuilder sb = new StringBuilder("WEBVTT\n\n");
                        Iterator<HlsSegment> it4 = mediaSegments.iterator();
                        while (it4.hasNext()) {
                            StringBuilder sb2 = sb;
                            List<String> listLines = StringsKt.lines(fetchText$default(hlsVideoDownloader2, it4.next().getUrl(), headers, 0, 4, null));
                            ArrayList arrayList5 = new ArrayList();
                            for (Object obj : listLines) {
                                String str11 = (String) obj;
                                if (!StringsKt.startsWith$default(StringsKt.trim((CharSequence) str11).toString(), "WEBVTT", false, 2, (Object) null) && !StringsKt.startsWith$default(StringsKt.trim((CharSequence) str11).toString(), "X-TIMESTAMP-MAP", false, 2, (Object) null)) {
                                    arrayList5.add(obj);
                                }
                            }
                            String strJoinToString$default = CollectionsKt.joinToString$default(arrayList5, "\n", null, null, 0, null, null, 62, null);
                            sb = sb2;
                            sb.append(strJoinToString$default);
                            sb.append("\n\n");
                            hlsVideoDownloader2 = this;
                        }
                        String string = sb.toString();
                        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                        byte[] bytes = string.getBytes(Charsets.UTF_8);
                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        if (bytes.length == 0) {
                            arrayList2 = arrayList4;
                        } else {
                            try {
                                Pair<String, String> pairRefineSubtitleLanguageAndLabel = refineSubtitleLanguageAndLabel(bytes, next.getLanguage(), next.getName(), next.getUrl(), arrayList4);
                                arrayList2 = arrayList4;
                                try {
                                    String strComponent1 = pairRefineSubtitleLanguageAndLabel.component1();
                                    String strComponent2 = pairRefineSubtitleLanguageAndLabel.component2();
                                    String str12 = "subtitle_" + arrayList2.size() + "_" + strComponent1 + DefaultHlsExtractorFactory.VTT_FILE_EXTENSION;
                                    FilesKt.writeBytes(new File(offlineDir, str12), bytes);
                                    arrayList2.add(new SavedSubtitleMeta(str12, strComponent2, strComponent1));
                                    if (Intrinsics.areEqual(strComponent1, "tr") && bArr3 == null) {
                                        bArr3 = bytes;
                                    }
                                    if (bArr4 == null) {
                                        bArr4 = bytes;
                                    }
                                } catch (Throwable th) {
                                    th = th;
                                    Result.Companion companion2 = Result.INSTANCE;
                                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                arrayList2 = arrayList4;
                            }
                        }
                    }
                    objM11376constructorimpl2 = Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th3) {
                    th = th3;
                    arrayList2 = arrayList4;
                }
            } catch (Throwable th4) {
                th = th4;
                str9 = "): ";
                str10 = TAG;
                arrayList2 = arrayList3;
                it2 = it3;
            }
            Throwable thM11379exceptionOrNullimpl2 = Result.m11379exceptionOrNullimpl(objM11376constructorimpl2);
            if (thM11379exceptionOrNullimpl2 != null) {
                Log.w(str10, "HLS altyazı indirme uyarısı (" + next.getName() + str9 + thM11379exceptionOrNullimpl2.getMessage());
            }
            arrayList3 = arrayList2;
            it3 = it2;
        }
        String str13 = "subtitle_";
        String str14 = "toString(...)";
        String str15 = TAG;
        ArrayList arrayList6 = arrayList3;
        String str16 = "WEBVTT";
        ArrayList arrayList7 = arrayList6;
        HashSet hashSet = new HashSet();
        ArrayList arrayList8 = new ArrayList();
        Iterator it5 = externalSubtitles.iterator();
        while (it5.hasNext()) {
            Object next2 = it5.next();
            Iterator it6 = it5;
            if (hashSet.add(((IframeVideoExtractor.ExtractedSubtitle) next2).getUrl())) {
                arrayList8.add(next2);
            }
            it5 = it6;
        }
        Iterator it7 = arrayList8.iterator();
        while (it7.hasNext()) {
            IframeVideoExtractor.ExtractedSubtitle extractedSubtitle2 = (IframeVideoExtractor.ExtractedSubtitle) it7.next();
            String str17 = str14;
            if (StringsKt.contains((CharSequence) extractedSubtitle2.getUrl(), (CharSequence) ".m3u8", true)) {
                str16 = str16;
                str14 = str17;
            } else {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    HlsVideoDownloader hlsVideoDownloader3 = this;
                    arrayList = arrayList7;
                    try {
                        String url2 = extractedSubtitle2.getUrl();
                        bArr = bArr3;
                        str6 = str2;
                        it = it7;
                        extractedSubtitle = extractedSubtitle2;
                        str7 = str13;
                        str4 = str17;
                        bArr2 = bArr4;
                        str5 = str15;
                        try {
                            byte[] bArrFetchBytes$default = fetchBytes$default(this, url2, headers, 0, 4, null);
                            if (bArrFetchBytes$default.length == 0) {
                                str16 = str16;
                                arrayList = arrayList;
                                str3 = str;
                            } else {
                                arrayList = arrayList;
                                try {
                                    Pair<String, String> pairRefineSubtitleLanguageAndLabel2 = refineSubtitleLanguageAndLabel(bArrFetchBytes$default, extractedSubtitle.getLanguage(), extractedSubtitle.getLabel(), extractedSubtitle.getUrl(), arrayList);
                                    String strComponent3 = pairRefineSubtitleLanguageAndLabel2.component1();
                                    String strComponent4 = pairRefineSubtitleLanguageAndLabel2.component2();
                                    str3 = str;
                                    try {
                                        if (StringsKt.startsWith(StringsKt.trimStart(new String(CollectionsKt.toByteArray(ArraysKt.take(bArrFetchBytes$default, 32)), Charsets.UTF_8), 65279, ' ', '\n', '\r'), str16, true)) {
                                            str16 = str16;
                                        } else {
                                            try {
                                                String url3 = extractedSubtitle.getUrl();
                                                Locale ROOT = Locale.ROOT;
                                                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                                String lowerCase = url3.toLowerCase(ROOT);
                                                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                str16 = str16;
                                                try {
                                                    if (!StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) str3, false, 2, (Object) null)) {
                                                        str8 = "srt";
                                                    }
                                                    String str18 = str7 + arrayList.size() + "_" + strComponent3 + "." + str8;
                                                    FilesKt.writeBytes(new File(offlineDir, str18), bArrFetchBytes$default);
                                                    arrayList.add(new SavedSubtitleMeta(str18, strComponent4, strComponent3));
                                                    if (Intrinsics.areEqual(strComponent3, "tr") && bArr == null) {
                                                        bArr = bArrFetchBytes$default;
                                                    }
                                                    if (bArr2 == null) {
                                                        bArr2 = bArrFetchBytes$default;
                                                    }
                                                } catch (Throwable th5) {
                                                    th = th5;
                                                    Result.Companion companion4 = Result.INSTANCE;
                                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                }
                                            } catch (Throwable th6) {
                                                th = th6;
                                                Result.Companion companion5 = Result.INSTANCE;
                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                                                if (thM11379exceptionOrNullimpl != null) {
                                                    Log.w(str5, "Harici altyazı indirme uyarısı (" + extractedSubtitle.getLabel() + str6 + thM11379exceptionOrNullimpl.getMessage());
                                                }
                                                arrayList7 = arrayList;
                                                str13 = str7;
                                                str14 = str4;
                                                str2 = str6;
                                                str15 = str5;
                                                str16 = str16;
                                                str = str3;
                                                bArr3 = bArr;
                                                bArr4 = bArr2;
                                                it7 = it;
                                            }
                                        }
                                        str8 = "vtt";
                                        String str19 = str7 + arrayList.size() + "_" + strComponent3 + "." + str8;
                                        FilesKt.writeBytes(new File(offlineDir, str19), bArrFetchBytes$default);
                                        arrayList.add(new SavedSubtitleMeta(str19, strComponent4, strComponent3));
                                        if (Intrinsics.areEqual(strComponent3, "tr")) {
                                            bArr = bArrFetchBytes$default;
                                        }
                                        if (bArr2 == null) {
                                            bArr2 = bArrFetchBytes$default;
                                        }
                                    } catch (Throwable th7) {
                                        th = th7;
                                    }
                                } catch (Throwable th8) {
                                    th = th8;
                                    str3 = str;
                                }
                            }
                            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
                        } catch (Throwable th9) {
                            th = th9;
                            str3 = str;
                            Result.Companion companion6 = Result.INSTANCE;
                            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                            thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                            if (thM11379exceptionOrNullimpl != null) {
                                Log.w(str5, "Harici altyazı indirme uyarısı (" + extractedSubtitle.getLabel() + str6 + thM11379exceptionOrNullimpl.getMessage());
                            }
                            arrayList7 = arrayList;
                            str13 = str7;
                            str14 = str4;
                            str2 = str6;
                            str15 = str5;
                            str16 = str16;
                            str = str3;
                            bArr3 = bArr;
                            bArr4 = bArr2;
                            it7 = it;
                        }
                    } catch (Throwable th10) {
                        th = th10;
                        it = it7;
                        extractedSubtitle = extractedSubtitle2;
                        bArr = bArr3;
                        bArr2 = bArr4;
                        str4 = str17;
                        str5 = str15;
                        str6 = str2;
                        str7 = str13;
                    }
                } catch (Throwable th11) {
                    th = th11;
                    str16 = str16;
                    it = it7;
                    extractedSubtitle = extractedSubtitle2;
                    bArr = bArr3;
                    bArr2 = bArr4;
                    str3 = str;
                    str4 = str17;
                    str5 = str15;
                    str6 = str2;
                    str7 = str13;
                    arrayList = arrayList7;
                }
                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.w(str5, "Harici altyazı indirme uyarısı (" + extractedSubtitle.getLabel() + str6 + thM11379exceptionOrNullimpl.getMessage());
                }
                arrayList7 = arrayList;
                str13 = str7;
                str14 = str4;
                str2 = str6;
                str15 = str5;
                str16 = str16;
                str = str3;
                bArr3 = bArr;
                bArr4 = bArr2;
                it7 = it;
            }
        }
        String str20 = str14;
        ArrayList arrayList9 = arrayList7;
        byte[] bArr5 = bArr3;
        byte[] bArr6 = bArr4;
        String str21 = str15;
        if (!arrayList9.isEmpty()) {
            List<SavedSubtitleMeta> listSortedWith = CollectionsKt.sortedWith(arrayList9, new Comparator() { // from class: com.gunes.tv.HlsVideoDownloader$downloadAndSaveAllSubtitles$$inlined$compareBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    Integer num;
                    Integer num2;
                    HlsVideoDownloader.SavedSubtitleMeta savedSubtitleMeta = (HlsVideoDownloader.SavedSubtitleMeta) t;
                    if (Intrinsics.areEqual(savedSubtitleMeta.getLanguage(), "tr") && !StringsKt.contains((CharSequence) savedSubtitleMeta.getLabel(), (CharSequence) "Forced", true)) {
                        num = (Comparable) 0;
                    } else if (Intrinsics.areEqual(savedSubtitleMeta.getLanguage(), "tr")) {
                        num = (Comparable) 1;
                    } else {
                        num = Intrinsics.areEqual(savedSubtitleMeta.getLanguage(), "en") ? (Comparable) 2 : (Comparable) 3;
                    }
                    HlsVideoDownloader.SavedSubtitleMeta savedSubtitleMeta2 = (HlsVideoDownloader.SavedSubtitleMeta) t2;
                    if (Intrinsics.areEqual(savedSubtitleMeta2.getLanguage(), "tr") && !StringsKt.contains((CharSequence) savedSubtitleMeta2.getLabel(), (CharSequence) "Forced", true)) {
                        num2 = (Comparable) 0;
                    } else if (Intrinsics.areEqual(savedSubtitleMeta2.getLanguage(), "tr")) {
                        num2 = (Comparable) 1;
                    } else {
                        num2 = Intrinsics.areEqual(savedSubtitleMeta2.getLanguage(), "en") ? (Comparable) 2 : (Comparable) 3;
                    }
                    return ComparisonsKt.compareValues(num, num2);
                }
            });
            JSONArray jSONArray = new JSONArray();
            for (SavedSubtitleMeta savedSubtitleMeta : listSortedWith) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("fileName", savedSubtitleMeta.getFileName());
                jSONObject.put(Constants.ScionAnalytics.PARAM_LABEL, savedSubtitleMeta.getLabel());
                jSONObject.put(TranslationsController.RuntimeTranslation.LANGUAGE, savedSubtitleMeta.getLanguage());
                jSONArray.put(jSONObject);
            }
            File file = new File(offlineDir, "subtitles.json");
            String string2 = jSONArray.toString();
            Intrinsics.checkNotNullExpressionValue(string2, str20);
            FilesKt.writeText(file, string2, Charsets.UTF_8);
            int size = listSortedWith.size();
            List list = listSortedWith;
            ArrayList arrayList10 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator it8 = list.iterator();
            while (it8.hasNext()) {
                arrayList10.add(((SavedSubtitleMeta) it8.next()).getLabel());
            }
            Log.i(str21, "✅ Toplam " + size + " altyazı çevrimdışı pakete kaydedildi: " + arrayList10);
            byte[] bArr7 = bArr5 == null ? bArr6 : bArr5;
            if (bArr7 != null) {
                savePrimarySubtitleFile(context, baseName, bArr7, offlineDir);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:106:0x0208  */
    /* JADX WARN: Code duplicated, block: B:109:0x0213  */
    /* JADX WARN: Code duplicated, block: B:111:0x0225  */
    /* JADX WARN: Code duplicated, block: B:121:0x0260  */
    /* JADX WARN: Code duplicated, block: B:124:0x026b  */
    /* JADX WARN: Code duplicated, block: B:126:0x027c  */
    /* JADX WARN: Code duplicated, block: B:137:0x0291  */
    /* JADX WARN: Code duplicated, block: B:140:0x029a  */
    /* JADX WARN: Code duplicated, block: B:142:0x029e  */
    /* JADX WARN: Code duplicated, block: B:144:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:146:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:148:0x02aa  */
    /* JADX WARN: Code duplicated, block: B:150:0x02ae  */
    /* JADX WARN: Code duplicated, block: B:157:0x02be  */
    /* JADX WARN: Code duplicated, block: B:160:0x02c5  */
    /* JADX WARN: Code duplicated, block: B:161:0x02c8  */
    /* JADX WARN: Code duplicated, block: B:164:0x02cf  */
    /* JADX WARN: Code duplicated, block: B:165:0x02d2  */
    /* JADX WARN: Code duplicated, block: B:168:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:169:0x02dd  */
    /* JADX WARN: Code duplicated, block: B:172:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:173:0x02e8  */
    /* JADX WARN: Code duplicated, block: B:176:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:177:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:179:0x02f8  */
    /* JADX WARN: Code duplicated, block: B:181:0x0302  */
    /* JADX WARN: Code duplicated, block: B:184:0x0310  */
    /* JADX WARN: Code duplicated, block: B:186:0x0314  */
    /* JADX WARN: Code duplicated, block: B:187:0x0317  */
    /* JADX WARN: Code duplicated, block: B:188:0x031a  */
    /* JADX WARN: Code duplicated, block: B:194:0x032f  */
    /* JADX WARN: Code duplicated, block: B:197:0x033b  */
    /* JADX WARN: Code duplicated, block: B:214:0x0380  */
    /* JADX WARN: Code duplicated, block: B:224:0x0283 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:228:0x022c A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:231:0x034b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:234:0x0335 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:86:0x01b5  */
    /* JADX WARN: Code duplicated, block: B:98:0x01d1  */
    /* JADX WARN: Instruction removed from duplicated block: B:214:0x0380, please report this as an issue */
    private final Pair<String, String> refineSubtitleLanguageAndLabel(byte[] rawBytes, String rawLang, String rawLabel, String url, List<SavedSubtitleMeta> existing) {
        Object objM11376constructorimpl;
        String str;
        String str2;
        int iHashCode;
        String str3;
        String str4;
        String str5;
        List<SavedSubtitleMeta> list;
        Iterator<T> it;
        int i;
        String str6;
        int i2;
        int i3;
        List listListOf;
        Iterator it2;
        int i4;
        List listListOf2;
        Iterator it3;
        int i5;
        char cCharAt;
        try {
            Result.Companion companion = Result.INSTANCE;
            HlsVideoDownloader hlsVideoDownloader = this;
            objM11376constructorimpl = Result.m11376constructorimpl(new String(rawBytes, Charsets.UTF_8));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = "";
        }
        String str7 = (String) objM11376constructorimpl;
        int iCount = SequencesKt.count(Regex.findAll$default(new Regex("-->"), str7, 0, 2, null));
        String strTake = StringsKt.take(str7, 6000);
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = strTake.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = rawLabel.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String lowerCase3 = rawLang.toLowerCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        Locale ROOT4 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
        String lowerCase4 = url.toLowerCase(ROOT4);
        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
        String str8 = lowerCase2;
        boolean z = StringsKt.contains$default((CharSequence) str8, (CharSequence) "forced", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "tabela", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) "forced", false, 2, (Object) null);
        if (!StringsKt.startsWith$default(lowerCase3, "tr", false, 2, (Object) null)) {
            str = lowerCase;
            if (!StringsKt.startsWith$default(lowerCase3, "tur", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str8, (CharSequence) "türk", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str8, (CharSequence) "turk", false, 2, (Object) null)) {
                if (StringsKt.startsWith$default(lowerCase3, "en", false, 2, (Object) null) || StringsKt.startsWith$default(lowerCase3, "eng", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "ingiliz", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "english", false, 2, (Object) null)) {
                    str2 = "en";
                } else if (StringsKt.startsWith$default(lowerCase3, "de", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "almanca", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "german", false, 2, (Object) null)) {
                    str2 = "de";
                } else if (StringsKt.startsWith$default(lowerCase3, "fr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "fransız", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "french", false, 2, (Object) null)) {
                    str2 = "fr";
                } else if (StringsKt.startsWith$default(lowerCase3, "es", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "ispanyol", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "spanish", false, 2, (Object) null)) {
                    str2 = "es";
                } else if (StringsKt.startsWith$default(lowerCase3, "ru", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "rusça", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "russian", false, 2, (Object) null)) {
                    str2 = "ru";
                } else {
                    str2 = (StringsKt.startsWith$default(lowerCase3, TranslateLanguage.ARABIC, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "arapça", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str8, (CharSequence) "arabic", false, 2, (Object) null)) ? TranslateLanguage.ARABIC : "und";
                }
            }
            if (Intrinsics.areEqual(str2, "und")) {
                str6 = str;
                i3 = 0;
                for (i2 = 0; i2 < str6.length(); i2++) {
                    cCharAt = str6.charAt(i2);
                    if (cCharAt != 287 || cCharAt == 351 || cCharAt == 305 || cCharAt == 231 || cCharAt == 246 || cCharAt == 252) {
                        i3++;
                    }
                }
                listListOf = CollectionsKt.listOf((Object[]) new String[]{" bir ", " değil", " için ", " evet", " hayır", " ne ", " bu ", " ben ", " sen ", " ama ", " var ", " yok "});
                if ((listListOf instanceof Collection) || !listListOf.isEmpty()) {
                    it2 = listListOf.iterator();
                    int i6 = 0;
                    while (it2.hasNext()) {
                        Iterator it4 = it2;
                        if (!StringsKt.contains$default((CharSequence) str6, (CharSequence) it2.next(), false, 2, (Object) null) && (i6 = i6 + 1) < 0) {
                            CollectionsKt.throwCountOverflow();
                        }
                        it2 = it4;
                    }
                    i4 = i6;
                } else {
                    i4 = 0;
                }
                listListOf2 = CollectionsKt.listOf((Object[]) new String[]{" the ", " you ", " that ", " with ", " this ", " what ", " have ", " from ", " your ", " don't ", " I'm "});
                if ((listListOf2 instanceof Collection) || !listListOf2.isEmpty()) {
                    it3 = listListOf2.iterator();
                    i5 = 0;
                    while (it3.hasNext()) {
                        if (!StringsKt.contains((CharSequence) str6, (CharSequence) it3.next(), true) && (i5 = i5 + 1) < 0) {
                            CollectionsKt.throwCountOverflow();
                        }
                    }
                } else {
                    i5 = 0;
                }
                if (i3 < 3 || i4 >= 2 || i5 < 3) {
                    str2 = "tr";
                } else {
                    str2 = "en";
                }
            }
            iHashCode = str2.hashCode();
            if (iHashCode != 3121) {
                if (iHashCode != 3201) {
                    if (iHashCode != 3241) {
                        if (iHashCode != 3246) {
                            if (iHashCode != 3276) {
                                if (iHashCode != 3651) {
                                    if (iHashCode != 3710 && str2.equals("tr")) {
                                        str3 = "Türkçe";
                                    } else {
                                        str4 = rawLabel;
                                        if (!StringsKt.isBlank(str4) || StringsKt.contains((CharSequence) str4, (CharSequence) "bilinmeyen", true)) {
                                            str5 = null;
                                        } else {
                                            str5 = rawLabel;
                                        }
                                        if (str5 == null) {
                                            str3 = "Altyazı";
                                        } else {
                                            str3 = str5;
                                        }
                                    }
                                } else if (str2.equals("ru")) {
                                    str3 = "Rusça";
                                } else {
                                    str4 = rawLabel;
                                    if (StringsKt.isBlank(str4)) {
                                        str5 = null;
                                    } else {
                                        str5 = null;
                                    }
                                    if (str5 == null) {
                                        str3 = "Altyazı";
                                    } else {
                                        str3 = str5;
                                    }
                                }
                            } else if (str2.equals("fr")) {
                                str3 = "Fransızca";
                            } else {
                                str4 = rawLabel;
                                if (StringsKt.isBlank(str4)) {
                                    str5 = null;
                                } else {
                                    str5 = null;
                                }
                                if (str5 == null) {
                                    str3 = "Altyazı";
                                } else {
                                    str3 = str5;
                                }
                            }
                        } else if (str2.equals("es")) {
                            str3 = "İspanyolca";
                        } else {
                            str4 = rawLabel;
                            if (StringsKt.isBlank(str4)) {
                                str5 = null;
                            } else {
                                str5 = null;
                            }
                            if (str5 == null) {
                                str3 = "Altyazı";
                            } else {
                                str3 = str5;
                            }
                        }
                    } else if (str2.equals("en")) {
                        str3 = "İngilizce";
                    } else {
                        str4 = rawLabel;
                        if (StringsKt.isBlank(str4)) {
                            str5 = null;
                        } else {
                            str5 = null;
                        }
                        if (str5 == null) {
                            str3 = "Altyazı";
                        } else {
                            str3 = str5;
                        }
                    }
                } else if (str2.equals("de")) {
                    str3 = "Almanca";
                } else {
                    str4 = rawLabel;
                    if (StringsKt.isBlank(str4)) {
                        str5 = null;
                    } else {
                        str5 = null;
                    }
                    if (str5 == null) {
                        str3 = "Altyazı";
                    } else {
                        str3 = str5;
                    }
                }
            } else if (str2.equals(TranslateLanguage.ARABIC)) {
                str3 = "Arapça";
            } else {
                str4 = rawLabel;
                if (StringsKt.isBlank(str4)) {
                    str5 = null;
                } else {
                    str5 = null;
                }
                if (str5 == null) {
                    str3 = "Altyazı";
                } else {
                    str3 = str5;
                }
            }
            list = existing;
            if ((list instanceof Collection) || !list.isEmpty()) {
                it = list.iterator();
                int i7 = 0;
                while (it.hasNext()) {
                    if (!Intrinsics.areEqual(((SavedSubtitleMeta) it.next()).getLanguage(), str2) && (i7 = i7 + 1) < 0) {
                        CollectionsKt.throwCountOverflow();
                    }
                }
                i = i7;
            } else {
                i = 0;
            }
            if (!z || (Intrinsics.areEqual(str2, "tr") && i >= 1 && 1 <= iCount && iCount < 181)) {
                str3 = str3 + " (Forced / Tabela)";
            } else if (i != 0) {
                str3 = str3 + " #" + (i + 1);
            }
            return TuplesKt.to(str2, str3);
        }
        str = lowerCase;
        str2 = "tr";
        if (Intrinsics.areEqual(str2, "und")) {
            str6 = str;
            i3 = 0;
            while (i2 < str6.length()) {
                cCharAt = str6.charAt(i2);
                if (cCharAt != 287) {
                    i3++;
                } else {
                    i3++;
                }
            }
            listListOf = CollectionsKt.listOf((Object[]) new String[]{" bir ", " değil", " için ", " evet", " hayır", " ne ", " bu ", " ben ", " sen ", " ama ", " var ", " yok "});
            if (listListOf instanceof Collection) {
                it2 = listListOf.iterator();
                int i8 = 0;
                while (it2.hasNext()) {
                    Iterator it5 = it2;
                    if (!StringsKt.contains$default((CharSequence) str6, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    }
                    it2 = it5;
                }
                i4 = i8;
            } else {
                it2 = listListOf.iterator();
                int i9 = 0;
                while (it2.hasNext()) {
                    Iterator it6 = it2;
                    if (!StringsKt.contains$default((CharSequence) str6, (CharSequence) it2.next(), false, 2, (Object) null)) {
                    }
                    it2 = it6;
                }
                i4 = i9;
            }
            listListOf2 = CollectionsKt.listOf((Object[]) new String[]{" the ", " you ", " that ", " with ", " this ", " what ", " have ", " from ", " your ", " don't ", " I'm "});
            if (listListOf2 instanceof Collection) {
                it3 = listListOf2.iterator();
                i5 = 0;
                while (it3.hasNext()) {
                    if (!StringsKt.contains((CharSequence) str6, (CharSequence) it3.next(), true)) {
                    }
                }
            } else {
                it3 = listListOf2.iterator();
                i5 = 0;
                while (it3.hasNext()) {
                    if (!StringsKt.contains((CharSequence) str6, (CharSequence) it3.next(), true)) {
                    }
                }
            }
            if (i3 < 3) {
                str2 = "tr";
            } else {
                str2 = "tr";
            }
        }
        iHashCode = str2.hashCode();
        if (iHashCode != 3121) {
            if (iHashCode != 3201) {
                if (iHashCode != 3241) {
                    if (iHashCode != 3246) {
                        if (iHashCode != 3276) {
                            if (iHashCode != 3651) {
                                if (iHashCode != 3710) {
                                    str4 = rawLabel;
                                    if (StringsKt.isBlank(str4)) {
                                        str5 = null;
                                    } else {
                                        str5 = null;
                                    }
                                    if (str5 == null) {
                                        str3 = "Altyazı";
                                    } else {
                                        str3 = str5;
                                    }
                                } else {
                                    str3 = "Türkçe";
                                }
                            } else if (str2.equals("ru")) {
                                str4 = rawLabel;
                                if (StringsKt.isBlank(str4)) {
                                    str5 = null;
                                } else {
                                    str5 = null;
                                }
                                if (str5 == null) {
                                    str3 = "Altyazı";
                                } else {
                                    str3 = str5;
                                }
                            } else {
                                str3 = "Rusça";
                            }
                        } else if (str2.equals("fr")) {
                            str4 = rawLabel;
                            if (StringsKt.isBlank(str4)) {
                                str5 = null;
                            } else {
                                str5 = null;
                            }
                            if (str5 == null) {
                                str3 = "Altyazı";
                            } else {
                                str3 = str5;
                            }
                        } else {
                            str3 = "Fransızca";
                        }
                    } else if (str2.equals("es")) {
                        str4 = rawLabel;
                        if (StringsKt.isBlank(str4)) {
                            str5 = null;
                        } else {
                            str5 = null;
                        }
                        if (str5 == null) {
                            str3 = "Altyazı";
                        } else {
                            str3 = str5;
                        }
                    } else {
                        str3 = "İspanyolca";
                    }
                } else if (str2.equals("en")) {
                    str4 = rawLabel;
                    if (StringsKt.isBlank(str4)) {
                        str5 = null;
                    } else {
                        str5 = null;
                    }
                    if (str5 == null) {
                        str3 = "Altyazı";
                    } else {
                        str3 = str5;
                    }
                } else {
                    str3 = "İngilizce";
                }
            } else if (str2.equals("de")) {
                str4 = rawLabel;
                if (StringsKt.isBlank(str4)) {
                    str5 = null;
                } else {
                    str5 = null;
                }
                if (str5 == null) {
                    str3 = "Altyazı";
                } else {
                    str3 = str5;
                }
            } else {
                str3 = "Almanca";
            }
        } else if (str2.equals(TranslateLanguage.ARABIC)) {
            str4 = rawLabel;
            if (StringsKt.isBlank(str4)) {
                str5 = null;
            } else {
                str5 = null;
            }
            if (str5 == null) {
                str3 = "Altyazı";
            } else {
                str3 = str5;
            }
        } else {
            str3 = "Arapça";
        }
        list = existing;
        if (list instanceof Collection) {
            it = list.iterator();
            int i10 = 0;
            while (it.hasNext()) {
                if (!Intrinsics.areEqual(((SavedSubtitleMeta) it.next()).getLanguage(), str2)) {
                }
            }
            i = i10;
        } else {
            it = list.iterator();
            int i11 = 0;
            while (it.hasNext()) {
                if (!Intrinsics.areEqual(((SavedSubtitleMeta) it.next()).getLanguage(), str2)) {
                }
            }
            i = i11;
        }
        if (z) {
            str3 = str3 + " (Forced / Tabela)";
        } else {
            str3 = str3 + " (Forced / Tabela)";
        }
        return TuplesKt.to(str2, str3);
    }

    private final void savePrimarySubtitleFile(Context context, String baseName, byte[] subtitleContent, File offlineDir) {
        if (subtitleContent.length == 0) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            HlsVideoDownloader hlsVideoDownloader = this;
            if (!offlineDir.exists()) {
                offlineDir.mkdirs();
            }
            FilesKt.writeBytes(new File(offlineDir, "subtitle.vtt"), subtitleContent);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String str = baseName + DefaultHlsExtractorFactory.VTT_FILE_EXTENSION;
        String str2 = Environment.DIRECTORY_DOWNLOADS + "/GunesTV";
        try {
            if (Build.VERSION.SDK_INT < 29) {
                File file = new File(VideoDownloadManager.INSTANCE.resolveWritableLegacyDownloadDir(context), str);
                FilesKt.writeBytes(file, subtitleContent);
                MediaScannerConnection.scanFile(context, new String[]{file.getAbsolutePath()}, new String[]{"text/vtt"}, null);
                Log.i(TAG, "✅ Birincil altyazı dosyaya kaydedildi: " + file.getAbsolutePath());
                return;
            }
            ContentResolver contentResolver = context.getContentResolver();
            try {
                Result.Companion companion3 = Result.INSTANCE;
                HlsVideoDownloader hlsVideoDownloader2 = this;
                Result.m11376constructorimpl(Integer.valueOf(contentResolver.delete(MediaStore.Downloads.EXTERNAL_CONTENT_URI, "_display_name = ?", new String[]{str})));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", str);
            contentValues.put("mime_type", "text/vtt");
            contentValues.put("relative_path", str2);
            contentValues.put("is_pending", (Integer) 1);
            Uri uriInsert = contentResolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues);
            if (uriInsert != null) {
                OutputStream outputStreamOpenOutputStream = contentResolver.openOutputStream(uriInsert, "w");
                if (outputStreamOpenOutputStream != null) {
                    OutputStream outputStream = outputStreamOpenOutputStream;
                    try {
                        outputStream.write(subtitleContent);
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(outputStream, null);
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(outputStream, th3);
                            throw th4;
                        }
                    }
                }
                contentValues.clear();
                contentValues.put("is_pending", (Integer) 0);
                contentResolver.update(uriInsert, contentValues, null, null);
                Log.i(TAG, "✅ Birincil altyazı MediaStore'a kaydedildi: " + str);
            }
        } catch (Exception e) {
            Log.w(TAG, "Altyazı kaydedilemedi: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String formatSpeed(long bytesPerSec) {
        if (bytesPerSec >= 1048576) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.1f MB/s", Arrays.copyOf(new Object[]{Double.valueOf(bytesPerSec / 1048576.0d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        if (bytesPerSec >= 1024) {
            StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
            String str2 = String.format(Locale.US, "%d KB/s", Arrays.copyOf(new Object[]{Long.valueOf(bytesPerSec / ((long) 1024))}, 1));
            Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
            return str2;
        }
        return bytesPerSec + " B/s";
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0002\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\b\u0010\b\u001a\u0004\u0018\u00010\t\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rJ\b\u0010\u0018\u001a\u0004\u0018\u00010\u0019J\u0006\u0010\u001a\u001a\u00020\u001bJ\u0016\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0013\u0010\b\u001a\u0004\u0018\u00010\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0013\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006!"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;", "", "stream", "Ljava/io/OutputStream;", "displayPath", "", "mediaUri", "Landroid/net/Uri;", "file", "Ljava/io/File;", "pfd", "Landroid/os/ParcelFileDescriptor;", "<init>", "(Ljava/io/OutputStream;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;Landroid/os/ParcelFileDescriptor;)V", "getStream", "()Ljava/io/OutputStream;", "getDisplayPath", "()Ljava/lang/String;", "getMediaUri", "()Landroid/net/Uri;", "getFile", "()Ljava/io/File;", "getPfd", "()Landroid/os/ParcelFileDescriptor;", "getFd", "Ljava/io/FileDescriptor;", "flushAndClose", "", "finish", "context", "Landroid/content/Context;", FirebaseAnalytics.Param.SUCCESS, "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class OutputTarget {
        private final String displayPath;
        private final File file;
        private final Uri mediaUri;
        private final ParcelFileDescriptor pfd;
        private final OutputStream stream;

        public OutputTarget(OutputStream stream, String displayPath, Uri uri, File file, ParcelFileDescriptor parcelFileDescriptor) {
            Intrinsics.checkNotNullParameter(stream, "stream");
            Intrinsics.checkNotNullParameter(displayPath, "displayPath");
            this.stream = stream;
            this.displayPath = displayPath;
            this.mediaUri = uri;
            this.file = file;
            this.pfd = parcelFileDescriptor;
        }

        public final OutputStream getStream() {
            return this.stream;
        }

        public final String getDisplayPath() {
            return this.displayPath;
        }

        public final Uri getMediaUri() {
            return this.mediaUri;
        }

        public final File getFile() {
            return this.file;
        }

        public final ParcelFileDescriptor getPfd() {
            return this.pfd;
        }

        public final FileDescriptor getFd() {
            FileDescriptor fileDescriptor;
            ParcelFileDescriptor parcelFileDescriptor = this.pfd;
            if (parcelFileDescriptor != null && (fileDescriptor = parcelFileDescriptor.getFileDescriptor()) != null) {
                return fileDescriptor;
            }
            OutputStream outputStream = this.stream;
            FileOutputStream fileOutputStream = outputStream instanceof FileOutputStream ? (FileOutputStream) outputStream : null;
            if (fileOutputStream != null) {
                return fileOutputStream.getFD();
            }
            return null;
        }

        public final void flushAndClose() {
            try {
                this.stream.flush();
            } catch (Exception unused) {
            }
            try {
                this.stream.close();
            } catch (Exception unused2) {
            }
            try {
                ParcelFileDescriptor parcelFileDescriptor = this.pfd;
                if (parcelFileDescriptor != null) {
                    parcelFileDescriptor.close();
                }
            } catch (Exception unused3) {
            }
        }

        public final void finish(Context context, boolean success) {
            Intrinsics.checkNotNullParameter(context, "context");
            flushAndClose();
            if (this.mediaUri != null) {
                ContentResolver contentResolver = context.getContentResolver();
                if (success) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("is_pending", (Integer) 0);
                    contentResolver.update(this.mediaUri, contentValues, null, null);
                    return;
                }
                contentResolver.delete(this.mediaUri, null, null);
                return;
            }
            File file = this.file;
            if (file != null) {
                if (success) {
                    MediaScannerConnection.scanFile(context, new String[]{file.getAbsolutePath()}, new String[]{"video/mp4"}, null);
                } else {
                    file.delete();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OutputTarget openOutputTarget(Context context, String fileName) throws Exception {
        String str = Environment.DIRECTORY_DOWNLOADS + "/GunesTV";
        Exception exc = null;
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver contentResolver = context.getContentResolver();
            try {
                Result.Companion companion = Result.INSTANCE;
                HlsVideoDownloader hlsVideoDownloader = this;
                Result.m11376constructorimpl(Integer.valueOf(contentResolver.delete(MediaStore.Downloads.EXTERNAL_CONTENT_URI, "_display_name = ?", new String[]{fileName})));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", fileName);
            contentValues.put("mime_type", "video/mp4");
            contentValues.put("relative_path", str);
            contentValues.put("is_pending", (Integer) 1);
            Uri uriInsert = contentResolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, contentValues);
            if (uriInsert == null) {
                throw new IllegalStateException("İndirilenler klasöründe dosya oluşturulamadı");
            }
            ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = contentResolver.openFileDescriptor(uriInsert, "rwt");
            if (parcelFileDescriptorOpenFileDescriptor == null) {
                contentResolver.delete(uriInsert, null, null);
                throw new IllegalStateException("İndirme dosyası açılamadı");
            }
            return new OutputTarget(new FileOutputStream(parcelFileDescriptorOpenFileDescriptor.getFileDescriptor()), str + "/" + fileName, uriInsert, null, parcelFileDescriptorOpenFileDescriptor);
        }
        for (File file : VideoDownloadManager.INSTANCE.getLegacyDownloadCandidateDirs(context)) {
            try {
                if (!file.exists()) {
                    file.mkdirs();
                }
                if (file.exists() && file.isDirectory()) {
                    File file2 = new File(file, fileName);
                    FileOutputStream fileOutputStream = new FileOutputStream(file2, false);
                    Log.i(TAG, "💾 İndirme hedefi açıldı: " + file2.getAbsolutePath());
                    String absolutePath = file2.getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                    return new OutputTarget(fileOutputStream, absolutePath, null, file2, null);
                }
            } catch (Exception e) {
                exc = e;
                Log.w(TAG, "İndirme klasörü yazılamadı (" + file.getAbsolutePath() + "), alternatif deneniyor: " + exc.getMessage());
            }
        }
        if (exc != null) {
            throw exc;
        }
        throw new IllegalStateException("Yazılabilir indirme klasörü bulunamadı");
    }

    private final String parseInitSegmentUrl(String playlistUrl, String content) {
        Object next;
        MatchResult matchResultFind$default;
        List<String> groupValues;
        String str;
        Iterator<T> it = StringsKt.lines(content).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.startsWith(StringsKt.trim((CharSequence) next).toString(), "#EXT-X-MAP", true));
        String str2 = (String) next;
        if (str2 == null || (matchResultFind$default = Regex.find$default(new Regex("URI=[\"']([^\"']+)[\"']"), str2, 0, 2, null)) == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = groupValues.get(1)) == null) {
            return null;
        }
        return resolveAbsoluteUrl(playlistUrl, str);
    }

    private final List<HlsSegment> parseMediaSegments(String playlistUrl, String content) {
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = StringsKt.lines(content).iterator();
        double dDoubleValue = 4.0d;
        int iIntValue = 0;
        boolean z = false;
        while (it.hasNext()) {
            String string = StringsKt.trim((CharSequence) it.next()).toString();
            if (string.length() != 0) {
                if (StringsKt.startsWith(string, "#EXT-X-MEDIA-SEQUENCE:", true)) {
                    Integer intOrNull = StringsKt.toIntOrNull(StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string, ":", (String) null, 2, (Object) null)).toString());
                    iIntValue = intOrNull != null ? intOrNull.intValue() : 0;
                } else if (StringsKt.startsWith(string, "#EXT-X-DISCONTINUITY", true) && !StringsKt.startsWith(string, "#EXT-X-DISCONTINUITY-SEQUENCE", true)) {
                    z = true;
                } else if (StringsKt.startsWith(string, "#EXTINF:", true)) {
                    Double doubleOrNull = StringsKt.toDoubleOrNull(StringsKt.trim((CharSequence) StringsKt.substringBefore$default(StringsKt.substringAfter$default(string, ":", (String) null, 2, (Object) null), ",", (String) null, 2, (Object) null)).toString());
                    if (doubleOrNull != null) {
                        Double d = doubleOrNull.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE ? doubleOrNull : null;
                        if (d != null) {
                            dDoubleValue = d.doubleValue();
                        }
                    }
                    dDoubleValue = 4.0d;
                } else if (!StringsKt.startsWith$default(string, "#", false, 2, (Object) null)) {
                    arrayList.add(new HlsSegment(resolveAbsoluteUrl(playlistUrl, string), dDoubleValue, z, iIntValue + arrayList.size()));
                    dDoubleValue = 4.0d;
                    z = false;
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: HlsVideoDownloader.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u001f\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;", "", "key", "", "iv", "<init>", "([B[B)V", "getKey", "()[B", "getIv", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final /* data */ class HlsEncryption {
        private final byte[] iv;
        private final byte[] key;

        public static /* synthetic */ HlsEncryption copy$default(HlsEncryption hlsEncryption, byte[] bArr, byte[] bArr2, int i, Object obj) {
            if ((i & 1) != 0) {
                bArr = hlsEncryption.key;
            }
            if ((i & 2) != 0) {
                bArr2 = hlsEncryption.iv;
            }
            return hlsEncryption.copy(bArr, bArr2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final byte[] getKey() {
            return this.key;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final byte[] getIv() {
            return this.iv;
        }

        public final HlsEncryption copy(byte[] key, byte[] iv) {
            Intrinsics.checkNotNullParameter(key, "key");
            return new HlsEncryption(key, iv);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof HlsEncryption)) {
                return false;
            }
            HlsEncryption hlsEncryption = (HlsEncryption) other;
            return Intrinsics.areEqual(this.key, hlsEncryption.key) && Intrinsics.areEqual(this.iv, hlsEncryption.iv);
        }

        public int hashCode() {
            int iHashCode = Arrays.hashCode(this.key) * 31;
            byte[] bArr = this.iv;
            return iHashCode + (bArr == null ? 0 : Arrays.hashCode(bArr));
        }

        public String toString() {
            return "HlsEncryption(key=" + Arrays.toString(this.key) + ", iv=" + Arrays.toString(this.iv) + ")";
        }

        public HlsEncryption(byte[] key, byte[] bArr) {
            Intrinsics.checkNotNullParameter(key, "key");
            this.key = key;
            this.iv = bArr;
        }

        public final byte[] getIv() {
            return this.iv;
        }

        public final byte[] getKey() {
            return this.key;
        }
    }

    private final HlsEncryption parseEncryptionInfo(String playlistUrl, String content, Map<String, String> headers) {
        Object next;
        MatchResult matchResultFind$default;
        List<String> groupValues;
        String str;
        List<String> groupValues2;
        Iterator<T> it = StringsKt.lines(content).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!StringsKt.startsWith$default(StringsKt.trim((CharSequence) next).toString(), "#EXT-X-KEY", false, 2, (Object) null));
        String str2 = (String) next;
        if (str2 == null) {
            return null;
        }
        String str3 = str2;
        if (!StringsKt.contains$default((CharSequence) str3, (CharSequence) "METHOD=AES-128", false, 2, (Object) null) || (matchResultFind$default = Regex.find$default(new Regex("URI=\"([^\"]+)\""), str3, 0, 2, null)) == null || (groupValues = matchResultFind$default.getGroupValues()) == null || (str = groupValues.get(1)) == null) {
            return null;
        }
        byte[] bArrFetchBytes$default = fetchBytes$default(this, resolveAbsoluteUrl(playlistUrl, str), headers, 0, 4, null);
        MatchResult matchResultFind$default2 = Regex.find$default(new Regex("IV=0x([0-9a-fA-F]+)"), str3, 0, 2, null);
        String str4 = (matchResultFind$default2 == null || (groupValues2 = matchResultFind$default2.getGroupValues()) == null) ? null : groupValues2.get(1);
        return new HlsEncryption(bArrFetchBytes$default, str4 != null ? INSTANCE.hexStringToByteArray(str4) : null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final byte[] decryptSegment(byte[] encrypted, HlsEncryption enc, int seqNumber) {
        try {
            byte[] iv = enc.getIv();
            if (iv == null) {
                iv = ByteBufferAllocate16(seqNumber);
            }
            Cipher cipher = Cipher.getInstance("AES/CBC/PKCS7Padding");
            cipher.init(2, new SecretKeySpec(enc.getKey(), "AES"), new IvParameterSpec(iv));
            byte[] bArrDoFinal = cipher.doFinal(encrypted);
            Intrinsics.checkNotNull(bArrDoFinal);
            return bArrDoFinal;
        } catch (Exception e) {
            Log.w(TAG, "Parça çözülemedi, ham veri yazılıyor: " + e.getMessage());
            return encrypted;
        }
    }

    private final byte[] ByteBufferAllocate16(int seq) {
        byte[] bArr = new byte[16];
        bArr[12] = (byte) (seq >> 24);
        bArr[13] = (byte) (seq >> 16);
        bArr[14] = (byte) (seq >> 8);
        bArr[15] = (byte) seq;
        return bArr;
    }

    private final byte[] hexStringToByteArray(String s) {
        int length = s.length();
        byte[] bArr = new byte[length / 2];
        for (int i = 0; i < length; i += 2) {
            bArr[i / 2] = (byte) ((Character.digit(s.charAt(i), 16) << 4) + Character.digit(s.charAt(i + 1), 16));
        }
        return bArr;
    }

    private final String resolveAbsoluteUrl(String baseUrl, String relativeOrAbsolute) {
        String string = StringsKt.trim((CharSequence) relativeOrAbsolute).toString();
        String string2 = StringsKt.trim((CharSequence) baseUrl).toString();
        try {
            try {
                if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
                    String string3 = URI.create(string2).resolve(string).toString();
                    Intrinsics.checkNotNull(string3);
                    return string3;
                }
                return string;
            } catch (Exception unused) {
                string = new URL(new URL(string2), string).toString();
                Intrinsics.checkNotNull(string);
                return string;
            }
        } catch (Exception unused2) {
            Intrinsics.checkNotNull(string);
            return string;
        }
    }

    static /* synthetic */ HttpResponseText fetchResponse$default(HlsVideoDownloader hlsVideoDownloader, String str, Map map, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 4;
        }
        return hlsVideoDownloader.fetchResponse(str, map, i);
    }

    private final HttpResponseText fetchResponse(String url, Map<String, String> headers, int maxRetries) throws Exception {
        String message;
        int i = 0;
        Exception exc = null;
        while (i < maxRetries) {
            int i2 = i + 1;
            try {
                Response responseExecute = getHttpClient().newCall(buildRequest(url, headers)).execute();
                try {
                    Response response = responseExecute;
                    if (!response.getIsSuccessful()) {
                        if (response.code() != 429 && response.code() < 500) {
                            throw new IllegalStateException("HTTP " + response.code() + ": " + url);
                        }
                        String strHeader$default = Response.header$default(response, HttpHeaders.RETRY_AFTER, null, 2, null);
                        Long longOrNull = strHeader$default != null ? StringsKt.toLongOrNull(strHeader$default) : null;
                        long jCoerceIn = RangesKt.coerceIn((longOrNull != null ? longOrNull.longValue() : i2) * 1000, 800L, 5000L);
                        Log.w(TAG, "Manifest metin isteği HTTP " + response.code() + " döndü (" + i2 + "/" + maxRetries + "), " + jCoerceIn + "ms beklenip yeniden denenecek: " + url);
                        try {
                            Thread.sleep(jCoerceIn);
                        } catch (InterruptedException unused) {
                        }
                        throw new IOException("HTTP " + response.code() + ": " + url);
                    }
                    String url2 = response.request().url().getUrl();
                    String strHeader$default2 = Response.header$default(response, "Content-Type", null, 2, null);
                    ResponseBody responseBodyBody = response.body();
                    long contentLength = responseBodyBody != null ? responseBodyBody.getContentLength() : -1L;
                    if (INSTANCE.isDirectProgressiveContent(url2, strHeader$default2, contentLength)) {
                        HttpResponseText httpResponseText = new HttpResponseText("", url2, true, contentLength);
                        CloseableKt.closeFinally(responseExecute, null);
                        return httpResponseText;
                    }
                    ResponseBody responseBodyBody2 = response.body();
                    String strString = responseBodyBody2 != null ? responseBodyBody2.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    HttpResponseText httpResponseText2 = new HttpResponseText(strString, url2, false, contentLength);
                    CloseableKt.closeFinally(responseExecute, null);
                    return httpResponseText2;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                if (i2 < maxRetries && ((e instanceof IOException) || ((message = e.getMessage()) != null && StringsKt.contains$default((CharSequence) message, (CharSequence) "429", false, 2, (Object) null)))) {
                    try {
                        Thread.sleep(((long) i2) * 600);
                    } catch (InterruptedException unused2) {
                    }
                } else if (!(e instanceof IOException)) {
                    throw e;
                }
                exc = e;
                i = i2;
            }
        }
        if (exc != null) {
            throw exc;
        }
        throw new IOException("Manifest metin içeriği alınamadı: " + url);
    }

    static /* synthetic */ String fetchText$default(HlsVideoDownloader hlsVideoDownloader, String str, Map map, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 4;
        }
        return hlsVideoDownloader.fetchText(str, map, i);
    }

    private final String fetchText(String url, Map<String, String> headers, int maxRetries) {
        return fetchResponse(url, headers, maxRetries).getBody();
    }

    static /* synthetic */ byte[] fetchBytes$default(HlsVideoDownloader hlsVideoDownloader, String str, Map map, int i, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            i = 5;
        }
        return hlsVideoDownloader.fetchBytes(str, map, i);
    }

    private final byte[] fetchBytes(String url, Map<String, String> headers, int maxRetries) throws Exception {
        byte[] bArrBytes;
        int i = 0;
        Exception exc = null;
        while (i < maxRetries) {
            int i2 = i + 1;
            try {
                Response responseExecute = getHttpClient().newCall(buildRequest(url, headers)).execute();
                try {
                    Response response = responseExecute;
                    if (!response.getIsSuccessful()) {
                        if (response.code() != 429 && response.code() < 500) {
                            throw new IllegalStateException("HTTP " + response.code() + ": " + url);
                        }
                        String strHeader$default = Response.header$default(response, HttpHeaders.RETRY_AFTER, null, 2, null);
                        Long longOrNull = strHeader$default != null ? StringsKt.toLongOrNull(strHeader$default) : null;
                        long jCoerceIn = RangesKt.coerceIn(longOrNull != null ? longOrNull.longValue() * 1000 : 800 * ((long) i2), 600L, 5000L);
                        Log.w(TAG, "Parça isteği HTTP " + response.code() + " döndü (" + i2 + "/" + maxRetries + "), " + jCoerceIn + "ms bekleniyor...");
                        try {
                            Thread.sleep(jCoerceIn);
                        } catch (InterruptedException unused) {
                        }
                        throw new IOException("HTTP " + response.code());
                    }
                    ResponseBody responseBodyBody = response.body();
                    if (responseBodyBody == null || (bArrBytes = responseBodyBody.bytes()) == null) {
                        bArrBytes = new byte[0];
                    }
                    CloseableKt.closeFinally(responseExecute, null);
                    return bArrBytes;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                if (i2 < maxRetries) {
                    Log.w(TAG, "Parça indirme uyarısı (" + i2 + "/" + maxRetries + "): " + e.getMessage() + ", yeniden deneniyor...");
                    try {
                        Thread.sleep(((long) i2) * 400);
                    } catch (InterruptedException unused2) {
                    }
                }
                exc = e;
                i = i2;
            }
        }
        if (exc != null) {
            throw exc;
        }
        throw new IOException("Segment indirilemedi: " + url);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0079  */
    /* JADX WARN: Code duplicated, block: B:24:0x0080  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:76:0x00b2 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private final Request buildRequest(String url, Map<String, String> headers) {
        Object objM11376constructorimpl;
        String str;
        String str2;
        Context appContext;
        String strMobileUserAgent;
        Request.Builder builder = new Request.Builder().url(url).get();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            if (!StringsKt.isBlank(key) && !StringsKt.isBlank(value)) {
                builder.addHeader(key, value);
            }
        }
        Set<String> setKeySet = headers.keySet();
        if ((setKeySet instanceof Collection) && setKeySet.isEmpty()) {
            appContext = GunesTvApp.INSTANCE.getAppContext();
            if (appContext != null) {
                strMobileUserAgent = BrowserIdentityProfile.INSTANCE.mobileUserAgent(appContext);
            } else {
                strMobileUserAgent = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36";
            }
            builder.addHeader("User-Agent", strMobileUserAgent);
        } else {
            Iterator<T> it = setKeySet.iterator();
            while (true) {
                if (it.hasNext()) {
                    if (StringsKt.equals((String) it.next(), "User-Agent", true)) {
                    }
                } else {
                    appContext = GunesTvApp.INSTANCE.getAppContext();
                    if (appContext != null) {
                        strMobileUserAgent = BrowserIdentityProfile.INSTANCE.mobileUserAgent(appContext);
                    } else {
                        strMobileUserAgent = "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36";
                    }
                    builder.addHeader("User-Agent", strMobileUserAgent);
                }
            }
        }
        Set<String> setKeySet2 = headers.keySet();
        if ((setKeySet2 instanceof Collection) && setKeySet2.isEmpty()) {
            Result.Companion companion = Result.INSTANCE;
            HlsVideoDownloader hlsVideoDownloader = this;
            objM11376constructorimpl = Result.m11376constructorimpl(CookieManager.getInstance().getCookie(url));
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            str = (String) objM11376constructorimpl;
            str2 = str;
            if (str2 != null) {
                builder.addHeader(HttpHeaders.COOKIE, str);
            }
        } else {
            Iterator<T> it2 = setKeySet2.iterator();
            while (true) {
                if (it2.hasNext()) {
                    if (StringsKt.equals((String) it2.next(), HttpHeaders.COOKIE, true)) {
                    }
                } else {
                    try {
                        Result.Companion companion2 = Result.INSTANCE;
                        HlsVideoDownloader hlsVideoDownloader2 = this;
                        objM11376constructorimpl = Result.m11376constructorimpl(CookieManager.getInstance().getCookie(url));
                    } catch (Throwable th) {
                        Result.Companion companion3 = Result.INSTANCE;
                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                    }
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        objM11376constructorimpl = null;
                    }
                    str = (String) objM11376constructorimpl;
                    str2 = str;
                    if (str2 != null && !StringsKt.isBlank(str2)) {
                        builder.addHeader(HttpHeaders.COOKIE, str);
                    }
                }
            }
        }
        Set<String> setKeySet3 = headers.keySet();
        if ((setKeySet3 instanceof Collection) && setKeySet3.isEmpty()) {
            builder.addHeader("Accept", "*/*");
            break;
        }
        Iterator<T> it3 = setKeySet3.iterator();
        do {
            if (!it3.hasNext()) {
                builder.addHeader("Accept", "*/*");
                break;
            }
        } while (!StringsKt.equals((String) it3.next(), "Accept", true));
        Set<String> setKeySet4 = headers.keySet();
        if ((setKeySet4 instanceof Collection) && setKeySet4.isEmpty()) {
            builder.addHeader(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
        } else {
            Iterator<T> it4 = setKeySet4.iterator();
            while (it4.hasNext()) {
                if (StringsKt.equals((String) it4.next(), HttpHeaders.ACCEPT_LANGUAGE, true)) {
                }
            }
            builder.addHeader(HttpHeaders.ACCEPT_LANGUAGE, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7");
        }
        return builder.build();
    }
}
