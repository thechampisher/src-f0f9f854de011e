.class public final Lcom/google/mlkit/nl/translate/internal/zzh;
.super Ljava/lang/Object;
.source "com.google.mlkit:translate@@17.0.3"


# static fields
.field private static final zza:Lcom/google/android/gms/common/internal/GmsLogger;


# instance fields
.field private final zzb:Landroid/content/Context;

.field private final zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

.field private final zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

.field private final zze:Lcom/google/mlkit/nl/translate/internal/zzs;

.field private final zzf:Lcom/google/mlkit/nl/translate/internal/zzt;

.field private final zzg:Landroid/app/DownloadManager;

.field private final zzh:Lcom/google/mlkit/common/sdkinternal/model/ModelFileHelper;

.field private final zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

.field private final zzj:Landroid/content/SharedPreferences;

.field private zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

.field private zzl:Ljava/util/List;

.field private zzm:Lcom/google/mlkit/common/model/DownloadConditions;

.field private zzn:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v1, "TranslateDLManager"

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/internal/GmsLogger;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;Lcom/google/mlkit/nl/translate/TranslateRemoteModel;Lcom/google/mlkit/nl/translate/internal/zzae;Lcom/google/mlkit/nl/translate/internal/zzs;Lcom/google/mlkit/nl/translate/internal/zzt;Landroid/app/DownloadManager;Lcom/google/mlkit/common/sdkinternal/model/ModelFileHelper;Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;Lcom/google/mlkit/nl/translate/internal/zzb;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzb:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

    iput-object p3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    iput-object p5, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    iput-object p6, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzf:Lcom/google/mlkit/nl/translate/internal/zzt;

    if-nez p7, :cond_0

    sget-object p2, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string p3, "TranslateDLManager"

    const-string p4, "Download manager service is not available in the service."

    invoke-virtual {p2, p3, p4}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iput-object p7, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    iput-object p8, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh:Lcom/google/mlkit/common/sdkinternal/model/ModelFileHelper;

    iput-object p9, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    const-string p2, "com.google.mlkit.translate.download_manager"

    const/4 p3, 0x0

    .line 2
    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj:Landroid/content/SharedPreferences;

    .line 3
    new-instance p1, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iput-object p1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    return-void
.end method

