package com.gunes.tv;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.Context;
import android.content.DialogInterface;
import android.database.Cursor;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.firebase.messaging.Constants;
import java.io.File;
import java.io.FileFilter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Triple;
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
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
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
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: VideoDownloadManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0090\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002EFB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\fJ\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\fJ\u0016\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0011J\u000e\u0010\u001a\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u0005J\u000e\u0010\u001b\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\fJ\u0018\u0010\u001c\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u00052\b\b\u0002\u0010\u001d\u001a\u00020\u0005J\u0016\u0010\u001e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0018\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0016\u0010!\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0016\u0010\"\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0018\u0010#\u001a\u0004\u0018\u00010 2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0018\u0010$\u001a\u0004\u0018\u00010 2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u001c\u0010%\u001a\b\u0012\u0004\u0012\u00020&0\t2\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005J\u0016\u0010'\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u0005JP\u0010*\u001a\u00020\u00172\u0006\u0010+\u001a\u00020,2\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u00052\u0014\b\u0002\u0010.\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00102\u000e\b\u0002\u0010/\u001a\b\u0012\u0004\u0012\u00020&0\t2\n\b\u0002\u00100\u001a\u0004\u0018\u00010\u0005JV\u00101\u001a\u00020\u00172\u0006\u0010+\u001a\u00020,2\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u00052\u0012\u0010.\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00102\f\u0010/\u001a\b\u0012\u0004\u0012\u00020&0\t2\u0006\u00102\u001a\u0002032\n\b\u0002\u00100\u001a\u0004\u0018\u00010\u0005H\u0002J\u0097\u0001\u00104\u001a\u00020\u00172\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010\u0018\u001a\u00020\u00052\u0006\u0010-\u001a\u00020\u00052\u0014\b\u0002\u0010.\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00102\u000e\b\u0002\u0010/\u001a\b\u0012\u0004\u0012\u00020&0\t2\n\b\u0002\u00105\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u00106\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u00107\u001a\u0004\u0018\u0001082\n\b\u0002\u00109\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u00100\u001a\u0004\u0018\u00010\u00052\u0010\b\u0002\u0010:\u001a\n\u0012\u0004\u0012\u00020\u0017\u0018\u00010;¢\u0006\u0002\u0010<J\u0014\u0010=\u001a\b\u0012\u0004\u0012\u00020>0\t2\u0006\u0010\u000b\u001a\u00020\fJ\u000e\u0010?\u001a\u00020\u00052\u0006\u0010@\u001a\u000208J$\u0010A\u001a\u0016\u0012\u0004\u0012\u00020\u0005\u0012\u0006\u0012\u0004\u0018\u00010\u0005\u0012\u0004\u0012\u00020C0B2\u0006\u0010D\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R \u0010\u000e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00110\u00100\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R#\u0010\u0012\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00110\u00100\u0013¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u000e\u0010(\u001a\u00020)X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006G"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager;", "", "<init>", "()V", "TAG", "", "DOWNLOAD_CHANNEL_ID", "DOWNLOAD_FOLDER_NAME", "getLegacyDownloadCandidateDirs", "", "Ljava/io/File;", "context", "Landroid/content/Context;", "resolveWritableLegacyDownloadDir", "_downloadState", "Lkotlinx/coroutines/flow/MutableStateFlow;", "", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "downloadState", "Lkotlinx/coroutines/flow/StateFlow;", "getDownloadState", "()Lkotlinx/coroutines/flow/StateFlow;", "updateStatus", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, NotificationCompat.CATEGORY_STATUS, "getStatus", "initNotificationChannel", "sanitizeFileName", "defaultExtension", "getOfflineHlsDir", "findLocalOfflineManifestUri", "Landroid/net/Uri;", "cleanOfflineHlsDir", "deleteDownloadedFiles", "findDownloadedFileUri", "findDownloadedSubtitleUri", "findDownloadedSubtitles", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "cancelDownload", "managerScope", "Lkotlinx/coroutines/CoroutineScope;", "prepareAndPromptDownload", "activity", "Landroid/app/Activity;", "streamUrl", "headers", "subtitles", "posterUrl", "showQualitySelectionDialog", "analysis", "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;", "enqueueDownload", "selectedVideoPlaylistUrl", "selectedVideoCodec", "selectedBandwidth", "", "selectedQualityLabel", "onStarted", "Lkotlin/Function0;", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V", "getAllDownloadedItems", "Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;", "formatFileSize", "bytes", "parseTitleComponents", "Lkotlin/Triple;", "", "rawTitle", "DownloadedMediaItem", "DownloadStatus", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VideoDownloadManager {
    public static final int $stable;
    public static final String DOWNLOAD_CHANNEL_ID = "gunes_tv_video_downloads";
    public static final String DOWNLOAD_FOLDER_NAME = "GunesTV";
    public static final VideoDownloadManager INSTANCE = new VideoDownloadManager();
    private static final String TAG = "VideoDownloadManager";
    private static final MutableStateFlow<Map<String, DownloadStatus>> _downloadState;
    private static final StateFlow<Map<String, DownloadStatus>> downloadState;
    private static final CoroutineScope managerScope;

    private VideoDownloadManager() {
    }

    public final List<File> getLegacyDownloadCandidateDirs(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            Result.Companion companion = Result.INSTANCE;
            VideoDownloadManager videoDownloadManager = this;
            File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (externalStoragePublicDirectory != null) {
                linkedHashSet.add(new File(externalStoragePublicDirectory, DOWNLOAD_FOLDER_NAME));
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            VideoDownloadManager videoDownloadManager2 = this;
            File externalFilesDir = context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            Result.m11376constructorimpl(externalFilesDir != null ? Boolean.valueOf(linkedHashSet.add(new File(externalFilesDir, DOWNLOAD_FOLDER_NAME))) : null);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        linkedHashSet.add(new File(context.getFilesDir(), DOWNLOAD_FOLDER_NAME));
        return CollectionsKt.toList(linkedHashSet);
    }

    public final File resolveWritableLegacyDownloadDir(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        for (File file : getLegacyDownloadCandidateDirs(context)) {
            try {
                if (file.exists() || file.mkdirs()) {
                    if (file.isDirectory() && file.canWrite()) {
                        File file2 = new File(file, ".write_test_" + System.nanoTime());
                        if (file2.createNewFile()) {
                            file2.delete();
                            return file;
                        }
                        continue;
                    }
                }
            } catch (Exception unused) {
            }
        }
        File file3 = new File(context.getFilesDir(), DOWNLOAD_FOLDER_NAME);
        if (!file3.exists()) {
            file3.mkdirs();
        }
        return file3;
    }

    /* JADX INFO: compiled from: VideoDownloadManager.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u001f\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001Bg\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\f\u001a\u00020\u0003\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u000b\u0012\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0004\b\u0011\u0010\u0012J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010%\u001a\u00020\bHÆ\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010'\u001a\u00020\u000bHÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010*\u001a\u00020\u000bHÆ\u0003J\t\u0010+\u001a\u00020\u0010HÆ\u0003J\u007f\u0010,\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u000b2\b\b\u0002\u0010\u000f\u001a\u00020\u0010HÆ\u0001J\u0013\u0010-\u001a\u00020\u00102\b\u0010.\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010/\u001a\u000200HÖ\u0001J\t\u00101\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0014R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0014R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0014R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0014R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0014R\u0011\u0010\u000e\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001cR\u0011\u0010\u000f\u001a\u00020\u0010¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010 ¨\u00062"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadedMediaItem;", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "displayTitle", "subTitle", "posterUrl", "fileUri", "Landroid/net/Uri;", "filePath", "fileSizeBytes", "", "fileSizeFormatted", "quality", "downloadDate", "isSeries", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;JZ)V", "getTitle", "()Ljava/lang/String;", "getDisplayTitle", "getSubTitle", "getPosterUrl", "getFileUri", "()Landroid/net/Uri;", "getFilePath", "getFileSizeBytes", "()J", "getFileSizeFormatted", "getQuality", "getDownloadDate", "()Z", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class DownloadedMediaItem {
        public static final int $stable = 8;
        private final String displayTitle;
        private final long downloadDate;
        private final String filePath;
        private final long fileSizeBytes;
        private final String fileSizeFormatted;
        private final Uri fileUri;
        private final boolean isSeries;
        private final String posterUrl;
        private final String quality;
        private final String subTitle;
        private final String title;

        public static /* synthetic */ DownloadedMediaItem copy$default(DownloadedMediaItem downloadedMediaItem, String str, String str2, String str3, String str4, Uri uri, String str5, long j, String str6, String str7, long j2, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = downloadedMediaItem.title;
            }
            return downloadedMediaItem.copy(str, (i & 2) != 0 ? downloadedMediaItem.displayTitle : str2, (i & 4) != 0 ? downloadedMediaItem.subTitle : str3, (i & 8) != 0 ? downloadedMediaItem.posterUrl : str4, (i & 16) != 0 ? downloadedMediaItem.fileUri : uri, (i & 32) != 0 ? downloadedMediaItem.filePath : str5, (i & 64) != 0 ? downloadedMediaItem.fileSizeBytes : j, (i & 128) != 0 ? downloadedMediaItem.fileSizeFormatted : str6, (i & 256) != 0 ? downloadedMediaItem.quality : str7, (i & 512) != 0 ? downloadedMediaItem.downloadDate : j2, (i & 1024) != 0 ? downloadedMediaItem.isSeries : z);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final long getDownloadDate() {
            return this.downloadDate;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final boolean getIsSeries() {
            return this.isSeries;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getDisplayTitle() {
            return this.displayTitle;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getSubTitle() {
            return this.subTitle;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getPosterUrl() {
            return this.posterUrl;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final Uri getFileUri() {
            return this.fileUri;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getFilePath() {
            return this.filePath;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final long getFileSizeBytes() {
            return this.fileSizeBytes;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final String getFileSizeFormatted() {
            return this.fileSizeFormatted;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final String getQuality() {
            return this.quality;
        }

        public final DownloadedMediaItem copy(String title, String displayTitle, String subTitle, String posterUrl, Uri fileUri, String filePath, long fileSizeBytes, String fileSizeFormatted, String quality, long downloadDate, boolean isSeries) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(displayTitle, "displayTitle");
            Intrinsics.checkNotNullParameter(fileUri, "fileUri");
            Intrinsics.checkNotNullParameter(fileSizeFormatted, "fileSizeFormatted");
            return new DownloadedMediaItem(title, displayTitle, subTitle, posterUrl, fileUri, filePath, fileSizeBytes, fileSizeFormatted, quality, downloadDate, isSeries);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof DownloadedMediaItem)) {
                return false;
            }
            DownloadedMediaItem downloadedMediaItem = (DownloadedMediaItem) other;
            return Intrinsics.areEqual(this.title, downloadedMediaItem.title) && Intrinsics.areEqual(this.displayTitle, downloadedMediaItem.displayTitle) && Intrinsics.areEqual(this.subTitle, downloadedMediaItem.subTitle) && Intrinsics.areEqual(this.posterUrl, downloadedMediaItem.posterUrl) && Intrinsics.areEqual(this.fileUri, downloadedMediaItem.fileUri) && Intrinsics.areEqual(this.filePath, downloadedMediaItem.filePath) && this.fileSizeBytes == downloadedMediaItem.fileSizeBytes && Intrinsics.areEqual(this.fileSizeFormatted, downloadedMediaItem.fileSizeFormatted) && Intrinsics.areEqual(this.quality, downloadedMediaItem.quality) && this.downloadDate == downloadedMediaItem.downloadDate && this.isSeries == downloadedMediaItem.isSeries;
        }

        public int hashCode() {
            int iHashCode = ((this.title.hashCode() * 31) + this.displayTitle.hashCode()) * 31;
            String str = this.subTitle;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.posterUrl;
            int iHashCode3 = (((iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31) + this.fileUri.hashCode()) * 31;
            String str3 = this.filePath;
            int iHashCode4 = (((((iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31) + Long.hashCode(this.fileSizeBytes)) * 31) + this.fileSizeFormatted.hashCode()) * 31;
            String str4 = this.quality;
            return ((((iHashCode4 + (str4 != null ? str4.hashCode() : 0)) * 31) + Long.hashCode(this.downloadDate)) * 31) + Boolean.hashCode(this.isSeries);
        }

        public String toString() {
            return "DownloadedMediaItem(title=" + this.title + ", displayTitle=" + this.displayTitle + ", subTitle=" + this.subTitle + ", posterUrl=" + this.posterUrl + ", fileUri=" + this.fileUri + ", filePath=" + this.filePath + ", fileSizeBytes=" + this.fileSizeBytes + ", fileSizeFormatted=" + this.fileSizeFormatted + ", quality=" + this.quality + ", downloadDate=" + this.downloadDate + ", isSeries=" + this.isSeries + ")";
        }

        public DownloadedMediaItem(String title, String displayTitle, String str, String str2, Uri fileUri, String str3, long j, String fileSizeFormatted, String str4, long j2, boolean z) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(displayTitle, "displayTitle");
            Intrinsics.checkNotNullParameter(fileUri, "fileUri");
            Intrinsics.checkNotNullParameter(fileSizeFormatted, "fileSizeFormatted");
            this.title = title;
            this.displayTitle = displayTitle;
            this.subTitle = str;
            this.posterUrl = str2;
            this.fileUri = fileUri;
            this.filePath = str3;
            this.fileSizeBytes = j;
            this.fileSizeFormatted = fileSizeFormatted;
            this.quality = str4;
            this.downloadDate = j2;
            this.isSeries = z;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getDisplayTitle() {
            return this.displayTitle;
        }

        public final String getSubTitle() {
            return this.subTitle;
        }

        public final String getPosterUrl() {
            return this.posterUrl;
        }

        public final Uri getFileUri() {
            return this.fileUri;
        }

        public final String getFilePath() {
            return this.filePath;
        }

        public final long getFileSizeBytes() {
            return this.fileSizeBytes;
        }

        public final String getFileSizeFormatted() {
            return this.fileSizeFormatted;
        }

        public final String getQuality() {
            return this.quality;
        }

        public final long getDownloadDate() {
            return this.downloadDate;
        }

        public final boolean isSeries() {
            return this.isSeries;
        }
    }

    /* JADX INFO: compiled from: VideoDownloadManager.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0005\u0004\u0005\u0006\u0007\bB\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0005\t\n\u000b\f\r¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "", "<init>", "()V", "Idle", "Connecting", "Downloading", "Completed", "Failed", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static abstract class DownloadStatus {
        public static final int $stable = 0;

        public /* synthetic */ DownloadStatus(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003¨\u0006\u0004"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", "<init>", "()V", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Idle extends DownloadStatus {
            public static final int $stable = 0;
            public static final Idle INSTANCE = new Idle();

            private Idle() {
                super(null);
            }
        }

        private DownloadStatus() {
        }

        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "<init>", "(Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Connecting extends DownloadStatus {
            public static final int $stable = 0;
            private final String title;

            public static /* synthetic */ Connecting copy$default(Connecting connecting, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = connecting.title;
                }
                return connecting.copy(str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getTitle() {
                return this.title;
            }

            public final Connecting copy(String title) {
                Intrinsics.checkNotNullParameter(title, "title");
                return new Connecting(title);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof Connecting) && Intrinsics.areEqual(this.title, ((Connecting) other).title);
            }

            public int hashCode() {
                return this.title.hashCode();
            }

            public String toString() {
                return "Connecting(title=" + this.title + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Connecting(String title) {
                super(null);
                Intrinsics.checkNotNullParameter(title, "title");
                this.title = title;
            }

            public final String getTitle() {
                return this.title;
            }
        }

        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\b\u001a\u00020\u0005¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00052\b\b\u0002\u0010\b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bHÖ\u0003J\t\u0010\u001c\u001a\u00020\u0005HÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000e¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "percent", "", "speedText", "currentSegment", "totalSegments", "<init>", "(Ljava/lang/String;ILjava/lang/String;II)V", "getTitle", "()Ljava/lang/String;", "getPercent", "()I", "getSpeedText", "getCurrentSegment", "getTotalSegments", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Downloading extends DownloadStatus {
            public static final int $stable = 0;
            private final int currentSegment;
            private final int percent;
            private final String speedText;
            private final String title;
            private final int totalSegments;

            public static /* synthetic */ Downloading copy$default(Downloading downloading, String str, int i, String str2, int i2, int i3, int i4, Object obj) {
                if ((i4 & 1) != 0) {
                    str = downloading.title;
                }
                if ((i4 & 2) != 0) {
                    i = downloading.percent;
                }
                if ((i4 & 4) != 0) {
                    str2 = downloading.speedText;
                }
                if ((i4 & 8) != 0) {
                    i2 = downloading.currentSegment;
                }
                if ((i4 & 16) != 0) {
                    i3 = downloading.totalSegments;
                }
                int i5 = i3;
                String str3 = str2;
                return downloading.copy(str, i, str3, i2, i5);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getTitle() {
                return this.title;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final int getPercent() {
                return this.percent;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getSpeedText() {
                return this.speedText;
            }

            /* JADX INFO: renamed from: component4, reason: from getter */
            public final int getCurrentSegment() {
                return this.currentSegment;
            }

            /* JADX INFO: renamed from: component5, reason: from getter */
            public final int getTotalSegments() {
                return this.totalSegments;
            }

            public final Downloading copy(String title, int percent, String speedText, int currentSegment, int totalSegments) {
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(speedText, "speedText");
                return new Downloading(title, percent, speedText, currentSegment, totalSegments);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof Downloading)) {
                    return false;
                }
                Downloading downloading = (Downloading) other;
                return Intrinsics.areEqual(this.title, downloading.title) && this.percent == downloading.percent && Intrinsics.areEqual(this.speedText, downloading.speedText) && this.currentSegment == downloading.currentSegment && this.totalSegments == downloading.totalSegments;
            }

            public int hashCode() {
                return (((((((this.title.hashCode() * 31) + Integer.hashCode(this.percent)) * 31) + this.speedText.hashCode()) * 31) + Integer.hashCode(this.currentSegment)) * 31) + Integer.hashCode(this.totalSegments);
            }

            public String toString() {
                return "Downloading(title=" + this.title + ", percent=" + this.percent + ", speedText=" + this.speedText + ", currentSegment=" + this.currentSegment + ", totalSegments=" + this.totalSegments + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Downloading(String title, int i, String speedText, int i2, int i3) {
                super(null);
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(speedText, "speedText");
                this.title = title;
                this.percent = i;
                this.speedText = speedText;
                this.currentSegment = i2;
                this.totalSegments = i3;
            }

            public final String getTitle() {
                return this.title;
            }

            public final int getPercent() {
                return this.percent;
            }

            public final String getSpeedText() {
                return this.speedText;
            }

            public final int getCurrentSegment() {
                return this.currentSegment;
            }

            public final int getTotalSegments() {
                return this.totalSegments;
            }
        }

        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0015HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "fileUri", "Landroid/net/Uri;", "filePath", "<init>", "(Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getFileUri", "()Landroid/net/Uri;", "getFilePath", "component1", "component2", "component3", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Completed extends DownloadStatus {
            public static final int $stable = 8;
            private final String filePath;
            private final Uri fileUri;
            private final String title;

            public static /* synthetic */ Completed copy$default(Completed completed, String str, Uri uri, String str2, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = completed.title;
                }
                if ((i & 2) != 0) {
                    uri = completed.fileUri;
                }
                if ((i & 4) != 0) {
                    str2 = completed.filePath;
                }
                return completed.copy(str, uri, str2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getTitle() {
                return this.title;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final Uri getFileUri() {
                return this.fileUri;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getFilePath() {
                return this.filePath;
            }

            public final Completed copy(String title, Uri fileUri, String filePath) {
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(fileUri, "fileUri");
                Intrinsics.checkNotNullParameter(filePath, "filePath");
                return new Completed(title, fileUri, filePath);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof Completed)) {
                    return false;
                }
                Completed completed = (Completed) other;
                return Intrinsics.areEqual(this.title, completed.title) && Intrinsics.areEqual(this.fileUri, completed.fileUri) && Intrinsics.areEqual(this.filePath, completed.filePath);
            }

            public int hashCode() {
                return (((this.title.hashCode() * 31) + this.fileUri.hashCode()) * 31) + this.filePath.hashCode();
            }

            public String toString() {
                return "Completed(title=" + this.title + ", fileUri=" + this.fileUri + ", filePath=" + this.filePath + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Completed(String title, Uri fileUri, String filePath) {
                super(null);
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(fileUri, "fileUri");
                Intrinsics.checkNotNullParameter(filePath, "filePath");
                this.title = title;
                this.fileUri = fileUri;
                this.filePath = filePath;
            }

            public final String getFilePath() {
                return this.filePath;
            }

            public final Uri getFileUri() {
                return this.fileUri;
            }

            public final String getTitle() {
                return this.title;
            }
        }

        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010HÖ\u0003J\t\u0010\u0011\u001a\u00020\u0012HÖ\u0001J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;", "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "error", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getError", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class Failed extends DownloadStatus {
            public static final int $stable = 0;
            private final String error;
            private final String title;

            public static /* synthetic */ Failed copy$default(Failed failed, String str, String str2, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = failed.title;
                }
                if ((i & 2) != 0) {
                    str2 = failed.error;
                }
                return failed.copy(str, str2);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getTitle() {
                return this.title;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getError() {
                return this.error;
            }

            public final Failed copy(String title, String error) {
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(error, "error");
                return new Failed(title, error);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof Failed)) {
                    return false;
                }
                Failed failed = (Failed) other;
                return Intrinsics.areEqual(this.title, failed.title) && Intrinsics.areEqual(this.error, failed.error);
            }

            public int hashCode() {
                return (this.title.hashCode() * 31) + this.error.hashCode();
            }

            public String toString() {
                return "Failed(title=" + this.title + ", error=" + this.error + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public Failed(String title, String error) {
                super(null);
                Intrinsics.checkNotNullParameter(title, "title");
                Intrinsics.checkNotNullParameter(error, "error");
                this.title = title;
                this.error = error;
            }

            public final String getError() {
                return this.error;
            }

            public final String getTitle() {
                return this.title;
            }
        }
    }

    static {
        MutableStateFlow<Map<String, DownloadStatus>> MutableStateFlow = StateFlowKt.MutableStateFlow(MapsKt.emptyMap());
        _downloadState = MutableStateFlow;
        downloadState = FlowKt.asStateFlow(MutableStateFlow);
        managerScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO().plus(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null)));
        $stable = 8;
    }

    public final StateFlow<Map<String, DownloadStatus>> getDownloadState() {
        return downloadState;
    }

    public final void updateStatus(String title, DownloadStatus status) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(status, "status");
        MutableStateFlow<Map<String, DownloadStatus>> mutableStateFlow = _downloadState;
        Map<String, DownloadStatus> mutableMap = MapsKt.toMutableMap(mutableStateFlow.getValue());
        if (status instanceof DownloadStatus.Idle) {
            mutableMap.remove(title);
        } else {
            mutableMap.put(title, status);
        }
        mutableStateFlow.setValue(mutableMap);
    }

    public final DownloadStatus getStatus(String title) {
        Intrinsics.checkNotNullParameter(title, "title");
        DownloadStatus downloadStatus = _downloadState.getValue().get(title);
        return downloadStatus == null ? DownloadStatus.Idle.INSTANCE : downloadStatus;
    }

    public final void initNotificationChannel(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (Build.VERSION.SDK_INT >= 26) {
            GunesTvApp$$ExternalSyntheticApiModelOutline0.m10843m();
            NotificationChannel notificationChannelM = GunesTvApp$$ExternalSyntheticApiModelOutline0.m(DOWNLOAD_CHANNEL_ID, "Güneş TV İndirmeleri", 2);
            notificationChannelM.setDescription("Video indirme ilerlemesi ve tamamlanma bildirimleri");
            NotificationManager notificationManager = (NotificationManager) context.getSystemService(NotificationManager.class);
            if (notificationManager != null) {
                notificationManager.createNotificationChannel(notificationChannelM);
            }
        }
    }

    public static /* synthetic */ String sanitizeFileName$default(VideoDownloadManager videoDownloadManager, String str, String str2, int i, Object obj) {
        if ((i & 2) != 0) {
            str2 = "mp4";
        }
        return videoDownloadManager.sanitizeFileName(str, str2);
    }

    public final String sanitizeFileName(String title, String defaultExtension) {
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(defaultExtension, "defaultExtension");
        String strTake = StringsKt.take(StringsKt.trim((CharSequence) new Regex("\\s+").replace(new Regex("[\\\\/:*?\"<>|]").replace(title, " "), " ")).toString(), 100);
        if (StringsKt.isBlank(strTake)) {
            strTake = "video_" + System.currentTimeMillis();
        }
        String str = strTake;
        if (StringsKt.endsWith(str, ".mp4", true) || StringsKt.endsWith(str, ".mkv", true) || StringsKt.endsWith(str, ".ts", true) || StringsKt.endsWith(str, ".avi", true)) {
            return str;
        }
        return str + "." + defaultExtension;
    }

    public final File getOfflineHlsDir(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        return new File(new File(context.getFilesDir(), "offline_hls"), StringsKt.substringBeforeLast$default(sanitizeFileName(title, "mp4"), ".", (String) null, 2, (Object) null));
    }

    public final Uri findLocalOfflineManifestUri(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        if (findDownloadedFileUri(context, title) == null) {
            return null;
        }
        File file = new File(getOfflineHlsDir(context, title), "master.m3u8");
        if (!file.exists() || file.length() <= 0) {
            return null;
        }
        return Uri.fromFile(file);
    }

    public final void cleanOfflineHlsDir(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        try {
            Result.Companion companion = Result.INSTANCE;
            VideoDownloadManager videoDownloadManager = this;
            File offlineHlsDir = getOfflineHlsDir(context, title);
            if (offlineHlsDir.exists()) {
                FilesKt.deleteRecursively(offlineHlsDir);
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public final void deleteDownloadedFiles(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        String strSanitizeFileName = sanitizeFileName(title, "mp4");
        String str = StringsKt.substringBeforeLast$default(strSanitizeFileName, ".", (String) null, 2, (Object) null) + DefaultHlsExtractorFactory.VTT_FILE_EXTENSION;
        cleanOfflineHlsDir(context, title);
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver contentResolver = context.getContentResolver();
            try {
                Result.Companion companion = Result.INSTANCE;
                VideoDownloadManager videoDownloadManager = this;
                Result.m11376constructorimpl(Integer.valueOf(contentResolver.delete(MediaStore.Downloads.EXTERNAL_CONTENT_URI, "_display_name = ? OR _display_name = ?", new String[]{strSanitizeFileName, str})));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
        }
        for (File file : getLegacyDownloadCandidateDirs(context)) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                File file2 = new File(file, strSanitizeFileName);
                if (!file2.exists()) {
                    file2 = null;
                }
                if (file2 != null) {
                    file2.delete();
                }
                File file3 = new File(file, str);
                if (!file3.exists()) {
                    file3 = null;
                }
                Result.m11376constructorimpl(file3 != null ? Boolean.valueOf(file3.delete()) : null);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
        }
        updateStatus(title, DownloadStatus.Idle.INSTANCE);
    }

    public final Uri findDownloadedFileUri(Context context, String title) {
        Object next;
        Object next2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        DownloadStatus status = getStatus(title);
        if (!HlsVideoDownloader.INSTANCE.isDownloading(title) && !(status instanceof DownloadStatus.Connecting) && !(status instanceof DownloadStatus.Downloading)) {
            File offlineHlsDir = getOfflineHlsDir(context, title);
            if (!new File(offlineHlsDir, "master.m3u8").exists() && !new File(offlineHlsDir, "progressive.ok").exists()) {
                return null;
            }
            String strSanitizeFileName = sanitizeFileName(title, "mp4");
            List<File> legacyDownloadCandidateDirs = getLegacyDownloadCandidateDirs(context);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(legacyDownloadCandidateDirs, 10));
            Iterator<T> it = legacyDownloadCandidateDirs.iterator();
            while (it.hasNext()) {
                arrayList.add(new File((File) it.next(), strSanitizeFileName));
            }
            ArrayList arrayList2 = arrayList;
            Iterator it2 = arrayList2.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                File file = (File) next;
                if (file.exists() && file.canRead() && file.length() > 102400) {
                    break;
                }
            }
            File file2 = (File) next;
            if (file2 != null) {
                return Uri.fromFile(file2);
            }
            if (Build.VERSION.SDK_INT >= 29) {
                try {
                    Cursor cursorQuery = context.getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI, new String[]{"_id", "_display_name", "relative_path"}, "_display_name = ? AND is_pending = 0", new String[]{strSanitizeFileName}, null);
                    if (cursorQuery != null) {
                        Cursor cursor = cursorQuery;
                        try {
                            Cursor cursor2 = cursor;
                            if (cursor2.moveToFirst()) {
                                Uri uriWithAppendedId = ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cursor2.getLong(cursor2.getColumnIndexOrThrow("_id")));
                                CloseableKt.closeFinally(cursor, null);
                                return uriWithAppendedId;
                            }
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(cursor, null);
                        } catch (Throwable th) {
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                CloseableKt.closeFinally(cursor, th);
                                throw th2;
                            }
                        }
                    }
                } catch (Exception e) {
                    Log.w(TAG, "MediaStore sorgu hatası: " + e.getMessage());
                }
            }
            Iterator it3 = arrayList2.iterator();
            while (true) {
                if (!it3.hasNext()) {
                    next2 = null;
                    break;
                }
                next2 = it3.next();
                File file3 = (File) next2;
                if (file3.exists() && file3.length() > 102400) {
                    break;
                }
            }
            File file4 = (File) next2;
            if (file4 != null) {
                return Uri.fromFile(file4);
            }
        }
        return null;
    }

    public final Uri findDownloadedSubtitleUri(Context context, String title) {
        Object next;
        Object next2;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        File file = new File(getOfflineHlsDir(context, title), "subtitle.vtt");
        if (file.exists() && file.length() > 0) {
            return Uri.fromFile(file);
        }
        String str = StringsKt.substringBeforeLast$default(sanitizeFileName(title, "mp4"), ".", (String) null, 2, (Object) null) + DefaultHlsExtractorFactory.VTT_FILE_EXTENSION;
        List<File> legacyDownloadCandidateDirs = getLegacyDownloadCandidateDirs(context);
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(legacyDownloadCandidateDirs, 10));
        Iterator<T> it = legacyDownloadCandidateDirs.iterator();
        while (it.hasNext()) {
            arrayList.add(new File((File) it.next(), str));
        }
        Iterator it2 = arrayList.iterator();
        while (true) {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
            File file2 = (File) next;
            if (file2.exists() && file2.canRead() && file2.length() > 0) {
                break;
            }
        }
        File file3 = (File) next;
        if (file3 != null) {
            return Uri.fromFile(file3);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            try {
                Cursor cursorQuery = context.getContentResolver().query(MediaStore.Downloads.EXTERNAL_CONTENT_URI, new String[]{"_id", "_display_name"}, "_display_name = ? AND is_pending = 0", new String[]{str}, null);
                if (cursorQuery != null) {
                    Cursor cursor = cursorQuery;
                    try {
                        Cursor cursor2 = cursor;
                        if (cursor2.moveToFirst()) {
                            Uri uriWithAppendedId = ContentUris.withAppendedId(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cursor2.getLong(cursor2.getColumnIndexOrThrow("_id")));
                            CloseableKt.closeFinally(cursor, null);
                            return uriWithAppendedId;
                        }
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(cursor, null);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(cursor, th);
                            throw th2;
                        }
                    }
                }
            } catch (Exception e) {
                Log.w(TAG, "Subtitle MediaStore sorgu hatası: " + e.getMessage());
            }
        }
        List<File> legacyDownloadCandidateDirs2 = getLegacyDownloadCandidateDirs(context);
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(legacyDownloadCandidateDirs2, 10));
        Iterator<T> it3 = legacyDownloadCandidateDirs2.iterator();
        while (it3.hasNext()) {
            arrayList2.add(new File((File) it3.next(), str));
        }
        Iterator it4 = arrayList2.iterator();
        while (true) {
            if (!it4.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it4.next();
            File file4 = (File) next2;
            if (file4.exists() && file4.length() > 0) {
                break;
            }
        }
        File file5 = (File) next2;
        if (file5 != null) {
            return Uri.fromFile(file5);
        }
        return null;
    }

    public final List<IframeVideoExtractor.ExtractedSubtitle> findDownloadedSubtitles(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        File offlineHlsDir = getOfflineHlsDir(context, title);
        File file = new File(offlineHlsDir, "subtitles.json");
        if (file.exists() && file.length() > 0) {
            try {
                JSONArray jSONArray = new JSONArray(FilesKt.readText(file, Charsets.UTF_8));
                ArrayList arrayList = new ArrayList();
                int length = jSONArray.length();
                for (int i = 0; i < length; i++) {
                    JSONObject jSONObjectOptJSONObject = jSONArray.optJSONObject(i);
                    if (jSONObjectOptJSONObject != null) {
                        String strOptString = jSONObjectOptJSONObject.optString("fileName");
                        String strOptString2 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                        if (StringsKt.isBlank(strOptString2)) {
                            strOptString2 = "Altyazı #" + (i + 1);
                        }
                        String str = strOptString2;
                        String strOptString3 = jSONObjectOptJSONObject.optString(TranslationsController.RuntimeTranslation.LANGUAGE);
                        if (StringsKt.isBlank(strOptString3)) {
                            strOptString3 = "tr";
                        }
                        String str2 = strOptString3;
                        File file2 = new File(offlineHlsDir, strOptString);
                        if (file2.exists() && file2.length() > 0) {
                            String string = Uri.fromFile(file2).toString();
                            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                            Intrinsics.checkNotNull(str2);
                            arrayList.add(new IframeVideoExtractor.ExtractedSubtitle(string, str + " (İndirilen)", str2));
                        }
                    }
                }
                if (!arrayList.isEmpty()) {
                    return arrayList;
                }
            } catch (Exception e) {
                Log.w(TAG, "subtitles.json okuma hatası: " + e.getMessage());
            }
        }
        Uri uriFindDownloadedSubtitleUri = findDownloadedSubtitleUri(context, title);
        if (uriFindDownloadedSubtitleUri != null) {
            String string2 = uriFindDownloadedSubtitleUri.toString();
            Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
            return CollectionsKt.listOf(new IframeVideoExtractor.ExtractedSubtitle(string2, "Türkçe (İndirilen)", "tr"));
        }
        return CollectionsKt.emptyList();
    }

    public final void cancelDownload(Context context, String title) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        Log.i(TAG, "⏹️ İndirme iptal isteği alındı: " + title);
        HlsVideoDownloader.INSTANCE.cancel(title);
        cleanOfflineHlsDir(context, title);
        updateStatus(title, DownloadStatus.Idle.INSTANCE);
        HlsDownloadService.INSTANCE.stop(context);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void prepareAndPromptDownload$default(VideoDownloadManager videoDownloadManager, Activity activity, String str, String str2, Map map, List list, String str3, int i, Object obj) {
        if ((i & 8) != 0) {
            map = MapsKt.emptyMap();
        }
        Map map2 = map;
        if ((i & 16) != 0) {
            list = CollectionsKt.emptyList();
        }
        List list2 = list;
        if ((i & 32) != 0) {
            str3 = null;
        }
        videoDownloadManager.prepareAndPromptDownload(activity, str, str2, map2, list2, str3);
    }

    public final void prepareAndPromptDownload(Activity activity, String title, String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String posterUrl) {
        Intrinsics.checkNotNullParameter(activity, "activity");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Context applicationContext = activity.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        initNotificationChannel(applicationContext);
        String string = StringsKt.trim((CharSequence) streamUrl).toString();
        if (StringsKt.isBlank(string)) {
            Toast.makeText(applicationContext, "İndirme bağlantısı geçersiz.", 0).show();
        } else {
            updateStatus(title, new DownloadStatus.Connecting(title));
            BuildersKt__Builders_commonKt.launch$default(managerScope, null, null, new AnonymousClass1(string, headers, activity, applicationContext, title, subtitles, posterUrl, null), 3, null);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1, reason: invalid class name */
    /* JADX INFO: compiled from: VideoDownloadManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1", f = "VideoDownloadManager.kt", i = {1}, l = {421, 429}, m = "invokeSuspend", n = {"analysis"}, s = {"L$0"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Activity $activity;
        final /* synthetic */ Context $appContext;
        final /* synthetic */ String $cleanUrl;
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ String $posterUrl;
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
        final /* synthetic */ String $title;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Map<String, String> map, Activity activity, Context context, String str2, List<IframeVideoExtractor.ExtractedSubtitle> list, String str3, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$cleanUrl = str;
            this.$headers = map;
            this.$activity = activity;
            this.$appContext = context;
            this.$title = str2;
            this.$subtitles = list;
            this.$posterUrl = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$cleanUrl, this.$headers, this.$activity, this.$appContext, this.$title, this.$subtitles, this.$posterUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:18:0x0085, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.VideoDownloadManager.AnonymousClass1.C01701(r4, r13.$activity, r13.$appContext, r13.$title, r13.$cleanUrl, r13.$headers, r13.$subtitles, r13.$posterUrl, null), r13) == r1) goto L19;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                r13 = this;
                java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r13.label
                r2 = 2
                r3 = 1
                if (r0 == 0) goto L23
                if (r0 == r3) goto L1f
                if (r0 != r2) goto L17
                java.lang.Object r0 = r13.L$0
                com.gunes.tv.HlsVideoDownloader$HlsManifestAnalysis r0 = (com.gunes.tv.HlsVideoDownloader.HlsManifestAnalysis) r0
                kotlin.ResultKt.throwOnFailure(r14)
                goto L88
            L17:
                java.lang.IllegalStateException r14 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r14.<init>(r0)
                throw r14
            L1f:
                kotlin.ResultKt.throwOnFailure(r14)
                goto L34
            L23:
                kotlin.ResultKt.throwOnFailure(r14)
                r14 = r13
                kotlin.coroutines.Continuation r14 = (kotlin.coroutines.Continuation) r14
                r13.label = r3
                r3 = 350(0x15e, double:1.73E-321)
                java.lang.Object r14 = kotlinx.coroutines.DelayKt.delay(r3, r14)
                if (r14 != r1) goto L34
                goto L87
            L34:
                com.gunes.tv.HlsVideoDownloader r14 = com.gunes.tv.HlsVideoDownloader.INSTANCE     // Catch: java.lang.Exception -> L3f
                java.lang.String r0 = r13.$cleanUrl     // Catch: java.lang.Exception -> L3f
                java.util.Map<java.lang.String, java.lang.String> r3 = r13.$headers     // Catch: java.lang.Exception -> L3f
                com.gunes.tv.HlsVideoDownloader$HlsManifestAnalysis r14 = r14.analyzeMasterManifest(r0, r3)     // Catch: java.lang.Exception -> L3f
                goto L59
            L3f:
                r0 = move-exception
                r14 = r0
                java.lang.String r14 = r14.getMessage()
                java.lang.StringBuilder r0 = new java.lang.StringBuilder
                java.lang.String r3 = "Manifest ön-analizi yapılamadı, doğrudan varsayılan kaliteyle indirilecek: "
                r0.<init>(r3)
                r0.append(r14)
                java.lang.String r14 = r0.toString()
                java.lang.String r0 = "VideoDownloadManager"
                android.util.Log.w(r0, r14)
                r14 = 0
            L59:
                r4 = r14
                kotlinx.coroutines.MainCoroutineDispatcher r14 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r14 = (kotlin.coroutines.CoroutineContext) r14
                com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1$1 r3 = new com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1$1
                android.app.Activity r5 = r13.$activity
                android.content.Context r6 = r13.$appContext
                java.lang.String r7 = r13.$title
                java.lang.String r8 = r13.$cleanUrl
                java.util.Map<java.lang.String, java.lang.String> r9 = r13.$headers
                java.util.List<com.gunes.tv.IframeVideoExtractor$ExtractedSubtitle> r10 = r13.$subtitles
                java.lang.String r11 = r13.$posterUrl
                r12 = 0
                r3.<init>(r4, r5, r6, r7, r8, r9, r10, r11, r12)
                kotlin.jvm.functions.Function2 r3 = (kotlin.jvm.functions.Function2) r3
                r0 = r13
                kotlin.coroutines.Continuation r0 = (kotlin.coroutines.Continuation) r0
                java.lang.Object r4 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r4)
                r13.L$0 = r4
                r13.label = r2
                java.lang.Object r14 = kotlinx.coroutines.BuildersKt.withContext(r14, r3, r0)
                if (r14 != r1) goto L88
            L87:
                return r1
            L88:
                kotlin.Unit r14 = kotlin.Unit.INSTANCE
                return r14
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VideoDownloadManager.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VideoDownloadManager.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VideoDownloadManager$prepareAndPromptDownload$1$1", f = "VideoDownloadManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01701 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Activity $activity;
            final /* synthetic */ HlsVideoDownloader.HlsManifestAnalysis $analysis;
            final /* synthetic */ Context $appContext;
            final /* synthetic */ String $cleanUrl;
            final /* synthetic */ Map<String, String> $headers;
            final /* synthetic */ String $posterUrl;
            final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $subtitles;
            final /* synthetic */ String $title;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01701(HlsVideoDownloader.HlsManifestAnalysis hlsManifestAnalysis, Activity activity, Context context, String str, String str2, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> list, String str3, Continuation<? super C01701> continuation) {
                super(2, continuation);
                this.$analysis = hlsManifestAnalysis;
                this.$activity = activity;
                this.$appContext = context;
                this.$title = str;
                this.$cleanUrl = str2;
                this.$headers = map;
                this.$subtitles = list;
                this.$posterUrl = str3;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01701(this.$analysis, this.$activity, this.$appContext, this.$title, this.$cleanUrl, this.$headers, this.$subtitles, this.$posterUrl, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01701) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                HlsVideoDownloader.HlsManifestAnalysis hlsManifestAnalysis = this.$analysis;
                List<HlsVideoDownloader.VideoQualityOption> qualities = hlsManifestAnalysis != null ? hlsManifestAnalysis.getQualities() : null;
                if (qualities == null) {
                    qualities = CollectionsKt.emptyList();
                }
                if (qualities.size() <= 1 || this.$activity.isFinishing() || this.$activity.isDestroyed()) {
                    HlsVideoDownloader.VideoQualityOption videoQualityOption = (HlsVideoDownloader.VideoQualityOption) CollectionsKt.firstOrNull((List) qualities);
                    VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
                    Context context = this.$appContext;
                    Intrinsics.checkNotNull(context);
                    VideoDownloadManager.enqueueDownload$default(videoDownloadManager, context, this.$title, this.$cleanUrl, this.$headers, this.$subtitles, videoQualityOption != null ? videoQualityOption.getPlaylistUrl() : null, videoQualityOption != null ? videoQualityOption.getCodecs() : null, videoQualityOption != null ? Boxing.boxLong(videoQualityOption.getBandwidth()) : null, videoQualityOption != null ? videoQualityOption.getLabel() : null, this.$posterUrl, null, 1024, null);
                    return Unit.INSTANCE;
                }
                VideoDownloadManager videoDownloadManager2 = VideoDownloadManager.INSTANCE;
                Activity activity = this.$activity;
                String str = this.$title;
                String str2 = this.$cleanUrl;
                Map<String, String> map = this.$headers;
                List<IframeVideoExtractor.ExtractedSubtitle> list = this.$subtitles;
                HlsVideoDownloader.HlsManifestAnalysis hlsManifestAnalysis2 = this.$analysis;
                Intrinsics.checkNotNull(hlsManifestAnalysis2);
                videoDownloadManager2.showQualitySelectionDialog(activity, str, str2, map, list, hlsManifestAnalysis2, this.$posterUrl);
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showQualitySelectionDialog(Activity activity, final String title, final String streamUrl, final Map<String, String> headers, final List<IframeVideoExtractor.ExtractedSubtitle> subtitles, HlsVideoDownloader.HlsManifestAnalysis analysis, final String posterUrl) {
        String str;
        int i;
        final Context applicationContext = activity.getApplicationContext();
        final List<HlsVideoDownloader.VideoQualityOption> qualities = analysis.getQualities();
        List<HlsVideoDownloader.VideoQualityOption> list = qualities;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        int i2 = 0;
        for (Object obj : list) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            HlsVideoDownloader.VideoQualityOption videoQualityOption = (HlsVideoDownloader.VideoQualityOption) obj;
            arrayList.add("🎬  " + videoQualityOption.getLabel() + "   (~" + videoQualityOption.getEstimatedSizeMb() + " MB)" + (i2 == 0 ? "  ★ En Yüksek" : ""));
            i2 = i3;
        }
        String[] strArr = (String[]) arrayList.toArray(new String[0]);
        if (!analysis.getAudioTracks().isEmpty()) {
            str = "🔊 Ses Dilleri (" + analysis.getAudioTracks().size() + "): " + CollectionsKt.joinToString$default(analysis.getAudioTracks(), ", ", null, null, 0, null, new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj2) {
                    return VideoDownloadManager.showQualitySelectionDialog$lambda$1((HlsVideoDownloader.AudioTrackOption) obj2);
                }
            }, 30, null) + " (Tümü indirilecek)";
        } else {
            str = "🔊 Ses: Orijinal / Varsayılan Ses";
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list2 = subtitles;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            i = 0;
        } else {
            Iterator<T> it = list2.iterator();
            i = 0;
            while (it.hasNext()) {
                if (!StringsKt.contains((CharSequence) ((IframeVideoExtractor.ExtractedSubtitle) it.next()).getUrl(), (CharSequence) ".m3u8", true) && (i = i + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
        }
        int size = i + analysis.getSubtitleTracks().size();
        String str2 = size > 0 ? "💬 Altyazılar: " + size + " adet (Tümü otomatik indirilecek)" : "💬 Altyazı: Harici altyazı bulunmuyor";
        float f = activity.getResources().getDisplayMetrics().density;
        int i4 = (int) (22 * f);
        Activity activity2 = activity;
        LinearLayout linearLayout = new LinearLayout(activity2);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(i4, (int) (18 * f), i4, (int) (10 * f));
        TextView textView = new TextView(activity2);
        textView.setText("İndirme Kalitesi Seçin — " + title);
        textView.setTextSize(18.0f);
        textView.setTypeface(textView.getTypeface(), 1);
        textView.setTextColor(-1);
        TextView textView2 = new TextView(activity2);
        textView2.setText(str + "\n" + str2);
        textView2.setTextSize(13.0f);
        textView2.setTextColor(Color.parseColor("#B0BEC5"));
        textView2.setPadding(0, (int) (((float) 6) * f), 0, 0);
        linearLayout.addView(textView);
        linearLayout.addView(textView2);
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        new AlertDialog.Builder(activity2).setCustomTitle(linearLayout).setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                VideoDownloadManager.showQualitySelectionDialog$lambda$6(booleanRef, qualities, applicationContext, title, streamUrl, headers, subtitles, posterUrl, dialogInterface, i5);
            }
        }).setNegativeButton("Vazgeç", new DialogInterface.OnClickListener() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i5) {
                dialogInterface.dismiss();
            }
        }).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                VideoDownloadManager.showQualitySelectionDialog$lambda$8(booleanRef, title, dialogInterface);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence showQualitySelectionDialog$lambda$1(HlsVideoDownloader.AudioTrackOption it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return it.getName();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showQualitySelectionDialog$lambda$6(Ref.BooleanRef booleanRef, List list, Context context, String str, String str2, Map map, List list2, String str3, DialogInterface dialogInterface, int i) {
        booleanRef.element = true;
        HlsVideoDownloader.VideoQualityOption videoQualityOption = (HlsVideoDownloader.VideoQualityOption) list.get(i);
        VideoDownloadManager videoDownloadManager = INSTANCE;
        Intrinsics.checkNotNull(context);
        enqueueDownload$default(videoDownloadManager, context, str, str2, map, list2, videoQualityOption.getPlaylistUrl(), videoQualityOption.getCodecs(), Long.valueOf(videoQualityOption.getBandwidth()), videoQualityOption.getLabel(), str3, null, 1024, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showQualitySelectionDialog$lambda$8(Ref.BooleanRef booleanRef, String str, DialogInterface dialogInterface) {
        if (booleanRef.element || HlsVideoDownloader.INSTANCE.isDownloading(str)) {
            return;
        }
        INSTANCE.updateStatus(str, DownloadStatus.Idle.INSTANCE);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void enqueueDownload$default(VideoDownloadManager videoDownloadManager, Context context, String str, String str2, Map map, List list, String str3, String str4, Long l, String str5, String str6, Function0 function0, int i, Object obj) {
        videoDownloadManager.enqueueDownload(context, str, str2, (i & 8) != 0 ? MapsKt.emptyMap() : map, (i & 16) != 0 ? CollectionsKt.emptyList() : list, (i & 32) != 0 ? null : str3, (i & 64) != 0 ? null : str4, (i & 128) != 0 ? null : l, (i & 256) != 0 ? null : str5, (i & 512) != 0 ? null : str6, (i & 1024) != 0 ? null : function0);
    }

    public final void enqueueDownload(Context context, String title, String streamUrl, Map<String, String> headers, List<IframeVideoExtractor.ExtractedSubtitle> subtitles, String selectedVideoPlaylistUrl, String selectedVideoCodec, Long selectedBandwidth, String selectedQualityLabel, String posterUrl, Function0<Unit> onStarted) {
        String str;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        initNotificationChannel(context);
        String string = StringsKt.trim((CharSequence) streamUrl).toString();
        if (StringsKt.isBlank(string)) {
            Toast.makeText(context, "İndirme bağlantısı geçersiz.", 0).show();
            return;
        }
        String strSanitizeFileName = sanitizeFileName(title, "mp4");
        Log.d(TAG, "⚡ İndirme başlatılıyor: " + title + " (Dosya: " + strSanitizeFileName + ", Kalite: " + (selectedQualityLabel == null ? "Otomatik" : selectedQualityLabel) + ")");
        updateStatus(title, new DownloadStatus.Connecting(title));
        HlsDownloadService.Companion companion = HlsDownloadService.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        companion.start(applicationContext, title, string, headers, strSanitizeFileName, subtitles, selectedVideoPlaylistUrl, selectedVideoCodec, selectedBandwidth, posterUrl, selectedQualityLabel);
        String str2 = selectedQualityLabel;
        if (str2 == null || StringsKt.isBlank(str2)) {
            str = "";
        } else {
            str = " (" + selectedQualityLabel + ")";
        }
        Toast.makeText(context, "İndirme başlatıldı:\n" + title + str, 0).show();
        if (onStarted != null) {
            onStarted.invoke();
        }
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0234  */
    /* JADX WARN: Code duplicated, block: B:102:0x023b  */
    /* JADX WARN: Code duplicated, block: B:105:0x0243  */
    /* JADX WARN: Code duplicated, block: B:132:0x019b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:0x0253 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:51:0x0125  */
    /* JADX WARN: Code duplicated, block: B:54:0x0130 A[PHI: r0
      0x0130: PHI (r0v40 android.net.Uri) = (r0v39 android.net.Uri), (r0v84 android.net.Uri) binds: [B:50:0x0123, B:52:0x012c] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:57:0x0155 A[Catch: all -> 0x0169, TryCatch #3 {all -> 0x0169, blocks: (B:55:0x0144, B:57:0x0155, B:61:0x015f, B:63:0x0164), top: B:138:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x015d  */
    /* JADX WARN: Code duplicated, block: B:60:0x015e  */
    /* JADX WARN: Code duplicated, block: B:62:0x0163  */
    /* JADX WARN: Code duplicated, block: B:69:0x017a  */
    /* JADX WARN: Code duplicated, block: B:72:0x0180  */
    /* JADX WARN: Code duplicated, block: B:77:0x0195  */
    /* JADX WARN: Code duplicated, block: B:83:0x01be A[Catch: all -> 0x01d4, LOOP:1: B:81:0x01b8->B:83:0x01be, LOOP_END, TryCatch #0 {all -> 0x01d4, blocks: (B:80:0x019b, B:81:0x01b8, B:83:0x01be, B:84:0x01cb), top: B:132:0x019b }] */
    /* JADX WARN: Code duplicated, block: B:90:0x01eb  */
    /* JADX WARN: Code duplicated, block: B:94:0x01f6  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    public final List<DownloadedMediaItem> getAllDownloadedItems(Context context) {
        File[] fileArrListFiles;
        int i;
        String str;
        String str2;
        long jOptLong;
        String str3;
        Uri uriFindDownloadedFileUri;
        Uri uri;
        Object objM11376constructorimpl;
        File file;
        long j;
        Object objM11376constructorimpl2;
        Iterator it;
        long length;
        String absolutePath;
        File file2;
        String path;
        Intrinsics.checkNotNullParameter(context, "context");
        ArrayList arrayList = new ArrayList();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        File file3 = new File(context.getFilesDir(), "offline_hls");
        if (file3.exists() && file3.isDirectory()) {
            File[] fileArrListFiles2 = file3.listFiles(new FileFilter() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda6
                @Override // java.io.FileFilter
                public final boolean accept(File file4) {
                    return file4.isDirectory();
                }
            });
            if (fileArrListFiles2 == null) {
                fileArrListFiles2 = new File[0];
            }
            File[] fileArr = fileArrListFiles2;
            int length2 = fileArr.length;
            int i2 = 0;
            while (i2 < length2) {
                File file4 = fileArr[i2];
                if (new File(file4, "master.m3u8").exists() || new File(file4, "progressive.ok").exists()) {
                    File file5 = new File(file4, "metadata.json");
                    String element = file4.getName();
                    long jLastModified = file4.lastModified();
                    String str4 = "";
                    i = length2;
                    if (file5.exists()) {
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            VideoDownloadManager videoDownloadManager = this;
                            JSONObject jSONObject = new JSONObject(FilesKt.readText(file5, Charsets.UTF_8));
                            element = jSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, element);
                            String strOptString = jSONObject.optString("posterUrl", "");
                            Intrinsics.checkNotNull(strOptString);
                            str = !StringsKt.isBlank(strOptString) ? strOptString : null;
                            try {
                                String strOptString2 = jSONObject.optString("quality", "");
                                Intrinsics.checkNotNull(strOptString2);
                                str2 = !StringsKt.isBlank(strOptString2) ? strOptString2 : null;
                                String str5 = str;
                                i2 = i2;
                                try {
                                    long jOptLong2 = jSONObject.optLong("downloadedAt", 0L);
                                    if (jOptLong2 > 0) {
                                        jLastModified = jOptLong2;
                                    }
                                    jOptLong = jSONObject.optLong("fileSizeBytes", 0L);
                                    try {
                                        Result.m11376constructorimpl(Unit.INSTANCE);
                                        str3 = str5;
                                    } catch (Throwable th) {
                                        th = th;
                                        str = str5;
                                        Result.Companion companion2 = Result.INSTANCE;
                                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                                        str3 = str;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    str = str5;
                                    jOptLong = 0;
                                    Result.Companion companion3 = Result.INSTANCE;
                                    Result.m11376constructorimpl(ResultKt.createFailure(th));
                                    str3 = str;
                                    Intrinsics.checkNotNullExpressionValue(element, "element");
                                    uriFindDownloadedFileUri = findDownloadedFileUri(context, element);
                                    if (uriFindDownloadedFileUri == null) {
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        uriFindDownloadedFileUri = findLocalOfflineManifestUri(context, element);
                                        if (uriFindDownloadedFileUri != null) {
                                            uri = uriFindDownloadedFileUri;
                                            Intrinsics.checkNotNullExpressionValue(element, "element");
                                            Locale ROOT = Locale.ROOT;
                                            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                                            String lowerCase = element.toLowerCase(ROOT);
                                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                            linkedHashSet.add(lowerCase);
                                            try {
                                                Result.Companion companion4 = Result.INSTANCE;
                                                VideoDownloadManager videoDownloadManager2 = this;
                                                if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                                                    path = uri.getPath();
                                                    if (path == null) {
                                                        str4 = path;
                                                    }
                                                    file2 = new File(str4);
                                                } else {
                                                    file2 = null;
                                                }
                                                objM11376constructorimpl = Result.m11376constructorimpl(file2);
                                            } catch (Throwable th3) {
                                                Result.Companion companion5 = Result.INSTANCE;
                                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                                            }
                                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                                objM11376constructorimpl = null;
                                            }
                                            file = (File) objM11376constructorimpl;
                                            if (file == null) {
                                                j = 0;
                                            } else {
                                                j = 0;
                                            }
                                            if (jOptLong <= j) {
                                                try {
                                                    Result.Companion companion6 = Result.INSTANCE;
                                                    VideoDownloadManager videoDownloadManager3 = this;
                                                    Intrinsics.checkNotNull(file4);
                                                    it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                                        @Override // kotlin.jvm.functions.Function1
                                                        public final Object invoke(Object obj) {
                                                            return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                                        }
                                                    }).iterator();
                                                    length = 0;
                                                    while (it.hasNext()) {
                                                        length += ((File) it.next()).length();
                                                    }
                                                    objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                                                } catch (Throwable th4) {
                                                    Result.Companion companion7 = Result.INSTANCE;
                                                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th4));
                                                }
                                                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                    objM11376constructorimpl2 = 0L;
                                                }
                                                jOptLong = ((Number) objM11376constructorimpl2).longValue();
                                            }
                                            long j2 = jOptLong;
                                            if (file != null) {
                                                jLastModified = file.lastModified();
                                            }
                                            long j3 = jLastModified;
                                            Intrinsics.checkNotNullExpressionValue(element, "element");
                                            Triple<String, String, Boolean> titleComponents = parseTitleComponents(element);
                                            String strComponent1 = titleComponents.component1();
                                            String strComponent2 = titleComponents.component2();
                                            boolean zBooleanValue = titleComponents.component3().booleanValue();
                                            Intrinsics.checkNotNullExpressionValue(element, "element");
                                            if (file != null) {
                                                absolutePath = file.getAbsolutePath();
                                            } else {
                                                absolutePath = null;
                                            }
                                            String fileSize = formatFileSize(j2);
                                            if (str2 == null) {
                                                str2 = "HD";
                                            }
                                            arrayList.add(new DownloadedMediaItem(element, strComponent1, strComponent2, str3, uri, absolutePath, j2, fileSize, str2, j3, zBooleanValue));
                                        }
                                    } else {
                                        uri = uriFindDownloadedFileUri;
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        Locale ROOT2 = Locale.ROOT;
                                        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
                                        String lowerCase2 = element.toLowerCase(ROOT2);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                        linkedHashSet.add(lowerCase2);
                                        Result.Companion companion8 = Result.INSTANCE;
                                        VideoDownloadManager videoDownloadManager4 = this;
                                        if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                                            path = uri.getPath();
                                            if (path == null) {
                                                str4 = path;
                                            }
                                            file2 = new File(str4);
                                        } else {
                                            file2 = null;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(file2);
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        file = (File) objM11376constructorimpl;
                                        if (file == null) {
                                            j = 0;
                                        } else {
                                            j = 0;
                                        }
                                        if (jOptLong <= j) {
                                            Result.Companion companion9 = Result.INSTANCE;
                                            VideoDownloadManager videoDownloadManager5 = this;
                                            Intrinsics.checkNotNull(file4);
                                            it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                                @Override // kotlin.jvm.functions.Function1
                                                public final Object invoke(Object obj) {
                                                    return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                                }
                                            }).iterator();
                                            length = 0;
                                            while (it.hasNext()) {
                                                length += ((File) it.next()).length();
                                            }
                                            objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                objM11376constructorimpl2 = 0L;
                                            }
                                            jOptLong = ((Number) objM11376constructorimpl2).longValue();
                                        }
                                        long j4 = jOptLong;
                                        if (file != null) {
                                            jLastModified = file.lastModified();
                                        }
                                        long j5 = jLastModified;
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        Triple<String, String, Boolean> titleComponents2 = parseTitleComponents(element);
                                        String strComponent3 = titleComponents2.component1();
                                        String strComponent4 = titleComponents2.component2();
                                        boolean zBooleanValue2 = titleComponents2.component3().booleanValue();
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        if (file != null) {
                                            absolutePath = file.getAbsolutePath();
                                        } else {
                                            absolutePath = null;
                                        }
                                        String fileSize2 = formatFileSize(j4);
                                        if (str2 == null) {
                                            str2 = "HD";
                                        }
                                        arrayList.add(new DownloadedMediaItem(element, strComponent3, strComponent4, str3, uri, absolutePath, j4, fileSize2, str2, j5, zBooleanValue2));
                                    }
                                    i2++;
                                    length2 = i;
                                }
                            } catch (Throwable th5) {
                                th = th5;
                                str2 = null;
                                jOptLong = 0;
                                Result.Companion companion10 = Result.INSTANCE;
                                Result.m11376constructorimpl(ResultKt.createFailure(th));
                                str3 = str;
                                Intrinsics.checkNotNullExpressionValue(element, "element");
                                uriFindDownloadedFileUri = findDownloadedFileUri(context, element);
                                if (uriFindDownloadedFileUri == null) {
                                    Intrinsics.checkNotNullExpressionValue(element, "element");
                                    uriFindDownloadedFileUri = findLocalOfflineManifestUri(context, element);
                                    if (uriFindDownloadedFileUri != null) {
                                        uri = uriFindDownloadedFileUri;
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        Locale ROOT3 = Locale.ROOT;
                                        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
                                        String lowerCase3 = element.toLowerCase(ROOT3);
                                        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                                        linkedHashSet.add(lowerCase3);
                                        Result.Companion companion11 = Result.INSTANCE;
                                        VideoDownloadManager videoDownloadManager6 = this;
                                        if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                                            path = uri.getPath();
                                            if (path == null) {
                                                str4 = path;
                                            }
                                            file2 = new File(str4);
                                        } else {
                                            file2 = null;
                                        }
                                        objM11376constructorimpl = Result.m11376constructorimpl(file2);
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        file = (File) objM11376constructorimpl;
                                        if (file == null) {
                                            j = 0;
                                        } else {
                                            j = 0;
                                        }
                                        if (jOptLong <= j) {
                                            Result.Companion companion12 = Result.INSTANCE;
                                            VideoDownloadManager videoDownloadManager7 = this;
                                            Intrinsics.checkNotNull(file4);
                                            it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                                @Override // kotlin.jvm.functions.Function1
                                                public final Object invoke(Object obj) {
                                                    return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                                }
                                            }).iterator();
                                            length = 0;
                                            while (it.hasNext()) {
                                                length += ((File) it.next()).length();
                                            }
                                            objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                                objM11376constructorimpl2 = 0L;
                                            }
                                            jOptLong = ((Number) objM11376constructorimpl2).longValue();
                                        }
                                        long j6 = jOptLong;
                                        if (file != null) {
                                            jLastModified = file.lastModified();
                                        }
                                        long j7 = jLastModified;
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        Triple<String, String, Boolean> titleComponents3 = parseTitleComponents(element);
                                        String strComponent5 = titleComponents3.component1();
                                        String strComponent6 = titleComponents3.component2();
                                        boolean zBooleanValue3 = titleComponents3.component3().booleanValue();
                                        Intrinsics.checkNotNullExpressionValue(element, "element");
                                        if (file != null) {
                                            absolutePath = file.getAbsolutePath();
                                        } else {
                                            absolutePath = null;
                                        }
                                        String fileSize3 = formatFileSize(j6);
                                        if (str2 == null) {
                                            str2 = "HD";
                                        }
                                        arrayList.add(new DownloadedMediaItem(element, strComponent5, strComponent6, str3, uri, absolutePath, j6, fileSize3, str2, j7, zBooleanValue3));
                                    }
                                } else {
                                    uri = uriFindDownloadedFileUri;
                                    Intrinsics.checkNotNullExpressionValue(element, "element");
                                    Locale ROOT4 = Locale.ROOT;
                                    Intrinsics.checkNotNullExpressionValue(ROOT4, "ROOT");
                                    String lowerCase4 = element.toLowerCase(ROOT4);
                                    Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                                    linkedHashSet.add(lowerCase4);
                                    Result.Companion companion13 = Result.INSTANCE;
                                    VideoDownloadManager videoDownloadManager8 = this;
                                    if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                                        path = uri.getPath();
                                        if (path == null) {
                                            str4 = path;
                                        }
                                        file2 = new File(str4);
                                    } else {
                                        file2 = null;
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(file2);
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    file = (File) objM11376constructorimpl;
                                    if (file == null) {
                                        j = 0;
                                    } else {
                                        j = 0;
                                    }
                                    if (jOptLong <= j) {
                                        Result.Companion companion14 = Result.INSTANCE;
                                        VideoDownloadManager videoDownloadManager9 = this;
                                        Intrinsics.checkNotNull(file4);
                                        it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                            @Override // kotlin.jvm.functions.Function1
                                            public final Object invoke(Object obj) {
                                                return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                            }
                                        }).iterator();
                                        length = 0;
                                        while (it.hasNext()) {
                                            length += ((File) it.next()).length();
                                        }
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                            objM11376constructorimpl2 = 0L;
                                        }
                                        jOptLong = ((Number) objM11376constructorimpl2).longValue();
                                    }
                                    long j8 = jOptLong;
                                    if (file != null) {
                                        jLastModified = file.lastModified();
                                    }
                                    long j9 = jLastModified;
                                    Intrinsics.checkNotNullExpressionValue(element, "element");
                                    Triple<String, String, Boolean> titleComponents4 = parseTitleComponents(element);
                                    String strComponent7 = titleComponents4.component1();
                                    String strComponent8 = titleComponents4.component2();
                                    boolean zBooleanValue4 = titleComponents4.component3().booleanValue();
                                    Intrinsics.checkNotNullExpressionValue(element, "element");
                                    if (file != null) {
                                        absolutePath = file.getAbsolutePath();
                                    } else {
                                        absolutePath = null;
                                    }
                                    String fileSize4 = formatFileSize(j8);
                                    if (str2 == null) {
                                        str2 = "HD";
                                    }
                                    arrayList.add(new DownloadedMediaItem(element, strComponent7, strComponent8, str3, uri, absolutePath, j8, fileSize4, str2, j9, zBooleanValue4));
                                }
                                i2++;
                                length2 = i;
                            }
                        } catch (Throwable th6) {
                            th = th6;
                            str = null;
                        }
                    } else {
                        i2 = i2;
                        str2 = null;
                        jOptLong = 0;
                        str3 = null;
                    }
                    Intrinsics.checkNotNullExpressionValue(element, "element");
                    uriFindDownloadedFileUri = findDownloadedFileUri(context, element);
                    if (uriFindDownloadedFileUri == null) {
                        Intrinsics.checkNotNullExpressionValue(element, "element");
                        uriFindDownloadedFileUri = findLocalOfflineManifestUri(context, element);
                        if (uriFindDownloadedFileUri != null) {
                            uri = uriFindDownloadedFileUri;
                            Intrinsics.checkNotNullExpressionValue(element, "element");
                            Locale ROOT5 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT5, "ROOT");
                            String lowerCase5 = element.toLowerCase(ROOT5);
                            Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                            linkedHashSet.add(lowerCase5);
                            Result.Companion companion15 = Result.INSTANCE;
                            VideoDownloadManager videoDownloadManager10 = this;
                            if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                                path = uri.getPath();
                                if (path == null) {
                                    str4 = path;
                                }
                                file2 = new File(str4);
                            } else {
                                file2 = null;
                            }
                            objM11376constructorimpl = Result.m11376constructorimpl(file2);
                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                objM11376constructorimpl = null;
                            }
                            file = (File) objM11376constructorimpl;
                            if (file == null && file.exists()) {
                                j = 0;
                                if (file.length() > 0) {
                                    jOptLong = file.length();
                                }
                            } else {
                                j = 0;
                            }
                            if (jOptLong <= j) {
                                Result.Companion companion16 = Result.INSTANCE;
                                VideoDownloadManager videoDownloadManager11 = this;
                                Intrinsics.checkNotNull(file4);
                                it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj) {
                                        return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                    }
                                }).iterator();
                                length = 0;
                                while (it.hasNext()) {
                                    length += ((File) it.next()).length();
                                }
                                objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                    objM11376constructorimpl2 = 0L;
                                }
                                jOptLong = ((Number) objM11376constructorimpl2).longValue();
                            }
                            long j10 = jOptLong;
                            if (file != null && file.exists() && file.lastModified() > 0) {
                                jLastModified = file.lastModified();
                            }
                            long j11 = jLastModified;
                            Intrinsics.checkNotNullExpressionValue(element, "element");
                            Triple<String, String, Boolean> titleComponents5 = parseTitleComponents(element);
                            String strComponent9 = titleComponents5.component1();
                            String strComponent10 = titleComponents5.component2();
                            boolean zBooleanValue5 = titleComponents5.component3().booleanValue();
                            Intrinsics.checkNotNullExpressionValue(element, "element");
                            if (file != null) {
                                absolutePath = file.getAbsolutePath();
                            } else {
                                absolutePath = null;
                            }
                            String fileSize5 = formatFileSize(j10);
                            if (str2 == null) {
                                str2 = "HD";
                            }
                            arrayList.add(new DownloadedMediaItem(element, strComponent9, strComponent10, str3, uri, absolutePath, j10, fileSize5, str2, j11, zBooleanValue5));
                        }
                    } else {
                        uri = uriFindDownloadedFileUri;
                        Intrinsics.checkNotNullExpressionValue(element, "element");
                        Locale ROOT6 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT6, "ROOT");
                        String lowerCase6 = element.toLowerCase(ROOT6);
                        Intrinsics.checkNotNullExpressionValue(lowerCase6, "toLowerCase(...)");
                        linkedHashSet.add(lowerCase6);
                        Result.Companion companion17 = Result.INSTANCE;
                        VideoDownloadManager videoDownloadManager12 = this;
                        if (Intrinsics.areEqual(uri.getScheme(), "file")) {
                            path = uri.getPath();
                            if (path == null) {
                                str4 = path;
                            }
                            file2 = new File(str4);
                        } else {
                            file2 = null;
                        }
                        objM11376constructorimpl = Result.m11376constructorimpl(file2);
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            objM11376constructorimpl = null;
                        }
                        file = (File) objM11376constructorimpl;
                        if (file == null) {
                            j = 0;
                        } else {
                            j = 0;
                        }
                        if (jOptLong <= j) {
                            Result.Companion companion18 = Result.INSTANCE;
                            VideoDownloadManager videoDownloadManager13 = this;
                            Intrinsics.checkNotNull(file4);
                            it = SequencesKt.filter(FilesKt.walkTopDown(file4), new Function1() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda0
                                @Override // kotlin.jvm.functions.Function1
                                public final Object invoke(Object obj) {
                                    return Boolean.valueOf(VideoDownloadManager.getAllDownloadedItems$lambda$3$0((File) obj));
                                }
                            }).iterator();
                            length = 0;
                            while (it.hasNext()) {
                                length += ((File) it.next()).length();
                            }
                            objM11376constructorimpl2 = Result.m11376constructorimpl(Long.valueOf(length));
                            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                objM11376constructorimpl2 = 0L;
                            }
                            jOptLong = ((Number) objM11376constructorimpl2).longValue();
                        }
                        long j12 = jOptLong;
                        if (file != null) {
                            jLastModified = file.lastModified();
                        }
                        long j13 = jLastModified;
                        Intrinsics.checkNotNullExpressionValue(element, "element");
                        Triple<String, String, Boolean> titleComponents6 = parseTitleComponents(element);
                        String strComponent11 = titleComponents6.component1();
                        String strComponent12 = titleComponents6.component2();
                        boolean zBooleanValue6 = titleComponents6.component3().booleanValue();
                        Intrinsics.checkNotNullExpressionValue(element, "element");
                        if (file != null) {
                            absolutePath = file.getAbsolutePath();
                        } else {
                            absolutePath = null;
                        }
                        String fileSize6 = formatFileSize(j12);
                        if (str2 == null) {
                            str2 = "HD";
                        }
                        arrayList.add(new DownloadedMediaItem(element, strComponent11, strComponent12, str3, uri, absolutePath, j12, fileSize6, str2, j13, zBooleanValue6));
                    }
                } else {
                    i = length2;
                    i2 = i2;
                }
                i2++;
                length2 = i;
            }
        }
        for (File file6 : getLegacyDownloadCandidateDirs(context)) {
            VideoDownloadManager videoDownloadManager14 = INSTANCE;
            try {
                Result.Companion companion19 = Result.INSTANCE;
                if (file6.exists() && file6.isDirectory() && (fileArrListFiles = file6.listFiles(new FileFilter() { // from class: com.gunes.tv.VideoDownloadManager$$ExternalSyntheticLambda1
                    @Override // java.io.FileFilter
                    public final boolean accept(File file7) {
                        return VideoDownloadManager.getAllDownloadedItems$lambda$4$0$0(file7);
                    }
                })) != null) {
                    for (File file7 : fileArrListFiles) {
                        String name = file7.getName();
                        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                        String strSubstringBeforeLast$default = StringsKt.substringBeforeLast$default(name, ".", (String) null, 2, (Object) null);
                        Locale ROOT7 = Locale.ROOT;
                        Intrinsics.checkNotNullExpressionValue(ROOT7, "ROOT");
                        String lowerCase7 = strSubstringBeforeLast$default.toLowerCase(ROOT7);
                        Intrinsics.checkNotNullExpressionValue(lowerCase7, "toLowerCase(...)");
                        if (!linkedHashSet.contains(lowerCase7) && file7.length() > 512000) {
                            Locale ROOT8 = Locale.ROOT;
                            Intrinsics.checkNotNullExpressionValue(ROOT8, "ROOT");
                            String lowerCase8 = strSubstringBeforeLast$default.toLowerCase(ROOT8);
                            Intrinsics.checkNotNullExpressionValue(lowerCase8, "toLowerCase(...)");
                            linkedHashSet.add(lowerCase8);
                            Triple<String, String, Boolean> titleComponents7 = videoDownloadManager14.parseTitleComponents(strSubstringBeforeLast$default);
                            String strComponent13 = titleComponents7.component1();
                            String strComponent14 = titleComponents7.component2();
                            boolean zBooleanValue7 = titleComponents7.component3().booleanValue();
                            Uri uriFromFile = Uri.fromFile(file7);
                            Intrinsics.checkNotNullExpressionValue(uriFromFile, "fromFile(...)");
                            arrayList.add(new DownloadedMediaItem(strSubstringBeforeLast$default, strComponent13, strComponent14, null, uriFromFile, file7.getAbsolutePath(), file7.length(), videoDownloadManager14.formatFileSize(file7.length()), "HD", file7.lastModified(), zBooleanValue7));
                        }
                    }
                }
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th7) {
                Result.Companion companion20 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th7));
            }
        }
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.VideoDownloadManager$getAllDownloadedItems$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((VideoDownloadManager.DownloadedMediaItem) t2).getDownloadDate()), Long.valueOf(((VideoDownloadManager.DownloadedMediaItem) t).getDownloadDate()));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean getAllDownloadedItems$lambda$3$0(File it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return it.isFile();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean getAllDownloadedItems$lambda$4$0$0(File file) {
        if (!file.isFile()) {
            return false;
        }
        String name = file.getName();
        Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
        return StringsKt.endsWith(name, ".mp4", true);
    }

    public final String formatFileSize(long bytes) {
        if (bytes <= 0) {
            return "0 MB";
        }
        double d = bytes;
        int iCoerceIn = RangesKt.coerceIn((int) (Math.log10(d) / Math.log10(1024.0d)), 0, 4);
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.US, "%.1f %s", Arrays.copyOf(new Object[]{Double.valueOf(d / Math.pow(1024.0d, iCoerceIn)), new String[]{"B", "KB", "MB", "GB", "TB"}[iCoerceIn]}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    private final Triple<String, String, Boolean> parseTitleComponents(String rawTitle) {
        String str = rawTitle;
        MatchResult matchResultFind$default = Regex.find$default(new Regex("^(.*?)\\s*-\\s*(\\d+\\.\\s*Sezon.*)$", RegexOption.IGNORE_CASE), str, 0, 2, null);
        if (matchResultFind$default != null) {
            return new Triple<>(StringsKt.trim((CharSequence) matchResultFind$default.getGroupValues().get(1)).toString(), StringsKt.trim((CharSequence) matchResultFind$default.getGroupValues().get(2)).toString(), true);
        }
        return new Triple<>(StringsKt.trim((CharSequence) str).toString(), null, false);
    }
}
