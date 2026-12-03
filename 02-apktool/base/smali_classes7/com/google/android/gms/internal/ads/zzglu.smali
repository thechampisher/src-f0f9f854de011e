.class public final Lcom/google/android/gms/internal/ads/zzglu;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzgli;


# instance fields
.field private final zza:Landroid/content/Context;

.field private final zzb:Ljava/util/concurrent/ExecutorService;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzgde;

.field private final zzd:Ljava/lang/String;

.field private final zze:Ljava/lang/String;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzgph;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzglw;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/concurrent/ExecutorService;Lcom/google/android/gms/internal/ads/zzgcf;Lcom/google/android/gms/internal/ads/zzgde;Lcom/google/android/gms/internal/ads/zzgph;Lcom/google/android/gms/internal/ads/zzglw;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zza:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzb:Ljava/util/concurrent/ExecutorService;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzc:Lcom/google/android/gms/internal/ads/zzgde;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    iput-object p6, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzg:Lcom/google/android/gms/internal/ads/zzglw;

    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzgcf;->zzd()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzd:Ljava/lang/String;

    .line 2
    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzgcf;->zzk()Lcom/google/android/gms/internal/ads/zzgcz;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgcz;->zzc()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zze:Ljava/lang/String;

    return-void
.end method

.method private static zze(I)Lcom/google/android/gms/internal/ads/zzges;
    .locals 1

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzges;->zzd()Lcom/google/android/gms/internal/ads/zzger;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/ads/zzger;->zze(I)Lcom/google/android/gms/internal/ads/zzger;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzicx;->zzbm()Lcom/google/android/gms/internal/ads/zzidd;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/ads/zzges;

    return-object p0
.end method


