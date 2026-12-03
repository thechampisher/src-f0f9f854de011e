.class public final Lcom/google/android/gms/internal/cast/zzcr;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-cast-framework@@22.3.1"


# instance fields
.field private zza:Ljava/lang/Integer;

.field private zzb:Ljava/lang/Boolean;

.field private final zzc:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/gms/internal/cast/zzcr;->zzc:I

    return-void
.end method


# virtual methods
.method public final zza(Ljava/lang/Integer;)Lcom/google/android/gms/internal/cast/zzcr;
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/zzcr;->zza:Ljava/lang/Integer;

    return-object p0
.end method

.method public final zzb(Ljava/lang/Boolean;)Lcom/google/android/gms/internal/cast/zzcr;
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/zzcr;->zzb:Ljava/lang/Boolean;

    return-object p0
.end method

.method final synthetic zzc()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/zzcr;->zza:Ljava/lang/Integer;

    return-object v0
.end method

.method final synthetic zzd()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/zzcr;->zzb:Ljava/lang/Boolean;

    return-object v0
.end method

.method final synthetic zze()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/cast/zzcr;->zzc:I

    return v0
.end method
