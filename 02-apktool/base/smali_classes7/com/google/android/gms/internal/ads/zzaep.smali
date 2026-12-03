.class public final Lcom/google/android/gms/internal/ads/zzaep;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/ads/zzaep;


# instance fields
.field private final zzb:I

.field private final zzc:J

.field private final zzd:J


# direct methods
.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaep;

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v4, -0x1

    const/4 v1, -0x3

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzaep;-><init>(IJJ)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaep;->zza:Lcom/google/android/gms/internal/ads/zzaep;

    return-void
.end method

.method private constructor <init>(IJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzb:I

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzc:J

    iput-wide p4, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzd:J

    return-void
.end method

.method public static zza(JJ)Lcom/google/android/gms/internal/ads/zzaep;
    .locals 6

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaep;

    const/4 v1, -0x1

    move-wide v2, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzaep;-><init>(IJJ)V

    return-object v0
.end method

.method public static zzb(JJ)Lcom/google/android/gms/internal/ads/zzaep;
    .locals 6

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaep;

    const/4 v1, -0x2

    move-wide v2, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzaep;-><init>(IJJ)V

    return-object v0
.end method

.method public static zzc(J)Lcom/google/android/gms/internal/ads/zzaep;
    .locals 6

    new-instance v0, Lcom/google/android/gms/internal/ads/zzaep;

    const/4 v1, 0x0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzaep;-><init>(IJJ)V

    return-object v0
.end method


# virtual methods
.method final synthetic zzd()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzb:I

    return v0
.end method

.method final synthetic zze()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzc:J

    return-wide v0
.end method

.method final synthetic zzf()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaep;->zzd:J

    return-wide v0
.end method
