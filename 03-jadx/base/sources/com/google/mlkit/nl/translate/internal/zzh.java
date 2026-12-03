package com.google.mlkit.nl.translate.internal;

import android.app.DownloadManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.os.ParcelFileDescriptor;
import android.text.TextUtils;
import androidx.core.app.NotificationCompat;
import androidx.core.content.ContextCompat;
import com.google.android.gms.common.internal.GmsLogger;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.internal.mlkit_translate.zzas;
import com.google.android.gms.internal.mlkit_translate.zzat;
import com.google.android.gms.internal.mlkit_translate.zzop;
import com.google.android.gms.internal.mlkit_translate.zzov;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.google.android.gms.tasks.Tasks;
import com.google.mlkit.common.MlKitException;
import com.google.mlkit.common.model.DownloadConditions;
import com.google.mlkit.common.model.RemoteModel;
import com.google.mlkit.common.sdkinternal.MLTaskExecutor;
import com.google.mlkit.common.sdkinternal.ModelInfo;
import com.google.mlkit.common.sdkinternal.ModelType;
import com.google.mlkit.common.sdkinternal.SharedPrefManager;
import com.google.mlkit.common.sdkinternal.model.ModelFileHelper;
import com.google.mlkit.common.sdkinternal.model.RemoteModelFileManager;
import com.google.mlkit.nl.translate.TranslateRemoteModel;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.zip.ZipEntry;
import java.util.zip.ZipException;
import java.util.zip.ZipInputStream;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes8.dex */
public final class zzh {
    private static final GmsLogger zza = new GmsLogger("TranslateDLManager", "");
    private final Context zzb;
    private final RemoteModelFileManager zzc;
    private final TranslateRemoteModel zzd;
    private final zzs zze;
    private final zzt zzf;
    private final DownloadManager zzg;
    private final ModelFileHelper zzh;
    private final SharedPrefManager zzi;
    private final SharedPreferences zzj;
    private TaskCompletionSource zzk;
    private List zzl;
    private DownloadConditions zzm;
    private BroadcastReceiver zzn;

    zzh(Context context, RemoteModelFileManager remoteModelFileManager, TranslateRemoteModel translateRemoteModel, zzae zzaeVar, zzs zzsVar, zzt zztVar, DownloadManager downloadManager, ModelFileHelper modelFileHelper, SharedPrefManager sharedPrefManager, zzb zzbVar) {
        this.zzb = context;
        this.zzc = remoteModelFileManager;
        this.zzd = translateRemoteModel;
        this.zze = zzsVar;
        this.zzf = zztVar;
        if (downloadManager == null) {
            zza.d("TranslateDLManager", "Download manager service is not available in the service.");
        }
        this.zzg = downloadManager;
        this.zzh = modelFileHelper;
        this.zzi = sharedPrefManager;
        this.zzj = context.getSharedPreferences("com.google.mlkit.translate.download_manager", 0);
        this.zzk = new TaskCompletionSource();
    }

    private final int zzk() {
        List list = this.zzl;
        if (list != null && !list.isEmpty()) {
            List list2 = (List) Preconditions.checkNotNull(this.zzl);
            String string = this.zzj.getString("last_uri_for_".concat(String.valueOf(((ModelInfo) list2.get(0)).getModelHash())), null);
            if (string != null) {
                int i = 0;
                while (i < list2.size()) {
                    int i2 = i + 1;
                    if (string.equals(((ModelInfo) list2.get(i)).getModelUri().toString())) {
                        return i2;
                    }
                    i = i2;
                }
                zza.e("TranslateDLManager", "Stored LAST_URI_ATTEMPTED was not found in ModelInfo");
            }
        }
        return 0;
    }

