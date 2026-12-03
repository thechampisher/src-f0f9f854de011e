.class final Lcom/google/android/gms/internal/ads/zzgvk;
.super Lcom/google/android/gms/internal/ads/zzgtj;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzgvm;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzgvm;I)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/google/android/gms/internal/ads/zzgtj;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgvk;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    return-void
.end method


# virtual methods
.method protected final zza(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgvk;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
