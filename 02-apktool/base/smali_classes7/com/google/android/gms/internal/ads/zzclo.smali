.class public final Lcom/google/android/gms/internal/ads/zzclo;
.super Lcom/google/android/gms/internal/ads/zzcln;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzcjz;Lcom/google/android/gms/internal/ads/zzbgu;ZLcom/google/android/gms/internal/ads/zzejw;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/ads/zzcln;-><init>(Lcom/google/android/gms/internal/ads/zzcjz;Lcom/google/android/gms/internal/ads/zzbgu;ZLcom/google/android/gms/internal/ads/zzejw;)V

    return-void
.end method


# virtual methods
.method public final onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzclo;->zza:Lcom/google/android/gms/internal/ads/zzcjz;

    invoke-static {p2}, Lkotlin/io/path/ExceptionsCollector$$ExternalSyntheticApiModelOutline0;->m(Landroid/webkit/RenderProcessGoneDetail;)Z

    move-result v0

    invoke-static {p2}, Lkotlin/io/path/ExceptionsCollector$$ExternalSyntheticApiModelOutline0;->m(Landroid/webkit/RenderProcessGoneDetail;)I

    move-result p2

    invoke-interface {p1, v0, p2}, Lcom/google/android/gms/internal/ads/zzcjz;->zzaA(ZI)Z

    move-result p1

    return p1
.end method
