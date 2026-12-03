.class final synthetic Lcom/google/android/gms/internal/ads/zzzl;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaaa;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzaaj;

.field private final synthetic zzb:Lcom/google/android/gms/internal/ads/zzzu;

.field private final synthetic zzc:Z

.field private final synthetic zzd:[I


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzaaj;Lcom/google/android/gms/internal/ads/zzzu;Z[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzzl;->zza:Lcom/google/android/gms/internal/ads/zzaaj;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzb:Lcom/google/android/gms/internal/ads/zzzu;

    iput-boolean p3, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzc:Z

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzd:[I

    return-void
.end method


# virtual methods
.method public final synthetic zza(ILcom/google/android/gms/internal/ads/zzbg;[I)Ljava/util/List;
    .locals 10

    .line 1
    new-instance v7, Lcom/google/android/gms/internal/ads/zzzo;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzzl;->zza:Lcom/google/android/gms/internal/ads/zzaaj;

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzb:Lcom/google/android/gms/internal/ads/zzzu;

    invoke-direct {v7, v0, v4}, Lcom/google/android/gms/internal/ads/zzzo;-><init>(Lcom/google/android/gms/internal/ads/zzaaj;Lcom/google/android/gms/internal/ads/zzzu;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzd:[I

    aget v8, v0, p1

    .line 2
    sget v0, Lcom/google/android/gms/internal/ads/zzgvm;->zzd:I

    new-instance v9, Lcom/google/android/gms/internal/ads/zzgvj;

    .line 3
    invoke-direct {v9}, Lcom/google/android/gms/internal/ads/zzgvj;-><init>()V

    const/4 v0, 0x0

    move v3, v0

    .line 4
    :goto_0
    iget v0, p2, Lcom/google/android/gms/internal/ads/zzbg;->zza:I

    if-ge v3, v0, :cond_0

    iget-boolean v6, p0, Lcom/google/android/gms/internal/ads/zzzl;->zzc:Z

    new-instance v0, Lcom/google/android/gms/internal/ads/zzzg;

    .line 5
    aget v5, p3, v3

    move v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v8}, Lcom/google/android/gms/internal/ads/zzzg;-><init>(ILcom/google/android/gms/internal/ads/zzbg;ILcom/google/android/gms/internal/ads/zzzu;IZLcom/google/android/gms/internal/ads/zzgsk;I)V

    invoke-virtual {v9, v0}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object p1

    return-object p1
.end method
