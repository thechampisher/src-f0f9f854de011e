.class final Lcom/google/android/gms/internal/ads/zzhkl;
.super Lcom/google/android/gms/internal/ads/zzhkm;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzhmn;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzhmn;[B)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzhkm;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzhkl;->zza:Lcom/google/android/gms/internal/ads/zzhmn;

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzhky;Lcom/google/android/gms/internal/ads/zzhlg;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhkl;->zza:Lcom/google/android/gms/internal/ads/zzhmn;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzhmn;->zzc(Lcom/google/android/gms/internal/ads/zzhky;Lcom/google/android/gms/internal/ads/zzhlg;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
