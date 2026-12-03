.class final Lcom/google/android/gms/internal/ads/zzeqc;
.super Lcom/google/android/gms/internal/ads/zzcux;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzeqg;Landroid/view/View;Lcom/google/android/gms/internal/ads/zzcjz;Lcom/google/android/gms/internal/ads/zzcww;Lcom/google/android/gms/internal/ads/zzfjl;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1, p4, p5}, Lcom/google/android/gms/internal/ads/zzcux;-><init>(Landroid/view/View;Lcom/google/android/gms/internal/ads/zzcjz;Lcom/google/android/gms/internal/ads/zzcww;Lcom/google/android/gms/internal/ads/zzfjl;)V

    return-void
.end method


# virtual methods
.method public final zze(Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzddi;
    .locals 1

    .line 1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzddi;

    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzddi;-><init>(Ljava/util/Set;)V

    return-object p1
.end method
