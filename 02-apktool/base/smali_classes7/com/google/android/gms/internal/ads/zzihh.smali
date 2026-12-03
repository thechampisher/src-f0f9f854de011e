.class public final Lcom/google/android/gms/internal/ads/zzihh;
.super Lcom/google/android/gms/internal/ads/zzidd;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziep;


# static fields
.field private static final zzy:Lcom/google/android/gms/internal/ads/zzihh;

.field private static volatile zzz:Lcom/google/android/gms/internal/ads/zziew;


# instance fields
.field private zza:I

.field private zzb:I

.field private zzc:Z

.field private zzd:Ljava/lang/String;

.field private zze:Lcom/google/android/gms/internal/ads/zzidp;

.field private zzf:I

.field private zzg:Z

.field private zzh:Z

.field private zzi:Z

.field private zzj:Ljava/lang/String;

.field private zzk:I

.field private zzl:I

.field private zzm:I

.field private zzn:Z

.field private zzo:Lcom/google/android/gms/internal/ads/zzidp;

.field private zzp:Z

.field private zzu:J

.field private zzv:Lcom/google/android/gms/internal/ads/zzidl;

.field private zzw:Z

.field private zzx:Lcom/google/android/gms/internal/ads/zzidl;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihh;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzihh;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzy:Lcom/google/android/gms/internal/ads/zzihh;

    const-class v1, Lcom/google/android/gms/internal/ads/zzihh;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzidd;->zzbu(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzidd;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzidd;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihh;->zzd:Ljava/lang/String;

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzidd;->zzbM()Lcom/google/android/gms/internal/ads/zzidp;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzihh;->zze:Lcom/google/android/gms/internal/ads/zzidp;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihh;->zzj:Ljava/lang/String;

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzihh;->zzbM()Lcom/google/android/gms/internal/ads/zzidp;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihh;->zzo:Lcom/google/android/gms/internal/ads/zzidp;

    .line 4
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzihh;->zzbC()Lcom/google/android/gms/internal/ads/zzidl;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihh;->zzv:Lcom/google/android/gms/internal/ads/zzidl;

    .line 5
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzihh;->zzbC()Lcom/google/android/gms/internal/ads/zzidl;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihh;->zzx:Lcom/google/android/gms/internal/ads/zzidl;

    return-void
.end method

.method static synthetic zzc()Lcom/google/android/gms/internal/ads/zzihh;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzy:Lcom/google/android/gms/internal/ads/zzihh;

    return-object v0
.end method


# virtual methods
.method protected final zzdc(Lcom/google/android/gms/internal/ads/zzidc;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    .line 1
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzidc;->ordinal()I

    move-result v0

    if-eqz v0, :cond_7

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 v1, 0x6

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzz:Lcom/google/android/gms/internal/ads/zziew;

    if-nez v0, :cond_1

    const-class v1, Lcom/google/android/gms/internal/ads/zzihh;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzz:Lcom/google/android/gms/internal/ads/zziew;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzicy;

    sget-object v2, Lcom/google/android/gms/internal/ads/zzihh;->zzy:Lcom/google/android/gms/internal/ads/zzihh;

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zzicy;-><init>(Lcom/google/android/gms/internal/ads/zzidd;)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzz:Lcom/google/android/gms/internal/ads/zziew;

    .line 4
    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    return-object v0

    .line 8
    :cond_2
    throw v2

    .line 2
    :cond_3
    sget-object v0, Lcom/google/android/gms/internal/ads/zzihh;->zzy:Lcom/google/android/gms/internal/ads/zzihh;

    return-object v0

    .line 5
    :cond_4
    new-instance v0, Lcom/google/android/gms/internal/ads/zziha;

    .line 6
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziha;-><init>([B)V

    return-object v0

    :cond_5
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihh;

    .line 7
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzihh;-><init>()V

    return-object v0

    .line 2
    :cond_6
    const-string v2, "zza"

    const-string v3, "zzb"

    sget-object v4, Lcom/google/android/gms/internal/ads/zzihg;->zza:Lcom/google/android/gms/internal/ads/zzidj;

    const-string v5, "zzc"

    const-string v6, "zzd"

    const-string v7, "zze"

    const-string v8, "zzf"

    sget-object v9, Lcom/google/android/gms/internal/ads/zzihe;->zza:Lcom/google/android/gms/internal/ads/zzidj;

    const-string v10, "zzg"

    const-string v11, "zzh"

    const-string v12, "zzi"

    const-string v13, "zzj"

    const-string v14, "zzk"

    const-string v15, "zzl"

    const-string v16, "zzm"

    const-string v17, "zzn"

    const-string v18, "zzo"

    const-class v19, Lcom/google/android/gms/internal/ads/zzihd;

    const-string v20, "zzp"

    const-string v21, "zzu"

    const-string v22, "zzv"

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzigv;->zza()Lcom/google/android/gms/internal/ads/zzidj;

    move-result-object v23

    const-string v24, "zzw"

    const-string v25, "zzx"

    sget-object v26, Lcom/google/android/gms/internal/ads/zzihf;->zza:Lcom/google/android/gms/internal/ads/zzidj;

    filled-new-array/range {v2 .. v26}, [Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/google/android/gms/internal/ads/zzihh;->zzy:Lcom/google/android/gms/internal/ads/zzihh;

    const-string v2, "\u0001\u0013\u0000\u0001\u0001\u0013\u0013\u0000\u0004\u0000\u0001\u180c\u0000\u0002\u1007\u0001\u0003\u1008\u0002\u0004\u001a\u0005\u180c\u0003\u0006\u1007\u0004\u0007\u1007\u0005\u0008\u1007\u0006\t\u1008\u0007\n\u1004\u0008\u000b\u1004\t\u000c\u1004\n\r\u1007\u000b\u000e\u001b\u000f\u1007\u000c\u0010\u1002\r\u0011\u082c\u0012\u1007\u000e\u0013\u082c"

    .line 5
    invoke-static {v1, v2, v0}, Lcom/google/android/gms/internal/ads/zzihh;->zzbv(Lcom/google/android/gms/internal/ads/zzieo;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_7
    const/4 v0, 0x1

    .line 2
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0
.end method
