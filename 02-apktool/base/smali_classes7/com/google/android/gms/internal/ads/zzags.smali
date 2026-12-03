.class public interface abstract Lcom/google/android/gms/internal/ads/zzags;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# virtual methods
.method public zzN(J)V
    .locals 0

    return-void
.end method

.method public zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1
    invoke-interface {p0, p1, p2, p3, v0}, Lcom/google/android/gms/internal/ads/zzags;->zzb(Lcom/google/android/gms/internal/ads/zzj;IZI)I

    move-result p1

    return p1
.end method

.method public abstract zzb(Lcom/google/android/gms/internal/ads/zzj;IZI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public zzc(Lcom/google/android/gms/internal/ads/zzes;I)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-interface {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zzags;->zzd(Lcom/google/android/gms/internal/ads/zzes;II)V

    return-void
.end method

.method public abstract zzd(Lcom/google/android/gms/internal/ads/zzes;II)V
.end method

.method public abstract zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V
.end method

.method public abstract zzz(Lcom/google/android/gms/internal/ads/zzv;)V
.end method
