.class public final Lcom/google/android/gms/internal/ads/zzaej;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field public static final synthetic zza:I

.field private static final zzb:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaej;->zzb:[I

    return-void

    :array_0
    .array-data 4
        0x7d2
        0x7d0
        0x780
        0x641
        0x640
        0x3e9
        0x3e8
        0x3c0
        0x320
        0x320
        0x1e0
        0x190
        0x190
        0x800
    .end array-data
.end method

.method public static zza(Lcom/google/android/gms/internal/ads/zzes;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzv;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzer;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzer;-><init>()V

    move-object/from16 v1, p0

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zza(Lcom/google/android/gms/internal/ads/zzes;)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzc()I

    move-result v1

    const/4 v2, 0x3

    .line 3
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_3c

    const/4 v5, 0x7

    .line 5
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v7

    if-eq v4, v7, :cond_0

    const v7, 0xac44

    goto :goto_0

    :cond_0
    const v7, 0xbb80

    :goto_0
    const/4 v8, 0x4

    .line 7
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/16 v9, 0x9

    .line 8
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v9

    const/16 v10, 0x10

    if-le v6, v4, :cond_2

    if-eqz v3, :cond_1

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 11
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v11

    if-eqz v11, :cond_2

    const/16 v11, 0x80

    .line 13
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    goto :goto_1

    .line 8
    :cond_1
    const-string v0, "Invalid AC-4 DSI version: 0"

    .line 9
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    :cond_2
    :goto_1
    if-ne v3, v4, :cond_4

    .line 14
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaej;->zzg(Lcom/google/android/gms/internal/ads/zzer;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzm()V

    goto :goto_2

    .line 14
    :cond_3
    const-string v0, "Invalid AC-4 DSI bitrate."

    .line 15
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    .line 16
    :cond_4
    :goto_2
    new-instance v11, Lcom/google/android/gms/internal/ads/zzaeh;

    const/4 v12, 0x0

    invoke-direct {v11, v12}, Lcom/google/android/gms/internal/ads/zzaeh;-><init>([B)V

    const/4 v13, 0x0

    :goto_3
    const/4 v8, 0x6

    const/4 v12, 0x5

    const/16 v15, 0x8

    const/4 v5, 0x2

    if-ge v13, v9, :cond_2c

    if-nez v3, :cond_5

    .line 21
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v9

    .line 22
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v16

    .line 23
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v17

    move/from16 v18, v15

    move/from16 v15, v16

    move/from16 v5, v17

    const/4 v4, 0x0

    const/4 v10, 0x0

    const/4 v14, 0x0

    goto :goto_5

    .line 17
    :cond_5
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v14

    .line 18
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v4

    move/from16 v18, v15

    const/16 v15, 0xff

    if-ne v4, v15, :cond_6

    .line 19
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v4

    add-int/2addr v4, v15

    :cond_6
    if-le v14, v5, :cond_7

    mul-int/lit8 v4, v4, 0x8

    .line 20
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/lit8 v13, v13, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x7

    const/4 v8, 0x4

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzc()I

    move-result v9

    sub-int v9, v1, v9

    div-int/lit8 v9, v9, 0x8

    .line 24
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v15

    const/16 v10, 0x1f

    if-ne v15, v10, :cond_8

    const/4 v10, 0x1

    goto :goto_4

    :cond_8
    const/4 v10, 0x0

    :goto_4
    move v5, v14

    move v14, v10

    move v10, v9

    const/4 v9, 0x0

    .line 23
    :goto_5
    iput v5, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzf:I

    const/16 v12, 0xf

    if-nez v9, :cond_a

    if-nez v14, :cond_a

    if-eq v15, v8, :cond_9

    goto :goto_7

    :cond_9
    move/from16 v20, v1

    :goto_6
    const/4 v1, 0x7

    goto/16 :goto_17

    .line 25
    :cond_a
    :goto_7
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v8

    iput v8, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzg:I

    .line 26
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v8

    if-eqz v8, :cond_b

    const/4 v8, 0x5

    .line 27
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_b
    const/4 v8, 0x2

    .line 28
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/4 v2, 0x1

    if-ne v3, v2, :cond_d

    if-eq v5, v2, :cond_c

    if-ne v5, v8, :cond_d

    move v5, v8

    .line 29
    :cond_c
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_d
    const/4 v8, 0x5

    .line 30
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/16 v8, 0xa

    .line 31
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    if-ne v3, v2, :cond_17

    if-lez v5, :cond_e

    .line 32
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v8

    iput-boolean v8, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zza:Z

    :cond_e
    iget-boolean v8, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zza:Z

    if-eqz v8, :cond_13

    if-eq v5, v2, :cond_10

    const/4 v8, 0x2

    if-ne v5, v8, :cond_f

    const/4 v2, 0x2

    goto :goto_9

    :cond_f
    move/from16 v20, v1

    move v2, v5

    :goto_8
    const/16 v1, 0x18

    goto :goto_a

    :cond_10
    const/4 v2, 0x1

    :goto_9
    move/from16 v20, v1

    const/4 v8, 0x5

    .line 33
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    if-ltz v1, :cond_11

    if-gt v1, v12, :cond_11

    iput v1, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzb:I

    :cond_11
    const/16 v8, 0xb

    if-lt v1, v8, :cond_12

    const/16 v8, 0xe

    if-gt v1, v8, :cond_12

    .line 34
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    iput-boolean v1, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzd:Z

    const/4 v8, 0x2

    .line 35
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    iput v1, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zze:I

    goto :goto_8

    :cond_12
    const/4 v8, 0x2

    goto :goto_8

    .line 36
    :goto_a
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/4 v1, 0x1

    goto :goto_b

    :cond_13
    move/from16 v20, v1

    const/4 v8, 0x2

    move v1, v2

    move v2, v5

    :goto_b
    if-eq v5, v1, :cond_14

    if-ne v5, v8, :cond_16

    .line 37
    :cond_14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 38
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 39
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 40
    :cond_15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 41
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    move/from16 v1, v18

    .line 42
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v5

    const/4 v8, 0x0

    :goto_c
    if-ge v8, v5, :cond_16

    .line 43
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/lit8 v8, v8, 0x1

    const/16 v1, 0x8

    goto :goto_c

    :cond_16
    move v5, v2

    goto :goto_d

    :cond_17
    move/from16 v20, v1

    :goto_d
    if-nez v9, :cond_1f

    if-eqz v14, :cond_18

    goto/16 :goto_14

    .line 46
    :cond_18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    if-eqz v15, :cond_1d

    const/4 v1, 0x1

    if-eq v15, v1, :cond_1d

    const/4 v8, 0x2

    if-eq v15, v8, :cond_1d

    const/4 v1, 0x3

    if-eq v15, v1, :cond_1b

    const/4 v1, 0x4

    if-eq v15, v1, :cond_1b

    const/4 v8, 0x5

    if-eq v15, v8, :cond_19

    const/4 v1, 0x7

    .line 54
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    const/4 v1, 0x0

    :goto_e
    if-ge v1, v2, :cond_22

    const/16 v8, 0x8

    .line 55
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_19
    if-nez v5, :cond_1a

    .line 47
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zzd(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    goto :goto_15

    :cond_1a
    const/4 v1, 0x3

    .line 48
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    const/4 v1, 0x0

    :goto_f
    const/16 v19, 0x2

    add-int/lit8 v8, v2, 0x2

    if-ge v1, v8, :cond_22

    .line 49
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zze(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_1b
    if-nez v5, :cond_1c

    const/4 v1, 0x0

    const/4 v2, 0x3

    :goto_10
    if-ge v1, v2, :cond_20

    .line 50
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zzd(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_1c
    const/4 v1, 0x0

    :goto_11
    const/4 v2, 0x3

    if-ge v1, v2, :cond_22

    .line 51
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zze(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_1d
    if-nez v5, :cond_1e

    const/4 v1, 0x0

    const/4 v8, 0x2

    :goto_12
    if-ge v1, v8, :cond_20

    .line 52
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zzd(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_1e
    const/4 v1, 0x0

    :goto_13
    const/4 v8, 0x2

    if-ge v1, v8, :cond_22

    .line 53
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zze(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_1f
    :goto_14
    if-nez v5, :cond_21

    .line 44
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zzd(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    :cond_20
    :goto_15
    const/4 v5, 0x0

    goto :goto_16

    .line 45
    :cond_21
    invoke-static {v0, v11}, Lcom/google/android/gms/internal/ads/zzaej;->zze(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V

    .line 56
    :cond_22
    :goto_16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    .line 57
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    if-eqz v1, :cond_23

    goto/16 :goto_6

    .line 58
    :goto_17
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    const/4 v8, 0x0

    :goto_18
    if-ge v8, v2, :cond_24

    .line 59
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_18

    :cond_23
    const/4 v1, 0x7

    :cond_24
    if-lez v5, :cond_28

    .line 60
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 61
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaej;->zzg(Lcom/google/android/gms/internal/ads/zzer;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_19

    :cond_25
    const-string v0, "Can\'t parse bitrate DSI."

    .line 62
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    .line 63
    :cond_26
    :goto_19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v2

    if-eqz v2, :cond_28

    .line 64
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzm()V

    const/16 v2, 0x10

    .line 65
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    .line 66
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    const/4 v8, 0x5

    .line 67
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    const/4 v12, 0x0

    :goto_1a
    if-ge v12, v2, :cond_27

    const/4 v5, 0x3

    .line 68
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/16 v5, 0x8

    .line 69
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_1a

    :cond_27
    const/16 v5, 0x8

    goto :goto_1b

    :cond_28
    const/16 v5, 0x8

    const/4 v8, 0x5

    .line 70
    :goto_1b
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzm()V

    const/4 v2, 0x1

    if-ne v3, v2, :cond_2a

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzer;->zzc()I

    move-result v2

    sub-int v2, v20, v2

    div-int/2addr v2, v5

    sub-int/2addr v2, v10

    if-lt v4, v2, :cond_29

    sub-int/2addr v4, v2

    .line 72
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    goto :goto_1c

    .line 70
    :cond_29
    const-string v0, "pres_bytes is smaller than presentation bytes read."

    .line 71
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    .line 72
    :cond_2a
    :goto_1c
    iget-boolean v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zza:Z

    if-eqz v0, :cond_2d

    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzb:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2b

    goto :goto_1d

    .line 73
    :cond_2b
    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x2d

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Can\'t determine channel mode of presentation "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    :cond_2c
    move v8, v12

    move v5, v15

    const/4 v1, 0x7

    :cond_2d
    const/4 v2, -0x1

    .line 24
    :goto_1d
    iget-boolean v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zza:Z

    const/16 v3, 0xc

    if-eqz v0, :cond_33

    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzb:I

    iget-boolean v4, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzd:Z

    iget v9, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zze:I

    const/16 v10, 0xd

    packed-switch v0, :pswitch_data_0

    goto :goto_1e

    :pswitch_0
    const/16 v2, 0x18

    goto :goto_1e

    :pswitch_1
    const/16 v2, 0xe

    goto :goto_1e

    :pswitch_2
    move v2, v10

    goto :goto_1e

    :pswitch_3
    move v2, v3

    goto :goto_1e

    :pswitch_4
    const/16 v2, 0xb

    goto :goto_1e

    :pswitch_5
    move v2, v5

    goto :goto_1e

    :pswitch_6
    move v2, v1

    goto :goto_1e

    :pswitch_7
    const/4 v2, 0x6

    goto :goto_1e

    :pswitch_8
    move v2, v8

    goto :goto_1e

    :pswitch_9
    const/4 v2, 0x3

    goto :goto_1e

    :pswitch_a
    const/4 v2, 0x2

    goto :goto_1e

    :pswitch_b
    const/4 v2, 0x1

    :goto_1e
    const/16 v8, 0xb

    if-eq v0, v8, :cond_2f

    if-eq v0, v3, :cond_2f

    if-eq v0, v10, :cond_2f

    const/16 v8, 0xe

    if-ne v0, v8, :cond_2e

    goto :goto_1f

    :cond_2e
    move v14, v2

    goto/16 :goto_21

    :cond_2f
    :goto_1f
    if-nez v4, :cond_30

    add-int/lit8 v2, v2, -0x2

    :cond_30
    move v14, v2

    if-eqz v9, :cond_32

    const/4 v1, 0x1

    if-eq v9, v1, :cond_31

    goto :goto_21

    :cond_31
    add-int/lit8 v14, v14, -0x2

    goto :goto_21

    :cond_32
    add-int/lit8 v14, v14, -0x4

    goto :goto_21

    :cond_33
    const/4 v1, 0x1

    .line 87
    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzc:I

    if-lez v0, :cond_34

    add-int/lit8 v14, v0, 0x1

    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzg:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3a

    const/16 v0, 0x11

    if-ne v14, v0, :cond_3a

    const/16 v14, 0x15

    goto :goto_21

    :cond_34
    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzg:I

    if-eqz v0, :cond_39

    const/4 v1, 0x1

    if-eq v0, v1, :cond_38

    const/4 v8, 0x2

    if-eq v0, v8, :cond_37

    const/4 v1, 0x3

    if-eq v0, v1, :cond_36

    const/4 v1, 0x4

    if-eq v0, v1, :cond_35

    .line 74
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x21

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "AC-4 level "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " has not been defined."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Ac4Util"

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_20

    :cond_35
    move v14, v3

    goto :goto_21

    :cond_36
    const/16 v14, 0xa

    goto :goto_21

    :cond_37
    move v14, v5

    goto :goto_21

    :cond_38
    const/4 v14, 0x6

    goto :goto_21

    :cond_39
    const/4 v8, 0x2

    :goto_20
    move v14, v8

    :cond_3a
    :goto_21
    if-lez v14, :cond_3b

    .line 75
    iget v0, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzf:I

    iget v1, v11, Lcom/google/android/gms/internal/ads/zzaeh;->zzg:I

    .line 76
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 77
    sget-object v1, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "ac-4.%02d.%02d.%02d"

    .line 78
    invoke-static {v1, v2, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzt;

    .line 79
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    move-object/from16 v2, p1

    .line 80
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzt;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    const-string v2, "audio/ac4"

    .line 81
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 82
    invoke-virtual {v1, v14}, Lcom/google/android/gms/internal/ads/zzt;->zzF(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 83
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzt;->zzG(I)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v2, p3

    .line 84
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzr(Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v2, p2

    .line 85
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzt;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 86
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzk(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 87
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    return-object v0

    .line 24
    :cond_3b
    const-string v0, "Cannot determine channel count of presentation."

    .line 75
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    .line 4
    :cond_3c
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1e

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Unsupported AC-4 DSI version: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzer;)Lcom/google/android/gms/internal/ads/zzaei;
    .locals 11

    const/16 v0, 0x10

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    .line 2
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v0

    const v2, 0xffff

    const/4 v3, 0x4

    if-ne v0, v2, :cond_0

    const/16 v0, 0x18

    .line 3
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v0

    const/4 v2, 0x7

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    add-int/2addr v0, v2

    const v2, 0xac41

    if-ne v1, v2, :cond_1

    add-int/lit8 v0, v0, 0x2

    :cond_1
    move v8, v0

    const/4 v0, 0x2

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v4, 0x3

    if-ne v1, v4, :cond_3

    move v1, v2

    .line 5
    :goto_1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v5

    add-int/2addr v1, v5

    .line 6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v5

    if-nez v5, :cond_2

    add-int/2addr v1, v4

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    shl-int/2addr v1, v0

    goto :goto_1

    :cond_3
    :goto_2
    move v5, v1

    const/16 v1, 0xa

    .line 7
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    .line 8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 9
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    if-lez v6, :cond_4

    .line 10
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 11
    :cond_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v6

    const v7, 0xac44

    const v9, 0xbb80

    const/4 v10, 0x1

    if-eq v10, v6, :cond_5

    move v6, v7

    goto :goto_3

    :cond_5
    move v6, v7

    move v7, v9

    .line 12
    :goto_3
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result p0

    if-ne v7, v6, :cond_6

    const/16 v6, 0xd

    if-ne p0, v6, :cond_6

    sget-object p0, Lcom/google/android/gms/internal/ads/zzaej;->zzb:[I

    aget v2, p0, v6

    goto :goto_5

    :cond_6
    if-ne v7, v9, :cond_b

    const/16 v6, 0xe

    if-ge p0, v6, :cond_b

    sget-object v2, Lcom/google/android/gms/internal/ads/zzaej;->zzb:[I

    .line 13
    aget v2, v2, p0

    rem-int/lit8 v1, v1, 0x5

    const/16 v6, 0x8

    if-eq v1, v10, :cond_9

    const/16 v9, 0xb

    if-eq v1, v0, :cond_8

    if-eq v1, v4, :cond_9

    if-eq v1, v3, :cond_7

    goto :goto_5

    :cond_7
    if-eq p0, v4, :cond_a

    if-eq p0, v6, :cond_a

    if-ne p0, v9, :cond_b

    goto :goto_4

    :cond_8
    if-eq p0, v6, :cond_a

    if-ne p0, v9, :cond_b

    goto :goto_4

    :cond_9
    if-eq p0, v4, :cond_a

    if-ne p0, v6, :cond_b

    :cond_a
    :goto_4
    add-int/lit8 v2, v2, 0x1

    :cond_b
    :goto_5
    move v9, v2

    .line 12
    new-instance v4, Lcom/google/android/gms/internal/ads/zzaei;

    const/4 v6, 0x2

    const/4 v10, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzaei;-><init>(IIIII[B)V

    return-object v4
.end method

.method public static zzc(ILcom/google/android/gms/internal/ads/zzes;)V
    .locals 2

    const/4 v0, 0x7

    .line 1
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, -0x54

    .line 2
    aput-byte v1, p1, v0

    const/4 v0, 0x1

    const/16 v1, 0x40

    .line 3
    aput-byte v1, p1, v0

    const/4 v0, 0x2

    const/4 v1, -0x1

    .line 4
    aput-byte v1, p1, v0

    const/4 v0, 0x3

    .line 5
    aput-byte v1, p1, v0

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 6
    aput-byte v0, p1, v1

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x5

    .line 7
    aput-byte v0, p1, v1

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v0, 0x6

    .line 8
    aput-byte p0, p1, v0

    return-void
.end method

.method private static zzd(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/4 v0, 0x5

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    const/4 v2, 0x2

    .line 2
    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_0
    const/4 v0, 0x7

    if-lt v1, v0, :cond_1

    const/16 v0, 0xa

    if-gt v1, v0, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    .line 6
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    .line 7
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v0

    iget v2, p1, Lcom/google/android/gms/internal/ads/zzaeh;->zzb:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    if-ltz v1, :cond_3

    const/16 v2, 0xf

    if-gt v1, v2, :cond_3

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    :cond_2
    iput v1, p1, Lcom/google/android/gms/internal/ads/zzaeh;->zzb:I

    .line 8
    :cond_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 9
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaej;->zzf(Lcom/google/android/gms/internal/ads/zzer;)V

    :cond_4
    return-void
.end method

.method private static zze(Lcom/google/android/gms/internal/ads/zzer;Lcom/google/android/gms/internal/ads/zzaeh;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/4 v0, 0x2

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v1

    const/16 v2, 0x8

    .line 3
    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x5

    .line 6
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_0
    if-eqz v1, :cond_1

    const/16 v4, 0x18

    .line 7
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    goto :goto_1

    .line 8
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v4

    const/4 v5, 0x4

    if-eqz v4, :cond_3

    .line 9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v4

    if-nez v4, :cond_2

    .line 10
    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_2
    const/4 v4, 0x6

    .line 11
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    iput v4, p1, Lcom/google/android/gms/internal/ads/zzaeh;->zzc:I

    .line 12
    :cond_3
    invoke-virtual {p0, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 13
    :cond_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x3

    .line 14
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 15
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 16
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaej;->zzf(Lcom/google/android/gms/internal/ads/zzer;)V

    :cond_5
    return-void
.end method

.method private static zzf(Lcom/google/android/gms/internal/ads/zzer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/4 v0, 0x6

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/16 v1, 0x2a

    if-gt v0, v1, :cond_0

    mul-int/lit8 v0, v0, 0x8

    .line 5
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    return-void

    .line 2
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid language tag bytes number: %d. Must be between 2 and 42."

    .line 3
    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 4
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p0

    throw p0
.end method

.method private static zzg(Lcom/google/android/gms/internal/ads/zzer;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzer;->zzc()I

    move-result v0

    const/16 v1, 0x42

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    const/4 p0, 0x1

    return p0
.end method