    private final Task zzl() {
        Preconditions.checkState(this.zzm != null);
        int iZzk = zzk();
        List list = this.zzl;
        if (list == null || iZzk >= list.size()) {
            return Tasks.forResult(com.google.android.gms.internal.mlkit_translate.zze.zzb());
        }
        ModelInfo modelInfo = (ModelInfo) this.zzl.get(iZzk);
        try {
            Preconditions.checkState(this.zzm != null);
            DownloadConditions downloadConditions = (DownloadConditions) Preconditions.checkNotNull(this.zzm);
            String strZze = zze();
            DownloadManager.Request request = null;
            if (strZze == null || !strZze.equals(modelInfo.getModelHash()) || zzc() == null) {
                GmsLogger gmsLogger = zza;
                gmsLogger.d("TranslateDLManager", "Need to download a new model.");
                boolean zZzi = zzi(this.zzd, modelInfo.getModelHash());
                zzh();
                DownloadManager.Request request2 = new DownloadManager.Request(modelInfo.getModelUri());
                if (!zzj() || zZzi) {
                    request2.setRequiresCharging(downloadConditions.isChargingRequired());
                    if (downloadConditions.isWifiRequired()) {
                        request2.setAllowedNetworkTypes(2);
                    }
                    request2.addRequestHeader("User-Agent", "TRANSLATE_OPM5_TEST_1");
                    request = request2;
                } else {
                    gmsLogger.d("TranslateDLManager", "Remote model hash is simliar to local model. Skipping download.");
                }
            } else {
                zza.d("TranslateDLManager", "New model is already in downloading, do nothing.");
            }
            if (request == null && zzd() == null) {
                return Tasks.forResult(com.google.android.gms.internal.mlkit_translate.zze.zzb());
            }
            if (request != null) {
                Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
                DownloadManager downloadManager = this.zzg;
                if (downloadManager == null) {
                    this.zze.zzj();
                } else {
                    long jEnqueue = downloadManager.enqueue(request);
                    zza.d("TranslateDLManager", "Schedule a new downloading task: " + jEnqueue);
                    this.zzi.setDownloadingModelInfo(jEnqueue, modelInfo);
                    this.zzj.edit().putString("last_uri_for_".concat(String.valueOf(modelInfo.getModelHash())), modelInfo.getModelUri().toString()).commit();
                }
            }
            Integer numZzc = zzc();
            if (numZzc == null || !(numZzc.intValue() == 4 || numZzc.intValue() == 1 || numZzc.intValue() == 2)) {
                MLTaskExecutor.getInstance().getHandler().post(new Runnable() { // from class: com.google.mlkit.nl.translate.internal.zzd
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.zza.zzg();
                    }
                });
            } else if (this.zzn == null) {
                zzf zzfVar = new zzf(this, this);
                this.zzn = zzfVar;
                ContextCompat.registerReceiver(this.zzb, zzfVar, new IntentFilter("android.intent.action.DOWNLOAD_COMPLETE"), 2);
            }
            return this.zzk.getTask();
        } catch (MlKitException e) {
            return Tasks.forException(e);
        }
    }

    final Task zza(DownloadConditions downloadConditions) {
        try {
            List listZza = this.zzf.zza(this.zzb, this.zzd);
            ModelInfo modelInfo = (ModelInfo) listZza.get(0);
            boolean zZzj = zzj();
            if (!zZzj) {
                this.zzi.clearLatestModelHash(this.zzd);
            }
            boolean zZzi = zzi(this.zzd, modelInfo.getModelHash());
            if (zZzj && !zZzi) {
                listZza = null;
            }
            this.zzl = listZza;
            if (listZza == null || listZza.isEmpty()) {
                zza.d("TranslateDLManager", "No model updates for model: ".concat(String.valueOf(zzac.zzb(this.zzd.getLanguage()))));
                return Tasks.forResult(com.google.android.gms.internal.mlkit_translate.zze.zzb());
            }
            this.zzk = new TaskCompletionSource();
            this.zzm = downloadConditions;
            return zzl();
        } catch (MlKitException e) {
            return Tasks.forException(e);
        }
    }

    /* JADX WARN: Code duplicated, block: B:135:0x014f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:136:0x0136 A[EDGE_INSN: B:136:0x0136->B:46:0x0136 BREAK  A[LOOP:1: B:44:0x0130->B:137:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x00a4 A[Catch: all -> 0x021a, TryCatch #5 {all -> 0x021a, blocks: (B:16:0x0072, B:18:0x0081, B:26:0x00a4, B:27:0x00ab, B:29:0x00bc, B:30:0x00c3, B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:79:0x01a9, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201, B:101:0x0206, B:102:0x0219, B:19:0x0087, B:22:0x008f, B:24:0x009a), top: B:131:0x0072, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:27:0x00ab A[Catch: all -> 0x021a, TryCatch #5 {all -> 0x021a, blocks: (B:16:0x0072, B:18:0x0081, B:26:0x00a4, B:27:0x00ab, B:29:0x00bc, B:30:0x00c3, B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:79:0x01a9, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201, B:101:0x0206, B:102:0x0219, B:19:0x0087, B:22:0x008f, B:24:0x009a), top: B:131:0x0072, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x00bc A[Catch: all -> 0x021a, TryCatch #5 {all -> 0x021a, blocks: (B:16:0x0072, B:18:0x0081, B:26:0x00a4, B:27:0x00ab, B:29:0x00bc, B:30:0x00c3, B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:79:0x01a9, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201, B:101:0x0206, B:102:0x0219, B:19:0x0087, B:22:0x008f, B:24:0x009a), top: B:131:0x0072, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x00c3 A[Catch: all -> 0x021a, TRY_LEAVE, TryCatch #5 {all -> 0x021a, blocks: (B:16:0x0072, B:18:0x0081, B:26:0x00a4, B:27:0x00ab, B:29:0x00bc, B:30:0x00c3, B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:79:0x01a9, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201, B:101:0x0206, B:102:0x0219, B:19:0x0087, B:22:0x008f, B:24:0x009a), top: B:131:0x0072, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:34:0x00fe A[Catch: all -> 0x01fa, TryCatch #4 {all -> 0x01fa, blocks: (B:32:0x00f8, B:34:0x00fe, B:47:0x0139, B:37:0x0105, B:39:0x011c, B:41:0x0122, B:42:0x0125, B:46:0x0136, B:57:0x014e, B:56:0x014b, B:58:0x014f, B:59:0x015e, B:43:0x012a, B:44:0x0130, B:49:0x0140, B:53:0x0146), top: B:130:0x00f8, inners: #1, #3 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x0104  */
    /* JADX WARN: Code duplicated, block: B:37:0x0105 A[Catch: all -> 0x01fa, TryCatch #4 {all -> 0x01fa, blocks: (B:32:0x00f8, B:34:0x00fe, B:47:0x0139, B:37:0x0105, B:39:0x011c, B:41:0x0122, B:42:0x0125, B:46:0x0136, B:57:0x014e, B:56:0x014b, B:58:0x014f, B:59:0x015e, B:43:0x012a, B:44:0x0130, B:49:0x0140, B:53:0x0146), top: B:130:0x00f8, inners: #1, #3 }] */
    /* JADX WARN: Code duplicated, block: B:39:0x011c A[Catch: all -> 0x01fa, TryCatch #4 {all -> 0x01fa, blocks: (B:32:0x00f8, B:34:0x00fe, B:47:0x0139, B:37:0x0105, B:39:0x011c, B:41:0x0122, B:42:0x0125, B:46:0x0136, B:57:0x014e, B:56:0x014b, B:58:0x014f, B:59:0x015e, B:43:0x012a, B:44:0x0130, B:49:0x0140, B:53:0x0146), top: B:130:0x00f8, inners: #1, #3 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x0122 A[Catch: all -> 0x01fa, TryCatch #4 {all -> 0x01fa, blocks: (B:32:0x00f8, B:34:0x00fe, B:47:0x0139, B:37:0x0105, B:39:0x011c, B:41:0x0122, B:42:0x0125, B:46:0x0136, B:57:0x014e, B:56:0x014b, B:58:0x014f, B:59:0x015e, B:43:0x012a, B:44:0x0130, B:49:0x0140, B:53:0x0146), top: B:130:0x00f8, inners: #1, #3 }] */
    /* JADX WARN: Code duplicated, block: B:49:0x0140 A[Catch: all -> 0x0144, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0144, blocks: (B:43:0x012a, B:44:0x0130, B:49:0x0140), top: B:125:0x012a, outer: #4 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x0168 A[Catch: IOException -> 0x0205, all -> 0x021a, TryCatch #2 {IOException -> 0x0205, blocks: (B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201), top: B:127:0x00ea, outer: #5 }] */
    /* JADX WARN: Code duplicated, block: B:91:0x01f2 A[Catch: IOException -> 0x0205, all -> 0x021a, TryCatch #2 {IOException -> 0x0205, blocks: (B:31:0x00ea, B:60:0x015f, B:62:0x0168, B:64:0x0173, B:66:0x0176, B:68:0x017e, B:70:0x0184, B:72:0x0187, B:74:0x0198, B:75:0x019b, B:76:0x01a2, B:77:0x01a3, B:83:0x01d2, B:84:0x01d9, B:85:0x01da, B:86:0x01e1, B:87:0x01e2, B:88:0x01e9, B:89:0x01ea, B:90:0x01f1, B:91:0x01f2, B:92:0x01f9, B:99:0x0204, B:98:0x0201), top: B:127:0x00ea, outer: #5 }] */
    final File zzb() throws MlKitException {
        Cursor cursorQuery;
        int columnIndex;
        ParcelFileDescriptor parcelFileDescriptorOpenDownloadedFile;
        File fileMoveModelToPrivateFolder;
        final String str;
        File fileZza;
        ZipInputStream zipInputStream;
        ZipEntry nextEntry;
        File[] fileArrListFiles;
        String name;
        File file;
        File parentFile;
        FileOutputStream fileOutputStream;
        byte[] bArr;
        int i;
        Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
        Long lZzd = zzd();
        String strZze = zze();
        File file2 = null;
        if (lZzd == null || strZze == null) {
            zza.d("TranslateDLManager", "No new model is downloading.");
            zzh();
            return null;
        }
        Integer numZzc = zzc();
        if (numZzc == null) {
            zzh();
            this.zzk.setException(new MlKitException("No download", 13));
            return null;
        }
        GmsLogger gmsLogger = zza;
        Objects.toString(numZzc);
        gmsLogger.d("TranslateDLManager", "Download Status code: ".concat(numZzc.toString()));
        int i2 = 0;
        if (numZzc.intValue() != 8) {
            if (numZzc.intValue() == 16) {
                DownloadManager downloadManager = this.zzg;
                if (downloadManager != null && (cursorQuery = downloadManager.query(new DownloadManager.Query().setFilterById(lZzd.longValue()))) != null && cursorQuery.moveToFirst() && (columnIndex = cursorQuery.getColumnIndex("reason")) != -1) {
                    i2 = cursorQuery.getInt(columnIndex);
                }
                this.zze.zzb(this.zzd, true, i2);
                zzh();
                this.zzk.setException(new MlKitException(String.format(Locale.US, "Downloading error %d", Integer.valueOf(i2)), 13));
            }
            return null;
        }
        BroadcastReceiver broadcastReceiver = this.zzn;
        if (broadcastReceiver != null) {
            this.zzb.unregisterReceiver(broadcastReceiver);
            this.zzn = null;
        }
        gmsLogger.d("TranslateDLManager", "Model downloaded successfully");
        this.zze.zza(this.zzd, zzop.NO_ERROR, true, ModelType.TRANSLATE, zzov.SUCCEEDED);
        try {
            Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
            if (this.zzg != null) {
                Long lZzd2 = zzd();
                if (lZzd2 != null) {
                    try {
                        parcelFileDescriptorOpenDownloadedFile = this.zzg.openDownloadedFile(lZzd2.longValue());
                    } catch (FileNotFoundException unused) {
                        zza.e("TranslateDLManager", "Downloaded file is not found");
                        parcelFileDescriptorOpenDownloadedFile = null;
                    }
                }
                if (parcelFileDescriptorOpenDownloadedFile == null) {
                    this.zze.zzu();
                } else {
                    zza.d("TranslateDLManager", "moving downloaded model from external storage to private folder.");
                    fileMoveModelToPrivateFolder = this.zzc.moveModelToPrivateFolder(parcelFileDescriptorOpenDownloadedFile, strZze, this.zzd);
                    if (fileMoveModelToPrivateFolder != null) {
                        this.zze.zzt();
                    } else {
                        Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
                        String strZzb = zzac.zzb(this.zzd.getLanguage());
                        File modelDirUnsafe = this.zzc.getModelDirUnsafe(false);
                        str = String.format("dict.%1$s_%2$s", strZzb, "25");
                        try {
                            fileZza = zzat.zza();
                            zipInputStream = new ZipInputStream(new FileInputStream(fileMoveModelToPrivateFolder));
                            try {
                                nextEntry = zipInputStream.getNextEntry();
                                while (nextEntry != null) {
                                    if (nextEntry.isDirectory()) {
                                        name = nextEntry.getName();
                                        file = new File(fileZza, name);
                                        if (file.getCanonicalPath().startsWith(fileZza.getCanonicalPath())) {
                                            throw new ZipException("Illegal name: ".concat(String.valueOf(name)));
                                        }
                                        parentFile = file.getParentFile();
                                        if (parentFile != null) {
                                            zzc.zza(parentFile);
                                        }
                                        fileOutputStream = new FileOutputStream(file);
                                        try {
                                            int i3 = zzas.zza;
                                            bArr = new byte[8192];
                                            while (true) {
                                                i = zipInputStream.read(bArr);
                                                if (i == -1) {
                                                    break;
                                                }
                                                fileOutputStream.write(bArr, 0, i);
                                            }
                                            fileOutputStream.close();
                                        } catch (Throwable th) {
                                            try {
                                                fileOutputStream.close();
                                                throw th;
                                            } catch (Throwable th2) {
                                                th.addSuppressed(th2);
                                                throw th;
                                            }
                                        }
                                    }
                                    nextEntry = zipInputStream.getNextEntry();
                                }
                                zipInputStream.close();
                                if (fileMoveModelToPrivateFolder.delete()) {
                                    throw new IOException("Zip file could not be deleted.");
                                }
                                fileArrListFiles = fileZza.listFiles(new FilenameFilter() { // from class: com.google.mlkit.nl.translate.internal.zza
                                    @Override // java.io.FilenameFilter
                                    public final boolean accept(File file3, String str2) {
                                        return str2.equals(str);
                                    }
                                });
                                if (fileArrListFiles != null || fileArrListFiles.length != 1) {
                                    throw new IOException("Unexpected behavior for inZipFolder inside the zip archive.");
                                }
                                File file3 = fileArrListFiles[0];
                                File[] fileArrListFiles2 = file3.listFiles();
                                if (fileArrListFiles2 == null) {
                                    throw new IOException("Failed to list zip content files.");
                                }
                                if (!zzc.zzc(modelDirUnsafe, false)) {
                                    throw new IOException("Unable to delete existing models");
                                }
                                int length = fileArrListFiles2.length;
                                while (i2 < length) {
                                    File file4 = fileArrListFiles2[i2];
                                    if (!file4.renameTo(new File(modelDirUnsafe, file4.getName()))) {
                                        throw new IOException("Zip content file could not be moved.");
                                    }
                                    i2++;
                                }
                                if (!file3.delete()) {
                                    throw new IOException("Unzipped folder could not be deleted.");
                                }
                                zza.d("TranslateDLManager", "Moved the downloaded model to private folder successfully: ".concat(fileMoveModelToPrivateFolder.toString()));
                                this.zzi.setLatestModelHash(this.zzd, strZze);
                                file2 = modelDirUnsafe;
                            } catch (Throwable th3) {
                                try {
                                    zipInputStream.close();
                                    throw th3;
                                } catch (Throwable th4) {
                                    th3.addSuppressed(th4);
                                    throw th3;
                                }
                            }
                        } catch (IOException e) {
                            zza.d("TranslateDLManager", "Could not unzip translate model file", e);
                            this.zze.zzv();
                            throw new MlKitException("Could not unzip translate model file", 13, e);
                        }
                    }
                }
                zzh();
                this.zze.zzn();
                this.zzk.setResult(com.google.android.gms.internal.mlkit_translate.zze.zzc(lZzd));
                return file2;
            }
            this.zze.zzj();
            parcelFileDescriptorOpenDownloadedFile = null;
            if (parcelFileDescriptorOpenDownloadedFile == null) {
                this.zze.zzu();
            } else {
                zza.d("TranslateDLManager", "moving downloaded model from external storage to private folder.");
                fileMoveModelToPrivateFolder = this.zzc.moveModelToPrivateFolder(parcelFileDescriptorOpenDownloadedFile, strZze, this.zzd);
                if (fileMoveModelToPrivateFolder != null) {
                    Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
                    String strZzb2 = zzac.zzb(this.zzd.getLanguage());
                    File modelDirUnsafe2 = this.zzc.getModelDirUnsafe(false);
                    str = String.format("dict.%1$s_%2$s", strZzb2, "25");
                    fileZza = zzat.zza();
                    zipInputStream = new ZipInputStream(new FileInputStream(fileMoveModelToPrivateFolder));
                    nextEntry = zipInputStream.getNextEntry();
                    while (nextEntry != null) {
                        if (nextEntry.isDirectory()) {
                            name = nextEntry.getName();
                            file = new File(fileZza, name);
                            if (file.getCanonicalPath().startsWith(fileZza.getCanonicalPath())) {
                                throw new ZipException("Illegal name: ".concat(String.valueOf(name)));
                            }
                            parentFile = file.getParentFile();
                            if (parentFile != null) {
                                zzc.zza(parentFile);
                            }
                            fileOutputStream = new FileOutputStream(file);
                            int i4 = zzas.zza;
                            bArr = new byte[8192];
                            while (true) {
                                i = zipInputStream.read(bArr);
                                if (i == -1) {
                                    break;
                                    break;
                                }
                                fileOutputStream.write(bArr, 0, i);
                                zipInputStream.close();
                                throw th3;
                            }
                            fileOutputStream.close();
                        }
                        nextEntry = zipInputStream.getNextEntry();
                    }
                    zipInputStream.close();
                    if (fileMoveModelToPrivateFolder.delete()) {
                        throw new IOException("Zip file could not be deleted.");
                    }
                    fileArrListFiles = fileZza.listFiles(new FilenameFilter() { // from class: com.google.mlkit.nl.translate.internal.zza
                        @Override // java.io.FilenameFilter
                        public final boolean accept(File file5, String str2) {
                            return str2.equals(str);
                        }
                    });
                    if (fileArrListFiles != null) {
                    }
                    throw new IOException("Unexpected behavior for inZipFolder inside the zip archive.");
                }
                this.zze.zzt();
            }
            zzh();
            this.zze.zzn();
            this.zzk.setResult(com.google.android.gms.internal.mlkit_translate.zze.zzc(lZzd));
            return file2;
        } catch (Throwable th5) {
            zzh();
            throw th5;
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0045  */
    /* JADX WARN: Code duplicated, block: B:19:0x0048 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x004a  */
    /* JADX WARN: Code duplicated, block: B:22:0x004e A[Catch: all -> 0x0042, TRY_ENTER, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0056 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:29:0x0074 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:30:0x0077 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:31:0x007a A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:32:0x0080 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:33:0x0086 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:34:0x008c A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:35:0x0092 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:36:0x0098 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:37:0x009e A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:38:0x00a4 A[Catch: all -> 0x0042, TryCatch #0 {all -> 0x0042, blocks: (B:11:0x002d, B:13:0x0033, B:22:0x004e, B:24:0x0056, B:28:0x006e, B:29:0x0074, B:30:0x0077, B:39:0x00aa, B:31:0x007a, B:32:0x0080, B:33:0x0086, B:34:0x008c, B:35:0x0092, B:36:0x0098, B:37:0x009e, B:38:0x00a4, B:40:0x00ad, B:42:0x00b4, B:44:0x00bb, B:46:0x00c1, B:48:0x00c9), top: B:59:0x002d }] */
    /* JADX WARN: Code duplicated, block: B:51:0x00d0  */
    final Integer zzc() {
        Integer numValueOf;
        int i;
        if (this.zzg == null) {
            this.zze.zzj();
            return null;
        }
        Long lZzd = zzd();
        if (lZzd != null) {
            Cursor cursorQuery = this.zzg.query(new DownloadManager.Query().setFilterById(lZzd.longValue()));
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.moveToFirst()) {
                        numValueOf = Integer.valueOf(cursorQuery.getInt(cursorQuery.getColumnIndex(NotificationCompat.CATEGORY_STATUS)));
                    } else {
                        numValueOf = null;
                    }
                    if (numValueOf == null) {
                        if (numValueOf.intValue() == 16) {
                            Cursor cursor = (Cursor) Preconditions.checkNotNull(cursorQuery);
                            i = cursor.getInt(cursor.getColumnIndex("reason"));
                            if (i < 100 || i > 599) {
                                switch (i) {
                                    case 1001:
                                        this.zze.zzf();
                                        break;
                                    case 1002:
                                        this.zze.zzl();
                                        break;
                                    case 1003:
                                    default:
                                        this.zze.zzm();
                                        break;
                                    case 1004:
                                        this.zze.zzg();
                                        break;
                                    case 1005:
                                        this.zze.zzk();
                                        break;
                                    case 1006:
                                        this.zze.zzi();
                                        break;
                                    case 1007:
                                        this.zze.zzd();
                                        break;
                                    case 1008:
                                        this.zze.zzc();
                                        break;
                                    case 1009:
                                        this.zze.zze();
                                        break;
                                }
                            } else {
                                this.zze.zzh(i);
                            }
                        }
                        Integer num = (numValueOf.intValue() != 2 || numValueOf.intValue() == 4 || numValueOf.intValue() == 1 || numValueOf.intValue() == 8 || numValueOf.intValue() == 16) ? numValueOf : null;
                        cursorQuery.close();
                        return num;
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                } catch (Throwable th) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } else {
                numValueOf = null;
                if (numValueOf == null) {
                    if (numValueOf.intValue() == 16) {
                        Cursor cursor2 = (Cursor) Preconditions.checkNotNull(cursorQuery);
                        i = cursor2.getInt(cursor2.getColumnIndex("reason"));
                        if (i < 100) {
                            switch (i) {
                                case 1001:
                                    this.zze.zzf();
                                    break;
                                case 1002:
                                    this.zze.zzl();
                                    break;
                                case 1003:
                                default:
                                    this.zze.zzm();
                                    break;
                                case 1004:
                                    this.zze.zzg();
                                    break;
                                case 1005:
                                    this.zze.zzk();
                                    break;
                                case 1006:
                                    this.zze.zzi();
                                    break;
                                case 1007:
                                    this.zze.zzd();
                                    break;
                                case 1008:
                                    this.zze.zzc();
                                    break;
                                case 1009:
                                    this.zze.zze();
                                    break;
                            }
                        } else {
                            switch (i) {
                                case 1001:
                                    this.zze.zzf();
                                    break;
                                case 1002:
                                    this.zze.zzl();
                                    break;
                                case 1003:
                                default:
                                    this.zze.zzm();
                                    break;
                                case 1004:
                                    this.zze.zzg();
                                    break;
                                case 1005:
                                    this.zze.zzk();
                                    break;
                                case 1006:
                                    this.zze.zzi();
                                    break;
                                case 1007:
                                    this.zze.zzd();
                                    break;
                                case 1008:
                                    this.zze.zzc();
                                    break;
                                case 1009:
                                    this.zze.zze();
                                    break;
                            }
                        }
                    }
                    if (numValueOf.intValue() != 2) {
                    }
                    cursorQuery.close();
                    return num;
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            }
        }
        return null;
    }

    final Long zzd() {
        return this.zzi.getDownloadingModelId(this.zzd);
    }

    final String zze() {
        return this.zzi.getDownloadingModelHash(this.zzd);
    }

    final void zzf() throws MlKitException {
        zzh();
        this.zzi.clearLatestModelHash(this.zzd);
        String strZzb = zzac.zzb(this.zzd.getLanguage());
        File modelDirUnsafe = this.zzc.getModelDirUnsafe(false);
        String[] strArrZzd = zzac.zzd(strZzb);
        zzae.zzg(modelDirUnsafe, strArrZzd[0], strArrZzd[1]);
        zzae.zzg(modelDirUnsafe, strArrZzd[1], strArrZzd[0]);
        com.google.android.gms.internal.mlkit_translate.zzq zzqVar = new com.google.android.gms.internal.mlkit_translate.zzq();
        com.google.android.gms.internal.mlkit_translate.zzt zztVarZza = zzac.zza(strZzb);
        int size = zztVarZza.size();
        for (int i = 0; i < size; i++) {
            String str = (String) zztVarZza.get(i);
            File file = new File(modelDirUnsafe, str);
            if (file.exists() && !file.delete()) {
                zzqVar.zzc(str);
            }
        }
        com.google.android.gms.internal.mlkit_translate.zzt zztVarZzd = zzqVar.zzd();
        if (!zztVarZzd.isEmpty()) {
            throw new MlKitException("Couldn't delete model files ".concat(String.valueOf(TextUtils.join(", ", zztVarZzd))), 13);
        }
        this.zzk.trySetException(new MlKitException("Download canceled", 1));
    }

    final void zzg() {
        List list;
        Integer numZzc = zzc();
        if (numZzc != null) {
            try {
                if (numZzc.intValue() == 16 && (list = this.zzl) != null && list.size() > zzk()) {
                    this.zzi.clearDownloadingModelInfo(this.zzd);
                    zzl();
                    return;
                }
            } catch (MlKitException e) {
                this.zzk.setException(e);
                return;
            }
        }
        zzb();
    }

    final void zzh() throws MlKitException {
        Preconditions.checkHandlerThread(MLTaskExecutor.getInstance().getHandler());
        if (this.zzg == null) {
            this.zze.zzj();
            return;
        }
        Long lZzd = zzd();
        if (lZzd == null) {
            return;
        }
        GmsLogger gmsLogger = zza;
        Objects.toString(lZzd);
        gmsLogger.d("TranslateDLManager", "Cancel or remove existing downloading task: ".concat(lZzd.toString()));
        if (this.zzg.remove(lZzd.longValue()) > 0 || zzc() == null) {
            this.zzh.deleteTempFilesInPrivateFolder(TranslateRemoteModel.zza(zzac.zzb(this.zzd.getLanguage())), this.zzd.getModelType());
            this.zzi.clearDownloadingModelInfo(this.zzd);
            List list = this.zzl;
            if (list == null || list.isEmpty()) {
                return;
            }
            this.zzj.edit().remove("last_uri_for_".concat(String.valueOf(((ModelInfo) this.zzl.get(0)).getModelHash()))).commit();
        }
    }

    final boolean zzi(RemoteModel remoteModel, String str) {
        return !str.equals(this.zzi.getLatestModelHash(remoteModel));
    }

    final boolean zzj() {
        String strZzb = zzac.zzb(this.zzd.getLanguage());
        File modelDirUnsafe = this.zzc.getModelDirUnsafe(false);
        com.google.android.gms.internal.mlkit_translate.zzt zztVarZza = zzac.zza(strZzb);
        int size = zztVarZza.size();
        int i = 0;
        while (i < size) {
            boolean zExists = new File(modelDirUnsafe, (String) zztVarZza.get(i)).exists();
            i++;
            if (!zExists) {
                return false;
            }
        }
        return true;
    }
}
