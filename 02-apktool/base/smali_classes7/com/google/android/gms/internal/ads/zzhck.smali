.class public final Lcom/google/android/gms/internal/ads/zzhck;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# direct methods
.method public static zza(Lcom/google/android/gms/internal/ads/zzhda;)Lcom/google/android/gms/internal/ads/zzhcz;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-interface {p0}, Lcom/google/android/gms/internal/ads/zzhda;->zzb()Lcom/google/android/gms/internal/ads/zzhsa;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzhcz;->zza(Lcom/google/android/gms/internal/ads/zzhsa;)Lcom/google/android/gms/internal/ads/zzhcz;

    move-result-object p0

    return-object p0
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzhcz;Lcom/google/android/gms/internal/ads/zzhcj;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzhcz;->zzb()Lcom/google/android/gms/internal/ads/zzhsa;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/google/android/gms/internal/ads/zzhcj;->zza(Lcom/google/android/gms/internal/ads/zzhsa;)V

    return-void
.end method
