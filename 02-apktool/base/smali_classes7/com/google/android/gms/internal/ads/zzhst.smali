.class public final Lcom/google/android/gms/internal/ads/zzhst;
.super Lcom/google/android/gms/internal/ads/zzidd;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziep;


# static fields
.field private static final zzb:Lcom/google/android/gms/internal/ads/zzhst;

.field private static volatile zzc:Lcom/google/android/gms/internal/ads/zziew;


# instance fields
.field private zza:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzhst;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhst;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    const-class v1, Lcom/google/android/gms/internal/ads/zzhst;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzidd;->zzbu(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzidd;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzidd;-><init>()V

    return-void
.end method

.method public static zzb()Lcom/google/android/gms/internal/ads/zzhss;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzidd;->zzbn()Lcom/google/android/gms/internal/ads/zzicx;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzhss;

    return-object v0
.end method

.method public static zzc()Lcom/google/android/gms/internal/ads/zzhst;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    return-object v0
.end method

.method static synthetic zze()Lcom/google/android/gms/internal/ads/zzhst;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    return-object v0
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/ads/zzhri;
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzhst;->zza:I

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzhri;->zzb(I)Lcom/google/android/gms/internal/ads/zzhri;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhri;->zzg:Lcom/google/android/gms/internal/ads/zzhri;

    :cond_0
    return-object v0
.end method

.method final synthetic zzd(Lcom/google/android/gms/internal/ads/zzhri;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzhri;->zza()I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzhst;->zza:I

    return-void
.end method

.method protected final zzdc(Lcom/google/android/gms/internal/ads/zzidc;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzidc;->ordinal()I

    move-result p1

    if-eqz p1, :cond_7

    const/4 p2, 0x2

    if-eq p1, p2, :cond_6

    const/4 p2, 0x3

    if-eq p1, p2, :cond_5

    const/4 p2, 0x4

    const/4 p3, 0x0

    if-eq p1, p2, :cond_4

    const/4 p2, 0x5

    if-eq p1, p2, :cond_3

    const/4 p2, 0x6

    if-ne p1, p2, :cond_2

    sget-object p1, Lcom/google/android/gms/internal/ads/zzhst;->zzc:Lcom/google/android/gms/internal/ads/zziew;

    if-nez p1, :cond_1

    const-class p2, Lcom/google/android/gms/internal/ads/zzhst;

    monitor-enter p2

    :try_start_0
    sget-object p1, Lcom/google/android/gms/internal/ads/zzhst;->zzc:Lcom/google/android/gms/internal/ads/zziew;

    if-nez p1, :cond_0

    .line 3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzicy;

    sget-object p3, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzicy;-><init>(Lcom/google/android/gms/internal/ads/zzidd;)V

    sput-object p1, Lcom/google/android/gms/internal/ads/zzhst;->zzc:Lcom/google/android/gms/internal/ads/zziew;

    .line 4
    :cond_0
    monitor-exit p2

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    return-object p1

    .line 7
    :cond_2
    throw p3

    .line 2
    :cond_3
    sget-object p1, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    return-object p1

    .line 5
    :cond_4
    new-instance p1, Lcom/google/android/gms/internal/ads/zzhss;

    .line 6
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzhss;-><init>([B)V

    return-object p1

    :cond_5
    new-instance p1, Lcom/google/android/gms/internal/ads/zzhst;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzhst;-><init>()V

    return-object p1

    .line 2
    :cond_6
    const-string p1, "zza"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzhst;->zzb:Lcom/google/android/gms/internal/ads/zzhst;

    const-string p3, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u000c"

    .line 5
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzhst;->zzbv(Lcom/google/android/gms/internal/ads/zzieo;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x1

    .line 2
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method
