.class public final Lcom/google/android/gms/internal/cast/zzro;
.super Lcom/google/android/gms/internal/cast/zzya;
.source "com.google.android.gms:play-services-cast@@22.3.1"

# interfaces
.implements Lcom/google/android/gms/internal/cast/zzzj;


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method synthetic constructor <init>([B)V
    .locals 0

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/cast/zzrp;->zzd()Lcom/google/android/gms/internal/cast/zzrp;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/cast/zzya;-><init>(Lcom/google/android/gms/internal/cast/zzyd;)V

    return-void
.end method


# virtual methods
.method public final zza(Ljava/lang/String;)Lcom/google/android/gms/internal/cast/zzro;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/zzya;->zzp()V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/zzro;->zza:Lcom/google/android/gms/internal/cast/zzyd;

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/cast/zzrp;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/zzrp;->zzc(Ljava/lang/String;)V

    return-object p0
.end method
