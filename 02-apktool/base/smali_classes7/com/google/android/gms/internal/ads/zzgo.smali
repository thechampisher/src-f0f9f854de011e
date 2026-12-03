.class public final Lcom/google/android/gms/internal/ads/zzgo;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field public static final zza:[B

.field public static final zzb:[F

.field private static final zzc:Ljava/lang/Object;

.field private static zzd:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zza:[B

    const/16 v0, 0x11

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zzb:[F

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zzc:Ljava/lang/Object;

    const/16 v0, 0xa

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zzd:[I

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x400ba2e9
        0x3fe8ba2f
        0x403a2e8c
        0x401b26ca
        0x3fd1745d
        0x3fae8ba3
        0x3ff83e10
        0x3fcede62
        0x3faaaaab
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public static zza([BI)I
    .locals 8

    .line 5
    sget-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zzc:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_0
    :goto_0
    if-lt v2, p1, :cond_2

    sub-int/2addr p1, v3

    move v2, v1

    move v4, v2

    move v5, v4

    :goto_1
    if-ge v2, v3, :cond_1

    :try_start_0
    sget-object v6, Lcom/google/android/gms/internal/ads/zzgo;->zzd:[I

    aget v6, v6, v2

    sub-int/2addr v6, v4

    .line 6
    invoke-static {p0, v4, p0, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v5, v6

    add-int/lit8 v7, v5, 0x1

    .line 7
    aput-byte v1, p0, v5

    add-int/lit8 v5, v5, 0x2

    .line 8
    aput-byte v1, p0, v7

    add-int/lit8 v6, v6, 0x3

    add-int/2addr v4, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    sub-int v1, p1, v5

    .line 9
    invoke-static {p0, v4, p0, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 10
    monitor-exit v0

    return p1

    :cond_2
    :goto_2
    add-int/lit8 v4, p1, -0x2

    if-ge v2, v4, :cond_4

    .line 1
    aget-byte v4, p0, v2

    add-int/lit8 v5, v2, 0x1

    if-nez v4, :cond_3

    aget-byte v4, p0, v5

    if-nez v4, :cond_3

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, p0, v4

    const/4 v6, 0x3

    if-ne v4, v6, :cond_3

    goto :goto_3

    :cond_3
    move v2, v5

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_4
    move v2, p1

    :goto_3
    if-ge v2, p1, :cond_0

    sget-object v4, Lcom/google/android/gms/internal/ads/zzgo;->zzd:[I

    .line 2
    array-length v5, v4

    if-gt v5, v3, :cond_5

    add-int/2addr v5, v5

    .line 3
    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    sput-object v4, Lcom/google/android/gms/internal/ads/zzgo;->zzd:[I

    :cond_5
    sget-object v4, Lcom/google/android/gms/internal/ads/zzgo;->zzd:[I

    add-int/lit8 v5, v3, 0x1

    .line 4
    aput v2, v4, v3

    add-int/lit8 v2, v2, 0x3

    move v3, v5

    goto :goto_0

    .line 11
    :goto_4
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzv;B)Z
    .locals 3

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzgo;->zzq(Lcom/google/android/gms/internal/ads/zzv;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "video/avc"

    .line 2
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    and-int/lit8 v0, p1, 0x1f

    const/4 v2, 0x6

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    :goto_0
    const-string v0, "video/hevc"

    .line 3
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    and-int/lit8 p0, p1, 0x7e

    shr-int/2addr p0, v1

    const/16 p1, 0x27

    if-ne p0, p1, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public static zzc(Lcom/google/android/gms/internal/ads/zzv;)I
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzgo;->zzq(Lcom/google/android/gms/internal/ads/zzv;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "video/avc"

    .line 2
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string v0, "video/hevc"

    .line 3
    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static zzd([BIILcom/google/android/gms/internal/ads/zzv;)Z
    .locals 5

    .line 1
    iget-object p1, p3, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v0, "video/avc"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xe

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    .line 2
    aget-byte p0, p0, v2

    and-int/lit8 p1, p0, 0x60

    shr-int/lit8 p1, p1, 0x5

    if-eqz p1, :cond_0

    return v4

    :cond_0
    and-int/lit8 p0, p0, 0x1f

    if-ne p0, v4, :cond_1

    return v3

    :cond_1
    const/16 p1, 0x9

    if-ne p0, p1, :cond_2

    return v3

    :cond_2
    if-eq p0, v1, :cond_3

    return v4

    :cond_3
    return v3

    :cond_4
    const-string v0, "video/hevc"

    .line 3
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    add-int/2addr p2, v2

    new-instance p1, Lcom/google/android/gms/internal/ads/zzgu;

    .line 4
    invoke-direct {p1, p0, v2, p2}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    .line 5
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgo;->zzl(Lcom/google/android/gms/internal/ads/zzgu;)Lcom/google/android/gms/internal/ads/zzgc;

    move-result-object p0

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzgc;->zza:I

    const/16 p2, 0x23

    if-ne p1, p2, :cond_5

    return v3

    :cond_5
    if-gt p1, v1, :cond_7

    rem-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_7

    iget p0, p0, Lcom/google/android/gms/internal/ads/zzgc;->zzc:I

    iget p1, p3, Lcom/google/android/gms/internal/ads/zzv;->zzF:I

    add-int/lit8 p1, p1, -0x1

    if-eq p0, p1, :cond_6

    return v4

    :cond_6
    return v3

    :cond_7
    return v4
.end method

.method public static zze([BII)Lcom/google/android/gms/internal/ads/zzgn;
    .locals 32

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgu;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    const/16 v1, 0x8

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v5

    .line 4
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v6

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v7

    const/16 v3, 0x56

    const/16 v4, 0x2c

    const/16 v8, 0x7a

    const/16 v9, 0x6e

    const/16 v10, 0xf4

    const/4 v11, 0x3

    const/4 v14, 0x1

    const/16 v15, 0x64

    if-eq v2, v15, :cond_1

    if-eq v2, v9, :cond_1

    if-eq v2, v8, :cond_1

    if-eq v2, v10, :cond_1

    if-eq v2, v4, :cond_1

    const/16 v13, 0x53

    if-eq v2, v13, :cond_1

    if-eq v2, v3, :cond_1

    const/16 v13, 0x76

    if-eq v2, v13, :cond_1

    const/16 v13, 0x80

    if-eq v2, v13, :cond_1

    const/16 v13, 0x8a

    if-ne v2, v13, :cond_0

    move v2, v13

    goto :goto_0

    :cond_0
    move v13, v14

    const/16 p1, 0x10

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    goto/16 :goto_6

    .line 6
    :cond_1
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v13

    if-ne v13, v11, :cond_2

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v16

    move v12, v11

    goto :goto_1

    :cond_2
    move v12, v13

    const/16 v16, 0x0

    :goto_1
    const/16 p1, 0x10

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v17

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v18

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v19

    if-eqz v19, :cond_8

    if-eq v12, v11, :cond_3

    move v12, v1

    goto :goto_2

    :cond_3
    const/16 v12, 0xc

    :goto_2
    const/4 v1, 0x0

    :goto_3
    if-ge v1, v12, :cond_8

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v19

    if-eqz v19, :cond_7

    const/4 v10, 0x6

    if-ge v1, v10, :cond_4

    move/from16 v10, p1

    goto :goto_4

    :cond_4
    const/16 v10, 0x40

    :goto_4
    const/4 v8, 0x0

    const/16 v20, 0x8

    const/16 v21, 0x8

    :goto_5
    if-ge v8, v10, :cond_7

    if-eqz v20, :cond_5

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzh()I

    move-result v20

    add-int v9, v21, v20

    add-int/lit16 v9, v9, 0x100

    rem-int/lit16 v9, v9, 0x100

    move/from16 v20, v9

    :cond_5
    if-eqz v20, :cond_6

    move/from16 v21, v20

    :cond_6
    add-int/lit8 v8, v8, 0x1

    const/16 v9, 0x6e

    goto :goto_5

    :cond_7
    add-int/lit8 v1, v1, 0x1

    const/16 v8, 0x7a

    const/16 v9, 0x6e

    const/16 v10, 0xf4

    goto :goto_3

    :cond_8
    move/from16 v12, v17

    .line 14
    :goto_6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    .line 15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v8

    if-nez v8, :cond_9

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v9

    add-int/lit8 v9, v9, 0x4

    const/16 v3, 0xf4

    :goto_7
    const/16 v19, 0x0

    goto :goto_9

    :cond_9
    if-ne v8, v14, :cond_b

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v8

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzh()I

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzh()I

    .line 20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v9

    int-to-long v9, v9

    const/4 v15, 0x0

    :goto_8
    int-to-long v3, v15

    cmp-long v3, v3, v9

    if-gez v3, :cond_a

    .line 21
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    add-int/lit8 v15, v15, 0x1

    goto :goto_8

    :cond_a
    move/from16 v19, v8

    move v8, v14

    const/16 v3, 0xf4

    const/4 v9, 0x0

    goto :goto_9

    :cond_b
    const/16 v3, 0xf4

    const/4 v9, 0x0

    goto :goto_7

    .line 22
    :goto_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v4

    .line 23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v10

    add-int/2addr v10, v14

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v15

    add-int/2addr v15, v14

    move/from16 v24, v15

    .line 26
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v15

    rsub-int/lit8 v25, v15, 0x2

    if-nez v15, :cond_c

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    :cond_c
    mul-int v24, v24, v25

    .line 28
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    mul-int/lit8 v10, v10, 0x10

    mul-int/lit8 v24, v24, 0x10

    .line 29
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v26

    const/16 v27, 0x2

    if-eqz v26, :cond_10

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v26

    .line 31
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v28

    .line 32
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v29

    .line 33
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v30

    if-nez v13, :cond_d

    move/from16 v31, v14

    goto :goto_c

    :cond_d
    if-ne v13, v11, :cond_e

    move/from16 v31, v14

    goto :goto_a

    :cond_e
    move/from16 v31, v27

    :goto_a
    if-ne v13, v14, :cond_f

    move/from16 v13, v27

    goto :goto_b

    :cond_f
    move v13, v14

    :goto_b
    mul-int v25, v25, v13

    :goto_c
    add-int v26, v26, v28

    mul-int v26, v26, v31

    sub-int v10, v10, v26

    add-int v29, v29, v30

    mul-int v29, v29, v25

    sub-int v24, v24, v29

    :cond_10
    const/16 v13, 0x2c

    if-eq v2, v13, :cond_11

    const/16 v13, 0x56

    if-eq v2, v13, :cond_11

    const/16 v13, 0x64

    if-eq v2, v13, :cond_11

    const/16 v13, 0x6e

    if-eq v2, v13, :cond_11

    const/16 v13, 0x7a

    if-eq v2, v13, :cond_11

    if-ne v2, v3, :cond_12

    move v2, v3

    :cond_11
    and-int/lit8 v3, v5, 0x10

    if-eqz v3, :cond_12

    const/4 v13, 0x0

    goto :goto_d

    :cond_12
    move/from16 v13, p1

    .line 34
    :goto_d
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v20, -0x1

    if-eqz v3, :cond_21

    .line 35
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_15

    const/16 v3, 0x8

    .line 36
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v14

    const/16 v3, 0xff

    if-ne v14, v3, :cond_13

    move/from16 v3, p1

    .line 37
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v14

    .line 38
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v3

    if-eqz v14, :cond_15

    if-eqz v3, :cond_15

    int-to-float v14, v14

    int-to-float v3, v3

    div-float/2addr v14, v3

    move/from16 v17, v14

    goto :goto_e

    :cond_13
    const/16 v3, 0x11

    if-ge v14, v3, :cond_14

    .line 69
    sget-object v3, Lcom/google/android/gms/internal/ads/zzgo;->zzb:[F

    .line 39
    aget v3, v3, v14

    move/from16 v17, v3

    goto :goto_e

    .line 40
    :cond_14
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    new-instance v11, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x23

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Unexpected aspect_ratio_idc value: "

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v11, "NalUnitUtil"

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_15
    :goto_e
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_16

    .line 42
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 43
    :cond_16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_19

    const/4 v3, 0x3

    .line 44
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 45
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    const/4 v11, 0x1

    if-eq v11, v3, :cond_17

    move/from16 v14, v27

    goto :goto_f

    :cond_17
    move v14, v11

    .line 46
    :goto_f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_18

    const/16 v3, 0x8

    .line 47
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v11

    .line 48
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v20

    .line 49
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 50
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v3

    invoke-static/range {v20 .. v20}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v11

    goto :goto_10

    :cond_18
    move/from16 v3, v20

    move v11, v3

    :goto_10
    move/from16 v20, v14

    goto :goto_11

    :cond_19
    move/from16 v3, v20

    move v11, v3

    .line 51
    :goto_11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v14

    if-eqz v14, :cond_1a

    .line 52
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 53
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 54
    :cond_1a
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v14

    if-eqz v14, :cond_1b

    const/16 v14, 0x41

    .line 55
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 56
    :cond_1b
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v14

    if-eqz v14, :cond_1c

    .line 57
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgo;->zzp(Lcom/google/android/gms/internal/ads/zzgu;)V

    .line 58
    :cond_1c
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v21

    if-eqz v21, :cond_1d

    .line 59
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgo;->zzp(Lcom/google/android/gms/internal/ads/zzgu;)V

    :cond_1d
    if-nez v14, :cond_1e

    if-eqz v21, :cond_1f

    .line 60
    :cond_1e
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 61
    :cond_1f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 62
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v14

    if-eqz v14, :cond_20

    .line 63
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 64
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 65
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 66
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 67
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 68
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v13

    .line 69
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    :cond_20
    move/from16 v22, v11

    move/from16 v23, v13

    move/from16 v11, v17

    move/from16 v21, v20

    move/from16 v20, v3

    goto :goto_12

    :cond_21
    move/from16 v23, v13

    move/from16 v11, v17

    move/from16 v21, v20

    move/from16 v22, v21

    :goto_12
    new-instance v3, Lcom/google/android/gms/internal/ads/zzgn;

    move/from16 v17, v8

    move/from16 v14, v16

    move/from16 v13, v18

    move/from16 v16, v1

    move v8, v4

    move/from16 v18, v9

    move v9, v10

    move/from16 v10, v24

    move v4, v2

    invoke-direct/range {v3 .. v23}, Lcom/google/android/gms/internal/ads/zzgn;-><init>(IIIIIIIFIIZZIIIZIIII)V

    return-object v3
.end method

.method public static zzf([BII)Lcom/google/android/gms/internal/ads/zzgl;
    .locals 37

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgu;

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    .line 2
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgo;->zzl(Lcom/google/android/gms/internal/ads/zzgu;)Lcom/google/android/gms/internal/ads/zzgc;

    move-result-object v2

    const/4 v1, 0x4

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v4

    const/4 v5, 0x6

    .line 6
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v6

    add-int/lit8 v7, v6, 0x1

    const/4 v8, 0x3

    .line 7
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v9

    const/16 v10, 0x11

    .line 8
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    const/4 v10, 0x1

    const/4 v11, 0x0

    .line 9
    invoke-static {v0, v10, v9, v11}, Lcom/google/android/gms/internal/ads/zzgo;->zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object v12

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v13

    const/4 v14, 0x0

    if-eq v10, v13, :cond_0

    move v13, v9

    goto :goto_0

    :cond_0
    move v13, v14

    :goto_0
    if-gt v13, v9, :cond_1

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 14
    :cond_1
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v13

    .line 15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v15

    add-int/2addr v15, v10

    .line 16
    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v11

    move/from16 v16, v4

    new-instance v4, Lcom/google/android/gms/internal/ads/zzge;

    move/from16 p1, v5

    new-array v5, v10, [I

    .line 17
    invoke-direct {v4, v11, v5}, Lcom/google/android/gms/internal/ads/zzge;-><init>(Ljava/util/List;[I)V

    const/4 v5, 0x2

    if-lt v7, v5, :cond_2

    if-lt v15, v5, :cond_2

    move v11, v10

    goto :goto_1

    :cond_2
    move v11, v14

    :goto_1
    if-eqz v3, :cond_3

    if-eqz v16, :cond_3

    move v3, v10

    goto :goto_2

    :cond_3
    move v3, v14

    :goto_2
    move/from16 p2, v10

    add-int/lit8 v10, v13, 0x1

    if-eqz v11, :cond_80

    if-eqz v3, :cond_80

    if-ge v10, v7, :cond_4

    goto/16 :goto_56

    .line 18
    :cond_4
    new-array v3, v5, [I

    aput v10, v3, p2

    aput v15, v3, v14

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v11, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    .line 19
    new-array v11, v15, [I

    .line 20
    new-array v5, v15, [I

    .line 21
    aget-object v17, v3, v14

    aput v14, v17, v14

    .line 22
    aput p2, v11, v14

    .line 23
    aput v14, v5, v14

    move/from16 v8, p2

    :goto_3
    if-ge v8, v15, :cond_7

    move/from16 v19, v14

    :goto_4
    if-gt v14, v13, :cond_6

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v20

    if-eqz v20, :cond_5

    .line 25
    aget-object v20, v3, v8

    add-int/lit8 v21, v19, 0x1

    aput v14, v20, v19

    .line 26
    aput v14, v5, v8

    move/from16 v19, v21

    .line 27
    :cond_5
    aput v19, v11, v8

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v8, v8, 0x1

    const/4 v14, 0x0

    goto :goto_3

    .line 28
    :cond_7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v8

    if-eqz v8, :cond_16

    const/16 v8, 0x40

    .line 29
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v8

    if-eqz v8, :cond_8

    .line 31
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 32
    :cond_8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v8

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v8, :cond_16

    .line 33
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    if-eqz v1, :cond_b

    .line 34
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v20

    if-eqz v20, :cond_9

    goto :goto_6

    :cond_9
    const/16 v20, 0x0

    const/16 v21, 0x0

    :cond_a
    const/16 v22, 0x0

    goto :goto_7

    .line 35
    :cond_b
    :goto_6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v20

    .line 36
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v21

    if-nez v20, :cond_c

    if-eqz v21, :cond_a

    .line 37
    :cond_c
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v22

    if-eqz v22, :cond_d

    const/16 v14, 0x13

    .line 38
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_d
    const/16 v14, 0x8

    .line 39
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    if-eqz v22, :cond_e

    const/4 v14, 0x4

    .line 40
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_e
    const/16 v14, 0xf

    .line 41
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :goto_7
    const/4 v14, 0x0

    :goto_8
    if-gt v14, v9, :cond_15

    .line 42
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v23

    if-nez v23, :cond_10

    .line 43
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v23

    if-eqz v23, :cond_f

    goto :goto_9

    .line 45
    :cond_f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v23

    if-eqz v23, :cond_11

    move/from16 v24, v1

    const/4 v1, 0x0

    goto :goto_a

    .line 44
    :cond_10
    :goto_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 46
    :cond_11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v23

    move/from16 v24, v1

    move/from16 v1, v23

    :goto_a
    move-object/from16 v23, v2

    add-int v2, v20, v21

    move-object/from16 v25, v3

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_14

    move/from16 v26, v2

    const/4 v2, 0x0

    :goto_c
    if-gt v2, v1, :cond_13

    .line 47
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 48
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    if-eqz v22, :cond_12

    .line 49
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 50
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 51
    :cond_12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_13
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v26

    goto :goto_b

    :cond_14
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v23

    move/from16 v1, v24

    move-object/from16 v3, v25

    goto :goto_8

    :cond_15
    move/from16 v24, v1

    move-object/from16 v23, v2

    move-object/from16 v25, v3

    add-int/lit8 v1, v24, 0x1

    goto/16 :goto_5

    :cond_16
    move-object/from16 v23, v2

    move-object/from16 v25, v3

    .line 52
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-nez v1, :cond_17

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v2, v23

    .line 53
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_17
    move-object/from16 v2, v23

    .line 54
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzc()V

    const/4 v1, 0x0

    .line 55
    invoke-static {v0, v1, v9, v12}, Lcom/google/android/gms/internal/ads/zzgo;->zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object v3

    .line 56
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    const/16 v8, 0x10

    new-array v14, v8, [Z

    move/from16 v20, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    if-ge v1, v8, :cond_19

    .line 57
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v21

    aput-boolean v21, v14, v1

    if-eqz v21, :cond_18

    add-int/lit8 v2, v2, 0x1

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_19
    if-eqz v2, :cond_7f

    aget-boolean v1, v14, p2

    if-nez v1, :cond_1a

    goto/16 :goto_55

    :cond_1a
    add-int/lit8 v1, v2, 0x1

    .line 59
    new-array v8, v2, [I

    move-object/from16 v22, v4

    move-object/from16 v24, v5

    const/4 v4, 0x0

    :goto_e
    sub-int v5, v2, v20

    if-ge v4, v5, :cond_1b

    const/4 v5, 0x3

    .line 60
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v26

    aput v26, v8, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 61
    :cond_1b
    new-array v1, v1, [I

    if-eqz v20, :cond_1e

    move/from16 v4, p2

    :goto_f
    if-ge v4, v2, :cond_1d

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v4, :cond_1c

    .line 62
    aget v26, v1, v4

    aget v27, v8, v5

    add-int/lit8 v27, v27, 0x1

    add-int v26, v26, v27

    aput v26, v1, v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 63
    :cond_1d
    aput p1, v1, v2

    :cond_1e
    const/4 v4, 0x2

    .line 64
    new-array v5, v4, [I

    aput v2, v5, p2

    const/16 v18, 0x0

    aput v7, v5, v18

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v5}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    .line 65
    new-array v5, v7, [I

    .line 66
    aput v18, v5, v18

    .line 67
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v26

    move-object/from16 v27, v1

    move-object/from16 v28, v4

    move/from16 v1, p2

    :goto_11
    if-ge v1, v7, :cond_23

    if-eqz v26, :cond_1f

    move/from16 v4, p1

    const/16 v29, -0x1

    .line 68
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v30

    aput v30, v5, v1

    goto :goto_12

    :cond_1f
    move/from16 v4, p1

    const/16 v29, -0x1

    .line 69
    aput v1, v5, v1

    :goto_12
    if-nez v20, :cond_21

    const/4 v4, 0x0

    :goto_13
    if-ge v4, v2, :cond_20

    .line 71
    aget-object v29, v28, v1

    aget v30, v8, v4

    move/from16 v31, v1

    add-int/lit8 v1, v30, 0x1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v1

    aput v1, v29, v4

    add-int/lit8 v4, v4, 0x1

    move/from16 v1, v31

    goto :goto_13

    :cond_20
    move/from16 v31, v1

    goto :goto_15

    :cond_21
    move/from16 v31, v1

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v2, :cond_22

    .line 70
    aget-object v4, v28, v31

    aget v30, v5, v31

    add-int/lit8 v32, v1, 0x1

    aget v33, v27, v32

    shl-int v33, p2, v33

    add-int/lit8 v33, v33, -0x1

    and-int v30, v30, v33

    aget v33, v27, v1

    shr-int v30, v30, v33

    aput v30, v4, v1

    move/from16 v1, v32

    goto :goto_14

    :cond_22
    :goto_15
    add-int/lit8 v1, v31, 0x1

    const/16 p1, 0x6

    goto :goto_11

    :cond_23
    const/16 v29, -0x1

    .line 72
    new-array v1, v10, [I

    move/from16 v2, p2

    const/4 v4, 0x0

    :goto_16
    if-ge v4, v7, :cond_2a

    .line 73
    aget v8, v5, v4

    aput v29, v1, v8

    move-object/from16 v26, v1

    const/4 v8, 0x0

    const/16 v20, 0x0

    :goto_17
    const/16 v1, 0x10

    if-ge v8, v1, :cond_26

    .line 74
    aget-boolean v1, v14, v8

    if-eqz v1, :cond_25

    move/from16 v1, p2

    if-ne v8, v1, :cond_24

    .line 75
    aget v8, v5, v4

    aget-object v27, v28, v4

    aget v27, v27, v20

    aput v27, v26, v8

    move v8, v1

    :cond_24
    add-int/lit8 v20, v20, 0x1

    goto :goto_18

    :cond_25
    move/from16 v1, p2

    :goto_18
    add-int/2addr v8, v1

    move/from16 p2, v1

    goto :goto_17

    :cond_26
    if-lez v4, :cond_29

    const/4 v1, 0x0

    :goto_19
    if-ge v1, v4, :cond_28

    .line 76
    aget v8, v5, v4

    aget v8, v26, v8

    aget v20, v5, v1

    move/from16 v27, v1

    aget v1, v26, v20

    if-ne v8, v1, :cond_27

    goto :goto_1a

    :cond_27
    add-int/lit8 v1, v27, 0x1

    goto :goto_19

    :cond_28
    add-int/lit8 v2, v2, 0x1

    :cond_29
    :goto_1a
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v1, v26

    const/16 p2, 0x1

    goto :goto_16

    :cond_2a
    move-object/from16 v26, v1

    const/4 v1, 0x4

    .line 77
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v4

    const/4 v1, 0x2

    if-lt v2, v1, :cond_7e

    if-nez v4, :cond_2b

    goto/16 :goto_54

    .line 79
    :cond_2b
    new-array v1, v2, [I

    const/4 v8, 0x0

    :goto_1b
    if-ge v8, v2, :cond_2c

    .line 80
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v14

    aput v14, v1, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1b

    .line 81
    :cond_2c
    new-array v4, v10, [I

    const/4 v8, 0x0

    :goto_1c
    if-ge v8, v7, :cond_2d

    .line 82
    aget v14, v5, v8

    invoke-static {v14, v13}, Ljava/lang/Math;->min(II)I

    move-result v14

    aput v8, v4, v14

    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    :cond_2d
    new-instance v8, Lcom/google/android/gms/internal/ads/zzgvj;

    .line 83
    invoke-direct {v8}, Lcom/google/android/gms/internal/ads/zzgvj;-><init>()V

    const/4 v14, 0x0

    :goto_1d
    if-gt v14, v13, :cond_2f

    move-object/from16 v20, v1

    .line 84
    aget v1, v26, v14

    move/from16 p1, v2

    add-int/lit8 v2, p1, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ltz v1, :cond_2e

    .line 85
    aget v1, v20, v1

    goto :goto_1e

    :cond_2e
    move/from16 v1, v29

    :goto_1e
    new-instance v2, Lcom/google/android/gms/internal/ads/zzgb;

    move-object/from16 v27, v4

    .line 86
    aget v4, v27, v14

    invoke-direct {v2, v4, v1}, Lcom/google/android/gms/internal/ads/zzgb;-><init>(II)V

    invoke-virtual {v8, v2}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    add-int/lit8 v14, v14, 0x1

    move/from16 v2, p1

    move-object/from16 v1, v20

    move-object/from16 v4, v27

    goto :goto_1d

    .line 87
    :cond_2f
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v1

    const/4 v2, 0x0

    .line 88
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzgb;

    iget v2, v4, Lcom/google/android/gms/internal/ads/zzgb;->zzb:I

    move/from16 v4, v29

    if-ne v2, v4, :cond_30

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v4, v22

    move-object/from16 v2, v23

    .line 227
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_30
    move-object/from16 v4, v22

    const/4 v8, 0x1

    :goto_1f
    move-object/from16 v2, v23

    if-gt v8, v13, :cond_32

    .line 89
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/ads/zzgb;

    iget v14, v14, Lcom/google/android/gms/internal/ads/zzgb;->zzb:I

    move-object/from16 v23, v2

    const/4 v2, -0x1

    if-eq v14, v2, :cond_31

    goto :goto_20

    :cond_31
    add-int/lit8 v8, v8, 0x1

    goto :goto_1f

    :cond_32
    move-object/from16 v23, v2

    const/4 v2, -0x1

    move v8, v2

    :goto_20
    if-ne v8, v2, :cond_33

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v2, v23

    .line 90
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_33
    move-object/from16 v2, v23

    const/4 v13, 0x2

    .line 91
    new-array v14, v13, [I

    const/16 v20, 0x1

    aput v7, v14, v20

    const/16 v18, 0x0

    aput v7, v14, v18

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [[Z

    const/4 v14, 0x2

    .line 92
    new-array v2, v14, [I

    aput v7, v2, v20

    aput v7, v2, v18

    sget-object v14, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v14, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[Z

    const/4 v14, 0x1

    :goto_21
    if-ge v14, v7, :cond_35

    move-object/from16 p1, v2

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v14, :cond_34

    .line 93
    aget-object v20, v13, v14

    aget-object v22, p1, v14

    .line 94
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v26

    aput-boolean v26, v22, v2

    aput-boolean v26, v20, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_34
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p1

    goto :goto_21

    :cond_35
    move-object/from16 p1, v2

    const/4 v2, 0x1

    :goto_23
    if-ge v2, v7, :cond_39

    const/4 v14, 0x0

    :goto_24
    if-ge v14, v6, :cond_38

    move-object/from16 v22, v4

    const/4 v4, 0x0

    :goto_25
    if-ge v4, v2, :cond_37

    .line 95
    aget-object v20, p1, v2

    aget-boolean v26, v20, v4

    if-eqz v26, :cond_36

    aget-object v26, p1, v4

    aget-boolean v26, v26, v14

    if-eqz v26, :cond_36

    const/16 v26, 0x1

    .line 96
    aput-boolean v26, v20, v14

    goto :goto_26

    :cond_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_37
    :goto_26
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v4, v22

    goto :goto_24

    :cond_38
    move-object/from16 v22, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_39
    move-object/from16 v22, v4

    .line 97
    new-array v2, v10, [I

    const/4 v4, 0x0

    :goto_27
    if-ge v4, v7, :cond_3b

    const/4 v14, 0x0

    const/16 v20, 0x0

    :goto_28
    if-ge v14, v4, :cond_3a

    .line 98
    aget-object v26, v13, v4

    aget-boolean v26, v26, v14

    add-int v20, v20, v26

    add-int/lit8 v14, v14, 0x1

    goto :goto_28

    .line 99
    :cond_3a
    aget v14, v5, v4

    aput v20, v2, v14

    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    :cond_3b
    const/4 v4, 0x0

    const/4 v14, 0x0

    :goto_29
    if-ge v4, v7, :cond_3d

    .line 100
    aget v20, v5, v4

    aget v20, v2, v20

    if-nez v20, :cond_3c

    add-int/lit8 v14, v14, 0x1

    :cond_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    :cond_3d
    const/4 v4, 0x1

    if-le v14, v4, :cond_3e

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v4, v22

    move-object/from16 v2, v23

    .line 101
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_3e
    move-object/from16 v4, v22

    .line 102
    new-array v14, v7, [I

    move-object/from16 v20, v2

    .line 103
    new-array v2, v15, [I

    .line 104
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v22

    if-eqz v22, :cond_3f

    move-object/from16 v22, v2

    const/4 v2, 0x0

    :goto_2a
    if-ge v2, v7, :cond_40

    move/from16 v26, v2

    const/4 v2, 0x3

    .line 105
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v27

    aput v27, v14, v26

    add-int/lit8 v2, v26, 0x1

    goto :goto_2a

    :cond_3f
    move-object/from16 v22, v2

    const/4 v2, 0x0

    .line 106
    invoke-static {v14, v2, v7, v9}, Ljava/util/Arrays;->fill([IIII)V

    :cond_40
    const/4 v2, 0x0

    :goto_2b
    if-ge v2, v15, :cond_42

    move/from16 v26, v2

    move-object/from16 v27, v4

    move-object/from16 v28, v5

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 107
    :goto_2c
    aget v5, v11, v26

    if-ge v2, v5, :cond_41

    .line 108
    aget-object v5, v25, v26

    aget v5, v5, v2

    .line 109
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzgb;

    iget v5, v5, Lcom/google/android/gms/internal/ads/zzgb;->zza:I

    aget v5, v14, v5

    .line 110
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_41
    add-int/lit8 v4, v4, 0x1

    .line 111
    aput v4, v22, v26

    add-int/lit8 v2, v26, 0x1

    move-object/from16 v4, v27

    move-object/from16 v5, v28

    goto :goto_2b

    :cond_42
    move-object/from16 v27, v4

    move-object/from16 v28, v5

    .line 112
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v2

    if-eqz v2, :cond_45

    const/4 v2, 0x0

    :goto_2d
    if-ge v2, v6, :cond_45

    add-int/lit8 v4, v2, 0x1

    move v5, v4

    :goto_2e
    if-ge v5, v7, :cond_44

    .line 113
    aget-object v14, v13, v5

    aget-boolean v14, v14, v2

    if-eqz v14, :cond_43

    const/4 v14, 0x3

    .line 114
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_43
    add-int/lit8 v5, v5, 0x1

    goto :goto_2e

    :cond_44
    move v2, v4

    goto :goto_2d

    .line 115
    :cond_45
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 116
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    new-instance v5, Lcom/google/android/gms/internal/ads/zzgvj;

    .line 117
    invoke-direct {v5}, Lcom/google/android/gms/internal/ads/zzgvj;-><init>()V

    .line 118
    invoke-virtual {v5, v12}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    if-le v2, v4, :cond_46

    .line 119
    invoke-virtual {v5, v3}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    const/4 v4, 0x2

    :goto_2f
    if-ge v4, v2, :cond_46

    .line 120
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v6

    .line 121
    invoke-static {v0, v6, v9, v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object v3

    .line 122
    invoke-virtual {v5, v3}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    add-int/lit8 v4, v4, 0x1

    goto :goto_2f

    .line 123
    :cond_46
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v3

    .line 124
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v4

    add-int/2addr v4, v15

    if-le v4, v15, :cond_47

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v2, v23

    move-object/from16 v4, v27

    .line 125
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_47
    const/4 v14, 0x2

    .line 126
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v5

    .line 127
    new-array v6, v14, [I

    const/16 v26, 0x1

    aput v10, v6, v26

    const/4 v9, 0x0

    aput v4, v6, v9

    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[Z

    .line 128
    new-array v12, v4, [I

    .line 129
    new-array v14, v4, [I

    move/from16 v18, v9

    :goto_30
    if-ge v9, v15, :cond_4c

    .line 130
    aput v18, v12, v9

    move-object/from16 v26, v6

    .line 131
    aget v6, v24, v9

    aput v6, v14, v9

    if-nez v5, :cond_48

    .line 132
    aget-object v6, v26, v9

    move/from16 v29, v9

    aget v9, v11, v29

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    move/from16 v11, v18

    const/4 v12, 0x1

    invoke-static {v6, v11, v9, v12}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 133
    aget v6, v30, v29

    aput v6, v31, v29

    :goto_31
    const/16 v18, 0x0

    goto :goto_34

    :cond_48
    move/from16 v29, v9

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    const/4 v12, 0x1

    if-ne v5, v12, :cond_4b

    const/4 v9, 0x0

    .line 134
    :goto_32
    aget v11, v30, v29

    if-ge v9, v11, :cond_4a

    .line 135
    aget-object v11, v26, v29

    aget-object v12, v25, v29

    aget v12, v12, v9

    if-ne v12, v6, :cond_49

    const/4 v12, 0x1

    goto :goto_33

    :cond_49
    const/4 v12, 0x0

    :goto_33
    aput-boolean v12, v11, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_32

    :cond_4a
    const/4 v12, 0x1

    .line 136
    aput v12, v31, v29

    goto :goto_31

    :cond_4b
    const/16 v18, 0x0

    .line 137
    aget-object v6, v26, v18

    aput-boolean v12, v6, v18

    .line 138
    aput v12, v31, v18

    :goto_34
    add-int/lit8 v9, v29, 0x1

    move-object/from16 v6, v26

    move-object/from16 v11, v30

    move-object/from16 v12, v31

    goto :goto_30

    :cond_4c
    move-object/from16 v26, v6

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    const/4 v12, 0x1

    .line 139
    new-array v6, v10, [I

    const/4 v9, 0x2

    .line 140
    new-array v11, v9, [I

    aput v10, v11, v12

    aput v4, v11, v18

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [[Z

    const/4 v11, 0x1

    const/4 v12, 0x0

    :goto_35
    if-ge v11, v4, :cond_5a

    move/from16 v24, v5

    if-ne v5, v9, :cond_4e

    const/4 v9, 0x0

    .line 141
    :goto_36
    aget v5, v30, v11

    if-ge v9, v5, :cond_4e

    .line 142
    aget-object v5, v26, v11

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v29

    aput-boolean v29, v5, v9

    .line 143
    aget v5, v31, v11

    aget-object v29, v26, v11

    aget-boolean v29, v29, v9

    add-int v5, v5, v29

    aput v5, v31, v11

    if-eqz v29, :cond_4d

    .line 145
    aget-object v5, v25, v11

    aget v5, v5, v9

    aput v5, v14, v11

    :cond_4d
    add-int/lit8 v9, v9, 0x1

    goto :goto_36

    :cond_4e
    if-nez v12, :cond_52

    .line 146
    aget-object v5, v25, v11

    const/16 v18, 0x0

    aget v5, v5, v18

    if-nez v5, :cond_51

    aget-object v5, v26, v11

    aget-boolean v5, v5, v18

    if-eqz v5, :cond_51

    move/from16 v9, v18

    const/4 v5, 0x1

    .line 147
    :goto_37
    aget v12, v30, v11

    if-ge v5, v12, :cond_50

    .line 148
    aget-object v12, v25, v11

    aget v12, v12, v5

    if-ne v12, v8, :cond_4f

    aget-object v12, v26, v11

    aget-boolean v12, v12, v8

    if-eqz v12, :cond_4f

    move v9, v11

    :cond_4f
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    :cond_50
    move v12, v9

    goto :goto_38

    :cond_51
    move/from16 v12, v18

    goto :goto_38

    :cond_52
    const/16 v18, 0x0

    :goto_38
    move/from16 v5, v18

    .line 149
    :goto_39
    aget v9, v30, v11

    if-ge v5, v9, :cond_58

    const/4 v9, 0x1

    if-le v2, v9, :cond_56

    .line 150
    aget-object v9, v10, v11

    aget-object v29, v26, v11

    aget-boolean v29, v29, v5

    aput-boolean v29, v9, v5

    move/from16 v29, v8

    int-to-double v8, v2

    move/from16 v32, v2

    sget-object v2, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 151
    invoke-static {v8, v9, v2}, Lcom/google/android/gms/internal/ads/zzgyw;->zzc(DLjava/math/RoundingMode;)I

    move-result v2

    .line 152
    aget-object v8, v10, v11

    aget-boolean v8, v8, v5

    if-nez v8, :cond_54

    .line 153
    aget-object v8, v25, v11

    aget v8, v8, v5

    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzgb;

    iget v8, v8, Lcom/google/android/gms/internal/ads/zzgb;->zza:I

    move/from16 v9, v18

    :goto_3a
    if-ge v9, v5, :cond_54

    .line 154
    aget-object v33, v25, v11

    move/from16 v34, v5

    aget v5, v33, v9

    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzgb;

    iget v5, v5, Lcom/google/android/gms/internal/ads/zzgb;->zza:I

    .line 155
    aget-object v33, p1, v8

    aget-boolean v5, v33, v5

    if-eqz v5, :cond_53

    .line 156
    aget-object v5, v10, v11

    const/4 v9, 0x1

    aput-boolean v9, v5, v34

    goto :goto_3b

    :cond_53
    add-int/lit8 v9, v9, 0x1

    move/from16 v5, v34

    goto :goto_3a

    :cond_54
    move/from16 v34, v5

    .line 157
    :goto_3b
    aget-object v5, v10, v11

    aget-boolean v5, v5, v34

    if-eqz v5, :cond_57

    if-lez v12, :cond_55

    if-ne v11, v12, :cond_55

    .line 159
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    aput v2, v6, v34

    goto :goto_3c

    .line 158
    :cond_55
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    goto :goto_3c

    :cond_56
    move/from16 v32, v2

    move/from16 v34, v5

    move/from16 v29, v8

    :cond_57
    :goto_3c
    add-int/lit8 v5, v34, 0x1

    move/from16 v8, v29

    move/from16 v2, v32

    goto :goto_39

    :cond_58
    move/from16 v32, v2

    move/from16 v29, v8

    .line 160
    aget v2, v31, v11

    const/4 v9, 0x1

    if-ne v2, v9, :cond_59

    aget v2, v14, v11

    aget v2, v20, v2

    if-lez v2, :cond_59

    .line 161
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    :cond_59
    add-int/lit8 v11, v11, 0x1

    move/from16 v5, v24

    move/from16 v8, v29

    move/from16 v2, v32

    const/4 v9, 0x2

    goto/16 :goto_35

    :cond_5a
    const/16 v18, 0x0

    if-nez v12, :cond_5b

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object/from16 v2, v23

    move-object/from16 v4, v27

    .line 226
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_5b
    move-object/from16 v2, v23

    .line 162
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v5

    add-int/lit8 v8, v5, 0x1

    .line 163
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzgvm;->zzv(I)Lcom/google/android/gms/internal/ads/zzgvj;

    move-result-object v9

    .line 164
    new-array v11, v7, [I

    move/from16 v12, v18

    :goto_3d
    if-ge v12, v8, :cond_5f

    move-object/from16 p1, v1

    const/16 v14, 0x10

    .line 165
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v1

    move-object/from16 v23, v2

    .line 166
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    .line 167
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v21

    if-eqz v21, :cond_5d

    move-object/from16 v24, v10

    const/4 v14, 0x2

    .line 168
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v10

    const/4 v14, 0x3

    if-ne v10, v14, :cond_5c

    .line 169
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    :cond_5c
    const/4 v14, 0x4

    .line 170
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v25

    .line 171
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v26

    move/from16 v33, v25

    move/from16 v34, v26

    goto :goto_3e

    :cond_5d
    move-object/from16 v24, v10

    move/from16 v10, v18

    move/from16 v33, v10

    move/from16 v34, v33

    .line 172
    :goto_3e
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v14

    if-eqz v14, :cond_5e

    .line 173
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v14

    move/from16 v25, v12

    .line 174
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v12

    move-object/from16 v26, v13

    .line 175
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v13

    move-object/from16 v27, v3

    .line 176
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v3

    invoke-static {v1, v10, v14, v12}, Lcom/google/android/gms/internal/ads/zzgo;->zzn(IIII)I

    move-result v1

    invoke-static {v2, v10, v13, v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzo(IIII)I

    move-result v2

    goto :goto_3f

    :cond_5e
    move-object/from16 v27, v3

    move/from16 v25, v12

    move-object/from16 v26, v13

    :goto_3f
    move/from16 v35, v1

    move/from16 v36, v2

    new-instance v31, Lcom/google/android/gms/internal/ads/zzgf;

    move/from16 v32, v10

    invoke-direct/range {v31 .. v36}, Lcom/google/android/gms/internal/ads/zzgf;-><init>(IIIII)V

    move-object/from16 v1, v31

    .line 177
    invoke-virtual {v9, v1}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    add-int/lit8 v12, v25, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v23

    move-object/from16 v10, v24

    move-object/from16 v13, v26

    move-object/from16 v3, v27

    goto/16 :goto_3d

    :cond_5f
    move-object/from16 p1, v1

    move-object/from16 v23, v2

    move-object/from16 v27, v3

    move-object/from16 v24, v10

    move-object/from16 v26, v13

    const/4 v12, 0x1

    if-le v8, v12, :cond_60

    .line 178
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_60

    int-to-double v1, v8

    sget-object v3, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    .line 180
    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzgyw;->zzc(DLjava/math/RoundingMode;)I

    move-result v1

    const/4 v2, 0x1

    :goto_40
    if-ge v2, v7, :cond_61

    .line 181
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v3

    aput v3, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    :cond_60
    const/4 v1, 0x1

    :goto_41
    if-ge v1, v7, :cond_61

    .line 179
    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v11, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 181
    :cond_61
    new-instance v5, Lcom/google/android/gms/internal/ads/zzgg;

    .line 182
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v1

    invoke-direct {v5, v1, v11}, Lcom/google/android/gms/internal/ads/zzgg;-><init>(Ljava/util/List;[I)V

    const/4 v14, 0x2

    .line 183
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    const/4 v1, 0x1

    :goto_42
    if-ge v1, v7, :cond_63

    .line 184
    aget v2, v28, v1

    aget v2, v20, v2

    if-nez v2, :cond_62

    .line 185
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    :cond_62
    add-int/lit8 v1, v1, 0x1

    goto :goto_42

    :cond_63
    const/4 v1, 0x1

    :goto_43
    if-ge v1, v4, :cond_6a

    .line 186
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v2

    move/from16 v3, v18

    .line 187
    :goto_44
    aget v8, v22, v1

    if-ge v3, v8, :cond_69

    if-lez v3, :cond_64

    if-eqz v2, :cond_64

    .line 188
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v8

    goto :goto_45

    :cond_64
    if-nez v3, :cond_65

    const/4 v8, 0x1

    goto :goto_45

    :cond_65
    move/from16 v8, v18

    :goto_45
    if-eqz v8, :cond_68

    move/from16 v8, v18

    .line 189
    :goto_46
    aget v9, v30, v1

    if-ge v8, v9, :cond_67

    .line 190
    aget-object v9, v24, v1

    aget-boolean v9, v9, v8

    if-eqz v9, :cond_66

    .line 191
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    :cond_66
    add-int/lit8 v8, v8, 0x1

    goto :goto_46

    .line 192
    :cond_67
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 193
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    :cond_68
    add-int/lit8 v3, v3, 0x1

    goto :goto_44

    :cond_69
    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    .line 194
    :cond_6a
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v1

    const/16 v16, 0x2

    add-int/lit8 v1, v1, 0x2

    .line 195
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 198
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    goto :goto_49

    :cond_6b
    const/4 v2, 0x1

    :goto_47
    if-ge v2, v7, :cond_6e

    move/from16 v3, v18

    :goto_48
    if-ge v3, v2, :cond_6d

    .line 196
    aget-object v4, v26, v2

    aget-boolean v4, v4, v3

    if-eqz v4, :cond_6c

    .line 197
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_6c
    add-int/lit8 v3, v3, 0x1

    goto :goto_48

    :cond_6d
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 199
    :cond_6e
    :goto_49
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v1

    const/4 v2, 0x1

    :goto_4a
    if-gt v2, v1, :cond_6f

    const/16 v14, 0x8

    .line 200
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    .line 201
    :cond_6f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 202
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzc()V

    .line 203
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-nez v1, :cond_70

    .line 204
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_71

    .line 205
    :cond_70
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 206
    :cond_71
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    .line 207
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v2

    if-nez v1, :cond_72

    if-eqz v2, :cond_78

    :cond_72
    move/from16 v3, v18

    :goto_4b
    if-ge v3, v15, :cond_78

    move/from16 v4, v18

    .line 208
    :goto_4c
    aget v8, v22, v3

    if-ge v4, v8, :cond_77

    if-eqz v1, :cond_73

    .line 209
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v8

    goto :goto_4d

    :cond_73
    move/from16 v8, v18

    :goto_4d
    if-eqz v2, :cond_74

    .line 210
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v9

    goto :goto_4e

    :cond_74
    move/from16 v9, v18

    :goto_4e
    if-eqz v8, :cond_75

    const/16 v8, 0x20

    .line 211
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_75
    if-eqz v9, :cond_76

    const/16 v8, 0x12

    .line 212
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_76
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    :cond_77
    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    .line 213
    :cond_78
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_79

    const/4 v14, 0x4

    .line 214
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    const/4 v9, 0x1

    add-int/2addr v2, v9

    goto :goto_4f

    :cond_79
    const/4 v9, 0x1

    move v2, v7

    .line 215
    :goto_4f
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzgvm;->zzv(I)Lcom/google/android/gms/internal/ads/zzgvj;

    move-result-object v3

    .line 216
    new-array v4, v7, [I

    move/from16 v8, v18

    :goto_50
    if-ge v8, v2, :cond_7b

    const/4 v14, 0x3

    .line 217
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 218
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v10

    if-eq v9, v10, :cond_7a

    move/from16 v9, v16

    goto :goto_51

    :cond_7a
    const/4 v9, 0x1

    :goto_51
    const/16 v10, 0x8

    .line 219
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v11

    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v11

    .line 220
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v12

    invoke-static {v12}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v12

    .line 221
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    new-instance v13, Lcom/google/android/gms/internal/ads/zzgj;

    invoke-direct {v13, v11, v9, v12}, Lcom/google/android/gms/internal/ads/zzgj;-><init>(III)V

    .line 222
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x1

    goto :goto_50

    :cond_7b
    if-eqz v1, :cond_7c

    const/4 v9, 0x1

    if-le v2, v9, :cond_7c

    move/from16 v14, v18

    :goto_52
    if-ge v14, v7, :cond_7c

    const/4 v1, 0x4

    .line 223
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    aput v2, v4, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_52

    :cond_7c
    new-instance v11, Lcom/google/android/gms/internal/ads/zzgk;

    .line 224
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    invoke-direct {v11, v0, v4}, Lcom/google/android/gms/internal/ads/zzgk;-><init>(Ljava/util/List;[I)V

    goto :goto_53

    :cond_7d
    const/4 v11, 0x0

    :goto_53
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    new-instance v4, Lcom/google/android/gms/internal/ads/zzge;

    move-object/from16 v0, v27

    .line 225
    invoke-direct {v4, v0, v6}, Lcom/google/android/gms/internal/ads/zzge;-><init>(Ljava/util/List;[I)V

    move-object/from16 v3, p1

    move-object v6, v11

    move-object/from16 v2, v23

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_7e
    :goto_54
    move-object/from16 v4, v22

    move-object/from16 v2, v23

    .line 77
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 78
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    :cond_7f
    :goto_55
    move-object/from16 v2, v23

    .line 57
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 58
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1

    .line 17
    :cond_80
    :goto_56
    new-instance v1, Lcom/google/android/gms/internal/ads/zzgl;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    .line 228
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzgl;-><init>(Lcom/google/android/gms/internal/ads/zzgc;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzge;Lcom/google/android/gms/internal/ads/zzgg;Lcom/google/android/gms/internal/ads/zzgk;)V

    return-object v1
.end method

.method public static zzg([BIILcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzgi;
    .locals 36

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 1
    new-instance v4, Lcom/google/android/gms/internal/ads/zzgu;

    invoke-direct {v4, v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    .line 2
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzgo;->zzl(Lcom/google/android/gms/internal/ads/zzgu;)Lcom/google/android/gms/internal/ads/zzgc;

    move-result-object v6

    new-instance v4, Lcom/google/android/gms/internal/ads/zzgu;

    const/4 v5, 0x2

    add-int/2addr v1, v5

    .line 3
    invoke-direct {v4, v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    const/4 v0, 0x4

    .line 4
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    const/4 v1, 0x3

    .line 5
    invoke-virtual {v4, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    iget v7, v6, Lcom/google/android/gms/internal/ads/zzgc;->zzb:I

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    const/4 v10, 0x7

    if-ne v2, v10, :cond_0

    move v2, v10

    move v10, v8

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    const/4 v11, -0x1

    if-eqz v3, :cond_1

    iget-object v12, v3, Lcom/google/android/gms/internal/ads/zzgl;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 6
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzgvm;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_1

    .line 7
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v13

    add-int/2addr v13, v11

    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 8
    invoke-virtual {v12, v7}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/gms/internal/ads/zzgb;

    iget v7, v7, Lcom/google/android/gms/internal/ads/zzgb;->zza:I

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    const/4 v12, 0x0

    if-nez v10, :cond_2

    .line 9
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 10
    invoke-static {v4, v8, v2, v12}, Lcom/google/android/gms/internal/ads/zzgo;->zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object v12

    goto :goto_2

    :cond_2
    if-eqz v3, :cond_3

    .line 35
    iget-object v13, v3, Lcom/google/android/gms/internal/ads/zzgl;->zzb:Lcom/google/android/gms/internal/ads/zzge;

    iget-object v14, v13, Lcom/google/android/gms/internal/ads/zzge;->zzb:[I

    .line 11
    aget v14, v14, v7

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzge;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 12
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v15

    if-le v15, v14, :cond_3

    .line 13
    invoke-virtual {v13, v14}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzgd;

    .line 14
    :cond_3
    :goto_2
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v13

    const/16 v14, 0x8

    if-eqz v10, :cond_7

    .line 15
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v15

    if-eqz v15, :cond_4

    .line 16
    invoke-virtual {v4, v14}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v15

    goto :goto_3

    :cond_4
    move v15, v11

    :goto_3
    if-eqz v3, :cond_6

    iget-object v9, v3, Lcom/google/android/gms/internal/ads/zzgl;->zzc:Lcom/google/android/gms/internal/ads/zzgg;

    if-eqz v9, :cond_6

    if-ne v15, v11, :cond_5

    iget-object v15, v9, Lcom/google/android/gms/internal/ads/zzgg;->zzb:[I

    .line 17
    aget v15, v15, v7

    :cond_5
    if-eq v15, v11, :cond_6

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzgg;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 18
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v11

    if-le v11, v15, :cond_6

    .line 19
    invoke-virtual {v9, v15}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/android/gms/internal/ads/zzgf;

    .line 20
    iget v11, v9, Lcom/google/android/gms/internal/ads/zzgf;->zza:I

    .line 21
    iget v15, v9, Lcom/google/android/gms/internal/ads/zzgf;->zzd:I

    .line 22
    iget v14, v9, Lcom/google/android/gms/internal/ads/zzgf;->zze:I

    .line 23
    iget v5, v9, Lcom/google/android/gms/internal/ads/zzgf;->zzb:I

    .line 24
    iget v9, v9, Lcom/google/android/gms/internal/ads/zzgf;->zzc:I

    move v0, v11

    move v11, v9

    move v9, v0

    move v0, v14

    move v1, v15

    goto :goto_6

    :cond_6
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    goto :goto_6

    .line 25
    :cond_7
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v11

    if-ne v11, v1, :cond_8

    .line 26
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    move v5, v1

    goto :goto_4

    :cond_8
    move v5, v11

    .line 27
    :goto_4
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v15

    .line 28
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v14

    .line 29
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 30
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v9

    .line 31
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v1

    .line 32
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    .line 33
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v8

    invoke-static {v15, v5, v9, v1}, Lcom/google/android/gms/internal/ads/zzgo;->zzn(IIII)I

    move-result v1

    invoke-static {v14, v5, v0, v8}, Lcom/google/android/gms/internal/ads/zzgo;->zzo(IIII)I

    move-result v0

    goto :goto_5

    :cond_9
    move v0, v14

    move v1, v15

    .line 34
    :goto_5
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v5

    .line 35
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v9

    move/from16 v35, v14

    move v14, v0

    move/from16 v0, v35

    move/from16 v35, v15

    move v15, v1

    move/from16 v1, v35

    move/from16 v35, v11

    move v11, v9

    move/from16 v9, v35

    .line 36
    :goto_6
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v8

    if-nez v10, :cond_b

    move/from16 v20, v0

    .line 37
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v0

    move/from16 v21, v1

    const/4 v1, 0x1

    if-eq v1, v0, :cond_a

    move v0, v2

    goto :goto_7

    :cond_a
    const/4 v0, 0x0

    :goto_7
    const/4 v1, -0x1

    :goto_8
    if-gt v0, v2, :cond_c

    .line 38
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move/from16 v22, v0

    .line 39
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 40
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    add-int/lit8 v0, v22, 0x1

    goto :goto_8

    :cond_b
    move/from16 v20, v0

    move/from16 v21, v1

    const/4 v1, -0x1

    .line 41
    :cond_c
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 42
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 43
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 44
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 45
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 46
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 47
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x6

    if-eqz v10, :cond_d

    .line 48
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v10

    if-eqz v10, :cond_d

    .line 49
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    goto :goto_e

    .line 50
    :cond_d
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v10

    if-eqz v10, :cond_13

    const/4 v0, 0x4

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v0, :cond_13

    move/from16 v22, v0

    move/from16 v18, v1

    const/4 v0, 0x0

    :goto_a
    const/4 v1, 0x6

    if-ge v0, v1, :cond_12

    .line 51
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v23

    if-nez v23, :cond_f

    .line 52
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move/from16 v23, v0

    :cond_e
    const/4 v0, 0x3

    goto :goto_c

    :cond_f
    add-int v23, v10, v10

    add-int/lit8 v23, v23, 0x4

    const/16 v19, 0x1

    shl-int v1, v19, v23

    move/from16 v23, v0

    const/16 v0, 0x40

    .line 53
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    move/from16 v1, v19

    if-le v10, v1, :cond_10

    .line 54
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzh()I

    :cond_10
    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_e

    .line 55
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzh()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :goto_c
    if-ne v10, v0, :cond_11

    const/4 v0, 0x3

    goto :goto_d

    :cond_11
    const/4 v0, 0x1

    :goto_d
    add-int v0, v23, v0

    goto :goto_a

    :cond_12
    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v18

    move/from16 v0, v22

    goto :goto_9

    :cond_13
    :goto_e
    move/from16 v18, v1

    const/4 v0, 0x2

    .line 56
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 57
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v0

    if-eqz v0, :cond_14

    const/16 v0, 0x8

    .line 58
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 59
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 60
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 61
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 62
    :cond_14
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    const/4 v1, 0x0

    new-array v10, v1, [I

    move/from16 v22, v2

    new-array v2, v1, [I

    move-object/from16 v23, v2

    move/from16 v24, v5

    const/4 v2, -0x1

    const/4 v5, -0x1

    :goto_f
    if-ge v1, v0, :cond_26

    if-eqz v1, :cond_21

    .line 63
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v25

    if-eqz v25, :cond_21

    move/from16 v25, v0

    add-int v0, v2, v5

    .line 64
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v26

    .line 65
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v27

    const/16 v19, 0x1

    add-int/lit8 v27, v27, 0x1

    add-int v26, v26, v26

    rsub-int/lit8 v26, v26, 0x1

    move/from16 v28, v1

    add-int/lit8 v1, v0, 0x1

    move-object/from16 v29, v6

    .line 66
    new-array v6, v1, [Z

    move-object/from16 v30, v6

    const/4 v6, 0x0

    :goto_10
    if-gt v6, v0, :cond_16

    .line 67
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v31

    if-nez v31, :cond_15

    .line 68
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v31

    aput-boolean v31, v30, v6

    goto :goto_11

    .line 69
    :cond_15
    aput-boolean v19, v30, v6

    :goto_11
    add-int/lit8 v6, v6, 0x1

    const/16 v19, 0x1

    goto :goto_10

    :cond_16
    add-int/lit8 v6, v5, -0x1

    move/from16 v31, v0

    .line 70
    new-array v0, v1, [I

    .line 71
    new-array v1, v1, [I

    const/16 v32, 0x0

    :goto_12
    mul-int v33, v26, v27

    if-ltz v6, :cond_18

    .line 72
    aget v34, v23, v6

    add-int v34, v34, v33

    if-gez v34, :cond_17

    add-int v33, v2, v6

    .line 73
    aget-boolean v33, v30, v33

    if-eqz v33, :cond_17

    add-int/lit8 v33, v32, 0x1

    .line 74
    aput v34, v0, v32

    move/from16 v32, v33

    :cond_17
    add-int/lit8 v6, v6, -0x1

    goto :goto_12

    :cond_18
    if-gez v33, :cond_19

    .line 75
    aget-boolean v6, v30, v31

    if-eqz v6, :cond_19

    add-int/lit8 v6, v32, 0x1

    .line 76
    aput v33, v0, v32

    move/from16 v32, v6

    :cond_19
    move/from16 v26, v7

    move/from16 v6, v32

    const/4 v7, 0x0

    :goto_13
    if-ge v7, v2, :cond_1b

    .line 77
    aget v27, v10, v7

    add-int v27, v27, v33

    if-gez v27, :cond_1a

    .line 78
    aget-boolean v32, v30, v7

    if-eqz v32, :cond_1a

    add-int/lit8 v32, v6, 0x1

    .line 79
    aput v27, v0, v6

    move/from16 v6, v32

    :cond_1a
    add-int/lit8 v7, v7, 0x1

    goto :goto_13

    .line 80
    :cond_1b
    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    add-int/lit8 v7, v2, -0x1

    const/16 v27, 0x0

    :goto_14
    if-ltz v7, :cond_1d

    .line 81
    aget v32, v10, v7

    add-int v32, v32, v33

    if-lez v32, :cond_1c

    .line 82
    aget-boolean v34, v30, v7

    if-eqz v34, :cond_1c

    add-int/lit8 v34, v27, 0x1

    .line 83
    aput v32, v1, v27

    move/from16 v27, v34

    :cond_1c
    add-int/lit8 v7, v7, -0x1

    goto :goto_14

    :cond_1d
    if-lez v33, :cond_1e

    .line 84
    aget-boolean v7, v30, v31

    if-eqz v7, :cond_1e

    add-int/lit8 v7, v27, 0x1

    .line 85
    aput v33, v1, v27

    move/from16 v27, v7

    :cond_1e
    move/from16 v7, v27

    const/4 v10, 0x0

    :goto_15
    if-ge v10, v5, :cond_20

    .line 86
    aget v27, v23, v10

    add-int v27, v27, v33

    if-lez v27, :cond_1f

    add-int v31, v2, v10

    .line 87
    aget-boolean v31, v30, v31

    if-eqz v31, :cond_1f

    add-int/lit8 v31, v7, 0x1

    .line 88
    aput v27, v1, v7

    move/from16 v7, v31

    :cond_1f
    add-int/lit8 v10, v10, 0x1

    goto :goto_15

    .line 89
    :cond_20
    invoke-static {v1, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    move-object v10, v0

    move-object/from16 v23, v1

    move v2, v6

    move v5, v7

    goto :goto_1a

    :cond_21
    move/from16 v25, v0

    move/from16 v28, v1

    move-object/from16 v29, v6

    move/from16 v26, v7

    .line 90
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    .line 91
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v1

    .line 92
    new-array v2, v0, [I

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v0, :cond_23

    if-lez v5, :cond_22

    add-int/lit8 v6, v5, -0x1

    .line 93
    aget v6, v2, v6

    goto :goto_17

    :cond_22
    const/4 v6, 0x0

    :goto_17
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v7

    const/16 v19, 0x1

    add-int/lit8 v7, v7, 0x1

    sub-int/2addr v6, v7

    aput v6, v2, v5

    .line 94
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 95
    :cond_23
    new-array v5, v1, [I

    const/4 v6, 0x0

    :goto_18
    if-ge v6, v1, :cond_25

    if-lez v6, :cond_24

    add-int/lit8 v7, v6, -0x1

    .line 96
    aget v7, v5, v7

    goto :goto_19

    :cond_24
    const/4 v7, 0x0

    :goto_19
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v10

    const/16 v19, 0x1

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v7, v10

    aput v7, v5, v6

    .line 97
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_18

    :cond_25
    move-object v10, v2

    move-object/from16 v23, v5

    move v2, v0

    move v5, v1

    :goto_1a
    add-int/lit8 v1, v28, 0x1

    move/from16 v0, v25

    move/from16 v7, v26

    move-object/from16 v6, v29

    goto/16 :goto_f

    :cond_26
    move-object/from16 v29, v6

    move/from16 v26, v7

    .line 98
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 99
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_27

    add-int/lit8 v2, v8, 0x5

    .line 100
    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_27
    const/4 v0, 0x2

    .line 101
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 102
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_32

    .line 103
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_2a

    const/16 v1, 0x8

    .line 104
    invoke-virtual {v4, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v5

    const/16 v1, 0xff

    if-ne v5, v1, :cond_28

    const/16 v1, 0x10

    .line 105
    invoke-virtual {v4, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v5

    .line 106
    invoke-virtual {v4, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v1

    if-eqz v5, :cond_2a

    if-eqz v1, :cond_2a

    int-to-float v2, v5

    int-to-float v1, v1

    div-float/2addr v2, v1

    goto :goto_1c

    :cond_28
    const/16 v1, 0x11

    if-ge v5, v1, :cond_29

    .line 124
    sget-object v1, Lcom/google/android/gms/internal/ads/zzgo;->zzb:[F

    .line 107
    aget v1, v1, v5

    move v2, v1

    goto :goto_1c

    .line 108
    :cond_29
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v6, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x23

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Unexpected aspect_ratio_idc value: "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "NalUnitUtil"

    invoke-static {v5, v1}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    :cond_2a
    :goto_1c
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 110
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 111
    :cond_2b
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    if-eqz v1, :cond_2e

    const/4 v1, 0x3

    .line 112
    invoke-virtual {v4, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 113
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v1

    const/4 v3, 0x1

    if-eq v3, v1, :cond_2c

    move v5, v0

    goto :goto_1d

    :cond_2c
    move v5, v3

    .line 114
    :goto_1d
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v0

    if-eqz v0, :cond_2d

    const/16 v0, 0x8

    .line 115
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v1

    .line 116
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v3

    .line 117
    invoke-virtual {v4, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 118
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v0

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v1

    goto :goto_1e

    :cond_2d
    const/4 v0, -0x1

    const/4 v1, -0x1

    goto :goto_1e

    :cond_2e
    if-eqz v3, :cond_2f

    .line 129
    iget-object v0, v3, Lcom/google/android/gms/internal/ads/zzgl;->zzd:Lcom/google/android/gms/internal/ads/zzgk;

    if-eqz v0, :cond_2f

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzgk;->zzb:[I

    .line 119
    aget v1, v1, v26

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzgk;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 120
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v3

    if-le v3, v1, :cond_2f

    .line 121
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzgj;

    .line 122
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzgj;->zza:I

    .line 123
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzgj;->zzb:I

    .line 124
    iget v0, v0, Lcom/google/android/gms/internal/ads/zzgj;->zzc:I

    move v5, v1

    move v1, v0

    move v0, v5

    move v5, v3

    goto :goto_1e

    :cond_2f
    const/4 v0, -0x1

    const/4 v1, -0x1

    const/4 v5, -0x1

    .line 125
    :goto_1e
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_30

    .line 126
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 127
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 128
    :cond_30
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 129
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_31

    add-int/2addr v14, v14

    :cond_31
    move/from16 v19, v0

    move/from16 v17, v2

    move-object v8, v12

    move v12, v13

    move v13, v15

    move/from16 v16, v20

    move/from16 v15, v21

    move/from16 v21, v1

    move/from16 v20, v5

    goto :goto_1f

    :cond_32
    move/from16 v17, v2

    move-object v8, v12

    move v12, v13

    move v13, v15

    move/from16 v16, v20

    move/from16 v15, v21

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    :goto_1f
    new-instance v5, Lcom/google/android/gms/internal/ads/zzgi;

    move/from16 v7, v22

    move/from16 v10, v24

    move-object/from16 v6, v29

    invoke-direct/range {v5 .. v21}, Lcom/google/android/gms/internal/ads/zzgi;-><init>(Lcom/google/android/gms/internal/ads/zzgc;ILcom/google/android/gms/internal/ads/zzgd;IIIIIIIIFIIII)V

    return-object v5
.end method

.method public static zzh([BII)Lcom/google/android/gms/internal/ads/zzgm;
    .locals 1

    .line 1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzgu;

    const/4 v0, 0x4

    invoke-direct {p1, p0, v0, p2}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    .line 2
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result p0

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result p2

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    .line 5
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result p1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzgm;

    invoke-direct {v0, p0, p2, p1}, Lcom/google/android/gms/internal/ads/zzgm;-><init>(IIZ)V

    return-object v0
.end method

.method public static zzi([BII[Z)I
    .locals 8

    sub-int v0, p2, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz v0, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 1
    :goto_0
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    if-nez v0, :cond_1

    return p2

    :cond_1
    aget-boolean v3, p3, v1

    if-eqz v3, :cond_2

    .line 2
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgo;->zzj([Z)V

    add-int/lit8 p1, p1, -0x3

    return p1

    :cond_2
    if-le v0, v2, :cond_3

    aget-boolean v3, p3, v2

    if-eqz v3, :cond_3

    .line 3
    aget-byte v3, p0, p1

    if-ne v3, v2, :cond_3

    .line 4
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgo;->zzj([Z)V

    add-int/lit8 p1, p1, -0x2

    return p1

    :cond_3
    const/4 v3, 0x2

    if-le v0, v3, :cond_4

    aget-boolean v4, p3, v3

    if-eqz v4, :cond_4

    .line 5
    aget-byte v4, p0, p1

    if-nez v4, :cond_4

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    if-ne v4, v2, :cond_4

    .line 6
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgo;->zzj([Z)V

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_4
    add-int/lit8 v4, p2, -0x1

    add-int/2addr p1, v3

    :goto_1
    if-ge p1, v4, :cond_8

    .line 7
    aget-byte v5, p0, p1

    and-int/lit16 v6, v5, 0xfe

    if-nez v6, :cond_7

    add-int/lit8 v6, p1, -0x2

    .line 8
    aget-byte v7, p0, v6

    if-nez v7, :cond_6

    add-int/lit8 p1, p1, -0x1

    aget-byte p1, p0, p1

    if-nez p1, :cond_6

    if-eq v5, v2, :cond_5

    goto :goto_2

    .line 9
    :cond_5
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zzgo;->zzj([Z)V

    return v6

    :cond_6
    :goto_2
    move p1, v6

    :cond_7
    add-int/lit8 p1, p1, 0x3

    goto :goto_1

    :cond_8
    if-le v0, v3, :cond_a

    add-int/lit8 p1, p2, -0x3

    .line 10
    aget-byte p1, p0, p1

    if-nez p1, :cond_9

    add-int/lit8 p1, p2, -0x2

    aget-byte p1, p0, p1

    if-nez p1, :cond_9

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_9

    goto :goto_3

    :cond_9
    move p1, v1

    goto :goto_4

    :cond_a
    if-ne v0, v3, :cond_b

    .line 14
    aget-boolean p1, p3, v3

    if-eqz p1, :cond_9

    add-int/lit8 p1, p2, -0x2

    .line 11
    aget-byte p1, p0, p1

    if-nez p1, :cond_9

    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_9

    goto :goto_3

    :cond_b
    aget-boolean p1, p3, v2

    if-eqz p1, :cond_9

    .line 12
    aget-byte p1, p0, v4

    if-ne p1, v2, :cond_9

    :goto_3
    move p1, v2

    .line 10
    :goto_4
    aput-boolean p1, p3, v1

    if-le v0, v2, :cond_c

    add-int/lit8 p1, p2, -0x2

    .line 13
    aget-byte p1, p0, p1

    if-nez p1, :cond_d

    aget-byte p1, p0, v4

    if-nez p1, :cond_d

    goto :goto_5

    .line 15
    :cond_c
    aget-boolean p1, p3, v3

    if-eqz p1, :cond_d

    .line 14
    aget-byte p1, p0, v4

    if-nez p1, :cond_d

    :goto_5
    move p1, v2

    goto :goto_6

    :cond_d
    move p1, v1

    .line 13
    :goto_6
    aput-boolean p1, p3, v2

    .line 15
    aget-byte p0, p0, v4

    if-nez p0, :cond_e

    move v1, v2

    :cond_e
    aput-boolean v1, p3, v3

    return p2
.end method

.method public static zzj([Z)V
    .locals 2

    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    const/4 v1, 0x1

    aput-boolean v0, p0, v1

    const/4 v1, 0x2

    aput-boolean v0, p0, v1

    return-void
.end method

.method public static zzk(Ljava/util/List;)Ljava/lang/String;
    .locals 12

    const/4 v0, 0x0

    move v1, v0

    .line 1
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_4

    .line 2
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 3
    array-length v4, v2

    const/4 v5, 0x3

    if-le v4, v5, :cond_3

    new-array v6, v5, [Z

    .line 4
    sget v7, Lcom/google/android/gms/internal/ads/zzgvm;->zzd:I

    new-instance v7, Lcom/google/android/gms/internal/ads/zzgvj;

    .line 5
    invoke-direct {v7}, Lcom/google/android/gms/internal/ads/zzgvj;-><init>()V

    move v8, v0

    .line 6
    :goto_1
    array-length v9, v2

    if-ge v8, v9, :cond_1

    .line 7
    invoke-static {v2, v8, v9, v6}, Lcom/google/android/gms/internal/ads/zzgo;->zzi([BII[Z)I

    move-result v8

    if-eq v8, v9, :cond_0

    .line 8
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/google/android/gms/internal/ads/zzgvj;->zzf(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvj;

    :cond_0
    add-int/lit8 v8, v8, 0x3

    goto :goto_1

    .line 9
    :cond_1
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v6

    move v7, v0

    .line 10
    :goto_2
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v8

    if-ge v7, v8, :cond_3

    .line 11
    invoke-virtual {v6, v7}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/2addr v8, v5

    if-ge v8, v4, :cond_2

    new-instance v8, Lcom/google/android/gms/internal/ads/zzgu;

    .line 12
    invoke-virtual {v6, v7}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v9, v5

    invoke-direct {v8, v2, v9, v4}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    .line 13
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzgo;->zzl(Lcom/google/android/gms/internal/ads/zzgu;)Lcom/google/android/gms/internal/ads/zzgc;

    move-result-object v9

    iget v10, v9, Lcom/google/android/gms/internal/ads/zzgc;->zza:I

    const/16 v11, 0x21

    if-ne v10, v11, :cond_2

    iget v9, v9, Lcom/google/android/gms/internal/ads/zzgc;->zzb:I

    if-nez v9, :cond_2

    const/4 p0, 0x4

    .line 14
    invoke-virtual {v8, p0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    .line 15
    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result p0

    .line 16
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    const/4 v0, 0x1

    .line 17
    invoke-static {v8, v0, p0, v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;

    move-result-object p0

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzgd;->zzb:Z

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzgd;->zzc:I

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzgd;->zzd:I

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzgd;->zze:[I

    iget v5, p0, Lcom/google/android/gms/internal/ads/zzgd;->zzf:I

    .line 18
    invoke-static/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzdp;->zzc(IZII[II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_4
    return-object v3
.end method

.method private static zzl(Lcom/google/android/gms/internal/ads/zzgu;)Lcom/google/android/gms/internal/ads/zzgc;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    const/4 v0, 0x6

    .line 2
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v1

    .line 3
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v0

    const/4 v2, 0x3

    .line 4
    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    new-instance v2, Lcom/google/android/gms/internal/ads/zzgc;

    invoke-direct {v2, v1, v0, p0}, Lcom/google/android/gms/internal/ads/zzgc;-><init>(III)V

    return-object v2
.end method

.method private static zzm(Lcom/google/android/gms/internal/ads/zzgu;ZILcom/google/android/gms/internal/ads/zzgd;)Lcom/google/android/gms/internal/ads/zzgd;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x6

    .line 1
    new-array v4, v3, [I

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v2

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v7

    const/4 v8, 0x5

    .line 3
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v8

    move v9, v6

    move v10, v9

    :goto_0
    const/16 v11, 0x20

    if-ge v9, v11, :cond_1

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v11, 0x1

    shl-int/2addr v11, v9

    or-int/2addr v10, v11

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    move v9, v6

    :goto_1
    if-ge v9, v3, :cond_2

    .line 5
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v11

    aput v11, v4, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_2
    move v12, v2

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    .line 10
    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    iget-boolean v7, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzb:Z

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzc:I

    iget v10, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzd:I

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzgd;->zze:[I

    move v12, v3

    :goto_2
    move-object/from16 v16, v4

    move v13, v7

    move v14, v8

    move v15, v10

    goto :goto_3

    :cond_4
    move-object/from16 v16, v4

    move v12, v6

    move v13, v12

    move v14, v13

    move v15, v14

    .line 6
    :goto_3
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v17

    move v2, v6

    :goto_4
    if-ge v6, v1, :cond_7

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_5

    add-int/lit8 v2, v2, 0x58

    .line 8
    :cond_5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_6

    add-int/lit8 v2, v2, 0x8

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 9
    :cond_7
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    if-lez v1, :cond_8

    sub-int/2addr v5, v1

    add-int/2addr v5, v5

    .line 10
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_8
    new-instance v11, Lcom/google/android/gms/internal/ads/zzgd;

    invoke-direct/range {v11 .. v17}, Lcom/google/android/gms/internal/ads/zzgd;-><init>(IZII[II)V

    return-object v11
.end method

.method private static zzn(IIII)I
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :cond_1
    :goto_0
    add-int/2addr p2, p3

    mul-int/2addr v0, p2

    sub-int/2addr p0, v0

    return p0
.end method

.method private static zzo(IIII)I
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x2

    :cond_0
    add-int/2addr p2, p3

    mul-int/2addr v0, p2

    sub-int/2addr p0, v0

    return p0
.end method

.method private static zzp(Lcom/google/android/gms/internal/ads/zzgu;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x8

    .line 2
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzgu;->zza()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x14

    .line 6
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    return-void
.end method

.method private static zzq(Lcom/google/android/gms/internal/ads/zzv;)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v1, "video/dolby-vision"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzv;->zzk:Ljava/lang/String;

    if-eqz p0, :cond_3

    const-string v1, "dva1"

    .line 2
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "dvav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "dvh1"

    .line 3
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "dvhe"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_1
    const-string p0, "video/hevc"

    return-object p0

    .line 2
    :cond_2
    :goto_0
    const-string p0, "video/avc"

    return-object p0

    :cond_3
    return-object v0
.end method