# virtual methods
.method public final zza()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 6

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzbcu;->zza()Lcom/google/android/gms/internal/ads/zzbct;

    move-result-object v0

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzauk;->zza()[B

    move-result-object v1

    .line 3
    sget-object v2, Lcom/google/android/gms/internal/ads/zzibz;->zza:Lcom/google/android/gms/internal/ads/zzibz;

    .line 4
    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lcom/google/android/gms/internal/ads/zzibz;->zzs([BII)Lcom/google/android/gms/internal/ads/zzibz;

    move-result-object v1

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzbct;->zza(Lcom/google/android/gms/internal/ads/zzibz;)Lcom/google/android/gms/internal/ads/zzbct;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    int-to-long v1, v1

    .line 5
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzbct;->zzb(J)Lcom/google/android/gms/internal/ads/zzbct;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 6
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzbct;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzbct;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zza:Landroid/content/Context;

    .line 7
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzbct;->zzd(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzbct;

    .line 8
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 9
    iget v1, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, -0x1

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzc:Lcom/google/android/gms/internal/ads/zzgde;

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    int-to-long v4, v1

    .line 10
    invoke-virtual {v0, v4, v5}, Lcom/google/android/gms/internal/ads/zzbct;->zze(J)Lcom/google/android/gms/internal/ads/zzbct;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzd:Ljava/lang/String;

    .line 11
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzbct;->zzf(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzbct;

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzicx;->zzbm()Lcom/google/android/gms/internal/ads/zzidd;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzbcu;

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzibi;->zzaN()[B

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzgda;->zza([BZ)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zze:Ljava/lang/String;

    .line 14
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 15
    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v4, "aspq"

    .line 16
    invoke-virtual {v1, v4, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 18
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-interface {v2, v0}, Lcom/google/android/gms/internal/ads/zzgde;->zza(Ljava/lang/String;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzhan;->zzw(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/android/gms/internal/ads/zzhan;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzglt;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/ads/zzglt;-><init>(Lcom/google/android/gms/internal/ads/zzglu;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzb:Ljava/util/concurrent/ExecutorService;

    .line 20
    invoke-static {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzhav;->zzk(Lcom/google/common/util/concurrent/ListenableFuture;Lcom/google/android/gms/internal/ads/zzgsa;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzhan;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzglr;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/ads/zzglr;-><init>(Lcom/google/android/gms/internal/ads/zzglu;)V

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhbm;->zza()Ljava/util/concurrent/Executor;

    move-result-object v2

    const-class v4, Ljava/net/UnknownHostException;

    .line 21
    invoke-static {v0, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzhav;->zzg(Lcom/google/common/util/concurrent/ListenableFuture;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsa;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzhan;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgls;

    invoke-direct {v1, p0}, Lcom/google/android/gms/internal/ads/zzgls;-><init>(Lcom/google/android/gms/internal/ads/zzglu;)V

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhbm;->zza()Ljava/util/concurrent/Executor;

    move-result-object v2

    const-class v4, Ljava/net/SocketException;

    .line 22
    invoke-static {v0, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzhav;->zzg(Lcom/google/common/util/concurrent/ListenableFuture;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsa;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzhan;

    const/16 v1, 0x4e22

    .line 23
    invoke-virtual {v3, v1, v0}, Lcom/google/android/gms/internal/ads/zzgph;->zze(ILcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    return-object v0
.end method

.method final synthetic zzb(Lcom/google/android/gms/internal/ads/zzgdd;)Lcom/google/android/gms/internal/ads/zzges;
    .locals 3

    .line 1
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzgdd;->zza()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_0

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    new-instance v0, Ljava/lang/String;

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzauk;->zza()[B

    move-result-object v1

    .line 3
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 v1, 0x4e23

    .line 4
    invoke-virtual {p1, v1, v0}, Lcom/google/android/gms/internal/ads/zzgph;->zzc(ILjava/lang/String;)V

    const/4 p1, 0x7

    .line 5
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1

    .line 6
    :cond_0
    :try_start_0
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzgdd;->zzb()Ljava/lang/String;

    move-result-object p1

    .line 7
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    const/16 v2, 0x4e24

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    .line 25
    invoke-virtual {p1, v2}, Lcom/google/android/gms/internal/ads/zzgph;->zzb(I)V

    .line 26
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v0, 0x1

    .line 8
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzgda;->zzb(Ljava/lang/String;Z)[B

    move-result-object p1

    .line 9
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzicn;->zzb()Lcom/google/android/gms/internal/ads/zzicn;

    move-result-object v0

    .line 10
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzbcw;->zzb([BLcom/google/android/gms/internal/ads/zzicn;)Lcom/google/android/gms/internal/ads/zzbcw;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzbcw;->zza()Lcom/google/android/gms/internal/ads/zzbdc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzbdc;->zzc()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 12
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzbcw;->zza()Lcom/google/android/gms/internal/ads/zzbdc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzbdc;->zza()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 24
    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzg:Lcom/google/android/gms/internal/ads/zzglw;

    .line 13
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzglw;->zza(Lcom/google/android/gms/internal/ads/zzbcw;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    const/16 v0, 0x4e26

    .line 14
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzgph;->zzb(I)V

    const/16 p1, 0xc

    .line 15
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1

    .line 16
    :cond_3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzges;->zzd()Lcom/google/android/gms/internal/ads/zzger;

    move-result-object v0

    .line 17
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgeu;->zze()Lcom/google/android/gms/internal/ads/zzget;

    move-result-object v1

    .line 18
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzbcw;->zza()Lcom/google/android/gms/internal/ads/zzbdc;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzbdc;->zzb()Lcom/google/android/gms/internal/ads/zzbde;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzget;->zzb(Lcom/google/android/gms/internal/ads/zzbde;)Lcom/google/android/gms/internal/ads/zzget;

    .line 19
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzger;->zzb(Lcom/google/android/gms/internal/ads/zzget;)Lcom/google/android/gms/internal/ads/zzger;

    .line 20
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzbcw;->zza()Lcom/google/android/gms/internal/ads/zzbdc;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzbdc;->zzd()Lcom/google/android/gms/internal/ads/zzibz;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzger;->zzc(Lcom/google/android/gms/internal/ads/zzibz;)Lcom/google/android/gms/internal/ads/zzger;

    const/4 p1, 0x2

    .line 21
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzger;->zze(I)Lcom/google/android/gms/internal/ads/zzger;

    .line 22
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzicx;->zzbm()Lcom/google/android/gms/internal/ads/zzidd;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzges;

    return-object p1

    .line 12
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    .line 23
    invoke-virtual {p1, v2}, Lcom/google/android/gms/internal/ads/zzgph;->zzb(I)V

    .line 24
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 22
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    const/16 v1, 0x4e25

    .line 27
    invoke-virtual {v0, v1, p1}, Lcom/google/android/gms/internal/ads/zzgph;->zzd(ILjava/lang/Throwable;)V

    const/4 p1, 0x6

    .line 28
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzc(Ljava/net/UnknownHostException;)Lcom/google/android/gms/internal/ads/zzges;
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    const/16 v0, 0x4e27

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzgph;->zzb(I)V

    const/16 p1, 0xd

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzd(Ljava/net/SocketException;)Lcom/google/android/gms/internal/ads/zzges;
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzglu;->zzf:Lcom/google/android/gms/internal/ads/zzgph;

    const/16 v0, 0x4e28

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzgph;->zzb(I)V

    const/16 p1, 0xd

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzglu;->zze(I)Lcom/google/android/gms/internal/ads/zzges;

    move-result-object p1

    return-object p1
.end method
