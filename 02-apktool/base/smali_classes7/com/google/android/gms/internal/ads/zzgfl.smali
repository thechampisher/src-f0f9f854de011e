.class final Lcom/google/android/gms/internal/ads/zzgfl;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzgev;


# instance fields
.field private final zza:Ljava/util/concurrent/ExecutorService;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzilo;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzilo;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzgoc;

.field private final zze:Lcom/google/android/gms/internal/ads/zzilo;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzimj;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzgcf;


# direct methods
.method constructor <init>(Ljava/util/concurrent/ExecutorService;Lcom/google/android/gms/internal/ads/zzilo;Lcom/google/android/gms/internal/ads/zzilo;Lcom/google/android/gms/internal/ads/zzgoc;Lcom/google/android/gms/internal/ads/zzilo;Lcom/google/android/gms/internal/ads/zzimj;Lcom/google/android/gms/internal/ads/zzgcf;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zza:Ljava/util/concurrent/ExecutorService;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzb:Lcom/google/android/gms/internal/ads/zzilo;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzc:Lcom/google/android/gms/internal/ads/zzilo;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzd:Lcom/google/android/gms/internal/ads/zzgoc;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zze:Lcom/google/android/gms/internal/ads/zzilo;

    iput-object p6, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzf:Lcom/google/android/gms/internal/ads/zzimj;

    iput-object p7, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzg:Lcom/google/android/gms/internal/ads/zzgcf;

    return-void
.end method


# virtual methods
.method public final zza()Ljava/lang/String;
    .locals 1

    const-string v0, "1.856415045"

    return-object v0
.end method

.method public final zzb()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgfk;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/ads/zzgfk;-><init>(Lcom/google/android/gms/internal/ads/zzgfl;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zza:Ljava/util/concurrent/ExecutorService;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzhav;->zzd(Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method

.method public final zzc(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzf:Lcom/google/android/gms/internal/ads/zzimj;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzimj;->zzb()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzggb;

    .line 2
    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzh(Landroid/content/Context;)Lcom/google/android/gms/internal/ads/zzggb;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzd:Lcom/google/android/gms/internal/ads/zzgoc;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgoc;->zzb()Ljava/util/Map;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzggb;->zzd(Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 4
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzaxw;->zzj()Lcom/google/android/gms/internal/ads/zzaww;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzggb;->zzc(Lcom/google/android/gms/internal/ads/zzaww;)Lcom/google/android/gms/internal/ads/zzggb;

    sget-object v0, Lcom/google/android/gms/internal/ads/zzgdc;->zza:Lcom/google/android/gms/internal/ads/zzgdc;

    .line 5
    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzggb;->zzb(Lcom/google/android/gms/internal/ads/zzgdc;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 6
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzggb;->zza()Lcom/google/android/gms/internal/ads/zzggc;

    move-result-object p1

    .line 7
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzggc;->zza()Lcom/google/android/gms/internal/ads/zzgfz;

    move-result-object p1

    .line 8
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgfz;->zza()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method public final zzd(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 1
    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzf:Lcom/google/android/gms/internal/ads/zzimj;

    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zzimj;->zzb()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/ads/zzggb;

    .line 2
    invoke-interface {p2, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzh(Landroid/content/Context;)Lcom/google/android/gms/internal/ads/zzggb;

    move-result-object p2

    .line 3
    invoke-interface {p2, p3}, Lcom/google/android/gms/internal/ads/zzggb;->zzg(Landroid/view/View;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 4
    invoke-interface {p2, p4}, Lcom/google/android/gms/internal/ads/zzggb;->zzf(Landroid/app/Activity;)Lcom/google/android/gms/internal/ads/zzggb;

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzg:Lcom/google/android/gms/internal/ads/zzgcf;

    .line 5
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzgcf;->zzh()Z

    move-result p4

    const/4 v0, 0x1

    if-eq v0, p4, :cond_0

    const-string p4, ""

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    invoke-interface {p2, p4}, Lcom/google/android/gms/internal/ads/zzggb;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzggb;

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzd:Lcom/google/android/gms/internal/ads/zzgoc;

    .line 6
    invoke-virtual {p4, p1, p3}, Lcom/google/android/gms/internal/ads/zzgoc;->zzc(Landroid/content/Context;Landroid/view/View;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzd(Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 7
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzaxw;->zzj()Lcom/google/android/gms/internal/ads/zzaww;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzc(Lcom/google/android/gms/internal/ads/zzaww;)Lcom/google/android/gms/internal/ads/zzggb;

    sget-object p1, Lcom/google/android/gms/internal/ads/zzgdc;->zzb:Lcom/google/android/gms/internal/ads/zzgdc;

    .line 8
    invoke-interface {p2, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzb(Lcom/google/android/gms/internal/ads/zzgdc;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 9
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zzggb;->zza()Lcom/google/android/gms/internal/ads/zzggc;

    move-result-object p1

    .line 10
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzggc;->zza()Lcom/google/android/gms/internal/ads/zzgfz;

    move-result-object p1

    .line 11
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgfz;->zza()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method public final zze(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;Landroid/app/Activity;)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 1

    .line 1
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zze:Lcom/google/android/gms/internal/ads/zzilo;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzd:Lcom/google/android/gms/internal/ads/zzgoc;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgoc;->zzd()Ljava/util/Map;

    move-result-object v0

    .line 2
    invoke-interface {p4}, Lcom/google/android/gms/internal/ads/zzilo;->zzb()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/google/android/gms/internal/ads/zzgft;

    invoke-virtual {p4, v0}, Lcom/google/android/gms/internal/ads/zzgft;->zzb(Ljava/util/Map;)V

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzf:Lcom/google/android/gms/internal/ads/zzimj;

    .line 3
    invoke-interface {p4}, Lcom/google/android/gms/internal/ads/zzimj;->zzb()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/google/android/gms/internal/ads/zzggb;

    .line 4
    invoke-interface {p4, p1}, Lcom/google/android/gms/internal/ads/zzggb;->zzh(Landroid/content/Context;)Lcom/google/android/gms/internal/ads/zzggb;

    move-result-object p1

    .line 5
    invoke-interface {p1, p3}, Lcom/google/android/gms/internal/ads/zzggb;->zzg(Landroid/view/View;)Lcom/google/android/gms/internal/ads/zzggb;

    const/4 p3, 0x0

    .line 6
    invoke-interface {p1, p3}, Lcom/google/android/gms/internal/ads/zzggb;->zzf(Landroid/app/Activity;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 7
    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/ads/zzggb;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 8
    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzggb;->zzd(Ljava/util/Map;)Lcom/google/android/gms/internal/ads/zzggb;

    sget-object p2, Lcom/google/android/gms/internal/ads/zzgdc;->zzc:Lcom/google/android/gms/internal/ads/zzgdc;

    .line 9
    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/ads/zzggb;->zzb(Lcom/google/android/gms/internal/ads/zzgdc;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 10
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzaxw;->zzj()Lcom/google/android/gms/internal/ads/zzaww;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/google/android/gms/internal/ads/zzggb;->zzc(Lcom/google/android/gms/internal/ads/zzaww;)Lcom/google/android/gms/internal/ads/zzggb;

    .line 11
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzggb;->zza()Lcom/google/android/gms/internal/ads/zzggc;

    move-result-object p1

    .line 12
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzggc;->zza()Lcom/google/android/gms/internal/ads/zzgfz;

    move-result-object p1

    .line 13
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgfz;->zza()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    return-object p1
.end method

.method public final zzf(Landroid/view/InputEvent;)V
    .locals 1

    .line 1
    instance-of v0, p1, Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zze:Lcom/google/android/gms/internal/ads/zzilo;

    .line 2
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzilo;->zzb()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzgft;

    check-cast p1, Landroid/view/MotionEvent;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzgft;->zza(Landroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method

.method public final zzg()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method final synthetic zzh()Ljava/lang/Void;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzc:Lcom/google/android/gms/internal/ads/zzilo;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzilo;->zzb()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzgge;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgge;->zza()V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgfl;->zzb:Lcom/google/android/gms/internal/ads/zzilo;

    .line 2
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzilo;->zzb()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzggx;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzggx;->zza()V

    const/4 v0, 0x0

    return-object v0
.end method
