.class final Lcom/google/android/gms/internal/ads/zzalk;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzagj;


# instance fields
.field private final zza:J

.field private final zzb:[Lcom/google/android/gms/internal/ads/zzall;

.field private final zzc:I


# direct methods
.method public constructor <init>(J[Lcom/google/android/gms/internal/ads/zzall;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzalk;->zza:J

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzalk;->zzb:[Lcom/google/android/gms/internal/ads/zzall;

    iput p4, p0, Lcom/google/android/gms/internal/ads/zzalk;->zzc:I

    return-void
.end method


# virtual methods
.method public final zza()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzalk;->zza:J

    return-wide v0
.end method

.method public final zzb()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final zzc(J)Lcom/google/android/gms/internal/ads/zzagh;
    .locals 20

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 1
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalk;->zzb:[Lcom/google/android/gms/internal/ads/zzall;

    array-length v4, v3

    if-nez v4, :cond_0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzagh;

    sget-object v2, Lcom/google/android/gms/internal/ads/zzagk;->zza:Lcom/google/android/gms/internal/ads/zzagk;

    .line 2
    invoke-direct {v1, v2, v2}, Lcom/google/android/gms/internal/ads/zzagh;-><init>(Lcom/google/android/gms/internal/ads/zzagk;Lcom/google/android/gms/internal/ads/zzagk;)V

    return-object v1

    :cond_0
    iget v4, v0, Lcom/google/android/gms/internal/ads/zzalk;->zzc:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    .line 3
    aget-object v10, v3, v4

    iget-object v10, v10, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    .line 4
    invoke-static {v10, v1, v2}, Lcom/google/android/gms/internal/ads/zzalm;->zzi(Lcom/google/android/gms/internal/ads/zzalv;J)I

    move-result v11

    if-ne v11, v5, :cond_1

    new-instance v1, Lcom/google/android/gms/internal/ads/zzagh;

    sget-object v2, Lcom/google/android/gms/internal/ads/zzagk;->zza:Lcom/google/android/gms/internal/ads/zzagk;

    .line 5
    invoke-direct {v1, v2, v2}, Lcom/google/android/gms/internal/ads/zzagh;-><init>(Lcom/google/android/gms/internal/ads/zzagk;Lcom/google/android/gms/internal/ads/zzagk;)V

    return-object v1

    .line 6
    :cond_1
    iget-object v12, v10, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    aget-wide v13, v12, v11

    .line 7
    iget-object v15, v10, Lcom/google/android/gms/internal/ads/zzalv;->zzc:[J

    aget-wide v16, v15, v11

    cmp-long v18, v13, v1

    if-gez v18, :cond_3

    .line 8
    iget v6, v10, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    add-int/2addr v6, v5

    if-ge v11, v6, :cond_3

    .line 9
    invoke-virtual {v10, v1, v2}, Lcom/google/android/gms/internal/ads/zzalv;->zzb(J)I

    move-result v1

    if-eq v1, v5, :cond_3

    if-eq v1, v11, :cond_3

    .line 10
    aget-wide v5, v12, v1

    .line 11
    aget-wide v1, v15, v1

    move-wide/from16 v18, v1

    goto :goto_0

    :cond_2
    const-wide v16, 0x7fffffffffffffffL

    move-wide v13, v1

    :cond_3
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v18, -0x1

    :goto_0
    const/4 v1, 0x0

    move-wide/from16 v10, v16

    move-wide/from16 v8, v18

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    .line 12
    :goto_1
    array-length v2, v3

    if-ge v1, v2, :cond_5

    if-eq v1, v4, :cond_4

    .line 13
    aget-object v2, v3, v1

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    .line 14
    invoke-static {v2, v13, v14, v10, v11}, Lcom/google/android/gms/internal/ads/zzalm;->zzh(Lcom/google/android/gms/internal/ads/zzalv;JJ)J

    move-result-wide v10

    cmp-long v7, v5, v15

    if-eqz v7, :cond_4

    .line 15
    invoke-static {v2, v5, v6, v8, v9}, Lcom/google/android/gms/internal/ads/zzalm;->zzh(Lcom/google/android/gms/internal/ads/zzalv;JJ)J

    move-result-wide v7

    move-wide v8, v7

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    new-instance v1, Lcom/google/android/gms/internal/ads/zzagk;

    .line 16
    invoke-direct {v1, v13, v14, v10, v11}, Lcom/google/android/gms/internal/ads/zzagk;-><init>(JJ)V

    cmp-long v2, v5, v15

    if-nez v2, :cond_6

    new-instance v2, Lcom/google/android/gms/internal/ads/zzagh;

    .line 17
    invoke-direct {v2, v1, v1}, Lcom/google/android/gms/internal/ads/zzagh;-><init>(Lcom/google/android/gms/internal/ads/zzagk;Lcom/google/android/gms/internal/ads/zzagk;)V

    return-object v2

    :cond_6
    new-instance v2, Lcom/google/android/gms/internal/ads/zzagk;

    .line 18
    invoke-direct {v2, v5, v6, v8, v9}, Lcom/google/android/gms/internal/ads/zzagk;-><init>(JJ)V

    new-instance v3, Lcom/google/android/gms/internal/ads/zzagh;

    .line 19
    invoke-direct {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzagh;-><init>(Lcom/google/android/gms/internal/ads/zzagk;Lcom/google/android/gms/internal/ads/zzagk;)V

    return-object v3
.end method
