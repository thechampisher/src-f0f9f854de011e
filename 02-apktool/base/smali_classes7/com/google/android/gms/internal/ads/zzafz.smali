.class public final Lcom/google/android/gms/internal/ads/zzafz;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# instance fields
.field public final zza:Ljava/util/List;

.field public final zzb:I

.field public final zzc:I

.field public final zzd:I

.field public final zze:I

.field public final zzf:I

.field public final zzg:I

.field public final zzh:I

.field public final zzi:I

.field public final zzj:I

.field public final zzk:I

.field public final zzl:F

.field public final zzm:I

.field public final zzn:Ljava/lang/String;

.field public final zzo:Lcom/google/android/gms/internal/ads/zzgl;


# direct methods
.method private constructor <init>(Ljava/util/List;IIIIIIIIIIIIFILjava/lang/String;Lcom/google/android/gms/internal/ads/zzgl;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzafz;->zza:Ljava/util/List;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzb:I

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzc:I

    iput p6, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzd:I

    iput p7, p0, Lcom/google/android/gms/internal/ads/zzafz;->zze:I

    iput p8, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzf:I

    iput p9, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzg:I

    iput p10, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzh:I

    iput p11, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzi:I

    iput p12, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzj:I

    iput p13, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzk:I

    iput p14, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzl:F

    iput p15, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzm:I

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzn:Ljava/lang/String;

    move-object/from16 p1, p17

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzafz;->zzo:Lcom/google/android/gms/internal/ads/zzgl;

    return-void
.end method

.method public static zza(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzafz;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    invoke-static {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzafz;->zzc(Lcom/google/android/gms/internal/ads/zzes;ZLcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzafz;

    move-result-object p0

    return-object p0
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzes;Lcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzafz;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1
    invoke-static {p0, v0, p1}, Lcom/google/android/gms/internal/ads/zzafz;->zzc(Lcom/google/android/gms/internal/ads/zzes;ZLcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzafz;

    move-result-object p0

    return-object p0
.end method

.method private static zzc(Lcom/google/android/gms/internal/ads/zzes;ZLcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzafz;
    .locals 45
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x4

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 1
    :try_start_0
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move v2, v3

    goto/16 :goto_15

    :cond_0
    const/16 v4, 0x15

    .line 2
    :try_start_1
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 3
    :goto_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v4

    and-int/lit8 v4, v4, 0x3

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v5

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v6
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    :goto_1
    if-ge v8, v5, :cond_2

    .line 5
    :try_start_2
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v10

    move v11, v7

    :goto_2
    if-ge v11, v10, :cond_1

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v12

    add-int/lit8 v13, v12, 0x4

    add-int/2addr v9, v13

    .line 8
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V
    :try_end_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_2 .. :try_end_2} :catch_0

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 9
    :cond_2
    :try_start_3
    invoke-virtual {v0, v6}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 10
    new-array v6, v9, [B

    const/high16 v11, 0x3f800000    # 1.0f

    move-object/from16 v29, p2

    move v12, v7

    move/from16 v26, v11

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    const/16 v27, -0x1

    const/16 v28, 0x0

    move v11, v12

    :goto_3
    if-ge v11, v5, :cond_1a

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v13

    const/16 v14, 0x3f

    and-int/2addr v13, v14

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v8
    :try_end_3
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_2

    move/from16 v31, v3

    move v3, v7

    move-object/from16 v10, v29

    const/16 v30, -0x1

    :goto_4
    if-ge v3, v8, :cond_19

    .line 13
    :try_start_4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v14

    move/from16 v29, v3

    .line 14
    sget-object v3, Lcom/google/android/gms/internal/ads/zzgo;->zza:[B

    invoke-static {v3, v7, v6, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v3, v12, 0x4

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v2

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    .line 15
    invoke-static {v2, v7, v6, v3, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v2, 0x20

    if-ne v13, v2, :cond_3

    if-nez v29, :cond_4

    add-int v2, v3, v14

    .line 44
    invoke-static {v6, v3, v2}, Lcom/google/android/gms/internal/ads/zzgo;->zzf([BII)Lcom/google/android/gms/internal/ads/zzgl;

    move-result-object v10

    move/from16 v34, v3

    move/from16 v32, v4

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_12

    :cond_3
    move v2, v13

    :cond_4
    const/16 v7, 0x21

    move/from16 v32, v4

    if-ne v2, v7, :cond_7

    if-nez v29, :cond_6

    add-int v2, v3, v14

    .line 42
    invoke-static {v6, v3, v2, v10}, Lcom/google/android/gms/internal/ads/zzgo;->zzg([BIILcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzgi;

    move-result-object v2

    iget v7, v2, Lcom/google/android/gms/internal/ads/zzgi;->zza:I

    add-int/lit8 v7, v7, 0x1

    iget v12, v2, Lcom/google/android/gms/internal/ads/zzgi;->zze:I

    iget v15, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzf:I

    const/16 v33, 0x8

    iget v4, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzg:I

    move/from16 v34, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzh:I

    move/from16 v16, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzc:I

    add-int/lit8 v3, v3, 0x8

    move/from16 v17, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzd:I

    add-int/lit8 v3, v3, 0x8

    move/from16 v18, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzk:I

    move/from16 v19, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzl:I

    move/from16 v20, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzm:I

    move/from16 v21, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzi:F

    move/from16 v22, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzj:I

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzgi;->zzb:Lcom/google/android/gms/internal/ads/zzgd;

    if-eqz v2, :cond_5

    move/from16 v23, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zza:I

    move/from16 v35, v3

    iget-boolean v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzb:Z

    move/from16 v36, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzc:I

    move/from16 v37, v3

    iget v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzd:I

    move/from16 v38, v3

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzgd;->zze:[I

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzgd;->zzf:I

    move/from16 v40, v2

    move-object/from16 v39, v3

    .line 43
    invoke-static/range {v35 .. v40}, Lcom/google/android/gms/internal/ads/zzdp;->zzc(IZII[II)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v28, v2

    goto :goto_5

    :cond_5
    move/from16 v23, v3

    :goto_5
    move/from16 v24, v21

    move/from16 v26, v22

    move/from16 v27, v23

    move/from16 v3, v29

    move/from16 v21, v18

    move/from16 v22, v19

    move/from16 v23, v20

    move/from16 v18, v4

    move/from16 v19, v16

    move/from16 v20, v17

    const/4 v4, 0x0

    move/from16 v16, v12

    move/from16 v17, v15

    move v15, v7

    goto/16 :goto_12

    :cond_6
    move/from16 v34, v3

    goto/16 :goto_10

    :cond_7
    move/from16 v34, v3

    const/16 v33, 0x8

    const/16 v3, 0x27

    if-ne v2, v3, :cond_18

    if-nez v29, :cond_18

    add-int v3, v34, v14

    add-int/lit8 v12, v12, 0x6

    add-int/lit8 v3, v3, -0x1

    .line 16
    :goto_6
    aget-byte v2, v6, v3

    if-nez v2, :cond_8

    if-le v3, v12, :cond_16

    add-int/lit8 v3, v3, -0x1

    goto :goto_6

    :cond_8
    if-eqz v2, :cond_16

    if-gt v3, v12, :cond_9

    goto/16 :goto_e

    .line 41
    :cond_9
    new-instance v2, Lcom/google/android/gms/internal/ads/zzgu;

    add-int/lit8 v3, v3, 0x1

    .line 17
    invoke-direct {v2, v6, v12, v3}, Lcom/google/android/gms/internal/ads/zzgu;-><init>([BII)V

    :goto_7
    const/16 v3, 0x10

    .line 18
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzd(I)Z

    move-result v3

    if-eqz v3, :cond_16

    move/from16 v3, v33

    .line 19
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v4

    const/4 v7, 0x0

    :goto_8
    const/16 v12, 0xff

    if-ne v4, v12, :cond_a

    add-int/lit16 v7, v7, 0xff

    .line 20
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v4

    goto :goto_8

    :cond_a
    add-int/2addr v7, v4

    .line 21
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v4

    const/4 v3, 0x0

    :goto_9
    if-ne v4, v12, :cond_b

    add-int/lit16 v3, v3, 0xff

    const/16 v4, 0x8

    .line 22
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v33

    move/from16 v4, v33

    goto :goto_9

    :cond_b
    const/16 v33, 0x8

    add-int/2addr v3, v4

    if-eqz v3, :cond_16

    .line 23
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzd(I)Z

    move-result v4

    if-nez v4, :cond_c

    goto/16 :goto_e

    :cond_c
    const/16 v4, 0xb0

    if-ne v7, v4, :cond_15

    .line 25
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v36

    .line 26
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 27
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v4

    move/from16 v37, v4

    goto :goto_a

    :cond_d
    const/16 v37, 0x0

    .line 28
    :goto_a
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v4

    move/from16 v39, v30

    move/from16 v40, v39

    move/from16 v41, v40

    move/from16 v42, v41

    move/from16 v43, v42

    move/from16 v44, v43

    const/4 v7, 0x0

    :goto_b
    if-gt v7, v4, :cond_14

    .line 29
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v39

    .line 30
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zzg()I

    move-result v40

    const/4 v12, 0x6

    move/from16 v33, v3

    .line 31
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v3

    const/16 v12, 0x3f

    if-ne v3, v12, :cond_e

    goto/16 :goto_e

    :cond_e
    if-nez v3, :cond_f

    add-int/lit8 v12, v36, -0x1e

    move/from16 v38, v3

    const/4 v3, 0x0

    .line 32
    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_c

    :cond_f
    move/from16 v38, v3

    const/4 v3, 0x0

    add-int v12, v38, v36

    add-int/lit8 v12, v12, -0x1f

    .line 33
    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 34
    :goto_c
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v42

    if-eqz v33, :cond_12

    const/4 v3, 0x6

    .line 35
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v3

    const/16 v12, 0x3f

    if-ne v3, v12, :cond_10

    goto :goto_e

    :cond_10
    if-nez v3, :cond_11

    add-int/lit8 v12, v37, -0x1e

    move/from16 v35, v3

    const/4 v3, 0x0

    .line 36
    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    goto :goto_d

    :cond_11
    move/from16 v35, v3

    const/4 v3, 0x0

    add-int v12, v35, v37

    add-int/lit8 v12, v12, -0x1f

    .line 37
    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 38
    :goto_d
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzgu;->zzf(I)I

    move-result v44

    move/from16 v43, v35

    .line 39
    :cond_12
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgu;->zze()Z

    move-result v3

    if-eqz v3, :cond_13

    const/16 v3, 0xa

    .line 40
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    :cond_13
    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v33

    move/from16 v41, v38

    goto :goto_b

    .line 33
    :cond_14
    new-instance v35, Lcom/google/android/gms/internal/ads/zzgh;

    add-int/lit8 v38, v4, 0x1

    invoke-direct/range {v35 .. v44}, Lcom/google/android/gms/internal/ads/zzgh;-><init>(IIIIIIIII)V

    move-object/from16 v2, v35

    goto :goto_f

    :cond_15
    mul-int/lit8 v3, v3, 0x8

    .line 24
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzgu;->zzb(I)V

    goto/16 :goto_7

    :cond_16
    :goto_e
    const/4 v2, 0x0

    :goto_f
    if-eqz v2, :cond_18

    if-eqz v10, :cond_18

    .line 16
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzgh;->zza:I

    iget-object v3, v10, Lcom/google/android/gms/internal/ads/zzgl;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    const/4 v4, 0x0

    .line 41
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzgb;

    iget v3, v3, Lcom/google/android/gms/internal/ads/zzgb;->zzb:I

    if-ne v2, v3, :cond_17

    move/from16 v3, v29

    const/16 v25, 0x4

    goto :goto_12

    :cond_17
    const/4 v2, 0x5

    move/from16 v25, v2

    goto :goto_11

    :cond_18
    :goto_10
    const/4 v4, 0x0

    :goto_11
    move/from16 v3, v29

    :goto_12
    add-int v12, v34, v14

    .line 45
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    add-int/lit8 v3, v3, 0x1

    move v7, v4

    move/from16 v4, v32

    const/4 v2, 0x4

    const/16 v14, 0x3f

    goto/16 :goto_4

    :cond_19
    move/from16 v32, v4

    move v4, v7

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v29, v10

    move/from16 v3, v31

    move/from16 v4, v32

    const/4 v2, 0x4

    goto/16 :goto_3

    :cond_1a
    move/from16 v31, v3

    move/from16 v32, v4

    if-nez v9, :cond_1b

    .line 46
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_13

    :cond_1b
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_13
    move-object v13, v0

    new-instance v12, Lcom/google/android/gms/internal/ads/zzafz;

    add-int/lit8 v14, v32, 0x1

    invoke-direct/range {v12 .. v29}, Lcom/google/android/gms/internal/ads/zzafz;-><init>(Ljava/util/List;IIIIIIIIIIIIFILjava/lang/String;Lcom/google/android/gms/internal/ads/zzgl;)V
    :try_end_4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_1

    return-object v12

    :catch_1
    move-exception v0

    goto :goto_14

    :catch_2
    move-exception v0

    move/from16 v31, v3

    :goto_14
    move/from16 v2, v31

    :goto_15
    if-eq v2, v1, :cond_1c

    .line 2
    const-string v1, "HEVC config"

    goto :goto_16

    .line 47
    :cond_1c
    const-string v1, "L-HEVC config"

    .line 2
    :goto_16
    const-string v2, "Error parsing"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 47
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0
.end method
