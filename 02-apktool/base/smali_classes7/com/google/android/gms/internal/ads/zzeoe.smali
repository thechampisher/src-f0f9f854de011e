.class public final Lcom/google/android/gms/internal/ads/zzeoe;
.super Lcom/google/android/gms/internal/ads/zzenx;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzcmo;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzdbf;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzdhw;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzeoi;

.field private final zze:Lcom/google/android/gms/internal/ads/zzfjw;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final zzf:Lcom/google/android/gms/internal/ads/zzelc;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzcmo;Lcom/google/android/gms/internal/ads/zzdbf;Lcom/google/android/gms/internal/ads/zzdhw;Lcom/google/android/gms/internal/ads/zzfjw;Lcom/google/android/gms/internal/ads/zzeoi;Lcom/google/android/gms/internal/ads/zzelc;)V
    .locals 0
    .param p4    # Lcom/google/android/gms/internal/ads/zzfjw;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzenx;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zza:Lcom/google/android/gms/internal/ads/zzcmo;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzb:Lcom/google/android/gms/internal/ads/zzdbf;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzc:Lcom/google/android/gms/internal/ads/zzdhw;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zze:Lcom/google/android/gms/internal/ads/zzfjw;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzd:Lcom/google/android/gms/internal/ads/zzeoi;

    iput-object p6, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzf:Lcom/google/android/gms/internal/ads/zzelc;

    return-void
.end method


# virtual methods
.method protected final zzc(Lcom/google/android/gms/internal/ads/zzfkd;Landroid/os/Bundle;Lcom/google/android/gms/internal/ads/zzfjk;Lcom/google/android/gms/internal/ads/zzfjv;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzb:Lcom/google/android/gms/internal/ads/zzdbf;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzdbf;->zzb(Lcom/google/android/gms/internal/ads/zzfkd;)Lcom/google/android/gms/internal/ads/zzdbf;

    .line 2
    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/ads/zzdbf;->zzc(Landroid/os/Bundle;)Lcom/google/android/gms/internal/ads/zzdbf;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzdaz;

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzd:Lcom/google/android/gms/internal/ads/zzeoi;

    invoke-direct {p1, p4, p3, p2}, Lcom/google/android/gms/internal/ads/zzdaz;-><init>(Lcom/google/android/gms/internal/ads/zzfjv;Lcom/google/android/gms/internal/ads/zzfjk;Lcom/google/android/gms/internal/ads/zzeoi;)V

    .line 3
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzdbf;->zzd(Lcom/google/android/gms/internal/ads/zzdaz;)Lcom/google/android/gms/internal/ads/zzdbf;

    .line 4
    sget-object p1, Lcom/google/android/gms/internal/ads/zzbhv;->zzev:Lcom/google/android/gms/internal/ads/zzbhm;

    .line 5
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbht;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzbht;->zzd(Lcom/google/android/gms/internal/ads/zzbhm;)Ljava/lang/Object;

    move-result-object p1

    .line 4
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zze:Lcom/google/android/gms/internal/ads/zzfjw;

    if-eqz p1, :cond_0

    .line 6
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzdbf;->zzf(Lcom/google/android/gms/internal/ads/zzfjw;)Lcom/google/android/gms/internal/ads/zzdbf;

    :cond_0
    sget-object p1, Lcom/google/android/gms/internal/ads/zzbhv;->zzew:Lcom/google/android/gms/internal/ads/zzbhm;

    .line 7
    invoke-static {}, Lcom/google/android/gms/ads/internal/client/zzba;->zzc()Lcom/google/android/gms/internal/ads/zzbht;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzbht;->zzd(Lcom/google/android/gms/internal/ads/zzbhm;)Ljava/lang/Object;

    move-result-object p1

    .line 8
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzf:Lcom/google/android/gms/internal/ads/zzelc;

    .line 9
    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzdbf;->zzg(Lcom/google/android/gms/internal/ads/zzelc;)Lcom/google/android/gms/internal/ads/zzdbf;

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zza:Lcom/google/android/gms/internal/ads/zzcmo;

    .line 10
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzcmo;->zzp()Lcom/google/android/gms/internal/ads/zzduv;

    move-result-object p1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzdbf;->zze()Lcom/google/android/gms/internal/ads/zzdbg;

    move-result-object p2

    .line 11
    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/ads/zzduv;->zzd(Lcom/google/android/gms/internal/ads/zzdbg;)Lcom/google/android/gms/internal/ads/zzduv;

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzeoe;->zzc:Lcom/google/android/gms/internal/ads/zzdhw;

    .line 12
    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/ads/zzduv;->zze(Lcom/google/android/gms/internal/ads/zzdhw;)Lcom/google/android/gms/internal/ads/zzduv;

    .line 13
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzduv;->zza()Lcom/google/android/gms/internal/ads/zzduw;

    move-result-object p1

    .line 14
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzduw;->zza()Lcom/google/android/gms/internal/ads/zzcyc;

    move-result-object p1

    .line 15
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzcyc;->zzb()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzcyc;->zzc(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method