.method private final zzk()I
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    .line 2
    invoke-static {v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    iget-object v2, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj:Landroid/content/SharedPreferences;

    .line 3
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/mlkit/common/sdkinternal/ModelInfo;

    invoke-virtual {v3}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "last_uri_for_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 4
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    move v3, v1

    .line 5
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    add-int/lit8 v4, v3, 0x1

    .line 6
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/mlkit/common/sdkinternal/ModelInfo;

    invoke-virtual {v3}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    return v4

    :cond_2
    sget-object v0, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v2, "TranslateDLManager"

    const-string v3, "Stored LAST_URI_ATTEMPTED was not found in ModelInfo"

    .line 7
    invoke-virtual {v0, v2, v3}, Lcom/google/android/gms/common/internal/GmsLogger;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return v1
.end method

.method private final zzl()Lcom/google/android/gms/tasks/Task;
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzm:Lcom/google/mlkit/common/model/DownloadConditions;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkState(Z)V

    .line 2
    invoke-direct {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk()I

    move-result v0

    iget-object v3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    if-eqz v3, :cond_d

    .line 3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v0, v3, :cond_1

    goto/16 :goto_5

    .line 4
    :cond_1
    iget-object v3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    .line 5
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/mlkit/common/sdkinternal/ModelInfo;

    :try_start_0
    iget-object v3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzm:Lcom/google/mlkit/common/model/DownloadConditions;

    if-eqz v3, :cond_2

    move v1, v2

    .line 6
    :cond_2
    invoke-static {v1}, Lcom/google/android/gms/common/internal/Preconditions;->checkState(Z)V

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzm:Lcom/google/mlkit/common/model/DownloadConditions;

    .line 7
    invoke-static {v1}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/mlkit/common/model/DownloadConditions;

    .line 8
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zze()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Lcom/google/mlkit/common/MlKitException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const-string v6, "TranslateDLManager"

    if-eqz v3, :cond_3

    .line 9
    :try_start_1
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 10
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_3

    sget-object v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v3, "New model is already in downloading, do nothing."

    .line 21
    invoke-virtual {v1, v6, v3}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 42
    :cond_3
    sget-object v3, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v7, "Need to download a new model."

    .line 11
    invoke-virtual {v3, v6, v7}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 12
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi(Lcom/google/mlkit/common/model/RemoteModel;Ljava/lang/String;)Z

    move-result v7

    .line 13
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    .line 14
    new-instance v8, Landroid/app/DownloadManager$Request;

    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelUri()Landroid/net/Uri;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 15
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj()Z

    move-result v9

    if-eqz v9, :cond_4

    if-nez v7, :cond_4

    const-string v1, "Remote model hash is simliar to local model. Skipping download."

    .line 20
    invoke-virtual {v3, v6, v1}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 16
    :cond_4
    invoke-virtual {v1}, Lcom/google/mlkit/common/model/DownloadConditions;->isChargingRequired()Z

    move-result v3

    invoke-virtual {v8, v3}, Landroid/app/DownloadManager$Request;->setRequiresCharging(Z)Landroid/app/DownloadManager$Request;

    .line 17
    invoke-virtual {v1}, Lcom/google/mlkit/common/model/DownloadConditions;->isWifiRequired()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 18
    invoke-virtual {v8, v5}, Landroid/app/DownloadManager$Request;->setAllowedNetworkTypes(I)Landroid/app/DownloadManager$Request;

    :cond_5
    const-string v1, "User-Agent"

    const-string v3, "TRANSLATE_OPM5_TEST_1"

    .line 19
    invoke-virtual {v8, v1, v3}, Landroid/app/DownloadManager$Request;->addRequestHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;
    :try_end_1
    .catch Lcom/google/mlkit/common/MlKitException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v4, v8

    :goto_1
    if-nez v4, :cond_7

    .line 23
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_6

    goto :goto_2

    .line 33
    :cond_6
    invoke-static {}, Lcom/google/android/gms/internal/mlkit_translate/zze;->zzb()Lcom/google/android/gms/internal/mlkit_translate/zze;

    move-result-object v0

    .line 42
    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forResult(Ljava/lang/Object;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0

    :cond_7
    :goto_2
    if-eqz v4, :cond_9

    .line 24
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/common/internal/Preconditions;->checkHandlerThread(Landroid/os/Handler;)V

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    if-nez v1, :cond_8

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 25
    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzj()V

    goto :goto_3

    .line 26
    :cond_8
    invoke-virtual {v1, v4}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v3

    sget-object v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Schedule a new downloading task: "

    .line 27
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    .line 28
    invoke-virtual {v1, v3, v4, v0}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->setDownloadingModelInfo(JLcom/google/mlkit/common/sdkinternal/ModelInfo;)V

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj:Landroid/content/SharedPreferences;

    .line 29
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 30
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 31
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "last_uri_for_"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 32
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 33
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 34
    :cond_9
    :goto_3
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 35
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x4

    if-eq v1, v3, :cond_a

    .line 36
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v2, :cond_a

    .line 37
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v5, :cond_b

    :cond_a
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzn:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_c

    new-instance v0, Lcom/google/mlkit/nl/translate/internal/zzf;

    .line 39
    invoke-direct {v0, p0, p0}, Lcom/google/mlkit/nl/translate/internal/zzf;-><init>(Lcom/google/mlkit/nl/translate/internal/zzh;Lcom/google/mlkit/nl/translate/internal/zzh;)V

    iput-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzn:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzb:Landroid/content/Context;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.DOWNLOAD_COMPLETE"

    .line 40
    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0, v2, v5}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_4

    .line 38
    :cond_b
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/google/mlkit/nl/translate/internal/zzd;

    invoke-direct {v1, p0}, Lcom/google/mlkit/nl/translate/internal/zzd;-><init>(Lcom/google/mlkit/nl/translate/internal/zzh;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 40
    :cond_c
    :goto_4
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 41
    invoke-virtual {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 22
    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0

    .line 3
    :cond_d
    :goto_5
    invoke-static {}, Lcom/google/android/gms/internal/mlkit_translate/zze;->zzb()Lcom/google/android/gms/internal/mlkit_translate/zze;

    move-result-object v0

    .line 4
    invoke-static {v0}, Lcom/google/android/gms/tasks/Tasks;->forResult(Ljava/lang/Object;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method final zza(Lcom/google/mlkit/common/model/DownloadConditions;)Lcom/google/android/gms/tasks/Task;
    .locals 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzf:Lcom/google/mlkit/nl/translate/internal/zzt;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzb:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    invoke-virtual {v0, v1, v2}, Lcom/google/mlkit/nl/translate/internal/zzt;->zza(Landroid/content/Context;Lcom/google/mlkit/nl/translate/TranslateRemoteModel;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/mlkit/common/sdkinternal/ModelInfo;

    .line 3
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 4
    invoke-virtual {v3, v4}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->clearLatestModelHash(Lcom/google/mlkit/common/model/RemoteModel;)V

    :cond_0
    iget-object v3, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 5
    invoke-virtual {v1}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v3, v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi(Lcom/google/mlkit/common/model/RemoteModel;Ljava/lang/String;)Z

    move-result v1

    if-eqz v2, :cond_1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    :cond_1
    iput-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;
    :try_end_0
    .catch Lcom/google/mlkit/common/MlKitException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_3

    .line 7
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 11
    :cond_2
    new-instance v0, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iput-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    iput-object p1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzm:Lcom/google/mlkit/common/model/DownloadConditions;

    .line 12
    invoke-direct {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1

    .line 7
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    sget-object v0, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    .line 8
    invoke-virtual {p1}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "TranslateDLManager"

    const-string v2, "No model updates for model: "

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 9
    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/google/android/gms/internal/mlkit_translate/zze;->zzb()Lcom/google/android/gms/internal/mlkit_translate/zze;

    move-result-object p1

    .line 10
    invoke-static {p1}, Lcom/google/android/gms/tasks/Tasks;->forResult(Ljava/lang/Object;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    .line 6
    invoke-static {p1}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1
.end method

.method final zzb()Ljava/io/File;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/mlkit/common/MlKitException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 1
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkHandlerThread(Landroid/os/Handler;)V

    .line 2
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd()Ljava/lang/Long;

    move-result-object v0

    .line 3
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zze()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TranslateDLManager"

    const/4 v4, 0x0

    if-eqz v0, :cond_18

    if-nez v2, :cond_0

    goto/16 :goto_a

    .line 6
    :cond_0
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc()Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0xd

    if-nez v5, :cond_1

    .line 7
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    iget-object v0, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 8
    new-instance v2, Lcom/google/mlkit/common/MlKitException;

    const-string v3, "No download"

    invoke-direct {v2, v3, v6}, Lcom/google/mlkit/common/MlKitException;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    return-object v4

    :cond_1
    sget-object v7, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    .line 9
    invoke-static {v5}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "Download Status code: "

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v3, v8}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/16 v9, 0x8

    const/4 v10, -0x1

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-ne v8, v9, :cond_13

    iget-object v5, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzn:Landroid/content/BroadcastReceiver;

    if-eqz v5, :cond_2

    iget-object v8, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzb:Landroid/content/Context;

    .line 11
    invoke-virtual {v8, v5}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iput-object v4, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzn:Landroid/content/BroadcastReceiver;

    :cond_2
    const-string v5, "Model downloaded successfully"

    .line 12
    invoke-virtual {v7, v3, v5}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v13, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    iget-object v14, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    sget-object v15, Lcom/google/android/gms/internal/mlkit_translate/zzop;->zza:Lcom/google/android/gms/internal/mlkit_translate/zzop;

    .line 13
    sget-object v17, Lcom/google/mlkit/common/sdkinternal/ModelType;->TRANSLATE:Lcom/google/mlkit/common/sdkinternal/ModelType;

    sget-object v18, Lcom/google/android/gms/internal/mlkit_translate/zzov;->zzh:Lcom/google/android/gms/internal/mlkit_translate/zzov;

    const/16 v16, 0x1

    invoke-virtual/range {v13 .. v18}, Lcom/google/mlkit/nl/translate/internal/zzs;->zza(Lcom/google/mlkit/common/model/RemoteModel;Lcom/google/android/gms/internal/mlkit_translate/zzop;ZLcom/google/mlkit/common/sdkinternal/ModelType;Lcom/google/android/gms/internal/mlkit_translate/zzov;)V

    .line 14
    :try_start_0
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v5

    invoke-static {v5}, Lcom/google/android/gms/common/internal/Preconditions;->checkHandlerThread(Landroid/os/Handler;)V

    iget-object v5, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    if-nez v5, :cond_3

    iget-object v5, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 15
    invoke-virtual {v5}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzj()V

    goto :goto_0

    .line 16
    :cond_3
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd()Ljava/lang/Long;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v5, :cond_4

    :goto_0
    move-object v5, v4

    goto :goto_1

    :cond_4
    :try_start_1
    iget-object v7, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    .line 17
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Landroid/app/DownloadManager;->openDownloadedFile(J)Landroid/os/ParcelFileDescriptor;

    move-result-object v5
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    goto :goto_1

    .line 59
    :catch_0
    :try_start_2
    sget-object v5, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v7, "Downloaded file is not found"

    .line 18
    invoke-virtual {v5, v3, v7}, Lcom/google/android/gms/common/internal/GmsLogger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :goto_1
    if-nez v5, :cond_5

    .line 15
    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 19
    invoke-virtual {v2}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzu()V

    goto/16 :goto_7

    .line 67
    :cond_5
    sget-object v7, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v8, "moving downloaded model from external storage to private folder."

    .line 20
    invoke-virtual {v7, v3, v8}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v7, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

    iget-object v8, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 21
    invoke-virtual {v7, v5, v2, v8}, Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;->moveModelToPrivateFolder(Landroid/os/ParcelFileDescriptor;Ljava/lang/String;Lcom/google/mlkit/common/model/RemoteModel;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_6

    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 63
    invoke-virtual {v2}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzt()V

    goto/16 :goto_7

    .line 22
    :cond_6
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v4

    invoke-static {v4}, Lcom/google/android/gms/common/internal/Preconditions;->checkHandlerThread(Landroid/os/Handler;)V

    iget-object v4, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 23
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

    .line 24
    invoke-virtual {v7, v12}, Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;->getModelDirUnsafe(Z)Ljava/io/File;

    move-result-object v7

    const-string v8, "dict.%1$s_%2$s"

    const-string v9, "25"

    filled-new-array {v4, v9}, [Ljava/lang/Object;

    move-result-object v4

    .line 25
    invoke-static {v8, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 26
    :try_start_3
    invoke-static {}, Lcom/google/android/gms/internal/mlkit_translate/zzat;->zza()Ljava/io/File;

    move-result-object v8

    .line 27
    new-instance v9, Ljava/util/zip/ZipInputStream;

    new-instance v13, Ljava/io/FileInputStream;

    invoke-direct {v13, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v13}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 28
    :try_start_4
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v13

    :goto_2
    if-eqz v13, :cond_b

    .line 29
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v14

    if-eqz v14, :cond_7

    goto :goto_4

    .line 30
    :cond_7
    invoke-virtual {v13}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/io/File;

    .line 31
    invoke-direct {v14, v8, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v14}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v15

    .line 33
    invoke-virtual {v8}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v15, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 34
    invoke-virtual {v14}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 35
    invoke-static {v6}, Lcom/google/mlkit/nl/translate/internal/zzc;->zza(Ljava/io/File;)V

    :cond_8
    new-instance v6, Ljava/io/FileOutputStream;

    .line 36
    invoke-direct {v6, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 37
    :try_start_5
    sget v13, Lcom/google/android/gms/internal/mlkit_translate/zzas;->zza:I

    const/16 v13, 0x2000

    new-array v13, v13, [B

    .line 38
    :goto_3
    invoke-virtual {v9, v13}, Ljava/io/InputStream;->read([B)I

    move-result v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-ne v14, v10, :cond_9

    .line 40
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 28
    :goto_4
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v13
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    const/16 v6, 0xd

    goto :goto_2

    .line 39
    :cond_9
    :try_start_7
    invoke-virtual {v6, v13, v12, v14}, Ljava/io/OutputStream;->write([BII)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 36
    :try_start_8
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2

    .line 41
    :cond_a
    new-instance v0, Ljava/util/zip/ZipException;

    const-string v2, "Illegal name: "

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/zip/ZipException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 42
    :cond_b
    :try_start_a
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V

    .line 43
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v6

    if-eqz v6, :cond_12

    .line 45
    new-instance v6, Lcom/google/mlkit/nl/translate/internal/zza;

    invoke-direct {v6, v4}, Lcom/google/mlkit/nl/translate/internal/zza;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_11

    array-length v6, v4

    if-ne v6, v11, :cond_11

    .line 47
    aget-object v4, v4, v12

    .line 48
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_10

    .line 50
    invoke-static {v7, v12}, Lcom/google/mlkit/nl/translate/internal/zzc;->zzb(Ljava/io/File;Z)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 51
    array-length v8, v6

    :goto_6
    if-ge v12, v8, :cond_d

    .line 52
    aget-object v9, v6, v12

    new-instance v10, Ljava/io/File;

    .line 53
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v7, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v9, v10}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_c

    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Zip content file could not be moved."

    .line 55
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_d
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    if-eqz v4, :cond_e

    :try_start_b
    sget-object v4, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    .line 57
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Moved the downloaded model to private folder successfully: "

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v4, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 58
    invoke-virtual {v3, v4, v2}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->setLatestModelHash(Lcom/google/mlkit/common/model/RemoteModel;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    move-object v4, v7

    .line 64
    :goto_7
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 66
    invoke-virtual {v2}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzn()V

    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-static {v0}, Lcom/google/android/gms/internal/mlkit_translate/zze;->zzc(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_translate/zze;

    move-result-object v0

    .line 67
    invoke-virtual {v2, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-object v4

    .line 36
    :cond_e
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unzipped folder could not be deleted."

    .line 59
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unable to delete existing models"

    .line 51
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Failed to list zip content files."

    .line 49
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 45
    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Unexpected behavior for inZipFolder inside the zip archive."

    .line 46
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 43
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Zip file could not be deleted."

    .line 44
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_2
    move-exception v0

    move-object v2, v0

    .line 27
    :try_start_d
    invoke-virtual {v9}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    goto :goto_8

    :catchall_3
    move-exception v0

    :try_start_e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :catch_1
    move-exception v0

    .line 65
    :try_start_f
    const-string v2, "Could not unzip translate model file"

    sget-object v4, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    .line 60
    invoke-virtual {v4, v3, v2, v0}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v3, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 61
    invoke-virtual {v3}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzv()V

    .line 62
    new-instance v3, Lcom/google/mlkit/common/MlKitException;

    const/16 v4, 0xd

    invoke-direct {v3, v2, v4, v0}, Lcom/google/mlkit/common/MlKitException;-><init>(Ljava/lang/String;ILjava/lang/Throwable;)V

    throw v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    :catchall_4
    move-exception v0

    .line 64
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    .line 65
    throw v0

    .line 68
    :cond_13
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x10

    if-ne v2, v3, :cond_17

    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    if-nez v2, :cond_14

    goto :goto_9

    .line 69
    :cond_14
    new-instance v3, Landroid/app/DownloadManager$Query;

    invoke-direct {v3}, Landroid/app/DownloadManager$Query;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    new-array v0, v11, [J

    aput-wide v5, v0, v12

    invoke-virtual {v3, v0}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 70
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-nez v2, :cond_15

    goto :goto_9

    :cond_15
    const-string v2, "reason"

    .line 71
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v10, :cond_16

    .line 72
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 68
    :cond_16
    :goto_9
    iget-object v0, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    iget-object v2, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 73
    invoke-virtual {v0, v2, v11, v12}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzb(Lcom/google/mlkit/common/model/RemoteModel;ZI)V

    .line 74
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    iget-object v0, v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 75
    new-instance v2, Lcom/google/mlkit/common/MlKitException;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 76
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Downloading error %d"

    invoke-static {v3, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xd

    invoke-direct {v2, v3, v5}, Lcom/google/mlkit/common/MlKitException;-><init>(Ljava/lang/String;I)V

    .line 75
    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    :cond_17
    return-object v4

    .line 3
    :cond_18
    :goto_a
    sget-object v0, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    const-string v2, "No new model is downloading."

    .line 4
    invoke-virtual {v0, v3, v2}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    return-object v4
.end method

.method final zzc()Ljava/lang/Integer;
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzj()V

    return-object v1

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    .line 3
    new-instance v3, Landroid/app/DownloadManager$Query;

    invoke-direct {v3}, Landroid/app/DownloadManager$Query;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const/4 v0, 0x1

    new-array v6, v0, [J

    const/4 v7, 0x0

    aput-wide v4, v6, v7

    invoke-virtual {v3, v6}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 4
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "status"

    .line 5
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_5

    :cond_2
    move-object v3, v1

    :goto_0
    if-nez v3, :cond_4

    if-eqz v2, :cond_3

    .line 6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_3
    :goto_1
    return-object v1

    .line 7
    :cond_4
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x10

    if-ne v4, v5, :cond_6

    .line 8
    invoke-static {v2}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/database/Cursor;

    const-string v6, "reason"

    .line 9
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/16 v6, 0x64

    if-lt v4, v6, :cond_5

    const/16 v6, 0x257

    if-gt v4, v6, :cond_5

    iget-object v6, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 19
    invoke-virtual {v6, v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzh(I)V

    goto :goto_3

    :cond_5
    packed-switch v4, :pswitch_data_0

    .line 6
    :pswitch_0
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    goto :goto_2

    .line 18
    :pswitch_1
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 10
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zze()V

    goto :goto_3

    :pswitch_2
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 11
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzc()V

    goto :goto_3

    :pswitch_3
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 12
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzd()V

    goto :goto_3

    :pswitch_4
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 13
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzi()V

    goto :goto_3

    :pswitch_5
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 14
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzk()V

    goto :goto_3

    :pswitch_6
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 15
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzg()V

    goto :goto_3

    :pswitch_7
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 16
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzl()V

    goto :goto_3

    :pswitch_8
    iget-object v4, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 17
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzf()V

    goto :goto_3

    .line 18
    :goto_2
    invoke-virtual {v4}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzm()V

    .line 20
    :cond_6
    :goto_3
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x2

    if-eq v4, v6, :cond_7

    .line 21
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x4

    if-eq v4, v6, :cond_7

    .line 22
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v4, v0, :cond_7

    .line 23
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v4, 0x8

    if-eq v0, v4, :cond_7

    .line 24
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v0, v5, :cond_7

    goto :goto_4

    :cond_7
    move-object v1, v3

    .line 6
    :goto_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    return-object v1

    .line 3
    :goto_5
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v0

    :pswitch_data_0
    .packed-switch 0x3e9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method final zzd()Ljava/lang/Long;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getDownloadingModelId(Lcom/google/mlkit/common/model/RemoteModel;)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method final zze()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getDownloadingModelHash(Lcom/google/mlkit/common/model/RemoteModel;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method final zzf()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/mlkit/common/MlKitException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh()V

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->clearLatestModelHash(Lcom/google/mlkit/common/model/RemoteModel;)V

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 3
    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

    const/4 v2, 0x0

    .line 4
    invoke-virtual {v1, v2}, Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;->getModelDirUnsafe(Z)Ljava/io/File;

    move-result-object v1

    .line 5
    invoke-static {v0}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzd(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 6
    aget-object v4, v3, v2

    const/4 v5, 0x1

    aget-object v6, v3, v5

    invoke-static {v1, v4, v6}, Lcom/google/mlkit/nl/translate/internal/zzae;->zzg(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    aget-object v4, v3, v5

    aget-object v3, v3, v2

    invoke-static {v1, v4, v3}, Lcom/google/mlkit/nl/translate/internal/zzae;->zzg(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/google/android/gms/internal/mlkit_translate/zzq;

    invoke-direct {v3}, Lcom/google/android/gms/internal/mlkit_translate/zzq;-><init>()V

    .line 8
    invoke-static {v0}, Lcom/google/mlkit/nl/translate/internal/zzac;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/mlkit_translate/zzt;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    :goto_0
    if-ge v2, v4, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 9
    check-cast v6, Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    .line 10
    invoke-direct {v7, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 11
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v7

    if-nez v7, :cond_0

    .line 12
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/mlkit_translate/zzq;->zzc(Ljava/lang/Object;)Lcom/google/android/gms/internal/mlkit_translate/zzq;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 13
    :cond_1
    invoke-virtual {v3}, Lcom/google/android/gms/internal/mlkit_translate/zzq;->zzd()Lcom/google/android/gms/internal/mlkit_translate/zzt;

    move-result-object v0

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/mlkit_translate/zzt;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 16
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 17
    new-instance v1, Lcom/google/mlkit/common/MlKitException;

    const-string v2, "Download canceled"

    invoke-direct {v1, v2, v5}, Lcom/google/mlkit/common/MlKitException;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->trySetException(Ljava/lang/Exception;)Z

    return-void

    .line 15
    :cond_2
    new-instance v1, Lcom/google/mlkit/common/MlKitException;

    .line 16
    const-string v2, ", "

    invoke-static {v2, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Couldn\'t delete model files "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xd

    invoke-direct {v1, v0, v2}, Lcom/google/mlkit/common/MlKitException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method final zzg()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk()I

    move-result v1

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->clearDownloadingModelInfo(Lcom/google/mlkit/common/model/RemoteModel;)V

    .line 6
    invoke-direct {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl()Lcom/google/android/gms/tasks/Task;

    return-void

    .line 4
    :cond_0
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzb()Ljava/io/File;
    :try_end_0
    .catch Lcom/google/mlkit/common/MlKitException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzk:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 7
    invoke-virtual {v1, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    return-void
.end method

.method final zzh()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/mlkit/common/MlKitException;
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkHandlerThread(Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zze:Lcom/google/mlkit/nl/translate/internal/zzs;

    .line 2
    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/internal/zzs;->zzj()V

    return-void

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    sget-object v1, Lcom/google/mlkit/nl/translate/internal/zzh;->zza:Lcom/google/android/gms/common/internal/GmsLogger;

    .line 4
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Cancel or remove existing downloading task: "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "TranslateDLManager"

    invoke-virtual {v1, v3, v2}, Lcom/google/android/gms/common/internal/GmsLogger;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzg:Landroid/app/DownloadManager;

    .line 5
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v4, 0x0

    aput-wide v2, v0, v4

    invoke-virtual {v1, v0}, Landroid/app/DownloadManager;->remove([J)I

    move-result v0

    if-gtz v0, :cond_2

    invoke-virtual {p0}, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzh:Lcom/google/mlkit/common/sdkinternal/model/ModelFileHelper;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 6
    invoke-virtual {v1}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->zza(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 7
    invoke-virtual {v2}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getModelType()Lcom/google/mlkit/common/sdkinternal/ModelType;

    move-result-object v2

    .line 8
    invoke-virtual {v0, v1, v2}, Lcom/google/mlkit/common/sdkinternal/model/ModelFileHelper;->deleteTempFilesInPrivateFolder(Ljava/lang/String;Lcom/google/mlkit/common/sdkinternal/ModelType;)V

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    .line 9
    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->clearDownloadingModelInfo(Lcom/google/mlkit/common/model/RemoteModel;)V

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 10
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzl:Ljava/util/List;

    .line 11
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/mlkit/common/sdkinternal/ModelInfo;

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzj:Landroid/content/SharedPreferences;

    .line 12
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 13
    invoke-virtual {v0}, Lcom/google/mlkit/common/sdkinternal/ModelInfo;->getModelHash()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "last_uri_for_"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 14
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_3
    :goto_0
    return-void
.end method

.method final zzi(Lcom/google/mlkit/common/model/RemoteModel;Ljava/lang/String;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzi:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    invoke-virtual {v0, p1}, Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;->getLatestModelHash(Lcom/google/mlkit/common/model/RemoteModel;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method final zzj()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzd:Lcom/google/mlkit/nl/translate/TranslateRemoteModel;

    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/TranslateRemoteModel;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/mlkit/nl/translate/internal/zzac;->zzb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/mlkit/nl/translate/internal/zzh;->zzc:Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;

    const/4 v2, 0x0

    .line 2
    invoke-virtual {v1, v2}, Lcom/google/mlkit/common/sdkinternal/model/RemoteModelFileManager;->getModelDirUnsafe(Z)Ljava/io/File;

    move-result-object v1

    .line 3
    invoke-static {v0}, Lcom/google/mlkit/nl/translate/internal/zzac;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/mlkit_translate/zzt;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    move v4, v2

    :cond_0
    if-ge v4, v3, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/io/File;

    .line 4
    invoke-direct {v6, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    add-int/lit8 v4, v4, 0x1

    if-nez v5, :cond_0

    return v2

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
