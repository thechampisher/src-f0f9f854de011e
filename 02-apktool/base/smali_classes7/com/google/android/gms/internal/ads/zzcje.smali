.class final synthetic Lcom/google/android/gms/internal/ads/zzcje;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzafl;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzcje;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzcje;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzcje;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzcje;->zza:Lcom/google/android/gms/internal/ads/zzcje;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza()[Lcom/google/android/gms/internal/ads/zzaff;
    .locals 10

    sget v0, Lcom/google/android/gms/internal/ads/zzcjh;->zza:I

    const/4 v0, 0x3

    .line 1
    new-array v0, v0, [Lcom/google/android/gms/internal/ads/zzaff;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzalm;

    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzalm;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/google/android/gms/internal/ads/zzajs;

    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzajs;-><init>()V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v3, Lcom/google/android/gms/internal/ads/zzalb;

    sget-object v4, Lcom/google/android/gms/internal/ads/zzamt;->zza:Lcom/google/android/gms/internal/ads/zzamt;

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v5, 0x20

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 3
    invoke-direct/range {v3 .. v9}, Lcom/google/android/gms/internal/ads/zzalb;-><init>(Lcom/google/android/gms/internal/ads/zzamt;ILcom/google/android/gms/internal/ads/zzfh;Lcom/google/android/gms/internal/ads/zzals;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzags;)V

    const/4 v1, 0x2

    aput-object v3, v0, v1

    return-object v0
.end method
