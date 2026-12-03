.class public final Lcom/google/android/gms/internal/ads/zzgtf;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.0.0"


# direct methods
.method public static zza(Lcom/google/android/gms/internal/ads/zzgtb;)Lcom/google/android/gms/internal/ads/zzgtb;
    .locals 1

    .line 1
    instance-of v0, p0, Lcom/google/android/gms/internal/ads/zzgte;

    if-nez v0, :cond_2

    instance-of v0, p0, Lcom/google/android/gms/internal/ads/zzgtc;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p0, Ljava/io/Serializable;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzgtc;

    .line 2
    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/ads/zzgtc;-><init>(Lcom/google/android/gms/internal/ads/zzgtb;)V

    return-object v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgte;

    .line 3
    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/ads/zzgte;-><init>(Lcom/google/android/gms/internal/ads/zzgtb;)V

    return-object v0

    :cond_2
    :goto_0
    return-object p0
.end method
