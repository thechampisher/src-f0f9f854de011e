.class final synthetic Lcom/google/android/gms/internal/ads/zzhgt;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhna;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzhgt;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhgt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhgt;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhgt;->zza:Lcom/google/android/gms/internal/ads/zzhgt;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza()Ljava/lang/Object;
    .locals 3

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhgz;->zza:Lcom/google/android/gms/internal/ads/zzhfb;

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzheh;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;-><init>([B)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;->zza(I)Lcom/google/android/gms/internal/ads/zzheh;

    const/16 v2, 0x20

    .line 2
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzheh;->zzb(I)Lcom/google/android/gms/internal/ads/zzheh;

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;->zzd(I)Lcom/google/android/gms/internal/ads/zzheh;

    .line 4
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;->zzc(I)Lcom/google/android/gms/internal/ads/zzheh;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhei;->zzc:Lcom/google/android/gms/internal/ads/zzhei;

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;->zzf(Lcom/google/android/gms/internal/ads/zzhei;)Lcom/google/android/gms/internal/ads/zzheh;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhej;->zza:Lcom/google/android/gms/internal/ads/zzhej;

    .line 6
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzheh;->zze(Lcom/google/android/gms/internal/ads/zzhej;)Lcom/google/android/gms/internal/ads/zzheh;

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzheh;->zzg()Lcom/google/android/gms/internal/ads/zzhek;

    move-result-object v0

    return-object v0
.end method
