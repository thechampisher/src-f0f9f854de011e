package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Environment;
import androidx.autofill.HintConstants;
import androidx.core.content.ContextCompat;
import androidx.mediarouter.media.GlobalMediaRouter;
import androidx.room.RoomDatabaseKt;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Type;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u008e\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\b\u0002\b\u0007\u0018\u0000 \u008e\u00012\u00020\u0001:\u0002\u008e\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0006\u0010\u001f\u001a\u00020 J\u0006\u0010!\u001a\u00020 J\f\u0010\"\u001a\b\u0012\u0004\u0012\u00020 0\u001eJ0\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u00162\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u0017H\u0086@¢\u0006\u0002\u0010*J\u0016\u0010+\u001a\u00020,2\u0006\u0010%\u001a\u00020&H\u0086@¢\u0006\u0002\u0010-J:\u0010.\u001a\u00020/2\u0006\u0010%\u001a\u00020&2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u00162\b\b\u0002\u00100\u001a\u0002012\n\b\u0002\u0010)\u001a\u0004\u0018\u00010\u0017H\u0086@¢\u0006\u0002\u00102J\"\u00103\u001a\u0002042\u0006\u0010%\u001a\u00020&2\u0006\u00105\u001a\u00020 2\b\u0010)\u001a\u0004\u0018\u00010\u0017H\u0002J\u0018\u00106\u001a\u00020 2\u0006\u00107\u001a\u00020 2\u0006\u00108\u001a\u00020\u0017H\u0002J\u000e\u00109\u001a\b\u0012\u0004\u0012\u00020:0\u001eH\u0002J*\u0010;\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u0016H\u0002J&\u0010=\u001a\u00020>2\u0006\u0010?\u001a\u00020\u00172\u0006\u0010@\u001a\u00020\u00172\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u0016H\u0002J \u0010A\u001a\u00020>2\u0006\u0010B\u001a\u00020(2\u0006\u0010?\u001a\u00020\u00172\u0006\u0010@\u001a\u00020\u0017H\u0002J\u001c\u0010C\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u0016H\u0002J,\u0010D\u001a\u0018\u0012\u0004\u0012\u00020\u0017\u0012\u000e\u0012\f\u0012\u0004\u0012\u00020\u0017\u0012\u0002\b\u00030E0E2\f\u0010F\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016H\u0002J&\u0010G\u001a\u00020H2\u001c\u0010I\u001a\u0018\u0012\u0004\u0012\u00020\u0017\u0012\u000e\u0012\f\u0012\u0004\u0012\u00020\u0017\u0012\u0002\b\u00030E0EH\u0002J \u0010J\u001a\u00020H2\u0006\u0010K\u001a\u00020L2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010M\u001a\u00020\u0001H\u0002J\u001a\u0010N\u001a\u0004\u0018\u00010O2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010M\u001a\u00020\u0001H\u0002J:\u0010P\u001a\u00020Q2\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020S0\u001e2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u00162\u0006\u00105\u001a\u00020 H\u0002J\u001c\u0010T\u001a\b\u0012\u0004\u0012\u00020U0\u001e2\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001eH\u0002J\u001c\u0010V\u001a\b\u0012\u0004\u0012\u00020U0\u001e2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020S0\u001eH\u0002J8\u0010W\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020S0\u001e2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u0016H\u0002J\u0018\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020[2\u0006\u0010\\\u001a\u00020UH\u0002J\u0012\u0010]\u001a\u0004\u0018\u00010^2\u0006\u0010_\u001a\u00020\u0017H\u0002J\u0012\u0010`\u001a\u0004\u0018\u00010^2\u0006\u0010%\u001a\u00020&H\u0002J\u0012\u0010a\u001a\u0004\u0018\u00010b2\u0006\u0010%\u001a\u00020&H\u0002J6\u0010c\u001a\u000e\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u00170E2\f\u0010d\u001a\b\u0012\u0004\u0012\u00020Y0\u001e2\u0012\u0010e\u001a\u000e\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020 0EH\u0002J\u0014\u0010f\u001a\u00020H2\n\b\u0002\u0010g\u001a\u0004\u0018\u00010 H\u0002J\u0018\u0010h\u001a\u00020\u00172\u0006\u0010Z\u001a\u00020[2\u0006\u0010i\u001a\u00020\u0017H\u0002J0\u0010j\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\u0012\u0010k\u001a\u000e\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u00170EH\u0002J$\u0010l\u001a\u00020O2\u0006\u0010m\u001a\u00020O2\u0012\u0010k\u001a\u000e\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u00170EH\u0002J$\u0010n\u001a\u00020O2\u0006\u0010m\u001a\u00020O2\u0012\u0010k\u001a\u000e\u0012\u0004\u0012\u00020\u0017\u0012\u0004\u0012\u00020\u00170EH\u0002J,\u0010o\u001a\u00020H2\f\u0010<\u001a\b\u0012\u0004\u0012\u00020:0\u001e2\f\u0010'\u001a\b\u0012\u0004\u0012\u00020(0\u00162\u0006\u00100\u001a\u000201H\u0002J(\u0010p\u001a\u00020H2\u0006\u0010K\u001a\u00020L2\u0006\u0010q\u001a\u00020r2\u0006\u0010@\u001a\u00020\u00172\u0006\u0010s\u001a\u00020\u0017H\u0002J@\u0010t\u001a\u00020H2\f\u0010R\u001a\b\u0012\u0004\u0012\u00020S0\u001e2\f\u0010u\u001a\b\u0012\u0004\u0012\u00020v0\u001e2\f\u0010w\u001a\b\u0012\u0004\u0012\u00020x0\u001e2\u0006\u00100\u001a\u000201H\u0082@¢\u0006\u0002\u0010yJ2\u0010z\u001a\u00020H2\f\u0010{\u001a\b\u0012\u0004\u0012\u00020|0\u001e2\f\u0010}\u001a\b\u0012\u0004\u0012\u00020~0\u001e2\u0006\u00100\u001a\u000201H\u0082@¢\u0006\u0002\u0010\u007fJ\u0019\u0010\u0080\u0001\u001a\u00020H2\u0006\u0010K\u001a\u00020L2\u0006\u0010m\u001a\u00020OH\u0002J\u0019\u0010\u0081\u0001\u001a\b\u0012\u0004\u0012\u00020(0\u00162\b\u0010\u0082\u0001\u001a\u00030\u0083\u0001H\u0002J\u001a\u0010\u0084\u0001\u001a\u00020\u00172\u0006\u0010_\u001a\u00020\u00172\u0007\u0010\u0085\u0001\u001a\u00020\u0017H\u0002J\u0011\u0010\u0086\u0001\u001a\u00020>2\u0006\u0010_\u001a\u00020\u0017H\u0002J\u0012\u0010\u0087\u0001\u001a\u00020\u00172\u0007\u0010\u0088\u0001\u001a\u00020\u0017H\u0002J%\u0010\u0089\u0001\u001a\u00020H2\b\u0010\u008a\u0001\u001a\u00030\u008b\u00012\u0006\u00108\u001a\u00020\u00172\b\u0010\u008c\u0001\u001a\u00030\u008d\u0001H\u0002R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\n\u001a\u00020\u000b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000e\u0010\u000f\u001a\u0004\b\f\u0010\rR\u001b\u0010\u0010\u001a\u00020\u00118BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u000f\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00170\u001eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u008f\u0001"}, d2 = {"Lcom/gunes/tv/AppBackupManager;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "appContext", "kotlin.jvm.PlatformType", "gson", "Lcom/google/gson/Gson;", "database", "Lcom/gunes/tv/VodDatabase;", "getDatabase", "()Lcom/gunes/tv/VodDatabase;", "database$delegate", "Lkotlin/Lazy;", "dao", "Lcom/gunes/tv/VodDao;", "getDao", "()Lcom/gunes/tv/VodDao;", "dao$delegate", "providerPreferenceKeys", "", "", "favoritePreferenceKeys", "recentTvPreferenceKeys", "recentRadioPreferenceKeys", "languageExactKeys", "appearanceExactKeys", "appearancePrefixes", "", "getLocalBackupDirectory", "Ljava/io/File;", "createLocalBackupFile", "listLocalBackupFiles", "exportToUri", "Lcom/gunes/tv/BackupExportResult;", "uri", "Landroid/net/Uri;", "sections", "Lcom/gunes/tv/BackupSection;", HintConstants.AUTOFILL_HINT_PASSWORD, "(Landroid/net/Uri;Ljava/util/Set;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "readBackupPreview", "Lcom/gunes/tv/BackupPreviewResult;", "(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "importFromUri", "Lcom/gunes/tv/BackupImportResult;", "restoreMode", "Lcom/gunes/tv/RestoreMode;", "(Landroid/net/Uri;Ljava/util/Set;Lcom/gunes/tv/RestoreMode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "openBackupPackage", "Lcom/gunes/tv/OpenedBackupPackage;", "tempDir", "safeExtractZipEntry", "targetDir", "entryName", "collectSharedPreferenceBackups", "Lcom/gunes/tv/PreferenceFileBackup;", "filterPreferencesForSections", "preferences", "isPreferenceEntryIncluded", "", "fileName", "key", "controlsPreferenceEntry", "section", "getAffectedPreferenceNames", "snapshotPreferences", "", "names", "rollbackPreferences", "", "snapshot", "applyRawPreferenceValue", "editor", "Landroid/content/SharedPreferences$Editor;", "value", "toPreferenceEntry", "Lcom/gunes/tv/PreferenceEntry;", "prepareFilesForExport", "Lcom/gunes/tv/PreparedFilesResult;", "vodSources", "Lcom/gunes/tv/VodSource;", "collectProviderFileCandidates", "Lcom/gunes/tv/BackupFileCandidate;", "collectVodFileCandidates", "collectSelectedFileLocations", "createFileReference", "Lcom/gunes/tv/BackupFileRef;", FirebaseAnalytics.Param.INDEX, "", "candidate", "openInputStreamForLocation", "Ljava/io/InputStream;", FirebaseAnalytics.Param.LOCATION, "openBackupInputStream", "openBackupOutputStream", "Ljava/io/OutputStream;", "restoreFiles", "files", "extractedFiles", "cleanupOldRestoredFiles", "keepDirectory", "buildRestoredFileName", "preferredFileName", "patchPreferencesForRestoredFiles", "restoredLocations", "patchM3u8Providers", "entry", "patchHtmlProviders", "restorePreferencesForSections", "mergeProviderPreference", "prefs", "Landroid/content/SharedPreferences;", "backupJson", "restoreVodData", "watchlistItems", "Lcom/gunes/tv/WatchlistItem;", "playbackStates", "Lcom/gunes/tv/PlaybackState;", "(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "restoreUserChannelLists", "userLists", "Lcom/gunes/tv/UserChannelListEntity;", "userItems", "Lcom/gunes/tv/UserChannelListItemEntity;", "(Ljava/util/List;Ljava/util/List;Lcom/gunes/tv/RestoreMode;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "applyPreferenceEntry", "resolveAvailableSections", "payload", "Lcom/gunes/tv/BackupPayload;", "guessExtension", "fallback", "isLocalLocation", "sanitizeFileName", "name", "writeZipEntry", "zipOutput", "Ljava/util/zip/ZipOutputStream;", "bytes", "", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AppBackupManager {
    private static final String BACKUP_ENTRY_ENC = "backup.enc";
    private static final String BACKUP_ENTRY_FILES_PREFIX = "files/";
    private static final String BACKUP_ENTRY_JSON = "backup.json";
    private static final String BACKUP_ENTRY_METADATA_JSON = "metadata.json";
    public static final int BACKUP_FORMAT_VERSION = 3;
    private static final String IMPORTED_FILES_DIR = "restored_backup_files";
    private final Context appContext;
    private final Set<String> appearanceExactKeys;
    private final List<String> appearancePrefixes;

    /* JADX INFO: renamed from: dao$delegate, reason: from kotlin metadata */
    private final Lazy dao;

    /* JADX INFO: renamed from: database$delegate, reason: from kotlin metadata */
    private final Lazy database;
    private final Set<String> favoritePreferenceKeys;
    private final Gson gson;
    private final Set<String> languageExactKeys;
    private final Set<String> providerPreferenceKeys;
    private final Set<String> recentRadioPreferenceKeys;
    private final Set<String> recentTvPreferenceKeys;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;
        public static final /* synthetic */ int[] $EnumSwitchMapping$2;

        static {
            int[] iArr = new int[BackupSection.values().length];
            try {
                iArr[BackupSection.LIVE_TV_SOURCES.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[BackupSection.LIVE_TV_ACTIVITY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[BackupSection.VOD_DATA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[BackupSection.LANGUAGE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[BackupSection.APPEARANCE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[BackupSection.SEARCH_HISTORY.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[BackupSection.SUBTITLE_SETTINGS.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[BackupSection.PLAYER_SETTINGS.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[BackupSection.BROWSER_DATA.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr[BackupSection.SECURITY_SETTINGS.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[VodSource.SourceType.values().length];
            try {
                iArr2[VodSource.SourceType.DIZIPAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr2[VodSource.SourceType.M3U8.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            $EnumSwitchMapping$1 = iArr2;
            int[] iArr3 = new int[PreferenceType.values().length];
            try {
                iArr3[PreferenceType.STRING.ordinal()] = 1;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                iArr3[PreferenceType.INT.ordinal()] = 2;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                iArr3[PreferenceType.LONG.ordinal()] = 3;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                iArr3[PreferenceType.FLOAT.ordinal()] = 4;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                iArr3[PreferenceType.BOOLEAN.ordinal()] = 5;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                iArr3[PreferenceType.STRING_SET.ordinal()] = 6;
            } catch (NoSuchFieldError unused18) {
            }
            $EnumSwitchMapping$2 = iArr3;
        }
    }

    public AppBackupManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.appContext = context.getApplicationContext();
        this.gson = new Gson();
        this.database = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AppBackupManager$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AppBackupManager.database_delegate$lambda$0(this.f$0);
            }
        });
        this.dao = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.AppBackupManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return AppBackupManager.dao_delegate$lambda$0(this.f$0);
            }
        });
        this.providerPreferenceKeys = SetsKt.setOf((Object[]) new String[]{"serviceProviders", "m3u8Providers", "htmlProviders", "xtreamProviders", "macProviders", "mediaHubProviders"});
        this.favoritePreferenceKeys = SetsKt.setOf((Object[]) new String[]{"global_tv_favorites", "global_radio_favorites"});
        this.recentTvPreferenceKeys = SetsKt.setOf("recently_watched_channels");
        this.recentRadioPreferenceKeys = SetsKt.setOf("recently_watched_radios");
        this.languageExactKeys = SetsKt.setOf("app_language_tag");
        this.appearanceExactKeys = SetsKt.setOf((Object[]) new String[]{"theme_mode", "color_palette"});
        this.appearancePrefixes = CollectionsKt.listOf("custom_color_");
    }

    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0006\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\f\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082T¢\u0006\u0002\n\u0000¨\u0006\r"}, d2 = {"Lcom/gunes/tv/AppBackupManager$Companion;", "", "<init>", "()V", "BACKUP_FORMAT_VERSION", "", "BACKUP_ENTRY_METADATA_JSON", "", "BACKUP_ENTRY_JSON", "BACKUP_ENTRY_ENC", "BACKUP_ENTRY_FILES_PREFIX", "IMPORTED_FILES_DIR", "buildSuggestedFileName", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String buildSuggestedFileName() {
            return "gunes_tv_backup_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".gunesbackup";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDatabase database_delegate$lambda$0(AppBackupManager appBackupManager) {
        VodDatabase.Companion companion = VodDatabase.INSTANCE;
        Context appContext = appBackupManager.appContext;
        Intrinsics.checkNotNullExpressionValue(appContext, "appContext");
        return companion.getDatabase(appContext);
    }

    private final VodDatabase getDatabase() {
        return (VodDatabase) this.database.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final VodDao dao_delegate$lambda$0(AppBackupManager appBackupManager) {
        return appBackupManager.getDatabase().vodDao();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final VodDao getDao() {
        return (VodDao) this.dao.getValue();
    }

    public final File getLocalBackupDirectory() {
        File externalFilesDir = this.appContext.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
        if (externalFilesDir == null) {
            externalFilesDir = this.appContext.getFilesDir();
        }
        File file = new File(externalFilesDir, "backups");
        file.mkdirs();
        return file;
    }

    public final File createLocalBackupFile() {
        String str;
        File localBackupDirectory = getLocalBackupDirectory();
        String strBuildSuggestedFileName = INSTANCE.buildSuggestedFileName();
        File file = new File(localBackupDirectory, strBuildSuggestedFileName);
        if (!file.exists()) {
            return file;
        }
        String strSubstringAfterLast = StringsKt.substringAfterLast(strBuildSuggestedFileName, '.', "");
        String str2 = strSubstringAfterLast;
        if (!StringsKt.isBlank(str2)) {
            strBuildSuggestedFileName = StringsKt.removeSuffix(strBuildSuggestedFileName, (CharSequence) ("." + strSubstringAfterLast));
        }
        int i = 2;
        while (file.exists()) {
            if (StringsKt.isBlank(str2)) {
                str = strBuildSuggestedFileName + "_" + i;
            } else {
                str = strBuildSuggestedFileName + "_" + i + "." + strSubstringAfterLast;
            }
            i++;
            file = new File(localBackupDirectory, str);
        }
        return file;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x010e  */
    /* JADX WARN: Code duplicated, block: B:56:0x011a A[Catch: all -> 0x012b, TryCatch #3 {all -> 0x012b, blocks: (B:37:0x00b8, B:39:0x00c3, B:41:0x00c7, B:43:0x00cf, B:45:0x00df, B:51:0x0104, B:54:0x010f, B:56:0x011a, B:50:0x00fa, B:57:0x0120, B:58:0x0123, B:60:0x0127, B:47:0x00ee), top: B:72:0x00b8, inners: #2 }] */
    /* JADX WARN: Code duplicated, block: B:70:0x00ee A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:0x0120 A[SYNTHETIC] */
    public final List<File> listLocalBackupFiles() {
        Unit unit;
        Object objM11376constructorimpl;
        String absolutePath;
        String str;
        ArrayList<File> arrayList = new ArrayList();
        arrayList.add(getLocalBackupDirectory());
        try {
            Result.Companion companion = Result.INSTANCE;
            AppBackupManager appBackupManager = this;
            File[] externalFilesDirs = ContextCompat.getExternalFilesDirs(this.appContext, null);
            Intrinsics.checkNotNullExpressionValue(externalFilesDirs, "getExternalFilesDirs(...)");
            for (File file : externalFilesDirs) {
                if (file != null) {
                    File file2 = new File(file, "backups");
                    if (file2.exists() && file2.isDirectory()) {
                        arrayList.add(file2);
                    }
                    arrayList.add(file);
                }
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            AppBackupManager appBackupManager2 = this;
            File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (externalStoragePublicDirectory != null && externalStoragePublicDirectory.exists() && externalStoragePublicDirectory.canRead()) {
                arrayList.add(externalStoragePublicDirectory);
                File file3 = new File(externalStoragePublicDirectory, "backups");
                if (file3.exists() && file3.canRead()) {
                    arrayList.add(file3);
                }
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        ArrayList arrayList2 = new ArrayList();
        for (File file4 : arrayList) {
            try {
                Result.Companion companion5 = Result.INSTANCE;
                AppBackupManager appBackupManager3 = this;
                File[] fileArrListFiles = file4.listFiles();
                if (fileArrListFiles != null) {
                    for (File file5 : fileArrListFiles) {
                        if (file5.isFile()) {
                            String name = file5.getName();
                            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                            if (!StringsKt.endsWith(name, ".gunesbackup", true)) {
                                String name2 = file5.getName();
                                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                                if (StringsKt.endsWith(name2, ".zip", true)) {
                                    try {
                                        Result.Companion companion6 = Result.INSTANCE;
                                        objM11376constructorimpl = Result.m11376constructorimpl(file5.getCanonicalPath());
                                    } catch (Throwable th3) {
                                        Result.Companion companion7 = Result.INSTANCE;
                                        objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                                    }
                                    absolutePath = file5.getAbsolutePath();
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = absolutePath;
                                    }
                                    str = (String) objM11376constructorimpl;
                                    Intrinsics.checkNotNull(str);
                                    if (linkedHashSet.add(str)) {
                                        Intrinsics.checkNotNull(file5);
                                        arrayList2.add(file5);
                                    }
                                }
                            } else {
                                Result.Companion companion8 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(file5.getCanonicalPath());
                                absolutePath = file5.getAbsolutePath();
                                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                    objM11376constructorimpl = absolutePath;
                                }
                                str = (String) objM11376constructorimpl;
                                Intrinsics.checkNotNull(str);
                                if (linkedHashSet.add(str)) {
                                    Intrinsics.checkNotNull(file5);
                                    arrayList2.add(file5);
                                }
                            }
                        }
                    }
                    unit = Unit.INSTANCE;
                } else {
                    unit = null;
                }
                Result.m11376constructorimpl(unit);
            } catch (Throwable th4) {
                Result.Companion companion9 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th4));
            }
        }
        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.AppBackupManager$listLocalBackupFiles$$inlined$compareByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((File) t2).lastModified()), Long.valueOf(((File) t).lastModified()));
            }
        };
        return CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.AppBackupManager$listLocalBackupFiles$$inlined$thenBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                int iCompare = comparator.compare(t, t2);
                if (iCompare != 0) {
                    return iCompare;
                }
                String name3 = ((File) t).getName();
                Intrinsics.checkNotNullExpressionValue(name3, "getName(...)");
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                String lowerCase = name3.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String name4 = ((File) t2).getName();
                Intrinsics.checkNotNullExpressionValue(name4, "getName(...)");
                Locale US2 = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US2, "US");
                String lowerCase2 = name4.toLowerCase(US2);
                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                return ComparisonsKt.compareValues(lowerCase, lowerCase2);
            }
        });
    }

    public static /* synthetic */ Object exportToUri$default(AppBackupManager appBackupManager, Uri uri, Set set, String str, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            str = null;
        }
        return appBackupManager.exportToUri(uri, set, str, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AppBackupManager$exportToUri$2, reason: invalid class name */
    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/BackupExportResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AppBackupManager$exportToUri$2", f = "AppBackupManager.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, l = {GlobalMediaRouter.CallbackHandler.MSG_ROUTE_CHANGED, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_VOLUME_CHANGED, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_PRESENTATION_DISPLAY_CHANGED, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_DISCONNECTED, 267}, m = "invokeSuspend", n = {"tempDir", "allPreferences", "preferences", "includeVodData", "tempDir", "allPreferences", "preferences", "vodSources", "includeVodData", "tempDir", "allPreferences", "preferences", "vodSources", "watchlistItems", "includeVodData", "tempDir", "allPreferences", "preferences", "vodSources", "watchlistItems", "playbackStates", "userChannelListDb", "userChannelListDao", "includeVodData", "includeLiveSources", "tempDir", "allPreferences", "preferences", "vodSources", "watchlistItems", "playbackStates", "userChannelListDb", "userChannelListDao", "userLists", "includeVodData", "includeLiveSources"}, s = {"L$0", "L$1", "L$2", "Z$0", "L$0", "L$1", "L$2", "L$3", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "Z$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "Z$0", "Z$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "Z$0", "Z$1"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super BackupExportResult>, Object> {
        final /* synthetic */ String $password;
        final /* synthetic */ Set<BackupSection> $sections;
        final /* synthetic */ Uri $uri;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        boolean Z$0;
        boolean Z$1;
        int label;
        final /* synthetic */ AppBackupManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(Set<? extends BackupSection> set, AppBackupManager appBackupManager, String str, Uri uri, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$sections = set;
            this.this$0 = appBackupManager;
            this.$password = str;
            this.$uri = uri;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$sections, this.this$0, this.$password, this.$uri, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super BackupExportResult> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x03bf A[Catch: all -> 0x0427, TRY_LEAVE, TryCatch #4 {all -> 0x0427, blocks: (B:95:0x035f, B:97:0x0391, B:99:0x03af, B:100:0x03b9, B:102:0x03bf, B:104:0x03ee, B:110:0x03f9, B:111:0x03fc, B:112:0x03fd, B:98:0x03aa, B:103:0x03e0, B:108:0x03f7), top: B:143:0x035f, outer: #8, inners: #3, #5 }] */
        /* JADX WARN: Code duplicated, block: B:130:0x0437 A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:44:0x0159 A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:46:0x0179  */
        /* JADX WARN: Code duplicated, block: B:47:0x017b A[Catch: all -> 0x00db, PHI: r4 r5 r8 r11 r12 r13
          0x017b: PHI (r4v14 boolean) = (r4v11 boolean), (r4v45 boolean) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE]
          0x017b: PHI (r5v10 java.util.List) = (r5v6 java.util.List), (r5v35 java.util.List) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE]
          0x017b: PHI (r8v8 java.util.List) = (r8v4 java.util.List), (r8v35 java.util.List) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE]
          0x017b: PHI (r11v8 java.io.File) = (r11v4 java.io.File), (r11v20 java.io.File) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE]
          0x017b: PHI (r12v13 java.util.List) = (r12v8 java.util.List), (r12v25 java.util.List) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE]
          0x017b: PHI (r13v8 java.lang.Object) = (r13v5 java.lang.Object), (r13v22 java.lang.Object) binds: [B:45:0x0177, B:24:0x00bc] A[DONT_GENERATE, DONT_INLINE], TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:49:0x0186 A[Catch: all -> 0x00db, TRY_LEAVE, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:52:0x018d A[Catch: all -> 0x00c3, TRY_ENTER, TryCatch #1 {all -> 0x00c3, blocks: (B:20:0x009d, B:55:0x01b0, B:23:0x00b9, B:52:0x018d, B:57:0x01ba), top: B:138:0x0013 }] */
        /* JADX WARN: Code duplicated, block: B:54:0x01ae  */
        /* JADX WARN: Code duplicated, block: B:55:0x01b0 A[Catch: all -> 0x00c3, PHI: r4 r5 r7 r8 r11 r12 r13
          0x01b0: PHI (r4v17 boolean) = (r4v13 boolean), (r4v46 boolean) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r5v13 java.util.List) = (r5v9 java.util.List), (r5v37 java.util.List) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r7v8 java.lang.Object) = (r7v2 java.lang.Object), (r7v23 java.lang.Object) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r8v14 java.util.List) = (r8v7 java.util.List), (r8v38 java.util.List) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r11v11 java.util.List) = (r11v7 java.util.List), (r11v23 java.util.List) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r12v16 java.io.File) = (r12v12 java.io.File), (r12v27 java.io.File) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE]
          0x01b0: PHI (r13v12 java.util.List) = (r13v7 java.util.List), (r13v23 java.util.List) binds: [B:53:0x01ac, B:21:0x00a0] A[DONT_GENERATE, DONT_INLINE], TryCatch #1 {all -> 0x00c3, blocks: (B:20:0x009d, B:55:0x01b0, B:23:0x00b9, B:52:0x018d, B:57:0x01ba), top: B:138:0x0013 }] */
        /* JADX WARN: Code duplicated, block: B:57:0x01ba A[Catch: all -> 0x00c3, TRY_LEAVE, TryCatch #1 {all -> 0x00c3, blocks: (B:20:0x009d, B:55:0x01b0, B:23:0x00b9, B:52:0x018d, B:57:0x01ba), top: B:138:0x0013 }] */
        /* JADX WARN: Code duplicated, block: B:61:0x01de A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:63:0x0206  */
        /* JADX WARN: Code duplicated, block: B:64:0x0207  */
        /* JADX WARN: Code duplicated, block: B:67:0x0213 A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:69:0x021e A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:72:0x024d  */
        /* JADX WARN: Code duplicated, block: B:75:0x025d A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:78:0x0272 A[Catch: all -> 0x00db, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:82:0x027b  */
        /* JADX WARN: Code duplicated, block: B:86:0x02d1 A[Catch: all -> 0x00db, LOOP:0: B:84:0x02cb->B:86:0x02d1, LOOP_END, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:90:0x031f A[Catch: all -> 0x00db, LOOP:1: B:88:0x0319->B:90:0x031f, LOOP_END, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:93:0x0348 A[Catch: all -> 0x00db, TRY_LEAVE, TryCatch #7 {all -> 0x00db, blocks: (B:10:0x0043, B:73:0x0250, B:76:0x0264, B:78:0x0272, B:83:0x027c, B:84:0x02cb, B:86:0x02d1, B:87:0x02df, B:88:0x0319, B:90:0x031f, B:91:0x032d, B:93:0x0348, B:115:0x0405, B:128:0x0433, B:129:0x0436, B:130:0x0437, B:131:0x043e, B:65:0x020c, B:69:0x021e, B:75:0x025d, B:59:0x01bf, B:61:0x01de, B:67:0x0213, B:47:0x017b, B:28:0x00d5, B:40:0x0149, B:44:0x0159, B:49:0x0186, B:35:0x010d, B:37:0x012a, B:42:0x0152, B:126:0x0431, B:94:0x034e, B:114:0x0400, B:122:0x042b, B:123:0x042e), top: B:138:0x0013, inners: #0, #8 }] */
        /* JADX WARN: Code duplicated, block: B:97:0x0391 A[Catch: all -> 0x0427, TryCatch #4 {all -> 0x0427, blocks: (B:95:0x035f, B:97:0x0391, B:99:0x03af, B:100:0x03b9, B:102:0x03bf, B:104:0x03ee, B:110:0x03f9, B:111:0x03fc, B:112:0x03fd, B:98:0x03aa, B:103:0x03e0, B:108:0x03f7), top: B:143:0x035f, outer: #8, inners: #3, #5 }] */
        /* JADX WARN: Code duplicated, block: B:98:0x03aa A[Catch: all -> 0x0427, TryCatch #4 {all -> 0x0427, blocks: (B:95:0x035f, B:97:0x0391, B:99:0x03af, B:100:0x03b9, B:102:0x03bf, B:104:0x03ee, B:110:0x03f9, B:111:0x03fc, B:112:0x03fd, B:98:0x03aa, B:103:0x03e0, B:108:0x03f7), top: B:143:0x035f, outer: #8, inners: #3, #5 }] */
        /* JADX WARN: Not initialized variable reg: 12, insn: 0x00c4: MOVE (r11 I:??[OBJECT, ARRAY]) = (r12 I:??[OBJECT, ARRAY]), block:B:26:0x00c4 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            File file;
            File file2;
            File file3;
            List listCollectSharedPreferenceBackups;
            List listFilterPreferencesForSections;
            boolean zContains;
            List listEmptyList;
            Object allSourcesList;
            List list;
            List list2;
            List list3;
            List listEmptyList2;
            Object allWatchlistItems;
            List list4;
            List list5;
            List list6;
            File file4;
            List list7;
            List listEmptyList3;
            Object allPlaybackStates;
            List list8;
            List list9;
            List list10;
            List list11;
            List list12;
            boolean zContains2;
            UserChannelListDatabase database;
            UserChannelListDao userChannelListDao;
            List listEmptyList4;
            UserChannelListDao userChannelListDao2;
            UserChannelListDatabase userChannelListDatabase;
            boolean z;
            boolean z2;
            Object allLists;
            boolean z3;
            List list13;
            List listEmptyList5;
            List list14;
            Object allItems;
            List list15;
            List list16;
            List list17;
            PreparedFilesResult preparedFilesResultPrepareFilesForExport;
            String str;
            boolean z4;
            boolean z5;
            ArrayList arrayList;
            Iterator<T> it;
            BackupMetadata backupMetadata;
            ArrayList arrayList2;
            Iterator<T> it2;
            BackupPayload backupPayload;
            List list18;
            List list19;
            OutputStream outputStreamOpenBackupOutputStream;
            OutputStream outputStream;
            AppBackupManager appBackupManager;
            String str2;
            ZipOutputStream zipOutputStream;
            ZipOutputStream zipOutputStream2;
            byte[] bytes;
            FileInputStream fileInputStream;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                try {
                    if (i != 0) {
                        if (i == 1) {
                            zContains = this.Z$0;
                            listFilterPreferencesForSections = (List) this.L$2;
                            listCollectSharedPreferenceBackups = (List) this.L$1;
                            file3 = (File) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            allSourcesList = obj;
                        } else {
                            if (i == 2) {
                                zContains = this.Z$0;
                                list2 = (List) this.L$3;
                                list = (List) this.L$2;
                                List list20 = (List) this.L$1;
                                File file5 = (File) this.L$0;
                                ResultKt.throwOnFailure(obj);
                                list3 = list20;
                                file3 = file5;
                                allWatchlistItems = obj;
                                listEmptyList2 = (List) allWatchlistItems;
                                List list21 = list;
                                list4 = list2;
                                list5 = listEmptyList2;
                                list6 = list3;
                                file4 = file3;
                                list7 = list21;
                                if (zContains) {
                                    this.L$0 = file4;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list6);
                                    this.L$2 = list7;
                                    this.L$3 = list4;
                                    this.L$4 = list5;
                                    this.Z$0 = zContains;
                                    this.label = 3;
                                    allPlaybackStates = this.this$0.getDao().getAllPlaybackStates(this);
                                    if (allPlaybackStates != coroutine_suspended) {
                                        listEmptyList3 = (List) allPlaybackStates;
                                        List list22 = list6;
                                        list8 = list5;
                                        list9 = list22;
                                        list10 = list4;
                                        list11 = list7;
                                        file2 = file4;
                                        list12 = listEmptyList3;
                                        zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                        UserChannelListDatabase.Companion companion = UserChannelListDatabase.INSTANCE;
                                        Context context = this.this$0.appContext;
                                        Intrinsics.checkNotNullExpressionValue(context, "access$getAppContext$p(...)");
                                        database = companion.getDatabase(context);
                                        userChannelListDao = database.userChannelListDao();
                                        if (!zContains2) {
                                            listEmptyList4 = CollectionsKt.emptyList();
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = zContains2;
                                            z2 = zContains;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list23 = list13;
                                            List list24 = listEmptyList5;
                                            List list25 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str3 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto = BackupCrypto.INSTANCE;
                                            byte[] bytes2 = str3.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
                                            String strSha256 = backupCrypto.sha256(bytes2);
                                            long jCurrentTimeMillis = System.currentTimeMillis();
                                            Set<BackupSection> set = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set, 10));
                                            it = set.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha256);
                                            long createdAtEpochMs = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName = backupMetadata.getAppVersionName();
                                            List<String> includedSections = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files, 10));
                                            it2 = files.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs, appVersionName, includedSections, list19, list18, list25, list23, list14, list24, arrayList2, strSha256);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json, "toJson(...)");
                                            byte[] bytes3 = json.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes3, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes3);
                                            String json2 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json2, "toJson(...)");
                                            bytes = json2.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto2 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto2.encrypt(bytes, charArray));
                                            }
                                            for (PreparedBackupFile preparedBackupFile : preparedFilesResultPrepareFilesForExport.getFiles()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit2 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult;
                                        }
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list12;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                        this.L$7 = userChannelListDao;
                                        this.Z$0 = zContains;
                                        this.Z$1 = zContains2;
                                        this.label = 4;
                                        allLists = userChannelListDao.getAllLists(this);
                                        if (allLists != coroutine_suspended) {
                                            z2 = zContains;
                                            z3 = zContains2;
                                            listEmptyList4 = (List) allLists;
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = z3;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list26 = list13;
                                            List list27 = listEmptyList5;
                                            List list28 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str4 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto3 = BackupCrypto.INSTANCE;
                                            byte[] bytes4 = str4.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes4, "getBytes(...)");
                                            String strSha257 = backupCrypto3.sha256(bytes4);
                                            long jCurrentTimeMillis2 = System.currentTimeMillis();
                                            Set<BackupSection> set2 = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set2, 10));
                                            it = set2.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis2, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha257);
                                            long createdAtEpochMs2 = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName2 = backupMetadata.getAppVersionName();
                                            List<String> includedSections2 = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files2 = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files2, 10));
                                            it2 = files2.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs2, appVersionName2, includedSections2, list19, list18, list28, list26, list14, list27, arrayList2, strSha257);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json3 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json3, "toJson(...)");
                                            byte[] bytes5 = json3.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes5, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes5);
                                            String json4 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json4, "toJson(...)");
                                            bytes = json4.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto4 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray2 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray2, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto4.encrypt(bytes, charArray2));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit3 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit4 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult2 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult2;
                                        }
                                    }
                                } else {
                                    listEmptyList3 = CollectionsKt.emptyList();
                                    List list29 = list6;
                                    list8 = list5;
                                    list9 = list29;
                                    list10 = list4;
                                    list11 = list7;
                                    file2 = file4;
                                    list12 = listEmptyList3;
                                    zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                    UserChannelListDatabase.Companion companion2 = UserChannelListDatabase.INSTANCE;
                                    Context context2 = this.this$0.appContext;
                                    Intrinsics.checkNotNullExpressionValue(context2, "access$getAppContext$p(...)");
                                    database = companion2.getDatabase(context2);
                                    userChannelListDao = database.userChannelListDao();
                                    if (!zContains2) {
                                        listEmptyList4 = CollectionsKt.emptyList();
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = zContains2;
                                        z2 = zContains;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list210 = list13;
                                        List list211 = listEmptyList5;
                                        List list212 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str5 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto5 = BackupCrypto.INSTANCE;
                                        byte[] bytes6 = str5.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes6, "getBytes(...)");
                                        String strSha258 = backupCrypto5.sha256(bytes6);
                                        long jCurrentTimeMillis3 = System.currentTimeMillis();
                                        Set<BackupSection> set3 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set3, 10));
                                        it = set3.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis3, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha258);
                                        long createdAtEpochMs3 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName3 = backupMetadata.getAppVersionName();
                                        List<String> includedSections3 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files3 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files3, 10));
                                        it2 = files3.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs3, appVersionName3, includedSections3, list19, list18, list212, list210, list14, list211, arrayList2, strSha258);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json5 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json5, "toJson(...)");
                                        byte[] bytes7 = json5.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes7, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes7);
                                        String json6 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json6, "toJson(...)");
                                        bytes = json6.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto6 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray3 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray3, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto6.encrypt(bytes, charArray3));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit5 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit6 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult3 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult3;
                                    }
                                    this.L$0 = file2;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                    this.L$2 = list11;
                                    this.L$3 = list10;
                                    this.L$4 = list8;
                                    this.L$5 = list12;
                                    this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                    this.L$7 = userChannelListDao;
                                    this.Z$0 = zContains;
                                    this.Z$1 = zContains2;
                                    this.label = 4;
                                    allLists = userChannelListDao.getAllLists(this);
                                    if (allLists != coroutine_suspended) {
                                        z2 = zContains;
                                        z3 = zContains2;
                                        listEmptyList4 = (List) allLists;
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = z3;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list213 = list13;
                                        List list214 = listEmptyList5;
                                        List list215 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str6 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto7 = BackupCrypto.INSTANCE;
                                        byte[] bytes8 = str6.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes8, "getBytes(...)");
                                        String strSha259 = backupCrypto7.sha256(bytes8);
                                        long jCurrentTimeMillis4 = System.currentTimeMillis();
                                        Set<BackupSection> set4 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set4, 10));
                                        it = set4.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis4, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha259);
                                        long createdAtEpochMs4 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName4 = backupMetadata.getAppVersionName();
                                        List<String> includedSections4 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files4 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files4, 10));
                                        it2 = files4.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs4, appVersionName4, includedSections4, list19, list18, list215, list213, list14, list214, arrayList2, strSha259);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json7 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json7, "toJson(...)");
                                        byte[] bytes9 = json7.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes9, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes9);
                                        String json8 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json8, "toJson(...)");
                                        bytes = json8.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto8 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray4 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray4, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto8.encrypt(bytes, charArray4));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit7 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit8 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult4 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult4;
                                    }
                                }
                                return coroutine_suspended;
                            }
                            if (i == 3) {
                                zContains = this.Z$0;
                                list5 = (List) this.L$4;
                                List list30 = (List) this.L$3;
                                List list31 = (List) this.L$2;
                                List list32 = (List) this.L$1;
                                file4 = (File) this.L$0;
                                ResultKt.throwOnFailure(obj);
                                list6 = list32;
                                list7 = list31;
                                list4 = list30;
                                allPlaybackStates = obj;
                                listEmptyList3 = (List) allPlaybackStates;
                                List list216 = list6;
                                list8 = list5;
                                list9 = list216;
                                list10 = list4;
                                list11 = list7;
                                file2 = file4;
                                list12 = listEmptyList3;
                                zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                UserChannelListDatabase.Companion companion3 = UserChannelListDatabase.INSTANCE;
                                Context context3 = this.this$0.appContext;
                                Intrinsics.checkNotNullExpressionValue(context3, "access$getAppContext$p(...)");
                                database = companion3.getDatabase(context3);
                                userChannelListDao = database.userChannelListDao();
                                if (!zContains2) {
                                    listEmptyList4 = CollectionsKt.emptyList();
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = zContains2;
                                    z2 = zContains;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list217 = list13;
                                    List list218 = listEmptyList5;
                                    List list219 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str7 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto9 = BackupCrypto.INSTANCE;
                                    byte[] bytes10 = str7.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes10, "getBytes(...)");
                                    String strSha2510 = backupCrypto9.sha256(bytes10);
                                    long jCurrentTimeMillis5 = System.currentTimeMillis();
                                    Set<BackupSection> set5 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set5, 10));
                                    it = set5.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis5, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2510);
                                    long createdAtEpochMs5 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName5 = backupMetadata.getAppVersionName();
                                    List<String> includedSections5 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files5 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files5, 10));
                                    it2 = files5.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs5, appVersionName5, includedSections5, list19, list18, list219, list217, list14, list218, arrayList2, strSha2510);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json9 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json9, "toJson(...)");
                                    byte[] bytes11 = json9.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11);
                                    String json10 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json10, "toJson(...)");
                                    bytes = json10.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto10 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray5 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray5, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto10.encrypt(bytes, charArray5));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit9 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit10 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult5 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult5;
                                }
                                this.L$0 = file2;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                this.L$2 = list11;
                                this.L$3 = list10;
                                this.L$4 = list8;
                                this.L$5 = list12;
                                this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                this.L$7 = userChannelListDao;
                                this.Z$0 = zContains;
                                this.Z$1 = zContains2;
                                this.label = 4;
                                allLists = userChannelListDao.getAllLists(this);
                                if (allLists != coroutine_suspended) {
                                    z2 = zContains;
                                    z3 = zContains2;
                                    listEmptyList4 = (List) allLists;
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = z3;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list2110 = list13;
                                    List list2111 = listEmptyList5;
                                    List list2112 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str8 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto11 = BackupCrypto.INSTANCE;
                                    byte[] bytes12 = str8.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes12, "getBytes(...)");
                                    String strSha2511 = backupCrypto11.sha256(bytes12);
                                    long jCurrentTimeMillis6 = System.currentTimeMillis();
                                    Set<BackupSection> set6 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set6, 10));
                                    it = set6.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis6, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2511);
                                    long createdAtEpochMs6 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName6 = backupMetadata.getAppVersionName();
                                    List<String> includedSections6 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files6 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files6, 10));
                                    it2 = files6.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs6, appVersionName6, includedSections6, list19, list18, list2112, list2110, list14, list2111, arrayList2, strSha2511);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json11 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json11, "toJson(...)");
                                    byte[] bytes13 = json11.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes13, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes13);
                                    String json12 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json12, "toJson(...)");
                                    bytes = json12.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto12 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray6 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray6, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto12.encrypt(bytes, charArray6));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit11 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit12 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult6 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult6;
                                }
                                return coroutine_suspended;
                            }
                            if (i == 4) {
                                z3 = this.Z$1;
                                boolean z6 = this.Z$0;
                                UserChannelListDao userChannelListDao3 = (UserChannelListDao) this.L$7;
                                UserChannelListDatabase userChannelListDatabase2 = (UserChannelListDatabase) this.L$6;
                                list12 = (List) this.L$5;
                                list8 = (List) this.L$4;
                                list10 = (List) this.L$3;
                                list11 = (List) this.L$2;
                                list9 = (List) this.L$1;
                                File file6 = (File) this.L$0;
                                try {
                                    ResultKt.throwOnFailure(obj);
                                    file2 = file6;
                                    database = userChannelListDatabase2;
                                    userChannelListDao = userChannelListDao3;
                                    z2 = z6;
                                    allLists = obj;
                                    listEmptyList4 = (List) allLists;
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = z3;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                        }
                                        return coroutine_suspended;
                                    }
                                    listEmptyList5 = CollectionsKt.emptyList();
                                    list14 = listEmptyList4;
                                    List list2113 = list13;
                                    List list2114 = listEmptyList5;
                                    List list2115 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null || StringsKt.isBlank(str)) {
                                        z4 = true;
                                    } else {
                                        z4 = false;
                                    }
                                    z5 = !z4;
                                    String str9 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto13 = BackupCrypto.INSTANCE;
                                    byte[] bytes14 = str9.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes14, "getBytes(...)");
                                    String strSha2512 = backupCrypto13.sha256(bytes14);
                                    long jCurrentTimeMillis7 = System.currentTimeMillis();
                                    Set<BackupSection> set7 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set7, 10));
                                    it = set7.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis7, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2512);
                                    long createdAtEpochMs7 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName7 = backupMetadata.getAppVersionName();
                                    List<String> includedSections7 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files7 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files7, 10));
                                    it2 = files7.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs7, appVersionName7, includedSections7, list19, list18, list2115, list2113, list14, list2114, arrayList2, strSha2512);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    try {
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        try {
                                            zipOutputStream2 = zipOutputStream;
                                            String json13 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json13, "toJson(...)");
                                            byte[] bytes15 = json13.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes15, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes15);
                                            String json14 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json14, "toJson(...)");
                                            bytes = json14.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto14 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray7 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray7, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto14.encrypt(bytes, charArray7));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                try {
                                                    ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                    CloseableKt.closeFinally(fileInputStream, null);
                                                    zipOutputStream2.closeEntry();
                                                } catch (Throwable th) {
                                                    try {
                                                        throw th;
                                                    } catch (Throwable th2) {
                                                        CloseableKt.closeFinally(fileInputStream, th);
                                                        throw th2;
                                                    }
                                                }
                                            }
                                            Unit unit13 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit14 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult7 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult7;
                                        } catch (Throwable th3) {
                                            try {
                                                throw th3;
                                            } catch (Throwable th4) {
                                                CloseableKt.closeFinally(zipOutputStream, th3);
                                                throw th4;
                                            }
                                        }
                                    } catch (Throwable th5) {
                                        try {
                                            throw th5;
                                        } catch (Throwable th6) {
                                            CloseableKt.closeFinally(outputStream, th5);
                                            throw th6;
                                        }
                                    }
                                } catch (Throwable th7) {
                                    th = th7;
                                    file2 = file6;
                                    FilesKt.deleteRecursively(file2);
                                    throw th;
                                }
                            }
                            if (i != 5) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            list15 = (List) this.L$8;
                            list13 = (List) this.L$5;
                            List list33 = (List) this.L$4;
                            list16 = (List) this.L$3;
                            list17 = (List) this.L$2;
                            file2 = (File) this.L$0;
                            ResultKt.throwOnFailure(obj);
                            list8 = list33;
                            allItems = obj;
                        }
                        listEmptyList5 = (List) allItems;
                        list14 = list15;
                        list10 = list16;
                        list11 = list17;
                        List list2116 = list13;
                        List list2117 = listEmptyList5;
                        List list2118 = list8;
                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                        str = this.$password;
                        if (str != null) {
                            z4 = true;
                        } else {
                            z4 = true;
                        }
                        z5 = !z4;
                        String str10 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                        BackupCrypto backupCrypto15 = BackupCrypto.INSTANCE;
                        byte[] bytes16 = str10.getBytes(Charsets.UTF_8);
                        Intrinsics.checkNotNullExpressionValue(bytes16, "getBytes(...)");
                        String strSha2513 = backupCrypto15.sha256(bytes16);
                        long jCurrentTimeMillis8 = System.currentTimeMillis();
                        Set<BackupSection> set8 = this.$sections;
                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set8, 10));
                        it = set8.iterator();
                        while (it.hasNext()) {
                            arrayList.add(((BackupSection) it.next()).name());
                        }
                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis8, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2513);
                        long createdAtEpochMs8 = backupMetadata.getCreatedAtEpochMs();
                        String appVersionName8 = backupMetadata.getAppVersionName();
                        List<String> includedSections8 = backupMetadata.getIncludedSections();
                        List<PreparedBackupFile> files8 = preparedFilesResultPrepareFilesForExport.getFiles();
                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files8, 10));
                        it2 = files8.iterator();
                        while (it2.hasNext()) {
                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                        }
                        list18 = list10;
                        list19 = list11;
                        backupPayload = new BackupPayload(3, createdAtEpochMs8, appVersionName8, includedSections8, list19, list18, list2118, list2116, list14, list2117, arrayList2, strSha2513);
                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                        if (outputStreamOpenBackupOutputStream != null) {
                            throw new IOException("Backup output stream could not be opened.");
                        }
                        outputStream = outputStreamOpenBackupOutputStream;
                        appBackupManager = this.this$0;
                        str2 = this.$password;
                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                        zipOutputStream2 = zipOutputStream;
                        String json15 = appBackupManager.gson.toJson(backupMetadata);
                        Intrinsics.checkNotNullExpressionValue(json15, "toJson(...)");
                        byte[] bytes17 = json15.getBytes(Charsets.UTF_8);
                        Intrinsics.checkNotNullExpressionValue(bytes17, "getBytes(...)");
                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes17);
                        String json16 = appBackupManager.gson.toJson(backupPayload);
                        Intrinsics.checkNotNullExpressionValue(json16, "toJson(...)");
                        bytes = json16.getBytes(Charsets.UTF_8);
                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                        if (!z4) {
                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                        } else {
                            BackupCrypto backupCrypto16 = BackupCrypto.INSTANCE;
                            Intrinsics.checkNotNull(str2);
                            char[] charArray8 = str2.toCharArray();
                            Intrinsics.checkNotNullExpressionValue(charArray8, "toCharArray(...)");
                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto16.encrypt(bytes, charArray8));
                        }
                        while (r0.hasNext()) {
                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                            CloseableKt.closeFinally(fileInputStream, null);
                            zipOutputStream2.closeEntry();
                        }
                        Unit unit15 = Unit.INSTANCE;
                        CloseableKt.closeFinally(zipOutputStream, null);
                        Unit unit16 = Unit.INSTANCE;
                        CloseableKt.closeFinally(outputStream, null);
                        BackupExportResult backupExportResult8 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                        FilesKt.deleteRecursively(file2);
                        return backupExportResult8;
                    }
                    ResultKt.throwOnFailure(obj);
                    if (!this.$sections.isEmpty()) {
                        file3 = new File(this.this$0.appContext.getCacheDir(), "backup_export_" + System.currentTimeMillis());
                        file3.mkdirs();
                        AppBackupManager.cleanupOldRestoredFiles$default(this.this$0, null, 1, null);
                        listCollectSharedPreferenceBackups = this.this$0.collectSharedPreferenceBackups();
                        listFilterPreferencesForSections = this.this$0.filterPreferencesForSections(listCollectSharedPreferenceBackups, this.$sections);
                        zContains = this.$sections.contains(BackupSection.VOD_DATA);
                        if (zContains) {
                            this.L$0 = file3;
                            this.L$1 = SpillingKt.nullOutSpilledVariable(listCollectSharedPreferenceBackups);
                            this.L$2 = listFilterPreferencesForSections;
                            this.Z$0 = zContains;
                            this.label = 1;
                            allSourcesList = this.this$0.getDao().getAllSourcesList(this);
                            if (allSourcesList == coroutine_suspended) {
                            }
                        } else {
                            listEmptyList = CollectionsKt.emptyList();
                            List list34 = listCollectSharedPreferenceBackups;
                            list = listFilterPreferencesForSections;
                            list2 = listEmptyList;
                            list3 = list34;
                            if (zContains) {
                                this.L$0 = file3;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(list3);
                                this.L$2 = list;
                                this.L$3 = list2;
                                this.Z$0 = zContains;
                                this.label = 2;
                                allWatchlistItems = this.this$0.getDao().getAllWatchlistItems(this);
                                if (allWatchlistItems == coroutine_suspended) {
                                    listEmptyList2 = (List) allWatchlistItems;
                                    List list220 = list;
                                    list4 = list2;
                                    list5 = listEmptyList2;
                                    list6 = list3;
                                    file4 = file3;
                                    list7 = list220;
                                    if (zContains) {
                                        this.L$0 = file4;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list6);
                                        this.L$2 = list7;
                                        this.L$3 = list4;
                                        this.L$4 = list5;
                                        this.Z$0 = zContains;
                                        this.label = 3;
                                        allPlaybackStates = this.this$0.getDao().getAllPlaybackStates(this);
                                        if (allPlaybackStates != coroutine_suspended) {
                                            listEmptyList3 = (List) allPlaybackStates;
                                            List list2119 = list6;
                                            list8 = list5;
                                            list9 = list2119;
                                            list10 = list4;
                                            list11 = list7;
                                            file2 = file4;
                                            list12 = listEmptyList3;
                                            zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                            UserChannelListDatabase.Companion companion4 = UserChannelListDatabase.INSTANCE;
                                            Context context4 = this.this$0.appContext;
                                            Intrinsics.checkNotNullExpressionValue(context4, "access$getAppContext$p(...)");
                                            database = companion4.getDatabase(context4);
                                            userChannelListDao = database.userChannelListDao();
                                            if (!zContains2) {
                                                listEmptyList4 = CollectionsKt.emptyList();
                                                userChannelListDao2 = userChannelListDao;
                                                userChannelListDatabase = database;
                                                z = zContains2;
                                                z2 = zContains;
                                                list13 = list12;
                                                if (z) {
                                                    this.L$0 = file2;
                                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                    this.L$2 = list11;
                                                    this.L$3 = list10;
                                                    this.L$4 = list8;
                                                    this.L$5 = list13;
                                                    this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                    this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                    this.L$8 = listEmptyList4;
                                                    this.Z$0 = z2;
                                                    this.Z$1 = z;
                                                    this.label = 5;
                                                    allItems = userChannelListDao2.getAllItems(this);
                                                    if (allItems != coroutine_suspended) {
                                                        list15 = listEmptyList4;
                                                        list16 = list10;
                                                        list17 = list11;
                                                        listEmptyList5 = (List) allItems;
                                                        list14 = list15;
                                                        list10 = list16;
                                                        list11 = list17;
                                                    }
                                                } else {
                                                    listEmptyList5 = CollectionsKt.emptyList();
                                                    list14 = listEmptyList4;
                                                }
                                                List list21110 = list13;
                                                List list21111 = listEmptyList5;
                                                List list21112 = list8;
                                                preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                                str = this.$password;
                                                if (str != null) {
                                                    z4 = true;
                                                } else {
                                                    z4 = true;
                                                }
                                                z5 = !z4;
                                                String str11 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                                BackupCrypto backupCrypto17 = BackupCrypto.INSTANCE;
                                                byte[] bytes18 = str11.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes18, "getBytes(...)");
                                                String strSha2514 = backupCrypto17.sha256(bytes18);
                                                long jCurrentTimeMillis9 = System.currentTimeMillis();
                                                Set<BackupSection> set9 = this.$sections;
                                                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set9, 10));
                                                it = set9.iterator();
                                                while (it.hasNext()) {
                                                    arrayList.add(((BackupSection) it.next()).name());
                                                }
                                                backupMetadata = new BackupMetadata(3, jCurrentTimeMillis9, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2514);
                                                long createdAtEpochMs9 = backupMetadata.getCreatedAtEpochMs();
                                                String appVersionName9 = backupMetadata.getAppVersionName();
                                                List<String> includedSections9 = backupMetadata.getIncludedSections();
                                                List<PreparedBackupFile> files9 = preparedFilesResultPrepareFilesForExport.getFiles();
                                                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files9, 10));
                                                it2 = files9.iterator();
                                                while (it2.hasNext()) {
                                                    arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                                }
                                                list18 = list10;
                                                list19 = list11;
                                                backupPayload = new BackupPayload(3, createdAtEpochMs9, appVersionName9, includedSections9, list19, list18, list21112, list21110, list14, list21111, arrayList2, strSha2514);
                                                outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                                if (outputStreamOpenBackupOutputStream != null) {
                                                    throw new IOException("Backup output stream could not be opened.");
                                                }
                                                outputStream = outputStreamOpenBackupOutputStream;
                                                appBackupManager = this.this$0;
                                                str2 = this.$password;
                                                zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                                zipOutputStream2 = zipOutputStream;
                                                String json17 = appBackupManager.gson.toJson(backupMetadata);
                                                Intrinsics.checkNotNullExpressionValue(json17, "toJson(...)");
                                                byte[] bytes19 = json17.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes19, "getBytes(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes19);
                                                String json18 = appBackupManager.gson.toJson(backupPayload);
                                                Intrinsics.checkNotNullExpressionValue(json18, "toJson(...)");
                                                bytes = json18.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                if (!z4) {
                                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                                } else {
                                                    BackupCrypto backupCrypto18 = BackupCrypto.INSTANCE;
                                                    Intrinsics.checkNotNull(str2);
                                                    char[] charArray9 = str2.toCharArray();
                                                    Intrinsics.checkNotNullExpressionValue(charArray9, "toCharArray(...)");
                                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto18.encrypt(bytes, charArray9));
                                                }
                                                while (r0.hasNext()) {
                                                    zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                    fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                    ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                    CloseableKt.closeFinally(fileInputStream, null);
                                                    zipOutputStream2.closeEntry();
                                                }
                                                Unit unit17 = Unit.INSTANCE;
                                                CloseableKt.closeFinally(zipOutputStream, null);
                                                Unit unit18 = Unit.INSTANCE;
                                                CloseableKt.closeFinally(outputStream, null);
                                                BackupExportResult backupExportResult9 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                                FilesKt.deleteRecursively(file2);
                                                return backupExportResult9;
                                            }
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list12;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                            this.L$7 = userChannelListDao;
                                            this.Z$0 = zContains;
                                            this.Z$1 = zContains2;
                                            this.label = 4;
                                            allLists = userChannelListDao.getAllLists(this);
                                            if (allLists != coroutine_suspended) {
                                                z2 = zContains;
                                                z3 = zContains2;
                                                listEmptyList4 = (List) allLists;
                                                userChannelListDao2 = userChannelListDao;
                                                userChannelListDatabase = database;
                                                z = z3;
                                                list13 = list12;
                                                if (z) {
                                                    this.L$0 = file2;
                                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                    this.L$2 = list11;
                                                    this.L$3 = list10;
                                                    this.L$4 = list8;
                                                    this.L$5 = list13;
                                                    this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                    this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                    this.L$8 = listEmptyList4;
                                                    this.Z$0 = z2;
                                                    this.Z$1 = z;
                                                    this.label = 5;
                                                    allItems = userChannelListDao2.getAllItems(this);
                                                    if (allItems != coroutine_suspended) {
                                                        list15 = listEmptyList4;
                                                        list16 = list10;
                                                        list17 = list11;
                                                        listEmptyList5 = (List) allItems;
                                                        list14 = list15;
                                                        list10 = list16;
                                                        list11 = list17;
                                                    }
                                                } else {
                                                    listEmptyList5 = CollectionsKt.emptyList();
                                                    list14 = listEmptyList4;
                                                }
                                                List list21113 = list13;
                                                List list21114 = listEmptyList5;
                                                List list21115 = list8;
                                                preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                                str = this.$password;
                                                if (str != null) {
                                                    z4 = true;
                                                } else {
                                                    z4 = true;
                                                }
                                                z5 = !z4;
                                                String str12 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                                BackupCrypto backupCrypto19 = BackupCrypto.INSTANCE;
                                                byte[] bytes110 = str12.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes110, "getBytes(...)");
                                                String strSha2515 = backupCrypto19.sha256(bytes110);
                                                long jCurrentTimeMillis10 = System.currentTimeMillis();
                                                Set<BackupSection> set10 = this.$sections;
                                                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set10, 10));
                                                it = set10.iterator();
                                                while (it.hasNext()) {
                                                    arrayList.add(((BackupSection) it.next()).name());
                                                }
                                                backupMetadata = new BackupMetadata(3, jCurrentTimeMillis10, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2515);
                                                long createdAtEpochMs10 = backupMetadata.getCreatedAtEpochMs();
                                                String appVersionName10 = backupMetadata.getAppVersionName();
                                                List<String> includedSections10 = backupMetadata.getIncludedSections();
                                                List<PreparedBackupFile> files10 = preparedFilesResultPrepareFilesForExport.getFiles();
                                                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files10, 10));
                                                it2 = files10.iterator();
                                                while (it2.hasNext()) {
                                                    arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                                }
                                                list18 = list10;
                                                list19 = list11;
                                                backupPayload = new BackupPayload(3, createdAtEpochMs10, appVersionName10, includedSections10, list19, list18, list21115, list21113, list14, list21114, arrayList2, strSha2515);
                                                outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                                if (outputStreamOpenBackupOutputStream != null) {
                                                    throw new IOException("Backup output stream could not be opened.");
                                                }
                                                outputStream = outputStreamOpenBackupOutputStream;
                                                appBackupManager = this.this$0;
                                                str2 = this.$password;
                                                zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                                zipOutputStream2 = zipOutputStream;
                                                String json19 = appBackupManager.gson.toJson(backupMetadata);
                                                Intrinsics.checkNotNullExpressionValue(json19, "toJson(...)");
                                                byte[] bytes111 = json19.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes111, "getBytes(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes111);
                                                String json110 = appBackupManager.gson.toJson(backupPayload);
                                                Intrinsics.checkNotNullExpressionValue(json110, "toJson(...)");
                                                bytes = json110.getBytes(Charsets.UTF_8);
                                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                                if (!z4) {
                                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                                } else {
                                                    BackupCrypto backupCrypto110 = BackupCrypto.INSTANCE;
                                                    Intrinsics.checkNotNull(str2);
                                                    char[] charArray10 = str2.toCharArray();
                                                    Intrinsics.checkNotNullExpressionValue(charArray10, "toCharArray(...)");
                                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto110.encrypt(bytes, charArray10));
                                                }
                                                while (r0.hasNext()) {
                                                    zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                    fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                    ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                    CloseableKt.closeFinally(fileInputStream, null);
                                                    zipOutputStream2.closeEntry();
                                                }
                                                Unit unit19 = Unit.INSTANCE;
                                                CloseableKt.closeFinally(zipOutputStream, null);
                                                Unit unit110 = Unit.INSTANCE;
                                                CloseableKt.closeFinally(outputStream, null);
                                                BackupExportResult backupExportResult10 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                                FilesKt.deleteRecursively(file2);
                                                return backupExportResult10;
                                            }
                                        }
                                    } else {
                                        listEmptyList3 = CollectionsKt.emptyList();
                                        List list21116 = list6;
                                        list8 = list5;
                                        list9 = list21116;
                                        list10 = list4;
                                        list11 = list7;
                                        file2 = file4;
                                        list12 = listEmptyList3;
                                        zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                        UserChannelListDatabase.Companion companion5 = UserChannelListDatabase.INSTANCE;
                                        Context context5 = this.this$0.appContext;
                                        Intrinsics.checkNotNullExpressionValue(context5, "access$getAppContext$p(...)");
                                        database = companion5.getDatabase(context5);
                                        userChannelListDao = database.userChannelListDao();
                                        if (!zContains2) {
                                            listEmptyList4 = CollectionsKt.emptyList();
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = zContains2;
                                            z2 = zContains;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                    listEmptyList5 = (List) allItems;
                                                    list14 = list15;
                                                    list10 = list16;
                                                    list11 = list17;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list21117 = list13;
                                            List list21118 = listEmptyList5;
                                            List list21119 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str13 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto111 = BackupCrypto.INSTANCE;
                                            byte[] bytes112 = str13.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes112, "getBytes(...)");
                                            String strSha2516 = backupCrypto111.sha256(bytes112);
                                            long jCurrentTimeMillis11 = System.currentTimeMillis();
                                            Set<BackupSection> set11 = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set11, 10));
                                            it = set11.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis11, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2516);
                                            long createdAtEpochMs11 = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName11 = backupMetadata.getAppVersionName();
                                            List<String> includedSections11 = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files11 = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files11, 10));
                                            it2 = files11.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs11, appVersionName11, includedSections11, list19, list18, list21119, list21117, list14, list21118, arrayList2, strSha2516);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json111 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json111, "toJson(...)");
                                            byte[] bytes113 = json111.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes113, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes113);
                                            String json112 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json112, "toJson(...)");
                                            bytes = json112.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto112 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray11 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray11, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto112.encrypt(bytes, charArray11));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit111 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit112 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult11 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult11;
                                        }
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list12;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                        this.L$7 = userChannelListDao;
                                        this.Z$0 = zContains;
                                        this.Z$1 = zContains2;
                                        this.label = 4;
                                        allLists = userChannelListDao.getAllLists(this);
                                        if (allLists != coroutine_suspended) {
                                            z2 = zContains;
                                            z3 = zContains2;
                                            listEmptyList4 = (List) allLists;
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = z3;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                    listEmptyList5 = (List) allItems;
                                                    list14 = list15;
                                                    list10 = list16;
                                                    list11 = list17;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list211110 = list13;
                                            List list211111 = listEmptyList5;
                                            List list211112 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str14 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto113 = BackupCrypto.INSTANCE;
                                            byte[] bytes114 = str14.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes114, "getBytes(...)");
                                            String strSha2517 = backupCrypto113.sha256(bytes114);
                                            long jCurrentTimeMillis12 = System.currentTimeMillis();
                                            Set<BackupSection> set12 = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set12, 10));
                                            it = set12.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis12, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2517);
                                            long createdAtEpochMs12 = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName12 = backupMetadata.getAppVersionName();
                                            List<String> includedSections12 = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files12 = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files12, 10));
                                            it2 = files12.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs12, appVersionName12, includedSections12, list19, list18, list211112, list211110, list14, list211111, arrayList2, strSha2517);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json113 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json113, "toJson(...)");
                                            byte[] bytes115 = json113.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes115, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes115);
                                            String json114 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json114, "toJson(...)");
                                            bytes = json114.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto114 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray12 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray12, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto114.encrypt(bytes, charArray12));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit113 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit114 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult12 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult12;
                                        }
                                    }
                                }
                            } else {
                                listEmptyList2 = CollectionsKt.emptyList();
                                List list221 = list;
                                list4 = list2;
                                list5 = listEmptyList2;
                                list6 = list3;
                                file4 = file3;
                                list7 = list221;
                                if (zContains) {
                                    this.L$0 = file4;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list6);
                                    this.L$2 = list7;
                                    this.L$3 = list4;
                                    this.L$4 = list5;
                                    this.Z$0 = zContains;
                                    this.label = 3;
                                    allPlaybackStates = this.this$0.getDao().getAllPlaybackStates(this);
                                    if (allPlaybackStates != coroutine_suspended) {
                                        listEmptyList3 = (List) allPlaybackStates;
                                        List list211113 = list6;
                                        list8 = list5;
                                        list9 = list211113;
                                        list10 = list4;
                                        list11 = list7;
                                        file2 = file4;
                                        list12 = listEmptyList3;
                                        zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                        UserChannelListDatabase.Companion companion6 = UserChannelListDatabase.INSTANCE;
                                        Context context6 = this.this$0.appContext;
                                        Intrinsics.checkNotNullExpressionValue(context6, "access$getAppContext$p(...)");
                                        database = companion6.getDatabase(context6);
                                        userChannelListDao = database.userChannelListDao();
                                        if (!zContains2) {
                                            listEmptyList4 = CollectionsKt.emptyList();
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = zContains2;
                                            z2 = zContains;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                    listEmptyList5 = (List) allItems;
                                                    list14 = list15;
                                                    list10 = list16;
                                                    list11 = list17;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list211114 = list13;
                                            List list211115 = listEmptyList5;
                                            List list211116 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str15 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto115 = BackupCrypto.INSTANCE;
                                            byte[] bytes116 = str15.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes116, "getBytes(...)");
                                            String strSha2518 = backupCrypto115.sha256(bytes116);
                                            long jCurrentTimeMillis13 = System.currentTimeMillis();
                                            Set<BackupSection> set13 = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set13, 10));
                                            it = set13.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis13, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2518);
                                            long createdAtEpochMs13 = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName13 = backupMetadata.getAppVersionName();
                                            List<String> includedSections13 = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files13 = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files13, 10));
                                            it2 = files13.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs13, appVersionName13, includedSections13, list19, list18, list211116, list211114, list14, list211115, arrayList2, strSha2518);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json115 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json115, "toJson(...)");
                                            byte[] bytes117 = json115.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes117, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes117);
                                            String json116 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json116, "toJson(...)");
                                            bytes = json116.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto116 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray13 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray13, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto116.encrypt(bytes, charArray13));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit115 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit116 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult13 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult13;
                                        }
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list12;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                        this.L$7 = userChannelListDao;
                                        this.Z$0 = zContains;
                                        this.Z$1 = zContains2;
                                        this.label = 4;
                                        allLists = userChannelListDao.getAllLists(this);
                                        if (allLists != coroutine_suspended) {
                                            z2 = zContains;
                                            z3 = zContains2;
                                            listEmptyList4 = (List) allLists;
                                            userChannelListDao2 = userChannelListDao;
                                            userChannelListDatabase = database;
                                            z = z3;
                                            list13 = list12;
                                            if (z) {
                                                this.L$0 = file2;
                                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                                this.L$2 = list11;
                                                this.L$3 = list10;
                                                this.L$4 = list8;
                                                this.L$5 = list13;
                                                this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                                this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                                this.L$8 = listEmptyList4;
                                                this.Z$0 = z2;
                                                this.Z$1 = z;
                                                this.label = 5;
                                                allItems = userChannelListDao2.getAllItems(this);
                                                if (allItems != coroutine_suspended) {
                                                    list15 = listEmptyList4;
                                                    list16 = list10;
                                                    list17 = list11;
                                                    listEmptyList5 = (List) allItems;
                                                    list14 = list15;
                                                    list10 = list16;
                                                    list11 = list17;
                                                }
                                            } else {
                                                listEmptyList5 = CollectionsKt.emptyList();
                                                list14 = listEmptyList4;
                                            }
                                            List list211117 = list13;
                                            List list211118 = listEmptyList5;
                                            List list211119 = list8;
                                            preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                            str = this.$password;
                                            if (str != null) {
                                                z4 = true;
                                            } else {
                                                z4 = true;
                                            }
                                            z5 = !z4;
                                            String str16 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                            BackupCrypto backupCrypto117 = BackupCrypto.INSTANCE;
                                            byte[] bytes118 = str16.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes118, "getBytes(...)");
                                            String strSha2519 = backupCrypto117.sha256(bytes118);
                                            long jCurrentTimeMillis14 = System.currentTimeMillis();
                                            Set<BackupSection> set14 = this.$sections;
                                            arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set14, 10));
                                            it = set14.iterator();
                                            while (it.hasNext()) {
                                                arrayList.add(((BackupSection) it.next()).name());
                                            }
                                            backupMetadata = new BackupMetadata(3, jCurrentTimeMillis14, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha2519);
                                            long createdAtEpochMs14 = backupMetadata.getCreatedAtEpochMs();
                                            String appVersionName14 = backupMetadata.getAppVersionName();
                                            List<String> includedSections14 = backupMetadata.getIncludedSections();
                                            List<PreparedBackupFile> files14 = preparedFilesResultPrepareFilesForExport.getFiles();
                                            arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files14, 10));
                                            it2 = files14.iterator();
                                            while (it2.hasNext()) {
                                                arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                            }
                                            list18 = list10;
                                            list19 = list11;
                                            backupPayload = new BackupPayload(3, createdAtEpochMs14, appVersionName14, includedSections14, list19, list18, list211119, list211117, list14, list211118, arrayList2, strSha2519);
                                            outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                            if (outputStreamOpenBackupOutputStream != null) {
                                                throw new IOException("Backup output stream could not be opened.");
                                            }
                                            outputStream = outputStreamOpenBackupOutputStream;
                                            appBackupManager = this.this$0;
                                            str2 = this.$password;
                                            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                            zipOutputStream2 = zipOutputStream;
                                            String json117 = appBackupManager.gson.toJson(backupMetadata);
                                            Intrinsics.checkNotNullExpressionValue(json117, "toJson(...)");
                                            byte[] bytes119 = json117.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes119, "getBytes(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes119);
                                            String json118 = appBackupManager.gson.toJson(backupPayload);
                                            Intrinsics.checkNotNullExpressionValue(json118, "toJson(...)");
                                            bytes = json118.getBytes(Charsets.UTF_8);
                                            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                            if (!z4) {
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                            } else {
                                                BackupCrypto backupCrypto118 = BackupCrypto.INSTANCE;
                                                Intrinsics.checkNotNull(str2);
                                                char[] charArray14 = str2.toCharArray();
                                                Intrinsics.checkNotNullExpressionValue(charArray14, "toCharArray(...)");
                                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto118.encrypt(bytes, charArray14));
                                            }
                                            while (r0.hasNext()) {
                                                zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                                fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                                ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                                CloseableKt.closeFinally(fileInputStream, null);
                                                zipOutputStream2.closeEntry();
                                            }
                                            Unit unit117 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(zipOutputStream, null);
                                            Unit unit118 = Unit.INSTANCE;
                                            CloseableKt.closeFinally(outputStream, null);
                                            BackupExportResult backupExportResult14 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                            FilesKt.deleteRecursively(file2);
                                            return backupExportResult14;
                                        }
                                    }
                                } else {
                                    listEmptyList3 = CollectionsKt.emptyList();
                                    List list2111110 = list6;
                                    list8 = list5;
                                    list9 = list2111110;
                                    list10 = list4;
                                    list11 = list7;
                                    file2 = file4;
                                    list12 = listEmptyList3;
                                    zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                    UserChannelListDatabase.Companion companion7 = UserChannelListDatabase.INSTANCE;
                                    Context context7 = this.this$0.appContext;
                                    Intrinsics.checkNotNullExpressionValue(context7, "access$getAppContext$p(...)");
                                    database = companion7.getDatabase(context7);
                                    userChannelListDao = database.userChannelListDao();
                                    if (!zContains2) {
                                        listEmptyList4 = CollectionsKt.emptyList();
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = zContains2;
                                        z2 = zContains;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                                listEmptyList5 = (List) allItems;
                                                list14 = list15;
                                                list10 = list16;
                                                list11 = list17;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list2111111 = list13;
                                        List list2111112 = listEmptyList5;
                                        List list2111113 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str17 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto119 = BackupCrypto.INSTANCE;
                                        byte[] bytes1110 = str17.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1110, "getBytes(...)");
                                        String strSha25110 = backupCrypto119.sha256(bytes1110);
                                        long jCurrentTimeMillis15 = System.currentTimeMillis();
                                        Set<BackupSection> set15 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set15, 10));
                                        it = set15.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis15, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25110);
                                        long createdAtEpochMs15 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName15 = backupMetadata.getAppVersionName();
                                        List<String> includedSections15 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files15 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files15, 10));
                                        it2 = files15.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs15, appVersionName15, includedSections15, list19, list18, list2111113, list2111111, list14, list2111112, arrayList2, strSha25110);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json119 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json119, "toJson(...)");
                                        byte[] bytes1111 = json119.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1111, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes1111);
                                        String json1110 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json1110, "toJson(...)");
                                        bytes = json1110.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto1110 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray15 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray15, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto1110.encrypt(bytes, charArray15));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit119 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit1110 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult15 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult15;
                                    }
                                    this.L$0 = file2;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                    this.L$2 = list11;
                                    this.L$3 = list10;
                                    this.L$4 = list8;
                                    this.L$5 = list12;
                                    this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                    this.L$7 = userChannelListDao;
                                    this.Z$0 = zContains;
                                    this.Z$1 = zContains2;
                                    this.label = 4;
                                    allLists = userChannelListDao.getAllLists(this);
                                    if (allLists != coroutine_suspended) {
                                        z2 = zContains;
                                        z3 = zContains2;
                                        listEmptyList4 = (List) allLists;
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = z3;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                                listEmptyList5 = (List) allItems;
                                                list14 = list15;
                                                list10 = list16;
                                                list11 = list17;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list2111114 = list13;
                                        List list2111115 = listEmptyList5;
                                        List list2111116 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str18 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto1111 = BackupCrypto.INSTANCE;
                                        byte[] bytes1112 = str18.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1112, "getBytes(...)");
                                        String strSha25111 = backupCrypto1111.sha256(bytes1112);
                                        long jCurrentTimeMillis16 = System.currentTimeMillis();
                                        Set<BackupSection> set16 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set16, 10));
                                        it = set16.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis16, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25111);
                                        long createdAtEpochMs16 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName16 = backupMetadata.getAppVersionName();
                                        List<String> includedSections16 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files16 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files16, 10));
                                        it2 = files16.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs16, appVersionName16, includedSections16, list19, list18, list2111116, list2111114, list14, list2111115, arrayList2, strSha25111);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json1111 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json1111, "toJson(...)");
                                        byte[] bytes1113 = json1111.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1113, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes1113);
                                        String json1112 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json1112, "toJson(...)");
                                        bytes = json1112.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto1112 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray16 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray16, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto1112.encrypt(bytes, charArray16));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit1111 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit1112 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult16 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult16;
                                    }
                                }
                            }
                        }
                        return coroutine_suspended;
                    }
                    throw new IOException("No backup sections selected.");
                    listEmptyList = (List) allSourcesList;
                    List list35 = listCollectSharedPreferenceBackups;
                    list = listFilterPreferencesForSections;
                    list2 = listEmptyList;
                    list3 = list35;
                    if (zContains) {
                        this.L$0 = file3;
                        this.L$1 = SpillingKt.nullOutSpilledVariable(list3);
                        this.L$2 = list;
                        this.L$3 = list2;
                        this.Z$0 = zContains;
                        this.label = 2;
                        allWatchlistItems = this.this$0.getDao().getAllWatchlistItems(this);
                        if (allWatchlistItems == coroutine_suspended) {
                            listEmptyList2 = (List) allWatchlistItems;
                            List list222 = list;
                            list4 = list2;
                            list5 = listEmptyList2;
                            list6 = list3;
                            file4 = file3;
                            list7 = list222;
                            if (zContains) {
                                this.L$0 = file4;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(list6);
                                this.L$2 = list7;
                                this.L$3 = list4;
                                this.L$4 = list5;
                                this.Z$0 = zContains;
                                this.label = 3;
                                allPlaybackStates = this.this$0.getDao().getAllPlaybackStates(this);
                                if (allPlaybackStates != coroutine_suspended) {
                                    listEmptyList3 = (List) allPlaybackStates;
                                    List list2111117 = list6;
                                    list8 = list5;
                                    list9 = list2111117;
                                    list10 = list4;
                                    list11 = list7;
                                    file2 = file4;
                                    list12 = listEmptyList3;
                                    zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                    UserChannelListDatabase.Companion companion8 = UserChannelListDatabase.INSTANCE;
                                    Context context8 = this.this$0.appContext;
                                    Intrinsics.checkNotNullExpressionValue(context8, "access$getAppContext$p(...)");
                                    database = companion8.getDatabase(context8);
                                    userChannelListDao = database.userChannelListDao();
                                    if (!zContains2) {
                                        listEmptyList4 = CollectionsKt.emptyList();
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = zContains2;
                                        z2 = zContains;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                                listEmptyList5 = (List) allItems;
                                                list14 = list15;
                                                list10 = list16;
                                                list11 = list17;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list2111118 = list13;
                                        List list2111119 = listEmptyList5;
                                        List list21111110 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str19 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto1113 = BackupCrypto.INSTANCE;
                                        byte[] bytes1114 = str19.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1114, "getBytes(...)");
                                        String strSha25112 = backupCrypto1113.sha256(bytes1114);
                                        long jCurrentTimeMillis17 = System.currentTimeMillis();
                                        Set<BackupSection> set17 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set17, 10));
                                        it = set17.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis17, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25112);
                                        long createdAtEpochMs17 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName17 = backupMetadata.getAppVersionName();
                                        List<String> includedSections17 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files17 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files17, 10));
                                        it2 = files17.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs17, appVersionName17, includedSections17, list19, list18, list21111110, list2111118, list14, list2111119, arrayList2, strSha25112);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json1113 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json1113, "toJson(...)");
                                        byte[] bytes1115 = json1113.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1115, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes1115);
                                        String json1114 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json1114, "toJson(...)");
                                        bytes = json1114.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto1114 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray17 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray17, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto1114.encrypt(bytes, charArray17));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit1113 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit1114 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult17 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult17;
                                    }
                                    this.L$0 = file2;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                    this.L$2 = list11;
                                    this.L$3 = list10;
                                    this.L$4 = list8;
                                    this.L$5 = list12;
                                    this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                    this.L$7 = userChannelListDao;
                                    this.Z$0 = zContains;
                                    this.Z$1 = zContains2;
                                    this.label = 4;
                                    allLists = userChannelListDao.getAllLists(this);
                                    if (allLists != coroutine_suspended) {
                                        z2 = zContains;
                                        z3 = zContains2;
                                        listEmptyList4 = (List) allLists;
                                        userChannelListDao2 = userChannelListDao;
                                        userChannelListDatabase = database;
                                        z = z3;
                                        list13 = list12;
                                        if (z) {
                                            this.L$0 = file2;
                                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                            this.L$2 = list11;
                                            this.L$3 = list10;
                                            this.L$4 = list8;
                                            this.L$5 = list13;
                                            this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                            this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                            this.L$8 = listEmptyList4;
                                            this.Z$0 = z2;
                                            this.Z$1 = z;
                                            this.label = 5;
                                            allItems = userChannelListDao2.getAllItems(this);
                                            if (allItems != coroutine_suspended) {
                                                list15 = listEmptyList4;
                                                list16 = list10;
                                                list17 = list11;
                                                listEmptyList5 = (List) allItems;
                                                list14 = list15;
                                                list10 = list16;
                                                list11 = list17;
                                            }
                                        } else {
                                            listEmptyList5 = CollectionsKt.emptyList();
                                            list14 = listEmptyList4;
                                        }
                                        List list21111111 = list13;
                                        List list21111112 = listEmptyList5;
                                        List list21111113 = list8;
                                        preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                        str = this.$password;
                                        if (str != null) {
                                            z4 = true;
                                        } else {
                                            z4 = true;
                                        }
                                        z5 = !z4;
                                        String str110 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                        BackupCrypto backupCrypto1115 = BackupCrypto.INSTANCE;
                                        byte[] bytes1116 = str110.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1116, "getBytes(...)");
                                        String strSha25113 = backupCrypto1115.sha256(bytes1116);
                                        long jCurrentTimeMillis18 = System.currentTimeMillis();
                                        Set<BackupSection> set18 = this.$sections;
                                        arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set18, 10));
                                        it = set18.iterator();
                                        while (it.hasNext()) {
                                            arrayList.add(((BackupSection) it.next()).name());
                                        }
                                        backupMetadata = new BackupMetadata(3, jCurrentTimeMillis18, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25113);
                                        long createdAtEpochMs18 = backupMetadata.getCreatedAtEpochMs();
                                        String appVersionName18 = backupMetadata.getAppVersionName();
                                        List<String> includedSections18 = backupMetadata.getIncludedSections();
                                        List<PreparedBackupFile> files18 = preparedFilesResultPrepareFilesForExport.getFiles();
                                        arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files18, 10));
                                        it2 = files18.iterator();
                                        while (it2.hasNext()) {
                                            arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                        }
                                        list18 = list10;
                                        list19 = list11;
                                        backupPayload = new BackupPayload(3, createdAtEpochMs18, appVersionName18, includedSections18, list19, list18, list21111113, list21111111, list14, list21111112, arrayList2, strSha25113);
                                        outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                        if (outputStreamOpenBackupOutputStream != null) {
                                            throw new IOException("Backup output stream could not be opened.");
                                        }
                                        outputStream = outputStreamOpenBackupOutputStream;
                                        appBackupManager = this.this$0;
                                        str2 = this.$password;
                                        zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                        zipOutputStream2 = zipOutputStream;
                                        String json1115 = appBackupManager.gson.toJson(backupMetadata);
                                        Intrinsics.checkNotNullExpressionValue(json1115, "toJson(...)");
                                        byte[] bytes1117 = json1115.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes1117, "getBytes(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes1117);
                                        String json1116 = appBackupManager.gson.toJson(backupPayload);
                                        Intrinsics.checkNotNullExpressionValue(json1116, "toJson(...)");
                                        bytes = json1116.getBytes(Charsets.UTF_8);
                                        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                        if (!z4) {
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                        } else {
                                            BackupCrypto backupCrypto1116 = BackupCrypto.INSTANCE;
                                            Intrinsics.checkNotNull(str2);
                                            char[] charArray18 = str2.toCharArray();
                                            Intrinsics.checkNotNullExpressionValue(charArray18, "toCharArray(...)");
                                            appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto1116.encrypt(bytes, charArray18));
                                        }
                                        while (r0.hasNext()) {
                                            zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                            fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                            ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                            CloseableKt.closeFinally(fileInputStream, null);
                                            zipOutputStream2.closeEntry();
                                        }
                                        Unit unit1115 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(zipOutputStream, null);
                                        Unit unit1116 = Unit.INSTANCE;
                                        CloseableKt.closeFinally(outputStream, null);
                                        BackupExportResult backupExportResult18 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                        FilesKt.deleteRecursively(file2);
                                        return backupExportResult18;
                                    }
                                }
                            } else {
                                listEmptyList3 = CollectionsKt.emptyList();
                                List list21111114 = list6;
                                list8 = list5;
                                list9 = list21111114;
                                list10 = list4;
                                list11 = list7;
                                file2 = file4;
                                list12 = listEmptyList3;
                                zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                UserChannelListDatabase.Companion companion9 = UserChannelListDatabase.INSTANCE;
                                Context context9 = this.this$0.appContext;
                                Intrinsics.checkNotNullExpressionValue(context9, "access$getAppContext$p(...)");
                                database = companion9.getDatabase(context9);
                                userChannelListDao = database.userChannelListDao();
                                if (!zContains2) {
                                    listEmptyList4 = CollectionsKt.emptyList();
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = zContains2;
                                    z2 = zContains;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                            listEmptyList5 = (List) allItems;
                                            list14 = list15;
                                            list10 = list16;
                                            list11 = list17;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list21111115 = list13;
                                    List list21111116 = listEmptyList5;
                                    List list21111117 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str111 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto1117 = BackupCrypto.INSTANCE;
                                    byte[] bytes1118 = str111.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes1118, "getBytes(...)");
                                    String strSha25114 = backupCrypto1117.sha256(bytes1118);
                                    long jCurrentTimeMillis19 = System.currentTimeMillis();
                                    Set<BackupSection> set19 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set19, 10));
                                    it = set19.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis19, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25114);
                                    long createdAtEpochMs19 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName19 = backupMetadata.getAppVersionName();
                                    List<String> includedSections19 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files19 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files19, 10));
                                    it2 = files19.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs19, appVersionName19, includedSections19, list19, list18, list21111117, list21111115, list14, list21111116, arrayList2, strSha25114);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json1117 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json1117, "toJson(...)");
                                    byte[] bytes1119 = json1117.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes1119, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes1119);
                                    String json1118 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json1118, "toJson(...)");
                                    bytes = json1118.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto1118 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray19 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray19, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto1118.encrypt(bytes, charArray19));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit1117 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit1118 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult19 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult19;
                                }
                                this.L$0 = file2;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                this.L$2 = list11;
                                this.L$3 = list10;
                                this.L$4 = list8;
                                this.L$5 = list12;
                                this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                this.L$7 = userChannelListDao;
                                this.Z$0 = zContains;
                                this.Z$1 = zContains2;
                                this.label = 4;
                                allLists = userChannelListDao.getAllLists(this);
                                if (allLists != coroutine_suspended) {
                                    z2 = zContains;
                                    z3 = zContains2;
                                    listEmptyList4 = (List) allLists;
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = z3;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                            listEmptyList5 = (List) allItems;
                                            list14 = list15;
                                            list10 = list16;
                                            list11 = list17;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list21111118 = list13;
                                    List list21111119 = listEmptyList5;
                                    List list211111110 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str112 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto1119 = BackupCrypto.INSTANCE;
                                    byte[] bytes11110 = str112.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11110, "getBytes(...)");
                                    String strSha25115 = backupCrypto1119.sha256(bytes11110);
                                    long jCurrentTimeMillis110 = System.currentTimeMillis();
                                    Set<BackupSection> set110 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set110, 10));
                                    it = set110.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis110, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25115);
                                    long createdAtEpochMs110 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName110 = backupMetadata.getAppVersionName();
                                    List<String> includedSections110 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files110 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files110, 10));
                                    it2 = files110.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs110, appVersionName110, includedSections110, list19, list18, list211111110, list21111118, list14, list21111119, arrayList2, strSha25115);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json1119 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json1119, "toJson(...)");
                                    byte[] bytes11111 = json1119.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11111, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11111);
                                    String json11110 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json11110, "toJson(...)");
                                    bytes = json11110.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto11110 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray110 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray110, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto11110.encrypt(bytes, charArray110));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit1119 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit11110 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult110 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult110;
                                }
                            }
                        }
                    } else {
                        listEmptyList2 = CollectionsKt.emptyList();
                        List list223 = list;
                        list4 = list2;
                        list5 = listEmptyList2;
                        list6 = list3;
                        file4 = file3;
                        list7 = list223;
                        if (zContains) {
                            this.L$0 = file4;
                            this.L$1 = SpillingKt.nullOutSpilledVariable(list6);
                            this.L$2 = list7;
                            this.L$3 = list4;
                            this.L$4 = list5;
                            this.Z$0 = zContains;
                            this.label = 3;
                            allPlaybackStates = this.this$0.getDao().getAllPlaybackStates(this);
                            if (allPlaybackStates != coroutine_suspended) {
                                listEmptyList3 = (List) allPlaybackStates;
                                List list211111111 = list6;
                                list8 = list5;
                                list9 = list211111111;
                                list10 = list4;
                                list11 = list7;
                                file2 = file4;
                                list12 = listEmptyList3;
                                zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                                UserChannelListDatabase.Companion companion10 = UserChannelListDatabase.INSTANCE;
                                Context context10 = this.this$0.appContext;
                                Intrinsics.checkNotNullExpressionValue(context10, "access$getAppContext$p(...)");
                                database = companion10.getDatabase(context10);
                                userChannelListDao = database.userChannelListDao();
                                if (!zContains2) {
                                    listEmptyList4 = CollectionsKt.emptyList();
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = zContains2;
                                    z2 = zContains;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                            listEmptyList5 = (List) allItems;
                                            list14 = list15;
                                            list10 = list16;
                                            list11 = list17;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list211111112 = list13;
                                    List list211111113 = listEmptyList5;
                                    List list211111114 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str113 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto11111 = BackupCrypto.INSTANCE;
                                    byte[] bytes11112 = str113.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11112, "getBytes(...)");
                                    String strSha25116 = backupCrypto11111.sha256(bytes11112);
                                    long jCurrentTimeMillis111 = System.currentTimeMillis();
                                    Set<BackupSection> set111 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set111, 10));
                                    it = set111.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis111, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25116);
                                    long createdAtEpochMs111 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName111 = backupMetadata.getAppVersionName();
                                    List<String> includedSections111 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files111 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files111, 10));
                                    it2 = files111.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs111, appVersionName111, includedSections111, list19, list18, list211111114, list211111112, list14, list211111113, arrayList2, strSha25116);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json11111 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json11111, "toJson(...)");
                                    byte[] bytes11113 = json11111.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11113, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11113);
                                    String json11112 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json11112, "toJson(...)");
                                    bytes = json11112.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto11112 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray111 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray111, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto11112.encrypt(bytes, charArray111));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit11111 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit11112 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult111 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult111;
                                }
                                this.L$0 = file2;
                                this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                this.L$2 = list11;
                                this.L$3 = list10;
                                this.L$4 = list8;
                                this.L$5 = list12;
                                this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                                this.L$7 = userChannelListDao;
                                this.Z$0 = zContains;
                                this.Z$1 = zContains2;
                                this.label = 4;
                                allLists = userChannelListDao.getAllLists(this);
                                if (allLists != coroutine_suspended) {
                                    z2 = zContains;
                                    z3 = zContains2;
                                    listEmptyList4 = (List) allLists;
                                    userChannelListDao2 = userChannelListDao;
                                    userChannelListDatabase = database;
                                    z = z3;
                                    list13 = list12;
                                    if (z) {
                                        this.L$0 = file2;
                                        this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                        this.L$2 = list11;
                                        this.L$3 = list10;
                                        this.L$4 = list8;
                                        this.L$5 = list13;
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                        this.L$8 = listEmptyList4;
                                        this.Z$0 = z2;
                                        this.Z$1 = z;
                                        this.label = 5;
                                        allItems = userChannelListDao2.getAllItems(this);
                                        if (allItems != coroutine_suspended) {
                                            list15 = listEmptyList4;
                                            list16 = list10;
                                            list17 = list11;
                                            listEmptyList5 = (List) allItems;
                                            list14 = list15;
                                            list10 = list16;
                                            list11 = list17;
                                        }
                                    } else {
                                        listEmptyList5 = CollectionsKt.emptyList();
                                        list14 = listEmptyList4;
                                    }
                                    List list211111115 = list13;
                                    List list211111116 = listEmptyList5;
                                    List list211111117 = list8;
                                    preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                    str = this.$password;
                                    if (str != null) {
                                        z4 = true;
                                    } else {
                                        z4 = true;
                                    }
                                    z5 = !z4;
                                    String str114 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                    BackupCrypto backupCrypto11113 = BackupCrypto.INSTANCE;
                                    byte[] bytes11114 = str114.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11114, "getBytes(...)");
                                    String strSha25117 = backupCrypto11113.sha256(bytes11114);
                                    long jCurrentTimeMillis112 = System.currentTimeMillis();
                                    Set<BackupSection> set112 = this.$sections;
                                    arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set112, 10));
                                    it = set112.iterator();
                                    while (it.hasNext()) {
                                        arrayList.add(((BackupSection) it.next()).name());
                                    }
                                    backupMetadata = new BackupMetadata(3, jCurrentTimeMillis112, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25117);
                                    long createdAtEpochMs112 = backupMetadata.getCreatedAtEpochMs();
                                    String appVersionName112 = backupMetadata.getAppVersionName();
                                    List<String> includedSections112 = backupMetadata.getIncludedSections();
                                    List<PreparedBackupFile> files112 = preparedFilesResultPrepareFilesForExport.getFiles();
                                    arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files112, 10));
                                    it2 = files112.iterator();
                                    while (it2.hasNext()) {
                                        arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                    }
                                    list18 = list10;
                                    list19 = list11;
                                    backupPayload = new BackupPayload(3, createdAtEpochMs112, appVersionName112, includedSections112, list19, list18, list211111117, list211111115, list14, list211111116, arrayList2, strSha25117);
                                    outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                    if (outputStreamOpenBackupOutputStream != null) {
                                        throw new IOException("Backup output stream could not be opened.");
                                    }
                                    outputStream = outputStreamOpenBackupOutputStream;
                                    appBackupManager = this.this$0;
                                    str2 = this.$password;
                                    zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                    zipOutputStream2 = zipOutputStream;
                                    String json11113 = appBackupManager.gson.toJson(backupMetadata);
                                    Intrinsics.checkNotNullExpressionValue(json11113, "toJson(...)");
                                    byte[] bytes11115 = json11113.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes11115, "getBytes(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11115);
                                    String json11114 = appBackupManager.gson.toJson(backupPayload);
                                    Intrinsics.checkNotNullExpressionValue(json11114, "toJson(...)");
                                    bytes = json11114.getBytes(Charsets.UTF_8);
                                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                    if (!z4) {
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                    } else {
                                        BackupCrypto backupCrypto11114 = BackupCrypto.INSTANCE;
                                        Intrinsics.checkNotNull(str2);
                                        char[] charArray112 = str2.toCharArray();
                                        Intrinsics.checkNotNullExpressionValue(charArray112, "toCharArray(...)");
                                        appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto11114.encrypt(bytes, charArray112));
                                    }
                                    while (r0.hasNext()) {
                                        zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                        fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                        ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                        CloseableKt.closeFinally(fileInputStream, null);
                                        zipOutputStream2.closeEntry();
                                    }
                                    Unit unit11113 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(zipOutputStream, null);
                                    Unit unit11114 = Unit.INSTANCE;
                                    CloseableKt.closeFinally(outputStream, null);
                                    BackupExportResult backupExportResult112 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                    FilesKt.deleteRecursively(file2);
                                    return backupExportResult112;
                                }
                            }
                        } else {
                            listEmptyList3 = CollectionsKt.emptyList();
                            List list211111118 = list6;
                            list8 = list5;
                            list9 = list211111118;
                            list10 = list4;
                            list11 = list7;
                            file2 = file4;
                            list12 = listEmptyList3;
                            zContains2 = this.$sections.contains(BackupSection.LIVE_TV_SOURCES);
                            UserChannelListDatabase.Companion companion11 = UserChannelListDatabase.INSTANCE;
                            Context context11 = this.this$0.appContext;
                            Intrinsics.checkNotNullExpressionValue(context11, "access$getAppContext$p(...)");
                            database = companion11.getDatabase(context11);
                            userChannelListDao = database.userChannelListDao();
                            if (!zContains2) {
                                listEmptyList4 = CollectionsKt.emptyList();
                                userChannelListDao2 = userChannelListDao;
                                userChannelListDatabase = database;
                                z = zContains2;
                                z2 = zContains;
                                list13 = list12;
                                if (z) {
                                    this.L$0 = file2;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                    this.L$2 = list11;
                                    this.L$3 = list10;
                                    this.L$4 = list8;
                                    this.L$5 = list13;
                                    this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                    this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                    this.L$8 = listEmptyList4;
                                    this.Z$0 = z2;
                                    this.Z$1 = z;
                                    this.label = 5;
                                    allItems = userChannelListDao2.getAllItems(this);
                                    if (allItems != coroutine_suspended) {
                                        list15 = listEmptyList4;
                                        list16 = list10;
                                        list17 = list11;
                                        listEmptyList5 = (List) allItems;
                                        list14 = list15;
                                        list10 = list16;
                                        list11 = list17;
                                    }
                                } else {
                                    listEmptyList5 = CollectionsKt.emptyList();
                                    list14 = listEmptyList4;
                                }
                                List list211111119 = list13;
                                List list2111111110 = listEmptyList5;
                                List list2111111111 = list8;
                                preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                str = this.$password;
                                if (str != null) {
                                    z4 = true;
                                } else {
                                    z4 = true;
                                }
                                z5 = !z4;
                                String str115 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                BackupCrypto backupCrypto11115 = BackupCrypto.INSTANCE;
                                byte[] bytes11116 = str115.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes11116, "getBytes(...)");
                                String strSha25118 = backupCrypto11115.sha256(bytes11116);
                                long jCurrentTimeMillis113 = System.currentTimeMillis();
                                Set<BackupSection> set113 = this.$sections;
                                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set113, 10));
                                it = set113.iterator();
                                while (it.hasNext()) {
                                    arrayList.add(((BackupSection) it.next()).name());
                                }
                                backupMetadata = new BackupMetadata(3, jCurrentTimeMillis113, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25118);
                                long createdAtEpochMs113 = backupMetadata.getCreatedAtEpochMs();
                                String appVersionName113 = backupMetadata.getAppVersionName();
                                List<String> includedSections113 = backupMetadata.getIncludedSections();
                                List<PreparedBackupFile> files113 = preparedFilesResultPrepareFilesForExport.getFiles();
                                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files113, 10));
                                it2 = files113.iterator();
                                while (it2.hasNext()) {
                                    arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                }
                                list18 = list10;
                                list19 = list11;
                                backupPayload = new BackupPayload(3, createdAtEpochMs113, appVersionName113, includedSections113, list19, list18, list2111111111, list211111119, list14, list2111111110, arrayList2, strSha25118);
                                outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                if (outputStreamOpenBackupOutputStream != null) {
                                    throw new IOException("Backup output stream could not be opened.");
                                }
                                outputStream = outputStreamOpenBackupOutputStream;
                                appBackupManager = this.this$0;
                                str2 = this.$password;
                                zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                zipOutputStream2 = zipOutputStream;
                                String json11115 = appBackupManager.gson.toJson(backupMetadata);
                                Intrinsics.checkNotNullExpressionValue(json11115, "toJson(...)");
                                byte[] bytes11117 = json11115.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes11117, "getBytes(...)");
                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11117);
                                String json11116 = appBackupManager.gson.toJson(backupPayload);
                                Intrinsics.checkNotNullExpressionValue(json11116, "toJson(...)");
                                bytes = json11116.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                if (!z4) {
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                } else {
                                    BackupCrypto backupCrypto11116 = BackupCrypto.INSTANCE;
                                    Intrinsics.checkNotNull(str2);
                                    char[] charArray113 = str2.toCharArray();
                                    Intrinsics.checkNotNullExpressionValue(charArray113, "toCharArray(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto11116.encrypt(bytes, charArray113));
                                }
                                while (r0.hasNext()) {
                                    zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                    fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                    ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                    CloseableKt.closeFinally(fileInputStream, null);
                                    zipOutputStream2.closeEntry();
                                }
                                Unit unit11115 = Unit.INSTANCE;
                                CloseableKt.closeFinally(zipOutputStream, null);
                                Unit unit11116 = Unit.INSTANCE;
                                CloseableKt.closeFinally(outputStream, null);
                                BackupExportResult backupExportResult113 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                FilesKt.deleteRecursively(file2);
                                return backupExportResult113;
                            }
                            this.L$0 = file2;
                            this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                            this.L$2 = list11;
                            this.L$3 = list10;
                            this.L$4 = list8;
                            this.L$5 = list12;
                            this.L$6 = SpillingKt.nullOutSpilledVariable(database);
                            this.L$7 = userChannelListDao;
                            this.Z$0 = zContains;
                            this.Z$1 = zContains2;
                            this.label = 4;
                            allLists = userChannelListDao.getAllLists(this);
                            if (allLists != coroutine_suspended) {
                                z2 = zContains;
                                z3 = zContains2;
                                listEmptyList4 = (List) allLists;
                                userChannelListDao2 = userChannelListDao;
                                userChannelListDatabase = database;
                                z = z3;
                                list13 = list12;
                                if (z) {
                                    this.L$0 = file2;
                                    this.L$1 = SpillingKt.nullOutSpilledVariable(list9);
                                    this.L$2 = list11;
                                    this.L$3 = list10;
                                    this.L$4 = list8;
                                    this.L$5 = list13;
                                    this.L$6 = SpillingKt.nullOutSpilledVariable(userChannelListDatabase);
                                    this.L$7 = SpillingKt.nullOutSpilledVariable(userChannelListDao2);
                                    this.L$8 = listEmptyList4;
                                    this.Z$0 = z2;
                                    this.Z$1 = z;
                                    this.label = 5;
                                    allItems = userChannelListDao2.getAllItems(this);
                                    if (allItems != coroutine_suspended) {
                                        list15 = listEmptyList4;
                                        list16 = list10;
                                        list17 = list11;
                                        listEmptyList5 = (List) allItems;
                                        list14 = list15;
                                        list10 = list16;
                                        list11 = list17;
                                    }
                                } else {
                                    listEmptyList5 = CollectionsKt.emptyList();
                                    list14 = listEmptyList4;
                                }
                                List list2111111112 = list13;
                                List list2111111113 = listEmptyList5;
                                List list2111111114 = list8;
                                preparedFilesResultPrepareFilesForExport = this.this$0.prepareFilesForExport(list11, list10, this.$sections, file2);
                                str = this.$password;
                                if (str != null) {
                                    z4 = true;
                                } else {
                                    z4 = true;
                                }
                                z5 = !z4;
                                String str116 = this.this$0.gson.toJson(list11) + this.this$0.gson.toJson(list10);
                                BackupCrypto backupCrypto11117 = BackupCrypto.INSTANCE;
                                byte[] bytes11118 = str116.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes11118, "getBytes(...)");
                                String strSha25119 = backupCrypto11117.sha256(bytes11118);
                                long jCurrentTimeMillis114 = System.currentTimeMillis();
                                Set<BackupSection> set114 = this.$sections;
                                arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(set114, 10));
                                it = set114.iterator();
                                while (it.hasNext()) {
                                    arrayList.add(((BackupSection) it.next()).name());
                                }
                                backupMetadata = new BackupMetadata(3, jCurrentTimeMillis114, BuildConfig.VERSION_NAME, CollectionsKt.sorted(arrayList), z5, strSha25119);
                                long createdAtEpochMs114 = backupMetadata.getCreatedAtEpochMs();
                                String appVersionName114 = backupMetadata.getAppVersionName();
                                List<String> includedSections114 = backupMetadata.getIncludedSections();
                                List<PreparedBackupFile> files114 = preparedFilesResultPrepareFilesForExport.getFiles();
                                arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(files114, 10));
                                it2 = files114.iterator();
                                while (it2.hasNext()) {
                                    arrayList2.add(((PreparedBackupFile) it2.next()).getReference());
                                }
                                list18 = list10;
                                list19 = list11;
                                backupPayload = new BackupPayload(3, createdAtEpochMs114, appVersionName114, includedSections114, list19, list18, list2111111114, list2111111112, list14, list2111111113, arrayList2, strSha25119);
                                outputStreamOpenBackupOutputStream = this.this$0.openBackupOutputStream(this.$uri);
                                if (outputStreamOpenBackupOutputStream != null) {
                                    throw new IOException("Backup output stream could not be opened.");
                                }
                                outputStream = outputStreamOpenBackupOutputStream;
                                appBackupManager = this.this$0;
                                str2 = this.$password;
                                zipOutputStream = new ZipOutputStream(new BufferedOutputStream(outputStream));
                                zipOutputStream2 = zipOutputStream;
                                String json11117 = appBackupManager.gson.toJson(backupMetadata);
                                Intrinsics.checkNotNullExpressionValue(json11117, "toJson(...)");
                                byte[] bytes11119 = json11117.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes11119, "getBytes(...)");
                                appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_METADATA_JSON, bytes11119);
                                String json11118 = appBackupManager.gson.toJson(backupPayload);
                                Intrinsics.checkNotNullExpressionValue(json11118, "toJson(...)");
                                bytes = json11118.getBytes(Charsets.UTF_8);
                                Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                                if (!z4) {
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_JSON, bytes);
                                } else {
                                    BackupCrypto backupCrypto11118 = BackupCrypto.INSTANCE;
                                    Intrinsics.checkNotNull(str2);
                                    char[] charArray114 = str2.toCharArray();
                                    Intrinsics.checkNotNullExpressionValue(charArray114, "toCharArray(...)");
                                    appBackupManager.writeZipEntry(zipOutputStream2, AppBackupManager.BACKUP_ENTRY_ENC, backupCrypto11118.encrypt(bytes, charArray114));
                                }
                                while (r0.hasNext()) {
                                    zipOutputStream2.putNextEntry(new ZipEntry(preparedBackupFile.getReference().getArchivePath()));
                                    fileInputStream = new FileInputStream(preparedBackupFile.getFile());
                                    ByteStreamsKt.copyTo$default(fileInputStream, zipOutputStream2, 0, 2, null);
                                    CloseableKt.closeFinally(fileInputStream, null);
                                    zipOutputStream2.closeEntry();
                                }
                                Unit unit11117 = Unit.INSTANCE;
                                CloseableKt.closeFinally(zipOutputStream, null);
                                Unit unit11118 = Unit.INSTANCE;
                                CloseableKt.closeFinally(outputStream, null);
                                BackupExportResult backupExportResult114 = new BackupExportResult(list19.size(), list18.size(), preparedFilesResultPrepareFilesForExport.getFiles().size(), preparedFilesResultPrepareFilesForExport.getSkippedCount(), z5);
                                FilesKt.deleteRecursively(file2);
                                return backupExportResult114;
                            }
                        }
                    }
                    return coroutine_suspended;
                } catch (Throwable th8) {
                    th = th8;
                    file2 = file;
                }
            } catch (Throwable th9) {
                th = th9;
                FilesKt.deleteRecursively(file2);
                throw th;
            }
        }
    }

    public final Object exportToUri(Uri uri, Set<? extends BackupSection> set, String str, Continuation<? super BackupExportResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(set, this, str, uri, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AppBackupManager$readBackupPreview$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/BackupPreviewResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AppBackupManager$readBackupPreview$2", f = "AppBackupManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05592 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super BackupPreviewResult>, Object> {
        final /* synthetic */ Uri $uri;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05592(Uri uri, Continuation<? super C05592> continuation) {
            super(2, continuation);
            this.$uri = uri;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05592 c05592 = AppBackupManager.this.new C05592(this.$uri, continuation);
            c05592.L$0 = obj;
            return c05592;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super BackupPreviewResult> continuation) {
            return ((C05592) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws IOException {
            Object objM11376constructorimpl;
            Object objM11376constructorimpl2;
            Object objM11376constructorimpl3;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                InputStream inputStreamOpenBackupInputStream = AppBackupManager.this.openBackupInputStream(this.$uri);
                if (inputStreamOpenBackupInputStream == null) {
                    throw new IOException("Backup input stream could not be opened.");
                }
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                InputStream inputStream = inputStreamOpenBackupInputStream;
                AppBackupManager appBackupManager = AppBackupManager.this;
                try {
                    ZipInputStream zipInputStream = new ZipInputStream(new BufferedInputStream(inputStream));
                    try {
                        ZipInputStream zipInputStream2 = zipInputStream;
                        do {
                            ZipEntry nextEntry = zipInputStream2.getNextEntry();
                            if (nextEntry == null) {
                                break;
                            }
                            if (!nextEntry.isDirectory()) {
                                String name = nextEntry.getName();
                                if (Intrinsics.areEqual(name, AppBackupManager.BACKUP_ENTRY_METADATA_JSON)) {
                                    String str = new String(ByteStreamsKt.readBytes(zipInputStream2), Charsets.UTF_8);
                                    try {
                                        Result.Companion companion = Result.INSTANCE;
                                        objM11376constructorimpl3 = Result.m11376constructorimpl((BackupMetadata) appBackupManager.gson.fromJson(str, BackupMetadata.class));
                                    } catch (Throwable th) {
                                        Result.Companion companion2 = Result.INSTANCE;
                                        objM11376constructorimpl3 = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                    }
                                    boolean zM11382isFailureimpl = Result.m11382isFailureimpl(objM11376constructorimpl3);
                                    T t = objM11376constructorimpl3;
                                    if (zM11382isFailureimpl) {
                                        t = 0;
                                    }
                                    objectRef.element = t;
                                } else if (Intrinsics.areEqual(name, AppBackupManager.BACKUP_ENTRY_JSON)) {
                                    String str2 = new String(ByteStreamsKt.readBytes(zipInputStream2), Charsets.UTF_8);
                                    try {
                                        Result.Companion companion3 = Result.INSTANCE;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl((BackupPayload) appBackupManager.gson.fromJson(str2, BackupPayload.class));
                                    } catch (Throwable th2) {
                                        Result.Companion companion4 = Result.INSTANCE;
                                        objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                    }
                                    boolean zM11382isFailureimpl2 = Result.m11382isFailureimpl(objM11376constructorimpl2);
                                    T t2 = objM11376constructorimpl2;
                                    if (zM11382isFailureimpl2) {
                                        t2 = 0;
                                    }
                                    objectRef2.element = t2;
                                }
                            }
                            zipInputStream2.closeEntry();
                        } while (objectRef.element == 0);
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(zipInputStream, null);
                        Unit unit2 = Unit.INSTANCE;
                        CloseableKt.closeFinally(inputStream, null);
                        if (objectRef.element != 0) {
                            T t3 = objectRef.element;
                            Intrinsics.checkNotNull(t3);
                            List<String> includedSections = ((BackupMetadata) t3).getIncludedSections();
                            ArrayList arrayList = new ArrayList();
                            for (String str3 : includedSections) {
                                try {
                                    Result.Companion companion5 = Result.INSTANCE;
                                    objM11376constructorimpl = Result.m11376constructorimpl(BackupSection.valueOf(str3));
                                } catch (Throwable th3) {
                                    Result.Companion companion6 = Result.INSTANCE;
                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                                }
                                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                    objM11376constructorimpl = null;
                                }
                                BackupSection backupSection = (BackupSection) objM11376constructorimpl;
                                if (backupSection != null) {
                                    arrayList.add(backupSection);
                                }
                            }
                            Set set = CollectionsKt.toSet(arrayList);
                            T t4 = objectRef.element;
                            Intrinsics.checkNotNull(t4);
                            long createdAtEpochMs = ((BackupMetadata) t4).getCreatedAtEpochMs();
                            T t5 = objectRef.element;
                            Intrinsics.checkNotNull(t5);
                            String appVersionName = ((BackupMetadata) t5).getAppVersionName();
                            T t6 = objectRef.element;
                            Intrinsics.checkNotNull(t6);
                            return new BackupPreviewResult(set, createdAtEpochMs, appVersionName, ((BackupMetadata) t6).isPasswordProtected());
                        }
                        if (objectRef2.element != 0) {
                            AppBackupManager appBackupManager2 = AppBackupManager.this;
                            T t7 = objectRef2.element;
                            Intrinsics.checkNotNull(t7);
                            Set setResolveAvailableSections = appBackupManager2.resolveAvailableSections((BackupPayload) t7);
                            T t8 = objectRef2.element;
                            Intrinsics.checkNotNull(t8);
                            long createdAtEpochMs2 = ((BackupPayload) t8).getCreatedAtEpochMs();
                            T t9 = objectRef2.element;
                            Intrinsics.checkNotNull(t9);
                            return new BackupPreviewResult(setResolveAvailableSections, createdAtEpochMs2, ((BackupPayload) t9).getAppVersionName(), false);
                        }
                        throw new IOException("Yedek metadata bilgisi okunamadı.");
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            CloseableKt.closeFinally(zipInputStream, th4);
                            throw th5;
                        }
                    }
                } catch (Throwable th6) {
                    try {
                        throw th6;
                    } catch (Throwable th7) {
                        CloseableKt.closeFinally(inputStream, th6);
                        throw th7;
                    }
                }
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    public final Object readBackupPreview(Uri uri, Continuation<? super BackupPreviewResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05592(uri, null), continuation);
    }

    public static /* synthetic */ Object importFromUri$default(AppBackupManager appBackupManager, Uri uri, Set set, RestoreMode restoreMode, String str, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            restoreMode = RestoreMode.OVERWRITE;
        }
        RestoreMode restoreMode2 = restoreMode;
        if ((i & 8) != 0) {
            str = null;
        }
        return appBackupManager.importFromUri(uri, set, restoreMode2, str, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.AppBackupManager$importFromUri$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/BackupImportResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AppBackupManager$importFromUri$2", f = "AppBackupManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {440, 445}, m = "invokeSuspend", n = {"tempDir", "snapshot", "backupPackage", "availableSections", "selectedSections", "preferences", "vodSources", "watchlistItems", "playbackStates", "userLists", "userItems", "selectedLocations", "selectedFiles", "restoredLocations", "patchedPreferences", "patchedVodSources", "affectedNames", "tempDir", "snapshot", "backupPackage", "availableSections", "selectedSections", "preferences", "vodSources", "watchlistItems", "playbackStates", "userLists", "userItems", "selectedLocations", "selectedFiles", "restoredLocations", "patchedPreferences", "patchedVodSources", "affectedNames"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16"}, v = 1)
    static final class C05582 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super BackupImportResult>, Object> {
        final /* synthetic */ String $password;
        final /* synthetic */ RestoreMode $restoreMode;
        final /* synthetic */ Set<BackupSection> $sections;
        final /* synthetic */ Uri $uri;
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
        final /* synthetic */ AppBackupManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C05582(Set<? extends BackupSection> set, AppBackupManager appBackupManager, Uri uri, String str, RestoreMode restoreMode, Continuation<? super C05582> continuation) {
            super(2, continuation);
            this.$sections = set;
            this.this$0 = appBackupManager;
            this.$uri = uri;
            this.$password = str;
            this.$restoreMode = restoreMode;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05582(this.$sections, this.this$0, this.$uri, this.$password, this.$restoreMode, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super BackupImportResult> continuation) {
            return ((C05582) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:111:0x03b5 A[Catch: all -> 0x0059, TRY_ENTER, TryCatch #7 {all -> 0x0059, blocks: (B:7:0x0054, B:96:0x0387, B:111:0x03b5, B:112:0x03ba, B:82:0x0301, B:25:0x00f0, B:27:0x011a, B:29:0x0130, B:34:0x0141, B:36:0x014a, B:39:0x0157, B:41:0x0161, B:44:0x016e, B:46:0x0178, B:49:0x0185, B:51:0x018e, B:54:0x019b, B:55:0x01b7, B:57:0x01bd, B:59:0x01cf, B:61:0x01d4, B:62:0x01fd, B:64:0x0203, B:66:0x0217, B:67:0x021b, B:68:0x023f, B:70:0x024f, B:72:0x0260, B:53:0x0197, B:48:0x0181, B:43:0x016a, B:38:0x0153, B:33:0x013d, B:106:0x03a9, B:107:0x03b0), top: B:123:0x000a }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            File file;
            Map map;
            Set setIntersect;
            List listFilterPreferencesForSections;
            List<VodSource> vodSources;
            List<VodSource> list;
            List<WatchlistItem> watchlistItems;
            List<PlaybackState> playbackStates;
            List<UserChannelListEntity> userChannelLists;
            List<UserChannelListItemEntity> userChannelListItems;
            Set setCollectSelectedFileLocations;
            List list2;
            ArrayList arrayList;
            Map mapSnapshotPreferences;
            Map map2;
            List list3;
            OpenedBackupPackage openedBackupPackage;
            Set set;
            Set set2;
            Map map3;
            List<WatchlistItem> list4;
            Map map4;
            File file2;
            List list5;
            List<PlaybackState> list6;
            Set set3;
            File file3;
            List list7;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                try {
                    if (i == 0) {
                        ResultKt.throwOnFailure(obj);
                        if (this.$sections.isEmpty()) {
                            throw new IOException("No restore sections selected.");
                        }
                        file = new File(this.this$0.appContext.getCacheDir(), "backup_import_" + System.currentTimeMillis());
                        file.mkdirs();
                        try {
                            AppBackupManager.cleanupOldRestoredFiles$default(this.this$0, null, 1, null);
                            OpenedBackupPackage openedBackupPackageOpenBackupPackage = this.this$0.openBackupPackage(this.$uri, file, this.$password);
                            Set setResolveAvailableSections = this.this$0.resolveAvailableSections(openedBackupPackageOpenBackupPackage.getPayload());
                            setIntersect = CollectionsKt.intersect(this.$sections, setResolveAvailableSections);
                            if (!setIntersect.isEmpty()) {
                                listFilterPreferencesForSections = this.this$0.filterPreferencesForSections(openedBackupPackageOpenBackupPackage.getPayload().getPreferences(), setIntersect);
                                if (setIntersect.contains(BackupSection.VOD_DATA)) {
                                    try {
                                        vodSources = openedBackupPackageOpenBackupPackage.getPayload().getVodSources();
                                    } catch (Exception e) {
                                        e = e;
                                        map = null;
                                    }
                                } else {
                                    vodSources = CollectionsKt.emptyList();
                                }
                                list = vodSources;
                                watchlistItems = setIntersect.contains(BackupSection.VOD_DATA) ? openedBackupPackageOpenBackupPackage.getPayload().getWatchlistItems() : CollectionsKt.emptyList();
                                playbackStates = setIntersect.contains(BackupSection.VOD_DATA) ? openedBackupPackageOpenBackupPackage.getPayload().getPlaybackStates() : CollectionsKt.emptyList();
                                userChannelLists = setIntersect.contains(BackupSection.LIVE_TV_SOURCES) ? openedBackupPackageOpenBackupPackage.getPayload().getUserChannelLists() : CollectionsKt.emptyList();
                                userChannelListItems = setIntersect.contains(BackupSection.LIVE_TV_SOURCES) ? openedBackupPackageOpenBackupPackage.getPayload().getUserChannelListItems() : CollectionsKt.emptyList();
                                setCollectSelectedFileLocations = this.this$0.collectSelectedFileLocations(listFilterPreferencesForSections, list, setIntersect);
                                List<BackupFileRef> files = openedBackupPackageOpenBackupPackage.getPayload().getFiles();
                                List arrayList2 = new ArrayList();
                                for (Object obj2 : files) {
                                    if (setCollectSelectedFileLocations.contains(((BackupFileRef) obj2).getOriginalLocation())) {
                                        arrayList2.add(obj2);
                                    }
                                }
                                list2 = arrayList2;
                                Map mapRestoreFiles = this.this$0.restoreFiles(list2, openedBackupPackageOpenBackupPackage.getExtractedFiles());
                                List listPatchPreferencesForRestoredFiles = this.this$0.patchPreferencesForRestoredFiles(listFilterPreferencesForSections, mapRestoreFiles);
                                List<VodSource> list8 = list;
                                ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list8, 10));
                                for (VodSource vodSource : list8) {
                                    String serverUrl = (String) mapRestoreFiles.get(vodSource.getServerUrl());
                                    if (serverUrl == null) {
                                        serverUrl = vodSource.getServerUrl();
                                    }
                                    arrayList3.add(VodSource.copy$default(vodSource, 0, null, null, serverUrl, null, null, null, null, null, null, null, null, 4087, null));
                                }
                                arrayList = arrayList3;
                                Set affectedPreferenceNames = this.this$0.getAffectedPreferenceNames(setIntersect);
                                mapSnapshotPreferences = this.this$0.snapshotPreferences(affectedPreferenceNames);
                                try {
                                    this.this$0.restorePreferencesForSections(listPatchPreferencesForRestoredFiles, setIntersect, this.$restoreMode);
                                    if (setIntersect.contains(BackupSection.VOD_DATA)) {
                                        this.L$0 = file;
                                        this.L$1 = mapSnapshotPreferences;
                                        this.L$2 = SpillingKt.nullOutSpilledVariable(openedBackupPackageOpenBackupPackage);
                                        this.L$3 = SpillingKt.nullOutSpilledVariable(setResolveAvailableSections);
                                        this.L$4 = setIntersect;
                                        this.L$5 = SpillingKt.nullOutSpilledVariable(listFilterPreferencesForSections);
                                        this.L$6 = SpillingKt.nullOutSpilledVariable(list);
                                        this.L$7 = SpillingKt.nullOutSpilledVariable(watchlistItems);
                                        this.L$8 = SpillingKt.nullOutSpilledVariable(playbackStates);
                                        this.L$9 = userChannelLists;
                                        this.L$10 = userChannelListItems;
                                        this.L$11 = SpillingKt.nullOutSpilledVariable(setCollectSelectedFileLocations);
                                        this.L$12 = SpillingKt.nullOutSpilledVariable(list2);
                                        this.L$13 = mapRestoreFiles;
                                        this.L$14 = listPatchPreferencesForRestoredFiles;
                                        this.L$15 = arrayList;
                                        this.L$16 = SpillingKt.nullOutSpilledVariable(affectedPreferenceNames);
                                        this.label = 1;
                                        if (this.this$0.restoreVodData(arrayList, watchlistItems, playbackStates, this.$restoreMode, this) != coroutine_suspended) {
                                            map3 = mapSnapshotPreferences;
                                            list4 = watchlistItems;
                                            map4 = mapRestoreFiles;
                                            file2 = file;
                                            list5 = listPatchPreferencesForRestoredFiles;
                                            arrayList = arrayList;
                                            list6 = playbackStates;
                                            openedBackupPackage = openedBackupPackageOpenBackupPackage;
                                            set = affectedPreferenceNames;
                                            set3 = setResolveAvailableSections;
                                            List list9 = list5;
                                            file = file2;
                                            list3 = list9;
                                            Map map5 = map4;
                                            set2 = set3;
                                            map2 = map5;
                                            Map map6 = map3;
                                            watchlistItems = list4;
                                            mapSnapshotPreferences = map6;
                                            playbackStates = list6;
                                        }
                                    } else {
                                        map2 = mapRestoreFiles;
                                        list3 = listPatchPreferencesForRestoredFiles;
                                        openedBackupPackage = openedBackupPackageOpenBackupPackage;
                                        set = affectedPreferenceNames;
                                        set2 = setResolveAvailableSections;
                                    }
                                    return coroutine_suspended;
                                } catch (Exception e2) {
                                    e = e2;
                                    map = mapSnapshotPreferences;
                                    if (map != null) {
                                        this.this$0.rollbackPreferences(map);
                                    }
                                    throw e;
                                }
                            }
                            throw new IOException("The backup does not contain the selected data.");
                        } catch (Exception e3) {
                            e = e3;
                            map = null;
                        }
                    } else {
                        if (i != 1) {
                            if (i != 2) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            list7 = (List) this.L$15;
                            list3 = (List) this.L$14;
                            map2 = (Map) this.L$13;
                            map = (Map) this.L$1;
                            file3 = (File) this.L$0;
                            try {
                                ResultKt.throwOnFailure(obj);
                                mapSnapshotPreferences = map;
                                arrayList = list7;
                                BackupImportResult backupImportResult = new BackupImportResult(list3.size(), arrayList.size(), map2.size(), this.$restoreMode);
                                FilesKt.deleteRecursively(file3);
                                return backupImportResult;
                            } catch (Exception e4) {
                                e = e4;
                            }
                        } else {
                            Set set4 = (Set) this.L$16;
                            arrayList = (List) this.L$15;
                            list5 = (List) this.L$14;
                            map4 = (Map) this.L$13;
                            list2 = (List) this.L$12;
                            setCollectSelectedFileLocations = (Set) this.L$11;
                            userChannelListItems = (List) this.L$10;
                            userChannelLists = (List) this.L$9;
                            list6 = (List) this.L$8;
                            list4 = (List) this.L$7;
                            list = (List) this.L$6;
                            listFilterPreferencesForSections = (List) this.L$5;
                            setIntersect = (Set) this.L$4;
                            set3 = (Set) this.L$3;
                            set = set4;
                            openedBackupPackage = (OpenedBackupPackage) this.L$2;
                            map3 = (Map) this.L$1;
                            file2 = (File) this.L$0;
                            try {
                                ResultKt.throwOnFailure(obj);
                                List list10 = list5;
                                file = file2;
                                list3 = list10;
                                Map map7 = map4;
                                set2 = set3;
                                map2 = map7;
                                Map map8 = map3;
                                watchlistItems = list4;
                                mapSnapshotPreferences = map8;
                                playbackStates = list6;
                            } catch (Exception e5) {
                                e = e5;
                                map = map3;
                            } catch (Throwable th) {
                                th = th;
                                file = file2;
                                FilesKt.deleteRecursively(file);
                                throw th;
                            }
                        }
                        if (map != null) {
                            this.this$0.rollbackPreferences(map);
                        }
                        throw e;
                    }
                    if (!setIntersect.contains(BackupSection.LIVE_TV_SOURCES) || (userChannelLists.isEmpty() && userChannelListItems.isEmpty())) {
                        file3 = file;
                    } else {
                        AppBackupManager appBackupManager = this.this$0;
                        Set set5 = set2;
                        RestoreMode restoreMode = this.$restoreMode;
                        List list11 = list2;
                        C05582 c05582 = this;
                        this.L$0 = file;
                        this.L$1 = mapSnapshotPreferences;
                        File file4 = file;
                        try {
                            this.L$2 = SpillingKt.nullOutSpilledVariable(openedBackupPackage);
                            this.L$3 = SpillingKt.nullOutSpilledVariable(set5);
                            this.L$4 = SpillingKt.nullOutSpilledVariable(setIntersect);
                            this.L$5 = SpillingKt.nullOutSpilledVariable(listFilterPreferencesForSections);
                            this.L$6 = SpillingKt.nullOutSpilledVariable(list);
                            this.L$7 = SpillingKt.nullOutSpilledVariable(watchlistItems);
                            this.L$8 = SpillingKt.nullOutSpilledVariable(playbackStates);
                            this.L$9 = SpillingKt.nullOutSpilledVariable(userChannelLists);
                            this.L$10 = SpillingKt.nullOutSpilledVariable(userChannelListItems);
                            this.L$11 = SpillingKt.nullOutSpilledVariable(setCollectSelectedFileLocations);
                            this.L$12 = SpillingKt.nullOutSpilledVariable(list11);
                            this.L$13 = map2;
                            this.L$14 = list3;
                            this.L$15 = arrayList;
                            this.L$16 = SpillingKt.nullOutSpilledVariable(set);
                            this.label = 2;
                            if (appBackupManager.restoreUserChannelLists(userChannelLists, userChannelListItems, restoreMode, c05582) != coroutine_suspended) {
                                list7 = arrayList;
                                map = mapSnapshotPreferences;
                                file3 = file4;
                                mapSnapshotPreferences = map;
                                arrayList = list7;
                            }
                            return coroutine_suspended;
                        } catch (Exception e6) {
                            e = e6;
                            map = mapSnapshotPreferences;
                        } catch (Throwable th2) {
                            th = th2;
                            file = file4;
                            FilesKt.deleteRecursively(file);
                            throw th;
                        }
                    }
                    BackupImportResult backupImportResult2 = new BackupImportResult(list3.size(), arrayList.size(), map2.size(), this.$restoreMode);
                    FilesKt.deleteRecursively(file3);
                    return backupImportResult2;
                } catch (Exception e7) {
                    e = e7;
                    map = mapSnapshotPreferences;
                } catch (Throwable th3) {
                    th = th3;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        }
    }

    public final Object importFromUri(Uri uri, Set<? extends BackupSection> set, RestoreMode restoreMode, String str, Continuation<? super BackupImportResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05582(set, this, uri, str, restoreMode, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OpenedBackupPackage openBackupPackage(Uri uri, File tempDir, String password) throws IOException {
        Throwable th;
        String str = BACKUP_ENTRY_FILES_PREFIX;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        InputStream inputStreamOpenBackupInputStream = openBackupInputStream(uri);
        if (inputStreamOpenBackupInputStream == null) {
            throw new IOException("Backup input stream could not be opened.");
        }
        InputStream inputStream = inputStreamOpenBackupInputStream;
        try {
            ZipInputStream zipInputStream = new ZipInputStream(new BufferedInputStream(inputStream));
            try {
                ZipInputStream zipInputStream2 = zipInputStream;
                Throwable th2 = null;
                byte[] bytes = null;
                Object objFromJson = null;
                while (true) {
                    ZipEntry nextEntry = zipInputStream2.getNextEntry();
                    if (nextEntry == null) {
                        break;
                    }
                    if (nextEntry.isDirectory()) {
                        th = th2;
                    } else {
                        if (Intrinsics.areEqual(nextEntry.getName(), BACKUP_ENTRY_JSON)) {
                            objFromJson = this.gson.fromJson(new String(ByteStreamsKt.readBytes(zipInputStream2), Charsets.UTF_8), (Class<Object>) BackupPayload.class);
                        } else if (Intrinsics.areEqual(nextEntry.getName(), BACKUP_ENTRY_ENC)) {
                            bytes = ByteStreamsKt.readBytes(zipInputStream2);
                        } else {
                            String name = nextEntry.getName();
                            Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                            if (StringsKt.startsWith$default(name, str, false, 2, (Object) th2)) {
                                String name2 = nextEntry.getName();
                                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                                File fileSafeExtractZipEntry = safeExtractZipEntry(tempDir, StringsKt.removePrefix(name2, (CharSequence) str));
                                FileOutputStream fileOutputStream = new FileOutputStream(fileSafeExtractZipEntry);
                                try {
                                    th = null;
                                    ByteStreamsKt.copyTo$default(zipInputStream2, fileOutputStream, 0, 2, null);
                                    CloseableKt.closeFinally(fileOutputStream, null);
                                    linkedHashMap.put(nextEntry.getName(), fileSafeExtractZipEntry);
                                } catch (Throwable th3) {
                                    try {
                                        throw th3;
                                    } catch (Throwable th4) {
                                        CloseableKt.closeFinally(fileOutputStream, th3);
                                        throw th4;
                                    }
                                }
                            }
                        }
                        th = th2;
                    }
                    zipInputStream2.closeEntry();
                    th2 = th;
                    str = str;
                    try {
                        throw th;
                    } catch (Throwable th5) {
                        CloseableKt.closeFinally(inputStream, th);
                        throw th5;
                    }
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(zipInputStream, th2);
                Unit unit2 = Unit.INSTANCE;
                CloseableKt.closeFinally(inputStream, th2);
                if (bytes != null) {
                    String str2 = password;
                    if (str2 == null || StringsKt.isBlank(str2)) {
                        throw new SecurityException("Bu yedek parola ile korunmaktadır. Lütfen parolayı girin.");
                    }
                    try {
                        BackupCrypto backupCrypto = BackupCrypto.INSTANCE;
                        char[] charArray = password.toCharArray();
                        Intrinsics.checkNotNullExpressionValue(charArray, "toCharArray(...)");
                        objFromJson = this.gson.fromJson(new String(backupCrypto.decrypt(bytes, charArray), Charsets.UTF_8), (Class<Object>) BackupPayload.class);
                    } catch (Exception unused) {
                        throw new SecurityException("Yedek parolası hatalı veya dosya bozulmuş.");
                    }
                }
                BackupPayload backupPayload = (BackupPayload) objFromJson;
                if (backupPayload == null) {
                    throw new IOException("Yedek paketi içeriği bulunamadı.");
                }
                if (backupPayload.getFormatVersion() > 3) {
                    throw new IOException("Bu yedek daha yeni bir uygulama sürümüyle oluşturulmuş.");
                }
                return new OpenedBackupPackage(backupPayload, linkedHashMap);
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    CloseableKt.closeFinally(zipInputStream, th6);
                    throw th7;
                }
            }
        } catch (Throwable th8) {
            throw th8;
        }
    }

    private final File safeExtractZipEntry(File targetDir, String entryName) throws IOException {
        File file = new File(targetDir, sanitizeFileName(StringsKt.substringAfterLast$default(StringsKt.substringAfterLast$default(entryName, '/', (String) null, 2, (Object) null), AbstractJsonLexerKt.STRING_ESC, (String) null, 2, (Object) null)));
        String canonicalPath = file.getCanonicalPath();
        String canonicalPath2 = targetDir.getCanonicalPath();
        Intrinsics.checkNotNull(canonicalPath);
        if (StringsKt.startsWith$default(canonicalPath, canonicalPath2 + File.separator, false, 2, (Object) null) || Intrinsics.areEqual(canonicalPath, canonicalPath2)) {
            return file;
        }
        throw new SecurityException("Zip Slip path traversal attempt: " + entryName);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:20:0x0081  */
    public final List<PreferenceFileBackup> collectSharedPreferenceBackups() {
        List listEmptyList;
        PreferenceEntry preferenceEntry;
        File[] fileArrListFiles = new File(this.appContext.getApplicationInfo().dataDir, "shared_prefs").listFiles();
        if (fileArrListFiles == null) {
            listEmptyList = CollectionsKt.emptyList();
        } else {
            ArrayList arrayList = new ArrayList();
            for (File file : fileArrListFiles) {
                if (file.isFile()) {
                    String name = file.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    if (StringsKt.endsWith$default(name, ".xml", false, 2, (Object) null)) {
                        arrayList.add(file);
                    }
                }
            }
            ArrayList arrayList2 = arrayList;
            ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
            Iterator it = arrayList2.iterator();
            while (it.hasNext()) {
                String name2 = ((File) it.next()).getName();
                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                arrayList3.add(StringsKt.removeSuffix(name2, (CharSequence) ".xml"));
            }
            listEmptyList = CollectionsKt.sorted(arrayList3);
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
        }
        List<String> list = listEmptyList;
        ArrayList arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (String str : list) {
            List<Map.Entry> listSortedWith = CollectionsKt.sortedWith(this.appContext.getSharedPreferences(str, 0).getAll().entrySet(), new Comparator() { // from class: com.gunes.tv.AppBackupManager$collectSharedPreferenceBackups$lambda$2$$inlined$sortedBy$1
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues((String) ((Map.Entry) t).getKey(), (String) ((Map.Entry) t2).getKey());
                }
            });
            ArrayList arrayList5 = new ArrayList();
            for (Map.Entry entry : listSortedWith) {
                String str2 = (String) entry.getKey();
                Object value = entry.getValue();
                if (value != null) {
                    Intrinsics.checkNotNull(str2);
                    preferenceEntry = toPreferenceEntry(str2, value);
                } else {
                    preferenceEntry = null;
                }
                if (preferenceEntry != null) {
                    arrayList5.add(preferenceEntry);
                }
            }
            arrayList4.add(new PreferenceFileBackup(str, arrayList5));
        }
        return arrayList4;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<PreferenceFileBackup> filterPreferencesForSections(List<PreferenceFileBackup> preferences, Set<? extends BackupSection> sections) {
        ArrayList arrayList = new ArrayList();
        for (PreferenceFileBackup preferenceFileBackup : preferences) {
            List<PreferenceEntry> entries = preferenceFileBackup.getEntries();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : entries) {
                if (isPreferenceEntryIncluded(preferenceFileBackup.getName(), ((PreferenceEntry) obj).getKey(), sections)) {
                    arrayList2.add(obj);
                }
            }
            ArrayList arrayList3 = arrayList2;
            PreferenceFileBackup preferenceFileBackupCopy$default = arrayList3.isEmpty() ? null : PreferenceFileBackup.copy$default(preferenceFileBackup, null, arrayList3, 1, null);
            if (preferenceFileBackupCopy$default != null) {
                arrayList.add(preferenceFileBackupCopy$default);
            }
        }
        return arrayList;
    }

    private final boolean isPreferenceEntryIncluded(String fileName, String key, Set<? extends BackupSection> sections) {
        Set<? extends BackupSection> set = sections;
        if ((set instanceof Collection) && set.isEmpty()) {
            return false;
        }
        Iterator<T> it = set.iterator();
        while (it.hasNext()) {
            if (controlsPreferenceEntry((BackupSection) it.next(), fileName, key)) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:57:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d7 A[RETURN] */
    private final boolean controlsPreferenceEntry(BackupSection section, String fileName, String key) {
        switch (WhenMappings.$EnumSwitchMapping$0[section.ordinal()]) {
            case 1:
                return Intrinsics.areEqual(fileName, "ServicePrefs") && this.providerPreferenceKeys.contains(key);
            case 2:
                return (Intrinsics.areEqual(fileName, "favorites") && this.favoritePreferenceKeys.contains(key)) || (Intrinsics.areEqual(fileName, "recently_watched") && this.recentTvPreferenceKeys.contains(key)) || ((Intrinsics.areEqual(fileName, "recently_watched_radios") && this.recentRadioPreferenceKeys.contains(key)) || Intrinsics.areEqual(fileName, "channel_sort_prefs") || Intrinsics.areEqual(fileName, "radio_sort_prefs") || Intrinsics.areEqual(fileName, "radio_anim_prefs"));
            case 3:
                return Intrinsics.areEqual(fileName, "vod_prefs") || Intrinsics.areEqual(fileName, "vod_source_card_meta");
            case 4:
                return Intrinsics.areEqual(fileName, "AppSettings") && this.languageExactKeys.contains(key);
            case 5:
                if (Intrinsics.areEqual(fileName, "AppSettings")) {
                    if (!this.appearanceExactKeys.contains(key) && !Intrinsics.areEqual(key, "search_keyboard_type")) {
                        List<String> list = this.appearancePrefixes;
                        if ((list instanceof Collection) && list.isEmpty()) {
                            if (!Intrinsics.areEqual(fileName, HomeSectionsPreferenceManager.PREFS_NAME)) {
                                return false;
                            }
                        } else {
                            Iterator<T> it = list.iterator();
                            while (it.hasNext()) {
                                if (StringsKt.startsWith$default(key, (String) it.next(), false, 2, (Object) null)) {
                                }
                            }
                            if (!Intrinsics.areEqual(fileName, HomeSectionsPreferenceManager.PREFS_NAME)) {
                                return false;
                            }
                        }
                    }
                } else if (!Intrinsics.areEqual(fileName, HomeSectionsPreferenceManager.PREFS_NAME)) {
                    return false;
                }
                return true;
            case 6:
                return Intrinsics.areEqual(fileName, "search_prefs");
            case 7:
                return Intrinsics.areEqual(fileName, "subtitle_prefs");
            case 8:
                return Intrinsics.areEqual(fileName, "player_buffer_prefs") || Intrinsics.areEqual(fileName, "player_settings") || Intrinsics.areEqual(fileName, "media_track_memory_prefs") || Intrinsics.areEqual(fileName, "playback_format_cache") || Intrinsics.areEqual(fileName, "channel_stream_health_prefs");
            case 9:
                return Intrinsics.areEqual(fileName, "browser_bookmarks_prefs") || Intrinsics.areEqual(fileName, "browser_shortcuts_prefs") || Intrinsics.areEqual(fileName, "web_watch_history_prefs") || Intrinsics.areEqual(fileName, "browser_adblock_prefs") || Intrinsics.areEqual(fileName, GhostGeckoRuntimeManager.PREFS_BROWSER_ZOOM) || Intrinsics.areEqual(fileName, YouTubeLibraryManager.PREFS_NAME);
            case 10:
                return Intrinsics.areEqual(fileName, "hidden_category_pin_prefs");
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Set<String> getAffectedPreferenceNames(Set<? extends BackupSection> sections) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (sections.contains(BackupSection.LIVE_TV_SOURCES)) {
            linkedHashSet.add("ServicePrefs");
        }
        if (sections.contains(BackupSection.LIVE_TV_ACTIVITY)) {
            LinkedHashSet linkedHashSet2 = linkedHashSet;
            linkedHashSet2.add("favorites");
            linkedHashSet2.add("recently_watched");
            linkedHashSet2.add("recently_watched_radios");
            linkedHashSet2.add("channel_sort_prefs");
            linkedHashSet2.add("radio_sort_prefs");
            linkedHashSet2.add("radio_anim_prefs");
        }
        if (sections.contains(BackupSection.VOD_DATA)) {
            LinkedHashSet linkedHashSet3 = linkedHashSet;
            linkedHashSet3.add("vod_prefs");
            linkedHashSet3.add("vod_source_card_meta");
        }
        if (sections.contains(BackupSection.LANGUAGE) || sections.contains(BackupSection.APPEARANCE)) {
            linkedHashSet.add("AppSettings");
        }
        if (sections.contains(BackupSection.APPEARANCE)) {
            linkedHashSet.add(HomeSectionsPreferenceManager.PREFS_NAME);
        }
        if (sections.contains(BackupSection.SEARCH_HISTORY)) {
            linkedHashSet.add("search_prefs");
        }
        if (sections.contains(BackupSection.SUBTITLE_SETTINGS)) {
            linkedHashSet.add("subtitle_prefs");
        }
        if (sections.contains(BackupSection.PLAYER_SETTINGS)) {
            LinkedHashSet linkedHashSet4 = linkedHashSet;
            linkedHashSet4.add("player_buffer_prefs");
            linkedHashSet4.add("player_settings");
            linkedHashSet4.add("media_track_memory_prefs");
            linkedHashSet4.add("playback_format_cache");
            linkedHashSet4.add("channel_stream_health_prefs");
        }
        if (sections.contains(BackupSection.BROWSER_DATA)) {
            LinkedHashSet linkedHashSet5 = linkedHashSet;
            linkedHashSet5.add("browser_bookmarks_prefs");
            linkedHashSet5.add("browser_shortcuts_prefs");
            linkedHashSet5.add("web_watch_history_prefs");
            linkedHashSet5.add("browser_adblock_prefs");
            linkedHashSet5.add(GhostGeckoRuntimeManager.PREFS_BROWSER_ZOOM);
            linkedHashSet5.add(YouTubeLibraryManager.PREFS_NAME);
        }
        if (sections.contains(BackupSection.SECURITY_SETTINGS)) {
            linkedHashSet.add("hidden_category_pin_prefs");
        }
        return linkedHashSet;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, Map<String, ?>> snapshotPreferences(Set<String> names) {
        Set<String> set = names;
        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(set, 10)), 16));
        for (Object obj : set) {
            Map<String, ?> all = this.appContext.getSharedPreferences((String) obj, 0).getAll();
            Intrinsics.checkNotNullExpressionValue(all, "getAll(...)");
            linkedHashMap.put(obj, MapsKt.toMap(all));
        }
        return linkedHashMap;
    }

    private final void applyRawPreferenceValue(SharedPreferences.Editor editor, String key, Object value) {
        if (value instanceof String) {
            editor.putString(key, (String) value);
            return;
        }
        if (value instanceof Integer) {
            editor.putInt(key, ((Number) value).intValue());
            return;
        }
        if (value instanceof Long) {
            editor.putLong(key, ((Number) value).longValue());
            return;
        }
        if (value instanceof Float) {
            editor.putFloat(key, ((Number) value).floatValue());
            return;
        }
        if (value instanceof Boolean) {
            editor.putBoolean(key, ((Boolean) value).booleanValue());
            return;
        }
        if (value instanceof Set) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : (Iterable) value) {
                if (obj instanceof String) {
                    arrayList.add(obj);
                }
            }
            editor.putStringSet(key, CollectionsKt.toSet(arrayList));
        }
    }

    private final PreferenceEntry toPreferenceEntry(String key, Object value) {
        if (value instanceof String) {
            return new PreferenceEntry(key, PreferenceType.STRING, (String) value, null, null, null, null, null, 248, null);
        }
        if (value instanceof Integer) {
            return new PreferenceEntry(key, PreferenceType.INT, null, (Integer) value, null, null, null, null, 244, null);
        }
        if (value instanceof Long) {
            return new PreferenceEntry(key, PreferenceType.LONG, null, null, (Long) value, null, null, null, 236, null);
        }
        if (value instanceof Float) {
            return new PreferenceEntry(key, PreferenceType.FLOAT, null, null, null, (Float) value, null, null, 220, null);
        }
        if (value instanceof Boolean) {
            return new PreferenceEntry(key, PreferenceType.BOOLEAN, null, null, null, null, (Boolean) value, null, 188, null);
        }
        if (!(value instanceof Set)) {
            return null;
        }
        PreferenceType preferenceType = PreferenceType.STRING_SET;
        ArrayList arrayList = new ArrayList();
        for (Object obj : (Iterable) value) {
            if (obj instanceof String) {
                arrayList.add(obj);
            }
        }
        return new PreferenceEntry(key, preferenceType, null, null, null, null, null, CollectionsKt.sorted(arrayList), 124, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PreparedFilesResult prepareFilesForExport(List<PreferenceFileBackup> preferences, List<VodSource> vodSources, Set<? extends BackupSection> sections, File tempDir) throws IOException {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (sections.contains(BackupSection.LIVE_TV_SOURCES)) {
            for (BackupFileCandidate backupFileCandidate : collectProviderFileCandidates(preferences)) {
                linkedHashMap.putIfAbsent(backupFileCandidate.getOriginalLocation(), backupFileCandidate);
            }
        }
        if (sections.contains(BackupSection.VOD_DATA)) {
            for (BackupFileCandidate backupFileCandidate2 : collectVodFileCandidates(vodSources)) {
                linkedHashMap.putIfAbsent(backupFileCandidate2.getOriginalLocation(), backupFileCandidate2);
            }
        }
        ArrayList arrayList = new ArrayList();
        Collection collectionValues = linkedHashMap.values();
        Intrinsics.checkNotNullExpressionValue(collectionValues, "<get-values>(...)");
        int i = 0;
        int i2 = 0;
        for (Object obj : collectionValues) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BackupFileCandidate backupFileCandidate3 = (BackupFileCandidate) obj;
            InputStream inputStreamOpenInputStreamForLocation = openInputStreamForLocation(backupFileCandidate3.getOriginalLocation());
            if (inputStreamOpenInputStreamForLocation == null) {
                i++;
            } else {
                InputStream inputStream = inputStreamOpenInputStreamForLocation;
                try {
                    InputStream inputStream2 = inputStream;
                    Intrinsics.checkNotNull(backupFileCandidate3);
                    BackupFileRef backupFileRefCreateFileReference = createFileReference(i2, backupFileCandidate3);
                    File file = new File(tempDir, StringsKt.padStart(String.valueOf(i3), 3, '0') + "_" + sanitizeFileName(backupFileRefCreateFileReference.getPreferredFileName()));
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        ByteStreamsKt.copyTo$default(inputStream2, fileOutputStream, 0, 2, null);
                        CloseableKt.closeFinally(fileOutputStream, null);
                        arrayList.add(new PreparedBackupFile(backupFileRefCreateFileReference, file));
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(inputStream, null);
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
                        CloseableKt.closeFinally(inputStream, th3);
                        throw th4;
                    }
                }
            }
            i2 = i3;
        }
        return new PreparedFilesResult(arrayList, i);
    }

    private final List<BackupFileCandidate> collectProviderFileCandidates(List<PreferenceFileBackup> preferences) {
        Object next;
        Object next2;
        Object next3;
        String stringValue;
        Object objM11376constructorimpl;
        String stringValue2;
        Object objM11376constructorimpl2;
        Iterator<T> it = preferences.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!Intrinsics.areEqual(((PreferenceFileBackup) next).getName(), "ServicePrefs"));
        PreferenceFileBackup preferenceFileBackup = (PreferenceFileBackup) next;
        if (preferenceFileBackup == null) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        Iterator<T> it2 = preferenceFileBackup.getEntries().iterator();
        do {
            if (!it2.hasNext()) {
                next2 = null;
                break;
            }
            next2 = it2.next();
        } while (!Intrinsics.areEqual(((PreferenceEntry) next2).getKey(), "m3u8Providers"));
        PreferenceEntry preferenceEntry = (PreferenceEntry) next2;
        if (preferenceEntry != null && (stringValue2 = preferenceEntry.getStringValue()) != null) {
            Type type = new TypeToken<List<? extends StoredM3u8Provider>>() { // from class: com.gunes.tv.AppBackupManager$collectProviderFileCandidates$2$type$1
            }.getType();
            try {
                Result.Companion companion = Result.INSTANCE;
                AppBackupManager appBackupManager = this;
                objM11376constructorimpl2 = Result.m11376constructorimpl((List) this.gson.fromJson(stringValue2, type));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                objM11376constructorimpl2 = null;
            }
            List<StoredM3u8Provider> listEmptyList = (List) objM11376constructorimpl2;
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            for (StoredM3u8Provider storedM3u8Provider : listEmptyList) {
                if (isLocalLocation(storedM3u8Provider.getProvider().getSource())) {
                    arrayList.add(new BackupFileCandidate(storedM3u8Provider.getProvider().getSource(), storedM3u8Provider.getProvider().getName(), "m3u8"));
                }
                String epgSource = storedM3u8Provider.getProvider().getEpgSource();
                if (epgSource != null && isLocalLocation(epgSource)) {
                    arrayList.add(new BackupFileCandidate(epgSource, storedM3u8Provider.getProvider().getName() + "_epg", "xml"));
                }
            }
        }
        Iterator<T> it3 = preferenceFileBackup.getEntries().iterator();
        do {
            if (!it3.hasNext()) {
                next3 = null;
                break;
            }
            next3 = it3.next();
        } while (!Intrinsics.areEqual(((PreferenceEntry) next3).getKey(), "htmlProviders"));
        PreferenceEntry preferenceEntry2 = (PreferenceEntry) next3;
        if (preferenceEntry2 != null && (stringValue = preferenceEntry2.getStringValue()) != null) {
            Type type2 = new TypeToken<List<? extends StoredHtmlProvider>>() { // from class: com.gunes.tv.AppBackupManager$collectProviderFileCandidates$4$type$1
            }.getType();
            try {
                Result.Companion companion3 = Result.INSTANCE;
                AppBackupManager appBackupManager2 = this;
                objM11376constructorimpl = Result.m11376constructorimpl((List) this.gson.fromJson(stringValue, type2));
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
            }
            List<StoredHtmlProvider> listEmptyList2 = (List) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
            if (listEmptyList2 == null) {
                listEmptyList2 = CollectionsKt.emptyList();
            }
            for (StoredHtmlProvider storedHtmlProvider : listEmptyList2) {
                if (isLocalLocation(storedHtmlProvider.getProvider().getSource())) {
                    arrayList.add(new BackupFileCandidate(storedHtmlProvider.getProvider().getSource(), storedHtmlProvider.getProvider().getName(), guessExtension(storedHtmlProvider.getProvider().getSource(), "html")));
                }
            }
        }
        return arrayList;
    }

    private final List<BackupFileCandidate> collectVodFileCandidates(List<VodSource> vodSources) {
        String str;
        BackupFileCandidate backupFileCandidate;
        ArrayList arrayList = new ArrayList();
        for (VodSource vodSource : vodSources) {
            if (isLocalLocation(vodSource.getServerUrl())) {
                int i = WhenMappings.$EnumSwitchMapping$1[vodSource.getSourceType().ordinal()];
                if (i == 1) {
                    str = "json";
                } else if (i == 2) {
                    str = "m3u8";
                } else {
                    str = "txt";
                }
                backupFileCandidate = new BackupFileCandidate(vodSource.getServerUrl(), vodSource.getName(), str);
            } else {
                backupFileCandidate = null;
            }
            if (backupFileCandidate != null) {
                arrayList.add(backupFileCandidate);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Set<String> collectSelectedFileLocations(List<PreferenceFileBackup> preferences, List<VodSource> vodSources, Set<? extends BackupSection> sections) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (sections.contains(BackupSection.LIVE_TV_SOURCES)) {
            LinkedHashSet linkedHashSet2 = linkedHashSet;
            List<BackupFileCandidate> listCollectProviderFileCandidates = collectProviderFileCandidates(preferences);
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(listCollectProviderFileCandidates, 10));
            Iterator<T> it = listCollectProviderFileCandidates.iterator();
            while (it.hasNext()) {
                arrayList.add(((BackupFileCandidate) it.next()).getOriginalLocation());
            }
            CollectionsKt.addAll(linkedHashSet2, arrayList);
        }
        if (sections.contains(BackupSection.VOD_DATA)) {
            LinkedHashSet linkedHashSet3 = linkedHashSet;
            List<BackupFileCandidate> listCollectVodFileCandidates = collectVodFileCandidates(vodSources);
            ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(listCollectVodFileCandidates, 10));
            Iterator<T> it2 = listCollectVodFileCandidates.iterator();
            while (it2.hasNext()) {
                arrayList2.add(((BackupFileCandidate) it2.next()).getOriginalLocation());
            }
            CollectionsKt.addAll(linkedHashSet3, arrayList2);
        }
        return linkedHashSet;
    }

    private final BackupFileRef createFileReference(int index, BackupFileCandidate candidate) {
        String strSanitizeFileName = sanitizeFileName(candidate.getDisplayName());
        if (StringsKt.isBlank(strSanitizeFileName)) {
            strSanitizeFileName = "file_" + (index + 1);
        }
        String str = strSanitizeFileName;
        String strGuessExtension = guessExtension(candidate.getOriginalLocation(), candidate.getFallbackExtension());
        if (!StringsKt.contains$default((CharSequence) str, '.', false, 2, (Object) null)) {
            str = str + "." + strGuessExtension;
        }
        return new BackupFileRef(candidate.getOriginalLocation(), BACKUP_ENTRY_FILES_PREFIX + StringsKt.padStart(String.valueOf(index + 1), 3, '0') + "_" + str, str);
    }

    private final InputStream openInputStreamForLocation(String location) {
        try {
            if (StringsKt.startsWith$default(location, "content://", false, 2, (Object) null)) {
                return this.appContext.getContentResolver().openInputStream(Uri.parse(location));
            }
            if (StringsKt.startsWith$default(location, "file://", false, 2, (Object) null)) {
                String path = Uri.parse(location).getPath();
                if (path == null) {
                    return null;
                }
                File file = new File(path);
                if (!file.exists()) {
                    file = null;
                }
                return file != null ? new FileInputStream(file) : null;
            }
            File file2 = new File(location);
            if (!file2.exists()) {
                file2 = null;
            }
            return file2 != null ? new FileInputStream(file2) : null;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x006f, code lost:
    
        if (r1.equals("") == false) goto L36;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.io.InputStream openBackupInputStream(android.net.Uri r5) {
        /*
            r4 = this;
            r0 = 0
            java.lang.String r1 = r5.getScheme()     // Catch: java.lang.Exception -> L8f
            if (r1 == 0) goto L19
            java.util.Locale r2 = java.util.Locale.US     // Catch: java.lang.Exception -> L8f
            java.lang.String r3 = "US"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r2, r3)     // Catch: java.lang.Exception -> L8f
            java.lang.String r1 = r1.toLowerCase(r2)     // Catch: java.lang.Exception -> L8f
            java.lang.String r2 = "toLowerCase(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r2)     // Catch: java.lang.Exception -> L8f
            goto L1a
        L19:
            r1 = r0
        L1a:
            if (r1 == 0) goto L72
            int r2 = r1.hashCode()     // Catch: java.lang.Exception -> L8f
            if (r2 == 0) goto L69
            r3 = 3143036(0x2ff57c, float:4.404332E-39)
            if (r2 == r3) goto L40
            r3 = 951530617(0x38b73479, float:8.735894E-5)
            if (r2 == r3) goto L2d
            goto L71
        L2d:
            java.lang.String r2 = "content"
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L8f
            if (r1 == 0) goto L71
            android.content.Context r1 = r4.appContext     // Catch: java.lang.Exception -> L8f
            android.content.ContentResolver r1 = r1.getContentResolver()     // Catch: java.lang.Exception -> L8f
            java.io.InputStream r5 = r1.openInputStream(r5)     // Catch: java.lang.Exception -> L8f
            return r5
        L40:
            java.lang.String r2 = "file"
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L8f
            if (r1 != 0) goto L49
            goto L71
        L49:
            java.lang.String r5 = r5.getPath()     // Catch: java.lang.Exception -> L8f
            if (r5 != 0) goto L50
            return r0
        L50:
            java.io.File r1 = new java.io.File     // Catch: java.lang.Exception -> L8f
            r1.<init>(r5)     // Catch: java.lang.Exception -> L8f
            boolean r5 = r1.exists()     // Catch: java.lang.Exception -> L8f
            if (r5 == 0) goto L5c
            goto L5d
        L5c:
            r1 = r0
        L5d:
            if (r1 == 0) goto L65
            java.io.FileInputStream r5 = new java.io.FileInputStream     // Catch: java.lang.Exception -> L8f
            r5.<init>(r1)     // Catch: java.lang.Exception -> L8f
            goto L66
        L65:
            r5 = r0
        L66:
            java.io.InputStream r5 = (java.io.InputStream) r5     // Catch: java.lang.Exception -> L8f
            return r5
        L69:
            java.lang.String r2 = ""
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L8f
            if (r1 != 0) goto L72
        L71:
            return r0
        L72:
            java.io.File r1 = new java.io.File     // Catch: java.lang.Exception -> L8f
            java.lang.String r5 = r5.toString()     // Catch: java.lang.Exception -> L8f
            r1.<init>(r5)     // Catch: java.lang.Exception -> L8f
            boolean r5 = r1.exists()     // Catch: java.lang.Exception -> L8f
            if (r5 == 0) goto L82
            goto L83
        L82:
            r1 = r0
        L83:
            if (r1 == 0) goto L8b
            java.io.FileInputStream r5 = new java.io.FileInputStream     // Catch: java.lang.Exception -> L8f
            r5.<init>(r1)     // Catch: java.lang.Exception -> L8f
            goto L8c
        L8b:
            r5 = r0
        L8c:
            java.io.InputStream r5 = (java.io.InputStream) r5     // Catch: java.lang.Exception -> L8f
            return r5
        L8f:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AppBackupManager.openBackupInputStream(android.net.Uri):java.io.InputStream");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x006c, code lost:
    
        if (r1.equals("") == false) goto L32;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.io.OutputStream openBackupOutputStream(android.net.Uri r5) {
        /*
            r4 = this;
            r0 = 0
            java.lang.String r1 = r5.getScheme()     // Catch: java.lang.Exception -> L89
            if (r1 == 0) goto L19
            java.util.Locale r2 = java.util.Locale.US     // Catch: java.lang.Exception -> L89
            java.lang.String r3 = "US"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r2, r3)     // Catch: java.lang.Exception -> L89
            java.lang.String r1 = r1.toLowerCase(r2)     // Catch: java.lang.Exception -> L89
            java.lang.String r2 = "toLowerCase(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r1, r2)     // Catch: java.lang.Exception -> L89
            goto L1a
        L19:
            r1 = r0
        L1a:
            if (r1 == 0) goto L6f
            int r2 = r1.hashCode()     // Catch: java.lang.Exception -> L89
            if (r2 == 0) goto L66
            r3 = 3143036(0x2ff57c, float:4.404332E-39)
            if (r2 == r3) goto L40
            r3 = 951530617(0x38b73479, float:8.735894E-5)
            if (r2 == r3) goto L2d
            goto L6e
        L2d:
            java.lang.String r2 = "content"
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L89
            if (r1 == 0) goto L6e
            android.content.Context r1 = r4.appContext     // Catch: java.lang.Exception -> L89
            android.content.ContentResolver r1 = r1.getContentResolver()     // Catch: java.lang.Exception -> L89
            java.io.OutputStream r5 = r1.openOutputStream(r5)     // Catch: java.lang.Exception -> L89
            return r5
        L40:
            java.lang.String r2 = "file"
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L89
            if (r1 != 0) goto L49
            goto L6e
        L49:
            java.lang.String r5 = r5.getPath()     // Catch: java.lang.Exception -> L89
            if (r5 != 0) goto L50
            return r0
        L50:
            java.io.File r1 = new java.io.File     // Catch: java.lang.Exception -> L89
            r1.<init>(r5)     // Catch: java.lang.Exception -> L89
            java.io.File r5 = r1.getParentFile()     // Catch: java.lang.Exception -> L89
            if (r5 == 0) goto L5e
            r5.mkdirs()     // Catch: java.lang.Exception -> L89
        L5e:
            java.io.FileOutputStream r5 = new java.io.FileOutputStream     // Catch: java.lang.Exception -> L89
            r5.<init>(r1)     // Catch: java.lang.Exception -> L89
            java.io.OutputStream r5 = (java.io.OutputStream) r5     // Catch: java.lang.Exception -> L89
            return r5
        L66:
            java.lang.String r2 = ""
            boolean r1 = r1.equals(r2)     // Catch: java.lang.Exception -> L89
            if (r1 != 0) goto L6f
        L6e:
            return r0
        L6f:
            java.io.File r1 = new java.io.File     // Catch: java.lang.Exception -> L89
            java.lang.String r5 = r5.toString()     // Catch: java.lang.Exception -> L89
            r1.<init>(r5)     // Catch: java.lang.Exception -> L89
            java.io.File r5 = r1.getParentFile()     // Catch: java.lang.Exception -> L89
            if (r5 == 0) goto L81
            r5.mkdirs()     // Catch: java.lang.Exception -> L89
        L81:
            java.io.FileOutputStream r5 = new java.io.FileOutputStream     // Catch: java.lang.Exception -> L89
            r5.<init>(r1)     // Catch: java.lang.Exception -> L89
            java.io.OutputStream r5 = (java.io.OutputStream) r5     // Catch: java.lang.Exception -> L89
            return r5
        L89:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AppBackupManager.openBackupOutputStream(android.net.Uri):java.io.OutputStream");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<String, String> restoreFiles(List<BackupFileRef> files, Map<String, ? extends File> extractedFiles) throws IOException {
        if (files.isEmpty()) {
            return MapsKt.emptyMap();
        }
        File file = new File(this.appContext.getFilesDir(), "restored_backup_files/" + System.currentTimeMillis());
        file.mkdirs();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i = 0;
        for (Object obj : files) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            BackupFileRef backupFileRef = (BackupFileRef) obj;
            File file2 = extractedFiles.get(backupFileRef.getArchivePath());
            if (file2 != null) {
                File file3 = new File(file, buildRestoredFileName(i, backupFileRef.getPreferredFileName()));
                FileInputStream fileInputStream = new FileInputStream(file2);
                try {
                    FileInputStream fileInputStream2 = fileInputStream;
                    FileOutputStream fileOutputStream = new FileOutputStream(file3);
                    try {
                        ByteStreamsKt.copyTo$default(fileInputStream2, fileOutputStream, 0, 2, null);
                        CloseableKt.closeFinally(fileOutputStream, null);
                        CloseableKt.closeFinally(fileInputStream, null);
                        linkedHashMap.put(backupFileRef.getOriginalLocation(), file3.getAbsolutePath());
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
                        CloseableKt.closeFinally(fileInputStream, th3);
                        throw th4;
                    }
                }
            }
            i = i2;
        }
        return linkedHashMap;
    }

    static /* synthetic */ void cleanupOldRestoredFiles$default(AppBackupManager appBackupManager, File file, int i, Object obj) {
        if ((i & 1) != 0) {
            file = null;
        }
        appBackupManager.cleanupOldRestoredFiles(file);
    }

    private final void cleanupOldRestoredFiles(File keepDirectory) {
        try {
            Result.Companion companion = Result.INSTANCE;
            AppBackupManager appBackupManager = this;
            File file = new File(this.appContext.getFilesDir(), IMPORTED_FILES_DIR);
            if (file.exists() && file.isDirectory()) {
                String canonicalPath = keepDirectory != null ? keepDirectory.getCanonicalPath() : null;
                File[] fileArrListFiles = file.listFiles();
                if (fileArrListFiles != null) {
                    for (File file2 : fileArrListFiles) {
                        if (file2.isDirectory() && !Intrinsics.areEqual(file2.getCanonicalPath(), canonicalPath)) {
                            Intrinsics.checkNotNull(file2);
                            FilesKt.deleteRecursively(file2);
                        }
                    }
                }
            }
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final String buildRestoredFileName(int index, String preferredFileName) {
        String strSanitizeFileName = sanitizeFileName(preferredFileName);
        if (StringsKt.isBlank(strSanitizeFileName)) {
            strSanitizeFileName = "restored_" + (index + 1);
        }
        return StringsKt.padStart(String.valueOf(index + 1), 3, '0') + "_" + strSanitizeFileName;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<PreferenceFileBackup> patchPreferencesForRestoredFiles(List<PreferenceFileBackup> preferences, Map<String, String> restoredLocations) {
        if (restoredLocations.isEmpty()) {
            return preferences;
        }
        List<PreferenceFileBackup> list = preferences;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (PreferenceFileBackup preferenceFileBackupCopy$default : list) {
            if (Intrinsics.areEqual(preferenceFileBackupCopy$default.getName(), "ServicePrefs")) {
                List<PreferenceEntry> entries = preferenceFileBackupCopy$default.getEntries();
                ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(entries, 10));
                for (PreferenceEntry preferenceEntryPatchHtmlProviders : entries) {
                    String key = preferenceEntryPatchHtmlProviders.getKey();
                    if (Intrinsics.areEqual(key, "m3u8Providers")) {
                        preferenceEntryPatchHtmlProviders = patchM3u8Providers(preferenceEntryPatchHtmlProviders, restoredLocations);
                    } else if (Intrinsics.areEqual(key, "htmlProviders")) {
                        preferenceEntryPatchHtmlProviders = patchHtmlProviders(preferenceEntryPatchHtmlProviders, restoredLocations);
                    }
                    arrayList2.add(preferenceEntryPatchHtmlProviders);
                }
                preferenceFileBackupCopy$default = PreferenceFileBackup.copy$default(preferenceFileBackupCopy$default, null, arrayList2, 1, null);
            }
            arrayList.add(preferenceFileBackupCopy$default);
        }
        return arrayList;
    }

    private final PreferenceEntry patchM3u8Providers(PreferenceEntry entry, Map<String, String> restoredLocations) {
        Object objM11376constructorimpl;
        String stringValue = entry.getStringValue();
        if (stringValue == null) {
            return entry;
        }
        Type type = new TypeToken<List<? extends StoredM3u8Provider>>() { // from class: com.gunes.tv.AppBackupManager$patchM3u8Providers$type$1
        }.getType();
        try {
            Result.Companion companion = Result.INSTANCE;
            AppBackupManager appBackupManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl((List) this.gson.fromJson(stringValue, type));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        List listEmptyList = (List) objM11376constructorimpl;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        List<StoredM3u8Provider> list = listEmptyList;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (StoredM3u8Provider storedM3u8ProviderCopy$default : list) {
            String str = restoredLocations.get(storedM3u8ProviderCopy$default.getProvider().getSource());
            String epgSource = storedM3u8ProviderCopy$default.getProvider().getEpgSource();
            String epgSource2 = epgSource != null ? restoredLocations.get(epgSource) : null;
            if (str != null || epgSource2 != null) {
                M3u8Provider provider = storedM3u8ProviderCopy$default.getProvider();
                String source = str == null ? storedM3u8ProviderCopy$default.getProvider().getSource() : str;
                boolean zIsFile = str != null ? true : storedM3u8ProviderCopy$default.getProvider().isFile();
                if (epgSource2 == null) {
                    epgSource2 = storedM3u8ProviderCopy$default.getProvider().getEpgSource();
                }
                storedM3u8ProviderCopy$default = StoredM3u8Provider.copy$default(storedM3u8ProviderCopy$default, M3u8Provider.copy$default(provider, null, source, zIsFile, null, null, null, null, null, epgSource2, 249, null), null, 2, null);
            }
            arrayList.add(storedM3u8ProviderCopy$default);
        }
        return PreferenceEntry.copy$default(entry, null, null, this.gson.toJson(arrayList), null, null, null, null, null, 251, null);
    }

    private final PreferenceEntry patchHtmlProviders(PreferenceEntry entry, Map<String, String> restoredLocations) {
        Object objM11376constructorimpl;
        String stringValue = entry.getStringValue();
        if (stringValue == null) {
            return entry;
        }
        Type type = new TypeToken<List<? extends StoredHtmlProvider>>() { // from class: com.gunes.tv.AppBackupManager$patchHtmlProviders$type$1
        }.getType();
        try {
            Result.Companion companion = Result.INSTANCE;
            AppBackupManager appBackupManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl((List) this.gson.fromJson(stringValue, type));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        List listEmptyList = (List) objM11376constructorimpl;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        List<StoredHtmlProvider> list = listEmptyList;
        ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        for (StoredHtmlProvider storedHtmlProviderCopy$default : list) {
            String str = restoredLocations.get(storedHtmlProviderCopy$default.getProvider().getSource());
            String epgSource = storedHtmlProviderCopy$default.getProvider().getEpgSource();
            String epgSource2 = epgSource != null ? restoredLocations.get(epgSource) : null;
            if (str != null || epgSource2 != null) {
                HtmlProvider provider = storedHtmlProviderCopy$default.getProvider();
                String source = str == null ? storedHtmlProviderCopy$default.getProvider().getSource() : str;
                boolean zIsFile = str != null ? true : storedHtmlProviderCopy$default.getProvider().isFile();
                if (epgSource2 == null) {
                    epgSource2 = storedHtmlProviderCopy$default.getProvider().getEpgSource();
                }
                storedHtmlProviderCopy$default = StoredHtmlProvider.copy$default(storedHtmlProviderCopy$default, HtmlProvider.copy$default(provider, null, source, zIsFile, null, null, null, null, null, epgSource2, 249, null), null, 2, null);
            }
            arrayList.add(storedHtmlProviderCopy$default);
        }
        return PreferenceEntry.copy$default(entry, null, null, this.gson.toJson(arrayList), null, null, null, null, null, 251, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void restorePreferencesForSections(List<PreferenceFileBackup> preferences, Set<? extends BackupSection> sections, RestoreMode restoreMode) throws IOException {
        Set setEmptySet;
        List<PreferenceFileBackup> list = preferences;
        LinkedHashMap linkedHashMap = new LinkedHashMap(RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault(list, 10)), 16));
        for (Object obj : list) {
            linkedHashMap.put(((PreferenceFileBackup) obj).getName(), obj);
        }
        for (String str : getAffectedPreferenceNames(sections)) {
            SharedPreferences sharedPreferences = this.appContext.getSharedPreferences(str, 0);
            SharedPreferences.Editor editorEdit = sharedPreferences.edit();
            PreferenceFileBackup preferenceFileBackup = (PreferenceFileBackup) linkedHashMap.get(str);
            List<PreferenceEntry> entries = preferenceFileBackup != null ? preferenceFileBackup.getEntries() : null;
            if (entries == null) {
                entries = CollectionsKt.emptyList();
            }
            if (restoreMode == RestoreMode.OVERWRITE) {
                Set<String> setKeySet = sharedPreferences.getAll().keySet();
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : setKeySet) {
                    String str2 = (String) obj2;
                    Intrinsics.checkNotNull(str2);
                    if (isPreferenceEntryIncluded(str, str2, sections)) {
                        arrayList.add(obj2);
                    }
                }
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    editorEdit.remove((String) it.next());
                }
                for (PreferenceEntry preferenceEntry : entries) {
                    Intrinsics.checkNotNull(editorEdit);
                    applyPreferenceEntry(editorEdit, preferenceEntry);
                }
            } else {
                for (PreferenceEntry preferenceEntry2 : entries) {
                    if (preferenceEntry2.getType() == PreferenceType.STRING_SET) {
                        Set<String> stringSet = sharedPreferences.getStringSet(preferenceEntry2.getKey(), SetsKt.emptySet());
                        if (stringSet == null) {
                            stringSet = SetsKt.emptySet();
                        }
                        List<String> stringSetValue = preferenceEntry2.getStringSetValue();
                        if (stringSetValue == null || (setEmptySet = CollectionsKt.toSet(stringSetValue)) == null) {
                            setEmptySet = SetsKt.emptySet();
                        }
                        editorEdit.putStringSet(preferenceEntry2.getKey(), SetsKt.plus((Set) stringSet, (Iterable) setEmptySet));
                    } else if (Intrinsics.areEqual(str, "ServicePrefs") && preferenceEntry2.getStringValue() != null) {
                        Intrinsics.checkNotNull(editorEdit);
                        Intrinsics.checkNotNull(sharedPreferences);
                        mergeProviderPreference(editorEdit, sharedPreferences, preferenceEntry2.getKey(), preferenceEntry2.getStringValue());
                    } else {
                        Intrinsics.checkNotNull(editorEdit);
                        applyPreferenceEntry(editorEdit, preferenceEntry2);
                    }
                }
            }
            if (!editorEdit.commit()) {
                throw new IOException("SharedPreferences could not be restored: " + str);
            }
        }
    }

    private final void mergeProviderPreference(SharedPreferences.Editor editor, SharedPreferences prefs, String key, String backupJson) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        Object obj;
        Object obj2;
        String string = prefs.getString(key, null);
        String str = string;
        if (str == null || StringsKt.isBlank(str)) {
            editor.putString(key, backupJson);
            return;
        }
        Type type = new TypeToken<List<? extends Map<String, ? extends Object>>>() { // from class: com.gunes.tv.AppBackupManager$mergeProviderPreference$type$1
        }.getType();
        try {
            Result.Companion companion = Result.INSTANCE;
            AppBackupManager appBackupManager = this;
            objM11376constructorimpl = Result.m11376constructorimpl((List) this.gson.fromJson(string, type));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        List listEmptyList = (List) objM11376constructorimpl;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            AppBackupManager appBackupManager2 = this;
            objM11376constructorimpl2 = Result.m11376constructorimpl((List) this.gson.fromJson(backupJson, type));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
            objM11376constructorimpl2 = null;
        }
        List<Map> listEmptyList2 = (List) objM11376constructorimpl2;
        if (listEmptyList2 == null) {
            listEmptyList2 = CollectionsKt.emptyList();
        }
        List mutableList = CollectionsKt.toMutableList((Collection) listEmptyList);
        for (Map map : listEmptyList2) {
            Object obj3 = map.get("provider");
            Map map2 = obj3 instanceof Map ? (Map) obj3 : null;
            if (map2 == null || (obj = map2.get("source")) == null) {
                Object obj4 = map.get("provider");
                Map map3 = obj4 instanceof Map ? (Map) obj4 : null;
                obj = map3 != null ? map3.get(ImagesContract.URL) : null;
                if (obj == null) {
                    Object obj5 = map.get("provider");
                    Map map4 = obj5 instanceof Map ? (Map) obj5 : null;
                    obj = map4 != null ? map4.get("serverUrl") : null;
                    if (obj == null) {
                        obj = map.get("source");
                    }
                }
            }
            List list = mutableList;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it = list.iterator();
                while (true) {
                    if (it.hasNext()) {
                        Map map5 = (Map) it.next();
                        Object obj6 = map5.get("provider");
                        Map map6 = obj6 instanceof Map ? (Map) obj6 : null;
                        if (map6 == null || (obj2 = map6.get("source")) == null) {
                            Object obj7 = map5.get("provider");
                            Map map7 = obj7 instanceof Map ? (Map) obj7 : null;
                            obj2 = map7 != null ? map7.get(ImagesContract.URL) : null;
                            if (obj2 == null) {
                                Object obj8 = map5.get("provider");
                                Map map8 = obj8 instanceof Map ? (Map) obj8 : null;
                                obj2 = map8 != null ? map8.get("serverUrl") : null;
                                if (obj2 == null) {
                                    obj2 = map5.get("source");
                                }
                            }
                        }
                        if (obj2 != null && Intrinsics.areEqual(obj2, obj)) {
                            break;
                        }
                    }
                }
            }
            mutableList.add(map);
        }
        editor.putString(key, this.gson.toJson(mutableList));
    }

    /* JADX INFO: renamed from: com.gunes.tv.AppBackupManager$restoreVodData$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AppBackupManager$restoreVodData$2", f = "AppBackupManager.kt", i = {8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 10, 10}, l = {1116, 1117, 1118, 1119, 1121, 1122, 1123, 1126, 1135, 1147, 1151}, m = "invokeSuspend", n = {"existingSources", "idMapping", "$this$forEach$iv", "element$iv", "backupSource", "existing", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreVodData$2$1", "existingSources", "idMapping", "remappedWatchlist", "existingSources", "idMapping"}, s = {"L$0", "L$1", "L$2", "L$5", "L$6", "L$7", "I$0", "I$1", "L$0", "L$1", "L$2", "L$0", "L$1"}, v = 1)
    static final class C05612 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
        final /* synthetic */ List<PlaybackState> $playbackStates;
        final /* synthetic */ RestoreMode $restoreMode;
        final /* synthetic */ List<VodSource> $vodSources;
        final /* synthetic */ List<WatchlistItem> $watchlistItems;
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
        int label;
        final /* synthetic */ AppBackupManager this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05612(RestoreMode restoreMode, AppBackupManager appBackupManager, List<VodSource> list, List<WatchlistItem> list2, List<PlaybackState> list3, Continuation<? super C05612> continuation) {
            super(1, continuation);
            this.$restoreMode = restoreMode;
            this.this$0 = appBackupManager;
            this.$vodSources = list;
            this.$watchlistItems = list2;
            this.$playbackStates = list3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Continuation<?> continuation) {
            return new C05612(this.$restoreMode, this.this$0, this.$vodSources, this.$watchlistItems, this.$playbackStates, continuation);
        }

        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Continuation<? super Unit> continuation) {
            return ((C05612) create(continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:25:0x00ab  */
        /* JADX WARN: Code duplicated, block: B:28:0x00bf  */
        /* JADX WARN: Code duplicated, block: B:31:0x00d3  */
        /* JADX WARN: Code duplicated, block: B:33:0x00dd  */
        /* JADX WARN: Code duplicated, block: B:36:0x00f3  */
        /* JADX WARN: Code duplicated, block: B:38:0x00fd  */
        /* JADX WARN: Code duplicated, block: B:43:0x011d  */
        /* JADX WARN: Code duplicated, block: B:52:0x0165  */
        /* JADX WARN: Code duplicated, block: B:55:0x0179  */
        /* JADX WARN: Code duplicated, block: B:66:0x01f1  */
        /* JADX WARN: Code duplicated, block: B:68:0x0214 A[LOOP:0: B:50:0x015f->B:68:0x0214, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:92:0x01a3 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:94:0x019d A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:95:0x018e A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:98:0x0173 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:66:0x01f1 -> B:67:0x01f7). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r28) {
            /*
                Method dump skipped, instruction units count: 782
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AppBackupManager.C05612.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object restoreVodData(List<VodSource> list, List<WatchlistItem> list2, List<PlaybackState> list3, RestoreMode restoreMode, Continuation<? super Unit> continuation) {
        Object objWithTransaction = RoomDatabaseKt.withTransaction(getDatabase(), new C05612(restoreMode, this, list, list2, list3, null), continuation);
        return objWithTransaction == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithTransaction : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object restoreUserChannelLists(List<UserChannelListEntity> list, List<UserChannelListItemEntity> list2, RestoreMode restoreMode, Continuation<? super Unit> continuation) {
        UserChannelListDatabase.Companion companion = UserChannelListDatabase.INSTANCE;
        Context appContext = this.appContext;
        Intrinsics.checkNotNullExpressionValue(appContext, "appContext");
        UserChannelListDatabase database = companion.getDatabase(appContext);
        Object objWithTransaction = RoomDatabaseKt.withTransaction(database, new C05602(restoreMode, database.userChannelListDao(), list, list2, null), continuation);
        return objWithTransaction == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithTransaction : Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: com.gunes.tv.AppBackupManager$restoreUserChannelLists$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppBackupManager.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.AppBackupManager$restoreUserChannelLists$2", f = "AppBackupManager.kt", i = {4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8}, l = {1167, 1168, 1169, 1170, 1173, 1177, 1181, 1187, 1188}, m = "invokeSuspend", n = {"$this$forEach$iv", "element$iv", "backupList", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1", "$this$forEach$iv", "element$iv", "backupList", "existing", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1", "$this$forEach$iv", "element$iv", "backupList", "existing", "$this$forEach$iv", "element$iv", "item", "itemsForList", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1", "targetListId", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1$1", "$this$forEach$iv", "element$iv", "backupList", "existing", "$this$forEach$iv", "element$iv", "item", "itemsForList", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1", "targetListId", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1$1", "itemExists", "$this$forEach$iv", "element$iv", "backupList", "existing", "$this$forEach$iv", "element$iv", "item", "itemsForList", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1", "targetListId", "$i$f$forEach", "$i$a$-forEach-AppBackupManager$restoreUserChannelLists$2$1$1", "itemExists", "maxOrder"}, s = {"L$0", "L$4", "L$5", "I$0", "I$1", "L$0", "L$4", "L$5", "L$6", "I$0", "I$1", "L$0", "L$4", "L$5", "L$6", "L$7", "L$9", "L$10", "L$11", "I$0", "I$1", "J$0", "I$2", "I$3", "L$0", "L$4", "L$5", "L$6", "L$7", "L$9", "L$10", "L$11", "I$0", "I$1", "J$0", "I$2", "I$3", "I$4", "L$0", "L$4", "L$5", "L$6", "L$7", "L$9", "L$10", "L$11", "I$0", "I$1", "J$0", "I$2", "I$3", "I$4", "I$5"}, v = 1)
    static final class C05602 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
        final /* synthetic */ UserChannelListDao $dao;
        final /* synthetic */ RestoreMode $restoreMode;
        final /* synthetic */ List<UserChannelListItemEntity> $userItems;
        final /* synthetic */ List<UserChannelListEntity> $userLists;
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        int I$4;
        int I$5;
        long J$0;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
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
        C05602(RestoreMode restoreMode, UserChannelListDao userChannelListDao, List<UserChannelListEntity> list, List<UserChannelListItemEntity> list2, Continuation<? super C05602> continuation) {
            super(1, continuation);
            this.$restoreMode = restoreMode;
            this.$dao = userChannelListDao;
            this.$userLists = list;
            this.$userItems = list2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Continuation<?> continuation) {
            return new C05602(this.$restoreMode, this.$dao, this.$userLists, this.$userItems, continuation);
        }

        @Override // kotlin.jvm.functions.Function1
        public final Object invoke(Continuation<? super Unit> continuation) {
            return ((C05602) create(continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:57:0x02ed  */
        /* JADX WARN: Code duplicated, block: B:60:0x034c  */
        /* JADX WARN: Code duplicated, block: B:62:0x0357  */
        /* JADX WARN: Code duplicated, block: B:63:0x0359  */
        /* JADX WARN: Code duplicated, block: B:66:0x035e  */
        /* JADX WARN: Code duplicated, block: B:69:0x03b0  */
        /* JADX WARN: Code duplicated, block: B:72:0x03c2  */
        /* JADX WARN: Code duplicated, block: B:73:0x03c7  */
        /* JADX WARN: Code duplicated, block: B:77:0x0441  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:54:0x02cb -> B:55:0x02e7). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:77:0x0441 -> B:78:0x044f). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:79:0x045e -> B:80:0x0464). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r45) {
            /*
                Method dump skipped, instruction units count: 1162
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.AppBackupManager.C05602.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    private final void applyPreferenceEntry(SharedPreferences.Editor editor, PreferenceEntry entry) {
        Set<String> setEmptySet;
        switch (WhenMappings.$EnumSwitchMapping$2[entry.getType().ordinal()]) {
            case 1:
                String key = entry.getKey();
                String stringValue = entry.getStringValue();
                if (stringValue == null) {
                    stringValue = "";
                }
                editor.putString(key, stringValue);
                return;
            case 2:
                String key2 = entry.getKey();
                Integer intValue = entry.getIntValue();
                editor.putInt(key2, intValue != null ? intValue.intValue() : 0);
                return;
            case 3:
                String key3 = entry.getKey();
                Long longValue = entry.getLongValue();
                editor.putLong(key3, longValue != null ? longValue.longValue() : 0L);
                return;
            case 4:
                String key4 = entry.getKey();
                Float floatValue = entry.getFloatValue();
                editor.putFloat(key4, floatValue != null ? floatValue.floatValue() : 0.0f);
                return;
            case 5:
                String key5 = entry.getKey();
                Boolean booleanValue = entry.getBooleanValue();
                editor.putBoolean(key5, booleanValue != null ? booleanValue.booleanValue() : false);
                return;
            case 6:
                String key6 = entry.getKey();
                List<String> stringSetValue = entry.getStringSetValue();
                if (stringSetValue == null || (setEmptySet = CollectionsKt.toSet(stringSetValue)) == null) {
                    setEmptySet = SetsKt.emptySet();
                }
                editor.putStringSet(key6, setEmptySet);
                return;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Set<BackupSection> resolveAvailableSections(BackupPayload payload) {
        Object objM11376constructorimpl;
        List<String> includedSections = payload.getIncludedSections();
        ArrayList arrayList = new ArrayList();
        for (String str : includedSections) {
            try {
                Result.Companion companion = Result.INSTANCE;
                AppBackupManager appBackupManager = this;
                objM11376constructorimpl = Result.m11376constructorimpl(BackupSection.valueOf(str));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            BackupSection backupSection = (BackupSection) objM11376constructorimpl;
            if (backupSection != null) {
                arrayList.add(backupSection);
            }
        }
        Set<BackupSection> set = CollectionsKt.toSet(arrayList);
        if (!set.isEmpty()) {
            return set;
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.LIVE_TV_SOURCES)).isEmpty() || !payload.getUserChannelLists().isEmpty()) {
            linkedHashSet.add(BackupSection.LIVE_TV_SOURCES);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.LIVE_TV_ACTIVITY)).isEmpty()) {
            linkedHashSet.add(BackupSection.LIVE_TV_ACTIVITY);
        }
        if (!payload.getVodSources().isEmpty() || !payload.getWatchlistItems().isEmpty() || !payload.getPlaybackStates().isEmpty() || !filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.VOD_DATA)).isEmpty()) {
            linkedHashSet.add(BackupSection.VOD_DATA);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.LANGUAGE)).isEmpty()) {
            linkedHashSet.add(BackupSection.LANGUAGE);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.APPEARANCE)).isEmpty()) {
            linkedHashSet.add(BackupSection.APPEARANCE);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.SEARCH_HISTORY)).isEmpty()) {
            linkedHashSet.add(BackupSection.SEARCH_HISTORY);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.SUBTITLE_SETTINGS)).isEmpty()) {
            linkedHashSet.add(BackupSection.SUBTITLE_SETTINGS);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.PLAYER_SETTINGS)).isEmpty()) {
            linkedHashSet.add(BackupSection.PLAYER_SETTINGS);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.BROWSER_DATA)).isEmpty()) {
            linkedHashSet.add(BackupSection.BROWSER_DATA);
        }
        if (!filterPreferencesForSections(payload.getPreferences(), SetsKt.setOf(BackupSection.SECURITY_SETTINGS)).isEmpty()) {
            linkedHashSet.add(BackupSection.SECURITY_SETTINGS);
        }
        return linkedHashSet;
    }

    private final String guessExtension(String location, String fallback) {
        String strSubstringAfterLast;
        String str = null;
        String strSubstringBefore$default = StringsKt.substringBefore$default(StringsKt.substringBefore$default(location, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null);
        int i = 0;
        if (!StringsKt.startsWith$default(strSubstringBefore$default, "content://", false, 2, (Object) null) && StringsKt.startsWith$default(strSubstringBefore$default, "file://", false, 2, (Object) null)) {
            String lastPathSegment = Uri.parse(strSubstringBefore$default).getLastPathSegment();
            strSubstringAfterLast = lastPathSegment != null ? StringsKt.substringAfterLast(lastPathSegment, '.', "") : null;
        } else {
            strSubstringAfterLast = StringsKt.substringAfterLast(strSubstringBefore$default, '.', "");
        }
        if (strSubstringAfterLast != null) {
            String str2 = strSubstringAfterLast;
            if (!StringsKt.isBlank(str2)) {
                while (true) {
                    if (i >= str2.length()) {
                        str = strSubstringAfterLast;
                        break;
                    }
                    char cCharAt = str2.charAt(i);
                    if (cCharAt == '/' || cCharAt == '\\') {
                        break;
                    }
                    i++;
                }
            }
            if (str != null) {
                Locale US = Locale.US;
                Intrinsics.checkNotNullExpressionValue(US, "US");
                String lowerCase = str.toLowerCase(US);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                if (lowerCase != null) {
                    return lowerCase;
                }
            }
        }
        Locale US2 = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US2, "US");
        String lowerCase2 = fallback.toLowerCase(US2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        return lowerCase2;
    }

    private final boolean isLocalLocation(String location) {
        return (StringsKt.isBlank(location) || StringsKt.startsWith$default(location, "http://", false, 2, (Object) null) || StringsKt.startsWith$default(location, "https://", false, 2, (Object) null)) ? false : true;
    }

    private final String sanitizeFileName(String name) {
        String strTrimStart = StringsKt.trimStart(new Regex("[^A-Za-z0-9._-]").replace(StringsKt.substringAfterLast$default(StringsKt.substringAfterLast$default(name, '/', (String) null, 2, (Object) null), AbstractJsonLexerKt.STRING_ESC, (String) null, 2, (Object) null), "_"), '.', '_');
        if (StringsKt.isBlank(strTrimStart)) {
            strTrimStart = "file";
        }
        return strTrimStart;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void writeZipEntry(ZipOutputStream zipOutput, String entryName, byte[] bytes) throws IOException {
        zipOutput.putNextEntry(new ZipEntry(entryName));
        zipOutput.write(bytes);
        zipOutput.closeEntry();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void rollbackPreferences(Map<String, ? extends Map<String, ?>> snapshot) {
        for (Map.Entry<String, ? extends Map<String, ?>> entry : snapshot.entrySet()) {
            String key = entry.getKey();
            Map<String, ?> value = entry.getValue();
            SharedPreferences.Editor editorClear = this.appContext.getSharedPreferences(key, 0).edit().clear();
            for (Map.Entry<String, ?> entry2 : value.entrySet()) {
                String key2 = entry2.getKey();
                Object value2 = entry2.getValue();
                if (value2 != null) {
                    Intrinsics.checkNotNull(editorClear);
                    applyRawPreferenceValue(editorClear, key2, value2);
                }
            }
            editorClear.commit();
        }
    }
}
