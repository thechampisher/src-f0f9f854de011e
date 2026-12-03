.class public final Lcom/google/android/gms/internal/ads/zzaku;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field public static final synthetic zza:I

.field private static final zzb:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    const-string v0, "OpusHead"

    .line 2
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzaku;->zzb:[B

    return-void
.end method

.method public static zza(I)I
    .locals 0

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzfw;Lcom/google/android/gms/internal/ads/zzafy;JLcom/google/android/gms/internal/ads/zzq;ZZLcom/google/android/gms/internal/ads/zzgsa;Z)Ljava/util/List;
    .locals 78
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x0

    .line 2
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzfw;->zzc:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v13, v2, :cond_99

    .line 3
    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/google/android/gms/internal/ads/zzfw;

    .line 4
    iget v1, v14, Lcom/google/android/gms/internal/ads/zzfw;->zzd:I

    const v2, 0x7472616b

    if-eq v1, v2, :cond_0

    move-object/from16 v3, p1

    move-object/from16 v0, p7

    move-object v2, v11

    move/from16 v34, v13

    :goto_1
    const/4 v7, 0x0

    goto/16 :goto_63

    :cond_0
    const v1, 0x6d766864

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v1

    .line 268
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzfx;

    const v2, 0x6d646961

    .line 6
    invoke-virtual {v14, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v2

    .line 267
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    const v3, 0x68646c72    # 4.3148E24f

    .line 7
    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v3

    .line 266
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaku;->zzi(Lcom/google/android/gms/internal/ads/zzes;)I

    move-result v3

    const v4, 0x736f756e

    const/4 v7, -0x1

    const/4 v8, 0x1

    if-ne v3, v4, :cond_1

    move v3, v8

    goto :goto_3

    :cond_1
    const v4, 0x76696465

    if-ne v3, v4, :cond_2

    const/4 v3, 0x2

    goto :goto_3

    :cond_2
    const v4, 0x74657874

    if-eq v3, v4, :cond_5

    const v4, 0x7362746c

    if-eq v3, v4, :cond_5

    const v4, 0x73756274

    if-eq v3, v4, :cond_5

    const v4, 0x636c6370

    if-eq v3, v4, :cond_5

    const v4, 0x73756270

    if-ne v3, v4, :cond_3

    goto :goto_2

    :cond_3
    const v4, 0x6d657461

    if-ne v3, v4, :cond_4

    const/4 v3, 0x5

    goto :goto_3

    :cond_4
    move v3, v7

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v3, 0x3

    :goto_3
    if-ne v3, v7, :cond_6

    move-object/from16 v0, p7

    move-object/from16 v36, v11

    move/from16 v34, v13

    move-object v1, v14

    :goto_4
    const/4 v4, 0x0

    goto/16 :goto_62

    :cond_6
    const v9, 0x746b6864

    .line 8
    invoke-virtual {v14, v9}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v9

    .line 265
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    move-object v10, v9

    check-cast v10, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v10, 0x8

    .line 9
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 10
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v16

    invoke-static/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v16

    const/16 v15, 0x10

    if-nez v16, :cond_7

    move v4, v10

    goto :goto_5

    :cond_7
    move v4, v15

    .line 11
    :goto_5
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 12
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v4

    const/16 v33, 0x0

    const/4 v12, 0x4

    .line 13
    invoke-virtual {v9, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v18

    move/from16 v5, v33

    :goto_6
    if-nez v16, :cond_8

    move v10, v12

    :cond_8
    const-wide/16 v21, 0x0

    move/from16 v34, v13

    if-ge v5, v10, :cond_b

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v10

    add-int v24, v18, v5

    .line 14
    aget-byte v10, v10, v24

    if-eq v10, v7, :cond_a

    if-nez v16, :cond_9

    .line 16
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v24

    goto :goto_7

    :cond_9
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v24

    :goto_7
    cmp-long v5, v24, v21

    if-nez v5, :cond_c

    goto :goto_8

    :cond_a
    add-int/lit8 v5, v5, 0x1

    move/from16 v13, v34

    const/16 v10, 0x8

    const/4 v12, 0x4

    goto :goto_6

    .line 15
    :cond_b
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :goto_8
    const-wide v24, -0x7fffffffffffffffL    # -4.9E-324

    :cond_c
    const/16 v5, 0xa

    .line 17
    invoke-virtual {v9, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 18
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v5

    const/4 v10, 0x4

    .line 19
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 20
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v16

    const-wide v26, -0x7fffffffffffffffL    # -4.9E-324

    .line 21
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v12

    .line 22
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 23
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    .line 24
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v13

    const/high16 v7, 0x10000

    const/high16 v6, -0x10000

    if-nez v16, :cond_12

    if-ne v12, v7, :cond_11

    if-eq v10, v6, :cond_f

    if-ne v10, v7, :cond_e

    if-nez v13, :cond_d

    move/from16 v10, v33

    goto :goto_9

    :cond_d
    move v10, v8

    :goto_9
    move v12, v10

    move v10, v7

    goto :goto_a

    :cond_e
    move v12, v7

    goto :goto_c

    :cond_f
    if-nez v13, :cond_10

    move/from16 v12, v33

    goto :goto_a

    :cond_10
    move v12, v8

    :goto_a
    if-eq v8, v12, :cond_e

    const/16 v6, 0x5a

    :goto_b
    move v12, v6

    move/from16 v16, v8

    goto :goto_11

    :cond_11
    :goto_c
    move/from16 v16, v33

    :cond_12
    if-nez v16, :cond_18

    if-ne v12, v6, :cond_17

    if-eq v10, v7, :cond_15

    if-ne v10, v6, :cond_14

    if-nez v13, :cond_13

    move/from16 v10, v33

    goto :goto_d

    :cond_13
    move v10, v8

    :goto_d
    move v12, v10

    move v10, v6

    goto :goto_e

    :cond_14
    move v12, v6

    goto :goto_f

    :cond_15
    if-nez v13, :cond_16

    move/from16 v12, v33

    goto :goto_e

    :cond_16
    move v12, v8

    :goto_e
    if-eq v8, v12, :cond_14

    const/16 v6, 0x10e

    goto :goto_b

    :cond_17
    :goto_f
    move/from16 v16, v8

    move/from16 v8, v33

    goto :goto_10

    :cond_18
    move/from16 v77, v16

    move/from16 v16, v8

    move/from16 v8, v77

    :goto_10
    if-eq v8, v6, :cond_19

    if-ne v8, v7, :cond_1a

    :cond_19
    if-nez v12, :cond_1a

    if-nez v10, :cond_1a

    if-ne v13, v6, :cond_1a

    const/16 v6, 0xb4

    move v12, v6

    goto :goto_11

    :cond_1a
    move/from16 v12, v33

    .line 25
    :goto_11
    invoke-virtual {v9, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 26
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v13

    const/4 v6, 0x2

    .line 27
    invoke-virtual {v9, v6}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 28
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v6

    cmp-long v7, p2, v26

    if-nez v7, :cond_1b

    move-wide/from16 v35, v24

    goto :goto_12

    :cond_1b
    move-wide/from16 v35, p2

    :goto_12
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 29
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzaku;->zzd(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzga;

    move-result-object v1

    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzga;->zzc:J

    cmp-long v1, v35, v26

    if-nez v1, :cond_1c

    move-wide/from16 v39, v7

    move-wide/from16 v24, v26

    goto :goto_13

    :cond_1c
    const-wide/32 v37, 0xf4240

    .line 40
    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v39, v7

    .line 30
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    move-wide/from16 v24, v7

    :goto_13
    const v1, 0x6d696e66

    .line 31
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v1

    .line 264
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    move-object v7, v1

    check-cast v7, Lcom/google/android/gms/internal/ads/zzfw;

    const v7, 0x7374626c

    .line 32
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v1

    .line 263
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    move-object v7, v1

    check-cast v7, Lcom/google/android/gms/internal/ads/zzfw;

    const v7, 0x6d646864

    .line 34
    invoke-virtual {v2, v7}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v2

    .line 262
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    move-object v7, v2

    check-cast v7, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v7, 0x8

    .line 35
    invoke-virtual {v2, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 36
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v8

    if-nez v8, :cond_1d

    move v9, v7

    goto :goto_14

    :cond_1d
    move v9, v15

    .line 37
    :goto_14
    invoke-virtual {v2, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 38
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v45

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v9

    move/from16 v10, v33

    :goto_15
    if-nez v8, :cond_1e

    const/4 v7, 0x4

    :cond_1e
    if-ge v10, v7, :cond_22

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v7

    add-int v29, v9, v10

    .line 39
    aget-byte v7, v7, v29

    const/4 v15, -0x1

    if-eq v7, v15, :cond_21

    if-nez v8, :cond_1f

    .line 41
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v7

    goto :goto_16

    :cond_1f
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v7

    :goto_16
    move-wide/from16 v41, v7

    cmp-long v7, v41, v21

    if-nez v7, :cond_20

    move-object/from16 v35, v14

    move-wide/from16 v7, v26

    goto :goto_17

    :cond_20
    const-wide/32 v43, 0xf4240

    .line 242
    sget-object v47, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 42
    invoke-static/range {v41 .. v47}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    move-object/from16 v35, v14

    :goto_17
    move-wide/from16 v14, v45

    goto :goto_18

    :cond_21
    move-object/from16 v35, v14

    move-wide/from16 v14, v45

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v14, v35

    const/16 v7, 0x8

    const/16 v15, 0x10

    goto :goto_15

    :cond_22
    move-object/from16 v35, v14

    move-wide/from16 v14, v45

    .line 40
    invoke-virtual {v2, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    move-wide/from16 v7, v26

    .line 43
    :goto_18
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v2

    shr-int/lit8 v9, v2, 0xa

    and-int/lit8 v9, v9, 0x1f

    add-int/lit8 v9, v9, 0x60

    int-to-char v9, v9

    shr-int/lit8 v10, v2, 0x5

    and-int/lit8 v10, v10, 0x1f

    add-int/lit8 v10, v10, 0x60

    int-to-char v10, v10

    and-int/lit8 v2, v2, 0x1f

    add-int/lit8 v2, v2, 0x60

    int-to-char v2, v2

    move/from16 v19, v2

    const/4 v0, 0x3

    new-array v2, v0, [C

    aput-char v9, v2, v33

    aput-char v10, v2, v16

    const/16 v28, 0x2

    aput-char v19, v2, v28

    move/from16 v9, v33

    :goto_19
    if-ge v9, v0, :cond_25

    .line 44
    aget-char v10, v2, v9

    const/16 v0, 0x61

    if-lt v10, v0, :cond_24

    const/16 v0, 0x7a

    if-le v10, v0, :cond_23

    goto :goto_1a

    :cond_23
    add-int/lit8 v9, v9, 0x1

    const/4 v0, 0x3

    goto :goto_19

    :cond_24
    :goto_1a
    const/4 v0, 0x0

    goto :goto_1b

    .line 242
    :cond_25
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V

    :goto_1b
    const v2, 0x73747364

    .line 45
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v1

    if-nez v1, :cond_26

    const-string v0, "BoxParsers"

    const-string v1, "Ignoring track where sample table (stbl) box is missing a sample description (stsd)."

    .line 46
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, p7

    move-object/from16 v36, v11

    move-object/from16 v1, v35

    goto/16 :goto_4

    :cond_26
    invoke-static {v14, v15, v7, v8, v0}, Lcom/google/android/gms/internal/ads/zzakn;->zzc(JJLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v9, 0xc

    .line 47
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 48
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    new-instance v10, Lcom/google/android/gms/internal/ads/zzakq;

    .line 49
    invoke-direct {v10, v9}, Lcom/google/android/gms/internal/ads/zzakq;-><init>(I)V

    move/from16 v30, v3

    move/from16 v3, v33

    :goto_1c
    if-ge v3, v9, :cond_8d

    move/from16 v31, v3

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    .line 50
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v32

    if-lez v32, :cond_27

    move/from16 v36, v3

    move/from16 v3, v16

    goto :goto_1d

    :cond_27
    move/from16 v36, v3

    move/from16 v3, v33

    :goto_1d
    move/from16 v37, v5

    .line 51
    const-string v5, "childAtomSize must be positive"

    invoke-static {v3, v5}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 52
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    move-wide/from16 v41, v7

    const v7, 0x61766331

    const v8, 0x656e6376

    if-eq v3, v7, :cond_36

    const v7, 0x61766333

    if-eq v3, v7, :cond_36

    if-eq v3, v8, :cond_36

    const v7, 0x6d317620

    if-eq v3, v7, :cond_36

    const v7, 0x6d703476

    if-eq v3, v7, :cond_36

    const v7, 0x68766331

    if-eq v3, v7, :cond_36

    const v7, 0x68657631

    if-eq v3, v7, :cond_36

    const v7, 0x73323633

    if-eq v3, v7, :cond_36

    const v7, 0x48323633

    if-eq v3, v7, :cond_36

    const v7, 0x68323633

    if-eq v3, v7, :cond_36

    const v7, 0x76703038

    if-eq v3, v7, :cond_36

    const v7, 0x76703039

    if-eq v3, v7, :cond_36

    const v7, 0x61763031

    if-eq v3, v7, :cond_36

    const v7, 0x64766176

    if-eq v3, v7, :cond_36

    const v7, 0x64766131

    if-eq v3, v7, :cond_36

    const v7, 0x64766865

    if-eq v3, v7, :cond_36

    const v7, 0x64766831

    if-eq v3, v7, :cond_36

    const v7, 0x61707631

    if-ne v3, v7, :cond_28

    goto/16 :goto_27

    :cond_28
    const v5, 0x6d703461

    if-eq v3, v5, :cond_35

    const v5, 0x656e6361

    if-eq v3, v5, :cond_35

    const v5, 0x61632d33

    if-eq v3, v5, :cond_35

    const v5, 0x65632d33

    if-eq v3, v5, :cond_35

    const v5, 0x61632d34

    if-eq v3, v5, :cond_35

    const v5, 0x6d6c7061

    if-eq v3, v5, :cond_35

    const v5, 0x64747363

    if-eq v3, v5, :cond_35

    const v5, 0x64747365

    if-eq v3, v5, :cond_35

    const v5, 0x64747368

    if-eq v3, v5, :cond_35

    const v5, 0x6474736c

    if-eq v3, v5, :cond_35

    const v5, 0x64747378

    if-eq v3, v5, :cond_35

    const v5, 0x73616d72

    if-eq v3, v5, :cond_35

    const v5, 0x73617762

    if-eq v3, v5, :cond_35

    const v5, 0x6c70636d

    if-eq v3, v5, :cond_35

    const v5, 0x736f7774

    if-eq v3, v5, :cond_35

    const v5, 0x74776f73

    if-eq v3, v5, :cond_35

    const v5, 0x2e6d7032

    if-eq v3, v5, :cond_35

    const v5, 0x2e6d7033

    if-eq v3, v5, :cond_35

    const v5, 0x6d686131

    if-eq v3, v5, :cond_35

    const v5, 0x6d686d31

    if-eq v3, v5, :cond_35

    const v5, 0x616c6163

    if-eq v3, v5, :cond_35

    const v5, 0x616c6177

    if-eq v3, v5, :cond_35

    const v5, 0x756c6177

    if-eq v3, v5, :cond_35

    const v5, 0x4f707573

    if-eq v3, v5, :cond_35

    const v5, 0x664c6143

    if-eq v3, v5, :cond_35

    const v5, 0x69616d66

    if-eq v3, v5, :cond_35

    const v5, 0x6970636d

    if-eq v3, v5, :cond_35

    const v5, 0x6670636d

    if-ne v3, v5, :cond_29

    goto/16 :goto_26

    :cond_29
    const v5, 0x54544d4c

    if-eq v3, v5, :cond_2c

    const v5, 0x74783367

    if-eq v3, v5, :cond_2c

    const v5, 0x77767474

    if-eq v3, v5, :cond_2c

    const v5, 0x73747070

    if-eq v3, v5, :cond_2c

    const v5, 0x63363038

    if-eq v3, v5, :cond_2c

    const v5, 0x6d703473

    if-ne v3, v5, :cond_2a

    goto :goto_1e

    :cond_2a
    const v5, 0x6d657474

    if-ne v3, v5, :cond_2b

    add-int/lit8 v3, v36, 0x10

    .line 224
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    move/from16 v3, v33

    .line 225
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    .line 226
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_32

    new-instance v3, Lcom/google/android/gms/internal/ads/zzt;

    .line 227
    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v3

    iput-object v3, v10, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto/16 :goto_22

    :cond_2b
    const v5, 0x63616d6d

    if-ne v3, v5, :cond_32

    new-instance v3, Lcom/google/android/gms/internal/ads/zzt;

    .line 228
    invoke-direct {v3}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    .line 229
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    const-string v5, "application/x-camera-motion"

    .line 230
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 231
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v3

    iput-object v3, v10, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto/16 :goto_22

    :cond_2c
    :goto_1e
    add-int/lit8 v5, v36, 0x10

    .line 206
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const v5, 0x54544d4c

    if-ne v3, v5, :cond_2d

    const-string v3, "application/ttml+xml"

    :goto_1f
    move/from16 v16, v6

    const-wide v5, 0x7fffffffffffffffL

    :goto_20
    const/4 v7, 0x0

    goto/16 :goto_24

    :cond_2d
    const v5, 0x74783367

    if-ne v3, v5, :cond_2e

    add-int/lit8 v3, v32, -0x10

    .line 207
    new-array v5, v3, [B

    const/4 v7, 0x0

    .line 208
    invoke-virtual {v1, v5, v7, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 209
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v3

    const-string v5, "application/x-quicktime-tx3g"

    :goto_21
    move-object v7, v3

    move-object v3, v5

    move/from16 v16, v6

    const-wide v5, 0x7fffffffffffffffL

    goto/16 :goto_24

    :cond_2e
    const v5, 0x77767474

    if-ne v3, v5, :cond_2f

    const-string v3, "application/x-mp4-vtt"

    goto :goto_1f

    :cond_2f
    const v5, 0x73747070

    if-ne v3, v5, :cond_30

    const-string v3, "application/ttml+xml"

    move/from16 v16, v6

    move-wide/from16 v5, v21

    goto :goto_20

    :cond_30
    const v5, 0x63363038

    if-ne v3, v5, :cond_31

    move/from16 v5, v16

    iput v5, v10, Lcom/google/android/gms/internal/ads/zzakq;->zzd:I

    const-string v3, "application/x-mp4-cea-608"

    goto :goto_1f

    :cond_31
    move/from16 v5, v16

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    const/4 v7, 0x4

    .line 210
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 211
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    const v8, 0x65736473

    if-ne v7, v8, :cond_33

    .line 212
    invoke-static {v1, v3}, Lcom/google/android/gms/internal/ads/zzaku;->zzo(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakl;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzakl;->zzb()[B

    move-result-object v7

    if-eqz v7, :cond_32

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzakl;->zzb()[B

    move-result-object v7

    .line 213
    array-length v7, v7

    const/16 v8, 0x40

    if-ne v7, v8, :cond_32

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzakl;->zzb()[B

    move-result-object v3

    .line 214
    invoke-static {v3, v13, v6}, Lcom/google/android/gms/internal/ads/zzaku;->zzj([BII)Ljava/lang/String;

    move-result-object v3

    .line 215
    sget-object v7, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    .line 216
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 215
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v3

    const-string v7, "application/vobsub"

    goto :goto_23

    :cond_32
    :goto_22
    move-object/from16 v20, v0

    move-object v3, v1

    move-object v5, v2

    move v8, v4

    move/from16 v16, v6

    goto :goto_25

    :cond_33
    const/4 v3, 0x0

    const/4 v7, 0x0

    :goto_23
    move-object v5, v7

    goto :goto_21

    :goto_24
    if-eqz v3, :cond_34

    .line 206
    new-instance v8, Lcom/google/android/gms/internal/ads/zzt;

    .line 217
    invoke-direct {v8}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    .line 218
    invoke-virtual {v8, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 219
    invoke-virtual {v8, v3}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 220
    invoke-virtual {v8, v2}, Lcom/google/android/gms/internal/ads/zzt;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 221
    invoke-virtual {v8, v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzs(J)Lcom/google/android/gms/internal/ads/zzt;

    .line 222
    invoke-virtual {v8, v7}, Lcom/google/android/gms/internal/ads/zzt;->zzq(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzt;

    .line 223
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v3

    iput-object v3, v10, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    :cond_34
    move-object/from16 v20, v0

    move-object v3, v1

    move-object v5, v2

    move v8, v4

    :goto_25
    move/from16 v17, v9

    move-object v9, v10

    move v0, v12

    move/from16 v43, v13

    move-wide/from16 v45, v14

    move/from16 v62, v32

    move/from16 v19, v36

    move/from16 v49, v37

    move-wide/from16 v50, v41

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v13, -0x1

    move-object/from16 v36, v11

    goto/16 :goto_5b

    :cond_35
    :goto_26
    move-object/from16 v8, p4

    move/from16 v7, p6

    move v5, v4

    move/from16 v16, v6

    move/from16 v17, v9

    move-object v9, v10

    move/from16 v43, v13

    move/from16 v10, v31

    move/from16 v4, v32

    move/from16 v49, v37

    move-wide/from16 v50, v41

    const/4 v13, 0x0

    move-object v6, v2

    move v2, v3

    move/from16 v3, v36

    .line 205
    invoke-static/range {v1 .. v10}, Lcom/google/android/gms/internal/ads/zzaku;->zzn(Lcom/google/android/gms/internal/ads/zzes;IIIILjava/lang/String;ZLcom/google/android/gms/internal/ads/zzq;Lcom/google/android/gms/internal/ads/zzakq;I)V

    move v7, v4

    move v4, v3

    move-object v3, v1

    move-object v1, v8

    move-object/from16 v20, v0

    move/from16 v19, v4

    move v8, v5

    move-object v5, v6

    move/from16 v62, v7

    move/from16 v31, v10

    move-object/from16 v36, v11

    move v0, v12

    move-object v2, v13

    move-wide/from16 v45, v14

    const/4 v1, 0x3

    const/4 v13, -0x1

    goto/16 :goto_5b

    :cond_36
    :goto_27
    move/from16 v16, v6

    move/from16 v17, v9

    move-object v9, v10

    move/from16 v43, v13

    move/from16 v10, v31

    move/from16 v7, v32

    move/from16 v49, v37

    move-wide/from16 v50, v41

    move-object v6, v2

    move v13, v3

    move v2, v4

    move/from16 v4, v36

    move-object v3, v1

    move-object/from16 v1, p4

    add-int/lit8 v8, v4, 0x10

    .line 53
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/16 v8, 0x10

    .line 54
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 55
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v8

    move/from16 v31, v10

    .line 56
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v10

    move-object/from16 v36, v11

    const/16 v11, 0x32

    .line 57
    invoke-virtual {v3, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v11

    move-object/from16 v20, v0

    const v0, 0x656e6376

    if-ne v13, v0, :cond_39

    .line 58
    invoke-static {v3, v4, v7}, Lcom/google/android/gms/internal/ads/zzaku;->zzq(Lcom/google/android/gms/internal/ads/zzes;II)Landroid/util/Pair;

    move-result-object v13

    if-eqz v13, :cond_38

    .line 59
    iget-object v0, v13, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v1, :cond_37

    move/from16 v19, v0

    const/16 v28, 0x0

    goto :goto_28

    :cond_37
    move/from16 v19, v0

    .line 60
    iget-object v0, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/ads/zzalt;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzalt;->zzb:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzq;->zzb(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzq;

    move-result-object v0

    move-object/from16 v28, v0

    .line 59
    :goto_28
    iget-object v0, v9, Lcom/google/android/gms/internal/ads/zzakq;->zza:[Lcom/google/android/gms/internal/ads/zzalt;

    .line 61
    iget-object v13, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v13, Lcom/google/android/gms/internal/ads/zzalt;

    aput-object v13, v0, v31

    move/from16 v0, v19

    goto :goto_29

    :cond_38
    move-object/from16 v28, v1

    .line 62
    :goto_29
    invoke-virtual {v3, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    move v13, v0

    move-object/from16 v0, v28

    goto :goto_2a

    :cond_39
    move-object v0, v1

    :goto_2a
    const v1, 0x6d317620

    if-ne v13, v1, :cond_3a

    const-string v1, "video/mpeg"

    move/from16 v77, v13

    move-object v13, v1

    move/from16 v1, v77

    goto :goto_2b

    :cond_3a
    const v1, 0x48323633

    if-ne v13, v1, :cond_3b

    .line 174
    const-string v13, "video/3gpp"

    goto :goto_2b

    :cond_3b
    move v1, v13

    const/4 v13, 0x0

    :goto_2b
    const/high16 v19, 0x3f800000    # 1.0f

    move-object/from16 v42, v0

    move/from16 v59, v2

    move-object/from16 v41, v6

    move/from16 v58, v8

    move/from16 v57, v10

    move v8, v11

    move/from16 v53, v12

    move-object v2, v13

    move-wide/from16 v45, v14

    move/from16 v60, v19

    const/16 v0, 0x8

    const/4 v6, -0x1

    const/16 v10, 0x8

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v14, 0x0

    const/4 v15, -0x1

    const/16 v28, 0x0

    const/16 v32, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v44, -0x1

    const/16 v47, -0x1

    const/16 v52, 0x0

    const/16 v54, -0x1

    const/16 v55, 0x0

    const/16 v56, -0x1

    const/16 v61, 0x0

    move/from16 v19, v4

    const/4 v4, -0x1

    :goto_2c
    sub-int v13, v8, v19

    if-ge v13, v7, :cond_87

    .line 63
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v13

    .line 64
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v62

    if-nez v62, :cond_3d

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v62

    move/from16 v63, v8

    sub-int v8, v62, v19

    if-ne v8, v7, :cond_3c

    goto/16 :goto_57

    :cond_3c
    const/4 v8, 0x0

    goto :goto_2d

    :cond_3d
    move/from16 v63, v8

    move/from16 v8, v62

    :goto_2d
    if-lez v8, :cond_3e

    move/from16 v62, v7

    const/4 v7, 0x1

    goto :goto_2e

    :cond_3e
    move/from16 v62, v7

    const/4 v7, 0x0

    .line 65
    :goto_2e
    invoke-static {v7, v5}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 66
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    move/from16 v64, v13

    const v13, 0x61766343

    if-ne v7, v13, :cond_41

    add-int/lit8 v13, v64, 0x8

    if-nez v2, :cond_3f

    const/4 v0, 0x1

    goto :goto_2f

    :cond_3f
    const/4 v0, 0x0

    :goto_2f
    const/4 v2, 0x0

    .line 67
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 68
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 69
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaek;->zza(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzaek;

    move-result-object v0

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaek;->zza:Ljava/util/List;

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzb:I

    iput v4, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzc:I

    if-nez v55, :cond_40

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzk:F

    move/from16 v60, v4

    const/4 v4, 0x0

    goto :goto_30

    :cond_40
    const/4 v4, 0x1

    :goto_30
    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzl:Ljava/lang/String;

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzj:I

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzg:I

    iget v11, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzh:I

    iget v12, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzi:I

    iget v13, v0, Lcom/google/android/gms/internal/ads/zzaek;->zze:I

    iget v0, v0, Lcom/google/android/gms/internal/ads/zzaek;->zzf:I

    const-string v32, "video/avc"

    move/from16 v66, v1

    move/from16 v55, v4

    move-object/from16 v69, v5

    move/from16 v47, v7

    move-object/from16 v67, v9

    move v4, v10

    move-object/from16 v65, v32

    const/4 v1, 0x3

    move v10, v0

    move-object/from16 v32, v6

    move v6, v12

    move v0, v13

    const/4 v13, -0x1

    move v12, v11

    move-object v11, v2

    :goto_31
    const/4 v2, 0x0

    goto/16 :goto_56

    :cond_41
    const v13, 0x68766343

    if-ne v7, v13, :cond_45

    add-int/lit8 v13, v64, 0x8

    if-nez v2, :cond_42

    const/4 v0, 0x1

    goto :goto_32

    :cond_42
    const/4 v0, 0x0

    :goto_32
    const/4 v2, 0x0

    .line 70
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 71
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 72
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzafz;->zza(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzafz;

    move-result-object v0

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzafz;->zza:Ljava/util/List;

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzb:I

    iput v4, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzc:I

    if-nez v55, :cond_43

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzl:F

    move/from16 v60, v4

    const/4 v4, 0x0

    goto :goto_33

    :cond_43
    const/4 v4, 0x1

    :goto_33
    iget v6, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzm:I

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzc:I

    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzn:Ljava/lang/String;

    iget v11, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzk:I

    const/4 v13, -0x1

    if-eq v11, v13, :cond_44

    goto :goto_34

    :cond_44
    move v11, v15

    :goto_34
    iget v12, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzd:I

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzafz;->zze:I

    iget v15, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzh:I

    iget v13, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzi:I

    move-object/from16 v32, v2

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzj:I

    move/from16 v44, v2

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzf:I

    move/from16 v47, v2

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzg:I

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzafz;->zzo:Lcom/google/android/gms/internal/ads/zzgl;

    const-string v54, "video/hevc"

    move/from16 v66, v1

    move/from16 v55, v4

    move-object/from16 v69, v5

    move-object/from16 v67, v9

    move/from16 v56, v12

    move v12, v13

    move v4, v15

    move-object/from16 v65, v54

    const/4 v1, 0x3

    const/4 v13, -0x1

    move v15, v11

    move/from16 v54, v14

    move-object/from16 v11, v32

    move-object v14, v0

    move-object/from16 v32, v10

    move/from16 v0, v47

    move v10, v2

    move/from16 v47, v6

    move/from16 v6, v44

    const/4 v2, 0x0

    move/from16 v44, v7

    goto/16 :goto_56

    :cond_45
    const v13, 0x6c687643

    if-ne v7, v13, :cond_52

    add-int/lit8 v13, v64, 0x8

    const-string v7, "video/hevc"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v7, "lhvC must follow hvcC atom"

    .line 73
    invoke-static {v2, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    if-eqz v14, :cond_47

    iget-object v2, v14, Lcom/google/android/gms/internal/ads/zzgl;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 74
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v2

    const/4 v7, 0x2

    if-lt v2, v7, :cond_46

    const/4 v2, 0x1

    goto :goto_35

    :cond_46
    const/4 v2, 0x0

    goto :goto_35

    :cond_47
    const/4 v2, 0x0

    const/4 v14, 0x0

    :goto_35
    const-string v7, "must have at least two layers"

    .line 75
    invoke-static {v2, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 76
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 261
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    move-object v2, v14

    check-cast v2, Lcom/google/android/gms/internal/ads/zzgl;

    invoke-static {v3, v14}, Lcom/google/android/gms/internal/ads/zzafz;->zzb(Lcom/google/android/gms/internal/ads/zzes;Lcom/google/android/gms/internal/ads/zzgl;)Lcom/google/android/gms/internal/ads/zzafz;

    move-result-object v2

    iget v7, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzc:I

    iget v13, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzb:I

    if-ne v7, v13, :cond_48

    const/4 v7, 0x1

    goto :goto_36

    :cond_48
    const/4 v7, 0x0

    :goto_36
    const-string v13, "nalUnitLengthFieldLength must be same for both hvcC and lhvC atoms"

    .line 78
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    iget v7, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzh:I

    const/4 v13, -0x1

    if-eq v7, v13, :cond_4a

    if-ne v4, v7, :cond_49

    const/4 v7, 0x1

    goto :goto_37

    :cond_49
    const/4 v7, 0x0

    :goto_37
    const-string v13, "colorSpace must be the same for both views"

    .line 79
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    :cond_4a
    iget v7, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzi:I

    const/4 v13, -0x1

    if-eq v7, v13, :cond_4c

    if-ne v12, v7, :cond_4b

    const/4 v7, 0x1

    goto :goto_38

    :cond_4b
    const/4 v7, 0x0

    :goto_38
    const-string v13, "colorRange must be the same for both views"

    .line 80
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    :cond_4c
    iget v7, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzj:I

    const/4 v13, -0x1

    if-eq v7, v13, :cond_4e

    if-ne v6, v7, :cond_4d

    const/4 v7, 0x1

    goto :goto_39

    :cond_4d
    const/4 v7, 0x0

    :goto_39
    const-string v13, "colorTransfer must be the same for both views"

    .line 81
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    :cond_4e
    iget v7, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzf:I

    if-ne v0, v7, :cond_4f

    const/4 v7, 0x1

    goto :goto_3a

    :cond_4f
    const/4 v7, 0x0

    :goto_3a
    const-string v13, "bitdepthLuma must be the same for both views"

    .line 82
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    iget v7, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzg:I

    if-ne v10, v7, :cond_50

    const/4 v7, 0x1

    goto :goto_3b

    :cond_50
    const/4 v7, 0x0

    :goto_3b
    const-string v13, "bitdepthChroma must be the same for both views"

    .line 83
    invoke-static {v7, v13}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    if-eqz v11, :cond_51

    .line 84
    sget v7, Lcom/google/android/gms/internal/ads/zzgvm;->zzd:I

    new-instance v7, Lcom/google/android/gms/internal/ads/zzgvj;

    .line 85
    invoke-direct {v7}, Lcom/google/android/gms/internal/ads/zzgvj;-><init>()V

    .line 86
    invoke-virtual {v7, v11}, Lcom/google/android/gms/internal/ads/zzgvj;->zzh(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/ads/zzgvj;

    iget-object v11, v2, Lcom/google/android/gms/internal/ads/zzafz;->zza:Ljava/util/List;

    .line 87
    invoke-virtual {v7, v11}, Lcom/google/android/gms/internal/ads/zzgvj;->zzh(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/ads/zzgvj;

    .line 88
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzgvj;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v11

    goto :goto_3c

    :cond_51
    const-string v7, "initializationData must be already set from hvcC atom"

    const/4 v13, 0x0

    .line 89
    invoke-static {v13, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 88
    :goto_3c
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzafz;->zzn:Ljava/lang/String;

    const-string v7, "video/mv-hevc"

    move/from16 v66, v1

    move-object/from16 v32, v2

    move-object/from16 v69, v5

    move-object/from16 v65, v7

    move-object/from16 v67, v9

    goto/16 :goto_4b

    :cond_52
    const v13, 0x76657875

    if-ne v7, v13, :cond_63

    add-int/lit8 v13, v64, 0x8

    .line 90
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    move-object/from16 v65, v2

    move v13, v7

    const/4 v7, 0x0

    :goto_3d
    sub-int v2, v13, v64

    if-ge v2, v8, :cond_5b

    .line 91
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 92
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    if-lez v2, :cond_53

    move/from16 v66, v13

    const/4 v13, 0x1

    goto :goto_3e

    :cond_53
    move/from16 v66, v13

    const/4 v13, 0x0

    .line 93
    :goto_3e
    invoke-static {v13, v5}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 94
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v13

    move-object/from16 v67, v9

    const v9, 0x65796573

    if-ne v13, v9, :cond_5a

    add-int/lit8 v13, v66, 0x8

    .line 95
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    :goto_3f
    sub-int v9, v7, v66

    if-ge v9, v2, :cond_59

    .line 96
    invoke-virtual {v3, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 97
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    if-lez v9, :cond_54

    const/4 v13, 0x1

    goto :goto_40

    :cond_54
    const/4 v13, 0x0

    .line 98
    :goto_40
    invoke-static {v13, v5}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 99
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v13

    move/from16 v68, v2

    const v2, 0x73747269

    if-ne v13, v2, :cond_58

    const/4 v2, 0x4

    .line 100
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 101
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v7

    and-int/lit8 v9, v7, 0x1

    and-int/lit8 v13, v7, 0x2

    const/4 v2, 0x2

    if-ne v13, v2, :cond_55

    const/4 v2, 0x1

    goto :goto_41

    :cond_55
    const/4 v2, 0x0

    :goto_41
    and-int/lit8 v7, v7, 0x8

    const/16 v13, 0x8

    if-ne v7, v13, :cond_56

    const/4 v7, 0x1

    goto :goto_42

    :cond_56
    const/4 v7, 0x0

    :goto_42
    const/4 v13, 0x1

    if-eq v13, v9, :cond_57

    move/from16 v48, v13

    const/4 v9, 0x0

    goto :goto_43

    :cond_57
    move v9, v13

    move/from16 v48, v9

    :goto_43
    new-instance v13, Lcom/google/android/gms/internal/ads/zzakm;

    move-object/from16 v69, v5

    new-instance v5, Lcom/google/android/gms/internal/ads/zzakp;

    .line 102
    invoke-direct {v5, v9, v2, v7}, Lcom/google/android/gms/internal/ads/zzakp;-><init>(ZZZ)V

    invoke-direct {v13, v5}, Lcom/google/android/gms/internal/ads/zzakm;-><init>(Lcom/google/android/gms/internal/ads/zzakp;)V

    move-object v7, v13

    goto :goto_44

    :cond_58
    move-object/from16 v69, v5

    const/16 v48, 0x1

    add-int/2addr v7, v9

    move/from16 v2, v68

    goto :goto_3f

    :cond_59
    move/from16 v68, v2

    move-object/from16 v69, v5

    const/16 v48, 0x1

    const/4 v7, 0x0

    goto :goto_44

    :cond_5a
    move/from16 v68, v2

    move-object/from16 v69, v5

    const/16 v48, 0x1

    :goto_44
    add-int v13, v66, v68

    move-object/from16 v9, v67

    move-object/from16 v5, v69

    goto/16 :goto_3d

    :cond_5b
    move-object/from16 v69, v5

    move-object/from16 v67, v9

    const/16 v48, 0x1

    if-nez v7, :cond_5c

    const/4 v2, 0x0

    goto :goto_45

    .line 105
    :cond_5c
    new-instance v2, Lcom/google/android/gms/internal/ads/zzakt;

    invoke-direct {v2, v7}, Lcom/google/android/gms/internal/ads/zzakt;-><init>(Lcom/google/android/gms/internal/ads/zzakm;)V

    :goto_45
    if-eqz v2, :cond_61

    if-eqz v14, :cond_5d

    .line 102
    iget-object v5, v14, Lcom/google/android/gms/internal/ads/zzgl;->zza:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 103
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzgvm;->size()I

    move-result v5

    const/4 v7, 0x2

    if-lt v5, v7, :cond_5e

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakt;->zza()Z

    move-result v5

    const-string v7, "both eye views must be marked as available"

    .line 104
    invoke-static {v5, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakt;->zzb()Lcom/google/android/gms/internal/ads/zzakm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakm;->zza()Lcom/google/android/gms/internal/ads/zzakp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakp;->zzc()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const-string v5, "for MV-HEVC, eye_views_reversed must be set to false"

    .line 105
    invoke-static {v2, v5}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    goto :goto_46

    :cond_5d
    const/4 v14, 0x0

    :cond_5e
    const/4 v13, -0x1

    if-ne v15, v13, :cond_60

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakt;->zzb()Lcom/google/android/gms/internal/ads/zzakm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakm;->zza()Lcom/google/android/gms/internal/ads/zzakp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzakp;->zzc()Z

    move-result v2

    move/from16 v13, v48

    move/from16 v66, v1

    const/4 v1, 0x3

    if-eq v13, v2, :cond_5f

    const/4 v2, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x4

    goto/16 :goto_56

    :cond_5f
    const/4 v2, 0x0

    const/4 v13, -0x1

    const/4 v15, 0x5

    goto/16 :goto_56

    :cond_60
    move/from16 v66, v1

    const/4 v1, 0x3

    goto/16 :goto_31

    :cond_61
    :goto_46
    move/from16 v71, v0

    move/from16 v66, v1

    move/from16 v70, v10

    move/from16 v76, v12

    move-object/from16 v68, v14

    const/4 v1, 0x3

    const/4 v2, 0x0

    :cond_62
    :goto_47
    const/4 v13, -0x1

    goto/16 :goto_55

    :cond_63
    move-object/from16 v65, v2

    move-object/from16 v69, v5

    move-object/from16 v67, v9

    const v2, 0x64766343

    if-eq v7, v2, :cond_85

    const v2, 0x64767643

    if-eq v7, v2, :cond_85

    const v2, 0x64767743

    if-ne v7, v2, :cond_64

    goto/16 :goto_54

    :cond_64
    const v2, 0x76706343

    if-ne v7, v2, :cond_69

    add-int/lit8 v13, v64, 0xc

    if-nez v65, :cond_65

    const/4 v0, 0x1

    goto :goto_48

    :cond_65
    const/4 v0, 0x0

    :goto_48
    const/4 v2, 0x0

    .line 107
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 108
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 109
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    int-to-byte v0, v0

    .line 110
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    int-to-byte v2, v2

    .line 111
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v4

    shr-int/lit8 v5, v4, 0x4

    shr-int/lit8 v6, v4, 0x1

    const v7, 0x76703038

    if-ne v1, v7, :cond_66

    const-string v7, "video/x-vnd.on2.vp8"

    goto :goto_49

    .line 115
    :cond_66
    const-string v7, "video/x-vnd.on2.vp9"

    .line 111
    :goto_49
    const-string v9, "video/x-vnd.on2.vp9"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_67

    and-int/lit8 v6, v6, 0x7

    int-to-byte v9, v5

    int-to-byte v6, v6

    .line 112
    invoke-static {v0, v2, v9, v6}, Lcom/google/android/gms/internal/ads/zzdp;->zza(BBBB)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v11

    :cond_67
    and-int/lit8 v0, v4, 0x1

    .line 113
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    .line 114
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v4

    .line 115
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v2

    const/4 v13, 0x1

    if-eq v13, v0, :cond_68

    const/4 v6, 0x2

    goto :goto_4a

    :cond_68
    const/4 v6, 0x1

    :goto_4a
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v0

    move/from16 v66, v1

    move v4, v2

    move v10, v5

    move v12, v6

    move-object/from16 v65, v7

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v13, -0x1

    move v6, v0

    move v0, v10

    goto/16 :goto_56

    :cond_69
    const v2, 0x61763143

    if-ne v7, v2, :cond_6a

    add-int/lit8 v13, v64, 0x8

    add-int/lit8 v0, v8, -0x8

    .line 116
    new-array v2, v0, [B

    const/4 v7, 0x0

    .line 117
    invoke-virtual {v3, v2, v7, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 118
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    .line 119
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 120
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaku;->zzk(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzi;

    move-result-object v2

    iget v4, v2, Lcom/google/android/gms/internal/ads/zzi;->zzf:I

    iget v5, v2, Lcom/google/android/gms/internal/ads/zzi;->zzg:I

    iget v6, v2, Lcom/google/android/gms/internal/ads/zzi;->zzb:I

    iget v7, v2, Lcom/google/android/gms/internal/ads/zzi;->zzc:I

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzi;->zzd:I

    const-string v9, "video/av01"

    move-object v11, v0

    move/from16 v66, v1

    move v0, v4

    move v10, v5

    move v4, v6

    move v12, v7

    move-object/from16 v65, v9

    const/4 v1, 0x3

    const/4 v13, -0x1

    move v6, v2

    goto/16 :goto_31

    :cond_6a
    const v2, 0x636c6c69

    if-ne v7, v2, :cond_6c

    if-nez v28, :cond_6b

    .line 121
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzaku;->zzm()Ljava/nio/ByteBuffer;

    move-result-object v28

    :cond_6b
    move-object/from16 v2, v28

    const/16 v5, 0x15

    .line 122
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 123
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v5

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 124
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v5

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move/from16 v66, v1

    move-object/from16 v28, v2

    :goto_4b
    const/4 v1, 0x3

    const/4 v2, 0x0

    :goto_4c
    const/4 v13, -0x1

    goto/16 :goto_56

    :cond_6c
    const v2, 0x6d646376

    if-ne v7, v2, :cond_6e

    if-nez v28, :cond_6d

    .line 125
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzaku;->zzm()Ljava/nio/ByteBuffer;

    move-result-object v28

    :cond_6d
    move-object/from16 v2, v28

    .line 126
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v5

    .line 127
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v7

    .line 128
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v9

    .line 129
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v13

    move/from16 v66, v1

    .line 130
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v1

    move-object/from16 v68, v14

    .line 131
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v14

    move/from16 v70, v10

    .line 132
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v10

    move/from16 v71, v0

    .line 133
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v0

    .line 134
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v72

    .line 135
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v74

    move/from16 v76, v12

    const/4 v12, 0x1

    .line 136
    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 137
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 138
    invoke-virtual {v2, v14}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 139
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 140
    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 141
    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 142
    invoke-virtual {v2, v13}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 143
    invoke-virtual {v2, v10}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 144
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v0, 0x2710

    div-long v0, v72, v0

    long-to-int v0, v0

    int-to-short v0, v0

    .line 145
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const-wide/16 v0, 0x2710

    div-long v0, v74, v0

    long-to-int v0, v0

    int-to-short v0, v0

    .line 146
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-object/from16 v28, v2

    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    goto :goto_4b

    :cond_6e
    move/from16 v71, v0

    move/from16 v66, v1

    move/from16 v70, v10

    move/from16 v76, v12

    move-object/from16 v68, v14

    const v0, 0x64323633

    if-ne v7, v0, :cond_70

    if-nez v65, :cond_6f

    const/4 v0, 0x1

    goto :goto_4d

    :cond_6f
    const/4 v0, 0x0

    :goto_4d
    const/4 v2, 0x0

    .line 147
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    const-string v0, "video/3gpp"

    move-object/from16 v65, v0

    goto :goto_4f

    :cond_70
    const/4 v2, 0x0

    const v0, 0x65736473

    if-ne v7, v0, :cond_73

    if-nez v65, :cond_71

    const/4 v0, 0x1

    goto :goto_4e

    :cond_71
    const/4 v0, 0x0

    .line 148
    :goto_4e
    invoke-static {v0, v2}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    move/from16 v0, v64

    .line 149
    invoke-static {v3, v0}, Lcom/google/android/gms/internal/ads/zzaku;->zzo(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzakl;->zza()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzakl;->zzb()[B

    move-result-object v5

    if-eqz v5, :cond_72

    .line 150
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v5

    move-object/from16 v38, v0

    move-object/from16 v65, v1

    move-object v11, v5

    goto :goto_4f

    :cond_72
    move-object/from16 v38, v0

    move-object/from16 v65, v1

    goto :goto_4f

    :cond_73
    move/from16 v0, v64

    const v1, 0x62747274

    if-ne v7, v1, :cond_74

    .line 151
    invoke-static {v3, v0}, Lcom/google/android/gms/internal/ads/zzaku;->zzp(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakj;

    move-result-object v0

    move-object/from16 v37, v0

    :goto_4f
    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    const/4 v1, 0x3

    goto/16 :goto_4c

    :cond_74
    const v1, 0x70617370

    if-ne v7, v1, :cond_75

    add-int/lit8 v13, v0, 0x8

    .line 152
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 153
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v0

    .line 154
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v1

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    move/from16 v60, v0

    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    const/4 v1, 0x3

    const/4 v13, -0x1

    const/16 v55, 0x1

    goto/16 :goto_56

    :cond_75
    const v1, 0x73763364

    if-ne v7, v1, :cond_78

    add-int/lit8 v13, v0, 0x8

    :goto_50
    sub-int v1, v13, v0

    if-ge v1, v8, :cond_77

    .line 155
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 156
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v1

    add-int/2addr v1, v13

    .line 157
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v5

    const v7, 0x70726f6a

    if-ne v5, v7, :cond_76

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v0

    .line 158
    invoke-static {v0, v13, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    move-object/from16 v52, v0

    goto :goto_4f

    :cond_76
    move v13, v1

    goto :goto_50

    :cond_77
    move-object/from16 v52, v2

    goto :goto_4f

    :cond_78
    const v1, 0x73743364

    if-ne v7, v1, :cond_7d

    .line 159
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    const/4 v1, 0x3

    .line 160
    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    if-nez v0, :cond_62

    .line 161
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    if-eqz v0, :cond_7c

    const/4 v13, 0x1

    if-eq v0, v13, :cond_7b

    const/4 v7, 0x2

    if-eq v0, v7, :cond_7a

    if-eq v0, v1, :cond_79

    goto/16 :goto_47

    :cond_79
    move v15, v1

    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    goto/16 :goto_4c

    :cond_7a
    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    const/4 v13, -0x1

    const/4 v15, 0x2

    goto/16 :goto_56

    :cond_7b
    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    const/4 v13, -0x1

    const/4 v15, 0x1

    goto/16 :goto_56

    :cond_7c
    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    const/4 v13, -0x1

    const/4 v15, 0x0

    goto/16 :goto_56

    :cond_7d
    const/4 v1, 0x3

    const v5, 0x61707643

    if-ne v7, v5, :cond_7e

    add-int/lit8 v13, v0, 0xc

    add-int/lit8 v0, v8, -0xc

    .line 162
    new-array v4, v0, [B

    .line 163
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v7, 0x0

    .line 164
    invoke-virtual {v3, v4, v7, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 165
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzdp;->zzd([B)Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v5

    new-instance v6, Lcom/google/android/gms/internal/ads/zzes;

    .line 167
    invoke-direct {v6, v4}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzaku;->zzl(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzi;

    move-result-object v4

    iget v6, v4, Lcom/google/android/gms/internal/ads/zzi;->zzf:I

    iget v7, v4, Lcom/google/android/gms/internal/ads/zzi;->zzg:I

    iget v9, v4, Lcom/google/android/gms/internal/ads/zzi;->zzb:I

    iget v10, v4, Lcom/google/android/gms/internal/ads/zzi;->zzc:I

    iget v4, v4, Lcom/google/android/gms/internal/ads/zzi;->zzd:I

    const-string v11, "video/apv"

    move-object/from16 v32, v0

    move v0, v6

    move v12, v10

    move-object/from16 v65, v11

    move-object/from16 v14, v68

    const/4 v13, -0x1

    move v6, v4

    move-object v11, v5

    move v10, v7

    move v4, v9

    goto/16 :goto_56

    :cond_7e
    const v0, 0x636f6c72

    if-ne v7, v0, :cond_62

    const/4 v13, -0x1

    if-ne v4, v13, :cond_86

    if-ne v6, v13, :cond_84

    .line 168
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v0

    const v4, 0x6e636c78

    if-eq v0, v4, :cond_80

    const v4, 0x6e636c63

    if-ne v0, v4, :cond_7f

    goto :goto_51

    .line 173
    :cond_7f
    const-string v4, "Unsupported color type: "

    .line 174
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzfy;->zze(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "BoxParsers"

    invoke-static {v4, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    move v4, v13

    move v6, v4

    goto :goto_55

    .line 169
    :cond_80
    :goto_51
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v0

    .line 170
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v4

    const/4 v7, 0x2

    .line 171
    invoke-virtual {v3, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    const/16 v5, 0x13

    if-ne v8, v5, :cond_81

    .line 172
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v6

    and-int/lit16 v6, v6, 0x80

    if-eqz v6, :cond_82

    const/4 v8, 0x1

    goto :goto_52

    :cond_81
    move v5, v8

    :cond_82
    const/4 v8, 0x0

    .line 173
    :goto_52
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v0

    const/4 v12, 0x1

    if-eq v12, v8, :cond_83

    const/4 v6, 0x2

    goto :goto_53

    :cond_83
    const/4 v6, 0x1

    :goto_53
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v4

    move v8, v5

    move v12, v6

    move-object/from16 v14, v68

    move/from16 v10, v70

    move v6, v4

    move v4, v0

    move/from16 v0, v71

    goto :goto_56

    :cond_84
    move v4, v13

    goto :goto_55

    :cond_85
    :goto_54
    move/from16 v71, v0

    move/from16 v66, v1

    move/from16 v70, v10

    move/from16 v76, v12

    move-object/from16 v68, v14

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v13, -0x1

    .line 106
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzft;->zza(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzft;

    move-result-object v0

    move-object/from16 v61, v0

    :cond_86
    :goto_55
    move-object/from16 v14, v68

    move/from16 v10, v70

    move/from16 v0, v71

    move/from16 v12, v76

    :goto_56
    add-int v8, v63, v8

    move/from16 v7, v62

    move-object/from16 v2, v65

    move/from16 v1, v66

    move-object/from16 v9, v67

    move-object/from16 v5, v69

    goto/16 :goto_2c

    :cond_87
    :goto_57
    move/from16 v71, v0

    move-object/from16 v65, v2

    move/from16 v62, v7

    move-object/from16 v67, v9

    move/from16 v70, v10

    move/from16 v76, v12

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v13, -0x1

    if-eqz v61, :cond_88

    move-object/from16 v0, v61

    .line 64
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzft;->zza:Ljava/lang/String;

    const-string v5, "video/dolby-vision"

    goto :goto_58

    :cond_88
    move-object/from16 v0, v32

    move-object/from16 v5, v65

    :goto_58
    if-nez v5, :cond_89

    move-object/from16 v5, v41

    move/from16 v0, v53

    move/from16 v8, v59

    move-object/from16 v9, v67

    goto/16 :goto_5b

    .line 232
    :cond_89
    new-instance v7, Lcom/google/android/gms/internal/ads/zzt;

    .line 175
    invoke-direct {v7}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    move/from16 v8, v59

    .line 176
    invoke-virtual {v7, v8}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 177
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 178
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzk(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v58

    .line 179
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzu(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v57

    .line 180
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzv(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v56

    .line 181
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzw(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v54

    .line 182
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzx(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v60

    .line 183
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzA(F)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v0, v53

    .line 184
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzz(I)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v5, v52

    .line 185
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzB([B)Lcom/google/android/gms/internal/ads/zzt;

    .line 186
    invoke-virtual {v7, v15}, Lcom/google/android/gms/internal/ads/zzt;->zzC(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 187
    invoke-virtual {v7, v11}, Lcom/google/android/gms/internal/ads/zzt;->zzq(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v5, v47

    .line 188
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzp(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v5, v44

    .line 189
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzE(I)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v5, v42

    .line 190
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzr(Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v5, v41

    .line 191
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzt;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    new-instance v9, Lcom/google/android/gms/internal/ads/zzh;

    invoke-direct {v9}, Lcom/google/android/gms/internal/ads/zzh;-><init>()V

    .line 192
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzh;->zza(I)Lcom/google/android/gms/internal/ads/zzh;

    move/from16 v12, v76

    .line 193
    invoke-virtual {v9, v12}, Lcom/google/android/gms/internal/ads/zzh;->zzb(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 194
    invoke-virtual {v9, v6}, Lcom/google/android/gms/internal/ads/zzh;->zzc(I)Lcom/google/android/gms/internal/ads/zzh;

    if-eqz v28, :cond_8a

    .line 195
    invoke-virtual/range {v28 .. v28}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    goto :goto_59

    :cond_8a
    move-object v4, v2

    :goto_59
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzh;->zzd([B)Lcom/google/android/gms/internal/ads/zzh;

    move/from16 v4, v71

    .line 196
    invoke-virtual {v9, v4}, Lcom/google/android/gms/internal/ads/zzh;->zze(I)Lcom/google/android/gms/internal/ads/zzh;

    move/from16 v10, v70

    .line 197
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzh;->zzf(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 198
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object v4

    .line 199
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzD(Lcom/google/android/gms/internal/ads/zzi;)Lcom/google/android/gms/internal/ads/zzt;

    if-eqz v37, :cond_8b

    invoke-virtual/range {v37 .. v37}, Lcom/google/android/gms/internal/ads/zzakj;->zza()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v4

    .line 200
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual/range {v37 .. v37}, Lcom/google/android/gms/internal/ads/zzakj;->zzb()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v4

    .line 201
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzj(I)Lcom/google/android/gms/internal/ads/zzt;

    goto :goto_5a

    :cond_8b
    if-eqz v38, :cond_8c

    .line 204
    invoke-virtual/range {v38 .. v38}, Lcom/google/android/gms/internal/ads/zzakl;->zzc()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v4

    .line 202
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual/range {v38 .. v38}, Lcom/google/android/gms/internal/ads/zzakl;->zzd()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v4

    .line 203
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzj(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 204
    :cond_8c
    :goto_5a
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v4

    move-object/from16 v9, v67

    iput-object v4, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    :goto_5b
    add-int v4, v19, v62

    .line 232
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    add-int/lit8 v4, v31, 0x1

    move v12, v0

    move-object v1, v3

    move v3, v4

    move-object v2, v5

    move v4, v8

    move-object v10, v9

    move/from16 v6, v16

    move/from16 v9, v17

    move-object/from16 v0, v20

    move-object/from16 v11, v36

    move/from16 v13, v43

    move-wide/from16 v14, v45

    move/from16 v5, v49

    move-wide/from16 v7, v50

    const/16 v16, 0x1

    const/16 v28, 0x2

    const/16 v33, 0x0

    goto/16 :goto_1c

    :cond_8d
    move-object/from16 v20, v0

    move/from16 v49, v5

    move-wide/from16 v50, v7

    move-object v9, v10

    move-object/from16 v36, v11

    move-wide/from16 v45, v14

    const/4 v2, 0x0

    move v8, v4

    if-nez p5, :cond_93

    const v0, 0x65647473

    move-object/from16 v1, v35

    .line 233
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v0

    if-eqz v0, :cond_94

    const v3, 0x656c7374

    .line 234
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v0

    if-nez v0, :cond_8e

    move-object v4, v2

    goto :goto_5f

    .line 246
    :cond_8e
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v7, 0x8

    .line 235
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 236
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v3

    .line 237
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v4

    new-array v5, v4, [J

    new-array v6, v4, [J

    const/4 v7, 0x0

    :goto_5c
    if-ge v7, v4, :cond_92

    const/4 v13, 0x1

    if-ne v3, v13, :cond_8f

    .line 238
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v10

    goto :goto_5d

    :cond_8f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v10

    :goto_5d
    aput-wide v10, v5, v7

    if-ne v3, v13, :cond_90

    .line 239
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v10

    goto :goto_5e

    :cond_90
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    int-to-long v10, v10

    :goto_5e
    aput-wide v10, v6, v7

    .line 240
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v10

    if-ne v10, v13, :cond_91

    const/4 v10, 0x2

    .line 241
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_5c

    .line 240
    :cond_91
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported media rate."

    .line 257
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 242
    :cond_92
    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    :goto_5f
    if-eqz v4, :cond_94

    .line 243
    iget-object v0, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [J

    .line 244
    iget-object v3, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v4, v3

    check-cast v4, [J

    move-object/from16 v31, v0

    move-object/from16 v32, v4

    goto :goto_60

    :cond_93
    move-object/from16 v1, v35

    :cond_94
    move-object/from16 v31, v2

    move-object/from16 v32, v31

    :goto_60
    iget-object v0, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    if-nez v0, :cond_95

    move-object/from16 v0, p7

    move-object v4, v2

    goto :goto_62

    :cond_95
    move/from16 v2, v49

    if-eqz v2, :cond_97

    new-instance v3, Lcom/google/android/gms/internal/ads/zzfv;

    invoke-direct {v3, v2}, Lcom/google/android/gms/internal/ads/zzfv;-><init>(I)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzv;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    if-eqz v0, :cond_96

    const/4 v13, 0x1

    new-array v4, v13, [Lcom/google/android/gms/internal/ads/zzao;

    const/16 v33, 0x0

    aput-object v3, v4, v33

    .line 245
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzap;->zzg([Lcom/google/android/gms/internal/ads/zzao;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v0

    goto :goto_61

    :cond_96
    const/4 v13, 0x1

    const/16 v33, 0x0

    .line 248
    new-instance v0, Lcom/google/android/gms/internal/ads/zzap;

    new-array v4, v13, [Lcom/google/android/gms/internal/ads/zzao;

    aput-object v3, v4, v33

    move-wide/from16 v5, v26

    .line 246
    invoke-direct {v0, v5, v6, v4}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    .line 247
    :goto_61
    invoke-virtual {v2, v0}, Lcom/google/android/gms/internal/ads/zzt;->zzl(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzt;

    .line 248
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    :cond_97
    move-object/from16 v27, v0

    move-object/from16 v0, v20

    move-wide/from16 v14, v45

    move-wide/from16 v2, v50

    invoke-static {v14, v15, v2, v3, v0}, Lcom/google/android/gms/internal/ads/zzakn;->zza(JJLjava/lang/String;)J

    move-result-wide v19

    invoke-static {v14, v15, v2, v3, v0}, Lcom/google/android/gms/internal/ads/zzakn;->zzb(JJLjava/lang/String;)J

    move-result-wide v2

    new-instance v16, Lcom/google/android/gms/internal/ads/zzals;

    iget v0, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzd:I

    iget-object v4, v9, Lcom/google/android/gms/internal/ads/zzakq;->zza:[Lcom/google/android/gms/internal/ads/zzalt;

    iget v5, v9, Lcom/google/android/gms/internal/ads/zzakq;->zzc:I

    move/from16 v28, v0

    move-object/from16 v29, v4

    move/from16 v17, v8

    move-wide/from16 v23, v24

    move/from16 v18, v30

    move-wide/from16 v21, v39

    move-wide/from16 v25, v2

    move/from16 v30, v5

    invoke-direct/range {v16 .. v32}, Lcom/google/android/gms/internal/ads/zzals;-><init>(IIJJJJLcom/google/android/gms/internal/ads/zzv;I[Lcom/google/android/gms/internal/ads/zzalt;I[J[J)V

    move-object/from16 v0, p7

    move-object/from16 v4, v16

    .line 249
    :goto_62
    invoke-interface {v0, v4}, Lcom/google/android/gms/internal/ads/zzgsa;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzals;

    if-eqz v2, :cond_98

    const v3, 0x6d646961

    .line 250
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v1

    .line 260
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 250
    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    const v3, 0x6d696e66

    .line 251
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v1

    .line 259
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 252
    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    const v3, 0x7374626c

    .line 253
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v1

    .line 258
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 254
    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    move-object/from16 v3, p1

    const/4 v7, 0x0

    .line 255
    invoke-static {v2, v1, v3, v7}, Lcom/google/android/gms/internal/ads/zzaku;->zzg(Lcom/google/android/gms/internal/ads/zzals;Lcom/google/android/gms/internal/ads/zzfw;Lcom/google/android/gms/internal/ads/zzafy;Z)Lcom/google/android/gms/internal/ads/zzalv;

    move-result-object v1

    move-object/from16 v2, v36

    .line 256
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :cond_98
    move-object/from16 v3, p1

    move-object/from16 v2, v36

    goto/16 :goto_1

    :goto_63
    add-int/lit8 v13, v34, 0x1

    move-object/from16 v0, p0

    move-object v11, v2

    goto/16 :goto_0

    :cond_99
    move-object v2, v11

    return-object v2
.end method

.method public static zzc(Lcom/google/android/gms/internal/ads/zzfx;)Lcom/google/android/gms/internal/ads/zzap;
    .locals 14

    .line 1
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    new-instance v1, Lcom/google/android/gms/internal/ads/zzap;

    const/4 v2, 0x0

    new-array v3, v2, [Lcom/google/android/gms/internal/ads/zzao;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v1, v4, v5, v3}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    .line 2
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v3

    if-lt v3, v0, :cond_15

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v6

    add-int/2addr v6, v3

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    const v8, 0x6d657461

    const/4 v9, 0x0

    if-ne v7, v8, :cond_5

    .line 5
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 6
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 7
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaku;->zzf(Lcom/google/android/gms/internal/ads/zzes;)V

    :goto_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    if-ge v3, v6, :cond_4

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    .line 8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    add-int/2addr v7, v3

    .line 9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    const v10, 0x696c7374

    if-ne v8, v10, :cond_3

    .line 11
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 12
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    new-instance v3, Ljava/util/ArrayList;

    .line 13
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    :goto_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v8

    if-ge v8, v7, :cond_1

    .line 14
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzald;->zzc(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 15
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 16
    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    .line 32
    :cond_2
    new-instance v9, Lcom/google/android/gms/internal/ads/zzap;

    .line 16
    invoke-direct {v9, v3}, Lcom/google/android/gms/internal/ads/zzap;-><init>(Ljava/util/List;)V

    goto :goto_3

    .line 10
    :cond_3
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    goto :goto_1

    .line 17
    :cond_4
    :goto_3
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzap;->zzf(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v1

    goto/16 :goto_a

    :cond_5
    const v8, 0x736d7461

    if-ne v7, v8, :cond_13

    .line 18
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/16 v3, 0xc

    .line 19
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :goto_4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    if-ge v7, v6, :cond_12

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    .line 20
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    .line 21
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    const v11, 0x73617574

    if-ne v10, v11, :cond_11

    const/16 v7, 0x10

    if-ge v8, v7, :cond_6

    goto/16 :goto_9

    :cond_6
    const/4 v7, 0x4

    .line 23
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    const/4 v7, -0x1

    move v8, v2

    move v10, v8

    :goto_5
    const/4 v11, 0x2

    const/4 v12, 0x1

    if-ge v8, v11, :cond_9

    .line 24
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v11

    .line 25
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v13

    if-nez v11, :cond_7

    move v7, v13

    goto :goto_6

    :cond_7
    if-ne v11, v12, :cond_8

    move v10, v13

    :cond_8
    :goto_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    :cond_9
    const v8, -0x7fffffff

    if-ne v7, v3, :cond_a

    const/16 v3, 0xf0

    goto :goto_8

    :cond_a
    const/16 v11, 0xd

    if-ne v7, v11, :cond_b

    const/16 v3, 0x78

    goto :goto_8

    :cond_b
    const/16 v11, 0x15

    if-eq v7, v11, :cond_d

    :cond_c
    :goto_7
    move v3, v8

    goto :goto_8

    .line 26
    :cond_d
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v7

    if-lt v7, v0, :cond_c

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v7

    add-int/2addr v7, v0

    if-le v7, v6, :cond_e

    goto :goto_7

    .line 27
    :cond_e
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    .line 28
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v11

    if-lt v7, v3, :cond_c

    const v3, 0x73726672

    if-eq v11, v3, :cond_f

    goto :goto_7

    .line 29
    :cond_f
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzF()I

    move-result v3

    :goto_8
    if-ne v3, v8, :cond_10

    goto :goto_9

    .line 25
    :cond_10
    new-instance v9, Lcom/google/android/gms/internal/ads/zzap;

    new-array v7, v12, [Lcom/google/android/gms/internal/ads/zzao;

    new-instance v8, Lcom/google/android/gms/internal/ads/zzaji;

    int-to-float v3, v3

    invoke-direct {v8, v3, v10}, Lcom/google/android/gms/internal/ads/zzaji;-><init>(FI)V

    aput-object v8, v7, v2

    invoke-direct {v9, v4, v5, v7}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    goto :goto_9

    :cond_11
    add-int/2addr v7, v8

    .line 22
    invoke-virtual {p0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    goto/16 :goto_4

    .line 30
    :cond_12
    :goto_9
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzap;->zzf(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v1

    goto :goto_a

    :cond_13
    const v3, -0x56878686

    if-ne v7, v3, :cond_14

    .line 31
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaku;->zzh(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzap;->zzf(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v1

    .line 32
    :cond_14
    :goto_a
    invoke-virtual {p0, v6}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    goto/16 :goto_0

    :cond_15
    return-object v1
.end method

.method public static zzd(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzga;
    .locals 11

    const/16 v0, 0x8

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v0

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v2

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v0

    .line 6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v2

    :goto_0
    move-wide v5, v0

    move-wide v7, v2

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v9

    new-instance v4, Lcom/google/android/gms/internal/ads/zzga;

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzga;-><init>(JJJ)V

    return-object v4
.end method

.method public static zze(Lcom/google/android/gms/internal/ads/zzfw;)Lcom/google/android/gms/internal/ads/zzap;
    .locals 12

    const v0, 0x68646c72    # 4.3148E24f

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v0

    const v1, 0x6b657973

    .line 2
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v1

    const v2, 0x696c7374

    .line 3
    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object p0

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_7

    if-eqz p0, :cond_7

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 4
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzaku;->zzi(Lcom/google/android/gms/internal/ads/zzes;)I

    move-result v0

    const v3, 0x6d647461

    if-eq v0, v3, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v1, 0xc

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v1

    .line 7
    new-array v3, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v6

    const/4 v7, 0x4

    .line 9
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    add-int/lit8 v6, v6, -0x8

    .line 10
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzK(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v6

    .line 11
    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v0, 0x8

    .line 12
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    new-instance v5, Ljava/util/ArrayList;

    .line 13
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 14
    :goto_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v6

    if-le v6, v0, :cond_6

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v6

    .line 15
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    add-int/2addr v6, v7

    .line 16
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ltz v7, :cond_4

    if-ge v7, v1, :cond_4

    .line 18
    aget-object v7, v3, v7

    :goto_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v8

    if-ge v8, v6, :cond_3

    .line 19
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    .line 20
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    const v11, 0x64617461

    if-ne v10, v11, :cond_2

    .line 22
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    .line 23
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    add-int/lit8 v9, v9, -0x10

    .line 24
    new-array v11, v9, [B

    .line 25
    invoke-virtual {p0, v11, v4, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    new-instance v9, Lcom/google/android/gms/internal/ads/zzfu;

    .line 26
    invoke-direct {v9, v7, v11, v10, v8}, Lcom/google/android/gms/internal/ads/zzfu;-><init>(Ljava/lang/String;[BII)V

    goto :goto_3

    :cond_2
    add-int/2addr v8, v9

    .line 21
    invoke-virtual {p0, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    goto :goto_2

    :cond_3
    move-object v9, v2

    :goto_3
    if-eqz v9, :cond_5

    .line 27
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 17
    :cond_4
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x29

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v8, "Skipped metadata with unknown key index: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "BoxParsers"

    invoke-static {v8, v7}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    :cond_5
    :goto_4
    invoke-virtual {p0, v6}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    goto :goto_1

    .line 29
    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_7

    new-instance p0, Lcom/google/android/gms/internal/ads/zzap;

    invoke-direct {p0, v5}, Lcom/google/android/gms/internal/ads/zzap;-><init>(Ljava/util/List;)V

    return-object p0

    :cond_7
    :goto_5
    return-object v2
.end method

.method public static zzf(Lcom/google/android/gms/internal/ads/zzes;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v0

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v1

    const v2, 0x68646c72    # 4.3148E24f

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x4

    .line 3
    :cond_0
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    return-void
.end method

.method public static zzg(Lcom/google/android/gms/internal/ads/zzals;Lcom/google/android/gms/internal/ads/zzfw;Lcom/google/android/gms/internal/ads/zzafy;Z)Lcom/google/android/gms/internal/ads/zzalv;
    .locals 46
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const v3, 0x7374737a

    .line 1
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v5, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzakr;

    .line 2
    invoke-direct {v6, v3, v5}, Lcom/google/android/gms/internal/ads/zzakr;-><init>(Lcom/google/android/gms/internal/ads/zzfx;Lcom/google/android/gms/internal/ads/zzv;)V

    goto :goto_0

    :cond_0
    const v3, 0x73747a32

    .line 3
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v3

    if-eqz v3, :cond_4b

    .line 97
    new-instance v6, Lcom/google/android/gms/internal/ads/zzaks;

    .line 5
    invoke-direct {v6, v3}, Lcom/google/android/gms/internal/ads/zzaks;-><init>(Lcom/google/android/gms/internal/ads/zzfx;)V

    .line 2
    :goto_0
    invoke-interface {v6}, Lcom/google/android/gms/internal/ads/zzako;->zza()I

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzalv;

    new-array v2, v5, [J

    new-array v3, v5, [I

    new-array v4, v5, [J

    new-array v6, v5, [I

    new-array v7, v5, [I

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move-object v5, v4

    const/4 v4, 0x0

    const/4 v8, 0x0

    .line 6
    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/internal/ads/zzalv;-><init>(Lcom/google/android/gms/internal/ads/zzals;[J[II[J[I[IZJI)V

    return-object v0

    :cond_1
    iget v7, v1, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    const/4 v8, 0x2

    const-wide/16 v9, 0x0

    if-ne v7, v8, :cond_2

    iget-wide v11, v1, Lcom/google/android/gms/internal/ads/zzals;->zzf:J

    cmp-long v7, v11, v9

    if-lez v7, :cond_2

    int-to-float v7, v3

    long-to-float v11, v11

    iget-object v12, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v12

    const v13, 0x49742400    # 1000000.0f

    div-float/2addr v11, v13

    div-float/2addr v7, v11

    .line 7
    invoke-virtual {v12, v7}, Lcom/google/android/gms/internal/ads/zzt;->zzy(F)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzals;->zzb(Lcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zzals;

    move-result-object v1

    :cond_2
    const v7, 0x7374636f

    .line 8
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v7

    if-nez v7, :cond_3

    const v7, 0x636f3634

    .line 9
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v7

    .line 141
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    move-object v12, v7

    check-cast v12, Lcom/google/android/gms/internal/ads/zzfx;

    const/4 v12, 0x1

    goto :goto_1

    :cond_3
    move v12, v5

    :goto_1
    const v13, 0x73747363

    .line 10
    invoke-virtual {v0, v13}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v13

    .line 140
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    move-object v14, v13

    check-cast v14, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const v14, 0x73747473

    .line 11
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v14

    .line 139
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    move-object v15, v14

    check-cast v15, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v14, v14, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const v15, 0x73747373

    .line 12
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v15

    if-eqz v15, :cond_4

    iget-object v15, v15, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    goto :goto_2

    :cond_4
    const/4 v15, 0x0

    :goto_2
    const v4, 0x63747473

    .line 13
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    iget-object v4, v7, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    new-instance v7, Lcom/google/android/gms/internal/ads/zzakk;

    .line 14
    invoke-direct {v7, v13, v4, v12}, Lcom/google/android/gms/internal/ads/zzakk;-><init>(Lcom/google/android/gms/internal/ads/zzes;Lcom/google/android/gms/internal/ads/zzes;Z)V

    const/16 v4, 0xc

    .line 15
    invoke-virtual {v14, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 16
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v12

    const/4 v13, -0x1

    add-int/2addr v12, v13

    .line 17
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v16

    move-wide/from16 v17, v9

    .line 18
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v9

    if-eqz v0, :cond_6

    .line 19
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v10

    goto :goto_4

    :cond_6
    move v10, v5

    :goto_4
    if-eqz v15, :cond_8

    .line 21
    invoke-virtual {v15, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 22
    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v4

    if-lez v4, :cond_7

    .line 23
    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v19

    add-int/lit8 v19, v19, -0x1

    move/from16 v20, v5

    goto :goto_5

    :cond_7
    move/from16 v20, v5

    move/from16 v19, v13

    const/4 v15, 0x0

    goto :goto_5

    :cond_8
    move v4, v5

    move/from16 v20, v4

    move/from16 v19, v13

    :goto_5
    invoke-interface {v6}, Lcom/google/android/gms/internal/ads/zzako;->zzb()I

    move-result v5

    iget-object v8, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    if-eq v5, v13, :cond_b

    move/from16 p0, v13

    iget-object v13, v8, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const/16 v22, 0x1

    const-string v11, "audio/raw"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    const-string v11, "audio/g711-mlaw"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_9

    const-string v11, "audio/g711-alaw"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    :cond_9
    if-nez v12, :cond_c

    if-nez v10, :cond_a

    if-nez v4, :cond_a

    move/from16 v12, v20

    move/from16 v11, v22

    goto :goto_6

    :cond_a
    move/from16 v11, v20

    move v12, v11

    goto :goto_6

    :cond_b
    move/from16 p0, v13

    const/16 v22, 0x1

    :cond_c
    move/from16 v11, v20

    :goto_6
    new-instance v13, Ljava/util/ArrayList;

    .line 24
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-nez v15, :cond_d

    move/from16 v31, v22

    goto :goto_7

    :cond_d
    move/from16 v31, v20

    :goto_7
    if-eqz v11, :cond_12

    iget v0, v7, Lcom/google/android/gms/internal/ads/zzakk;->zza:I

    new-array v3, v0, [J

    new-array v4, v0, [I

    .line 25
    :goto_8
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzakk;->zza()Z

    move-result v6

    if-eqz v6, :cond_e

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzakk;->zzb:I

    iget-wide v10, v7, Lcom/google/android/gms/internal/ads/zzakk;->zzd:J

    .line 26
    aput-wide v10, v3, v6

    iget v10, v7, Lcom/google/android/gms/internal/ads/zzakk;->zzc:I

    .line 27
    aput v10, v4, v6

    goto :goto_8

    :cond_e
    int-to-long v6, v9

    const/16 v9, 0x2000

    .line 28
    div-int/2addr v9, v5

    move/from16 v10, v20

    move v11, v10

    :goto_9
    if-ge v10, v0, :cond_f

    .line 29
    aget v12, v4, v10

    .line 30
    sget-object v14, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    add-int/2addr v12, v9

    add-int/lit8 v12, v12, -0x1

    .line 31
    div-int/2addr v12, v9

    add-int/2addr v11, v12

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    .line 32
    :cond_f
    new-array v10, v11, [J

    .line 33
    new-array v12, v11, [I

    .line 34
    new-array v14, v11, [J

    .line 35
    new-array v15, v11, [I

    move-object/from16 v16, v3

    move-object/from16 v19, v4

    move/from16 p1, v5

    move/from16 v3, v20

    move v4, v3

    move v5, v4

    move/from16 v23, v5

    move/from16 v24, v23

    :goto_a
    if-ge v3, v0, :cond_11

    .line 36
    aget v25, v19, v3

    .line 37
    aget-wide v26, v16, v3

    move/from16 v44, v24

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v23, v44

    move/from16 v44, v25

    move/from16 v25, v3

    move/from16 v3, v44

    :goto_b
    if-lez v3, :cond_10

    .line 38
    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v28

    .line 39
    aput-wide v26, v10, v23

    move/from16 p0, v3

    mul-int v3, p1, v28

    .line 40
    aput v3, v12, v23

    add-int/2addr v5, v3

    .line 41
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    move/from16 p3, v5

    move-wide/from16 v29, v6

    int-to-long v5, v4

    mul-long v6, v29, v5

    .line 42
    aput-wide v6, v14, v23

    .line 43
    aput v22, v15, v23

    .line 44
    aget v3, v12, v23

    int-to-long v5, v3

    add-long v26, v26, v5

    add-int v4, v4, v28

    sub-int v3, p0, v28

    add-int/lit8 v23, v23, 0x1

    move/from16 v5, p3

    move-wide/from16 v6, v29

    goto :goto_b

    :cond_10
    move-wide/from16 v29, v6

    add-int/lit8 v3, v25, 0x1

    move/from16 v6, v23

    move/from16 v23, v0

    move/from16 v0, v24

    move/from16 v24, v6

    move-wide/from16 v6, v29

    goto :goto_a

    :cond_11
    move-wide/from16 v29, v6

    int-to-long v3, v4

    mul-long v6, v29, v3

    int-to-long v3, v5

    move-wide v5, v6

    move-object/from16 v29, v8

    move/from16 v34, v11

    move-object/from16 v26, v12

    move/from16 v27, v23

    :goto_c
    move-object/from16 v25, v10

    goto/16 :goto_1d

    .line 87
    :cond_12
    new-array v5, v3, [J

    new-array v11, v3, [I

    move-object/from16 p1, v0

    new-array v0, v3, [J

    move/from16 p3, v4

    new-array v4, v3, [I

    move/from16 v23, v19

    move-object/from16 v19, v6

    move/from16 v6, v23

    move-object/from16 v29, v8

    move/from16 v33, v10

    move/from16 v32, v12

    move-object/from16 v35, v14

    move-wide/from16 v23, v17

    move-wide/from16 v25, v23

    move-wide/from16 v27, v25

    move/from16 v8, v20

    move v12, v8

    move/from16 v30, v12

    move/from16 v34, v30

    move v10, v9

    move/from16 v9, v34

    :goto_d
    const-string v14, "BoxParsers"

    if-ge v8, v3, :cond_1f

    move-wide/from16 v36, v23

    move/from16 v23, v22

    :goto_e
    if-nez v30, :cond_14

    .line 45
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzakk;->zza()Z

    move-result v23

    if-eqz v23, :cond_13

    move/from16 v24, v3

    iget-wide v2, v7, Lcom/google/android/gms/internal/ads/zzakk;->zzd:J

    move-wide/from16 v36, v2

    iget v2, v7, Lcom/google/android/gms/internal/ads/zzakk;->zzc:I

    move/from16 v30, v2

    move/from16 v3, v24

    goto :goto_e

    :cond_13
    move/from16 v2, v20

    goto :goto_f

    :cond_14
    move/from16 v2, v30

    :goto_f
    move/from16 v24, v3

    if-nez v23, :cond_15

    const-string v2, "Unexpected end of chunk data"

    .line 58
    invoke-static {v14, v2}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    invoke-static {v5, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    .line 60
    invoke-static {v11, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    .line 61
    invoke-static {v0, v8}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    .line 62
    invoke-static {v4, v8}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    move-object v10, v2

    move-object v11, v3

    move-object v15, v4

    move v3, v8

    goto/16 :goto_14

    :cond_15
    if-nez p1, :cond_16

    goto :goto_11

    :cond_16
    :goto_10
    if-nez v34, :cond_18

    if-lez v33, :cond_17

    add-int/lit8 v33, v33, -0x1

    .line 46
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v34

    .line 47
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    goto :goto_10

    :cond_17
    move/from16 v34, v20

    :cond_18
    add-int/lit8 v34, v34, -0x1

    .line 48
    :goto_11
    invoke-interface/range {v19 .. v19}, Lcom/google/android/gms/internal/ads/zzako;->zzc()I

    move-result v3

    move-object/from16 v38, v4

    move-object/from16 v23, v5

    int-to-long v4, v3

    add-long v27, v27, v4

    if-le v3, v12, :cond_19

    move v12, v3

    .line 49
    :cond_19
    aput-wide v36, v23, v8

    .line 50
    aput v3, v11, v8

    move/from16 v30, v2

    int-to-long v2, v9

    add-long v2, v25, v2

    .line 51
    aput-wide v2, v0, v8

    .line 52
    aput v31, v38, v8

    if-ne v8, v6, :cond_1a

    .line 53
    aput v22, v38, v8

    .line 54
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a
    if-eqz v15, :cond_1c

    if-ne v8, v6, :cond_1c

    add-int/lit8 v2, p3, -0x1

    if-lez v2, :cond_1b

    .line 55
    move-object v3, v15

    check-cast v3, Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    move/from16 p3, v2

    move v6, v3

    goto :goto_12

    :cond_1b
    move/from16 p3, v2

    :cond_1c
    :goto_12
    int-to-long v2, v10

    add-long v25, v25, v2

    add-int/lit8 v16, v16, -0x1

    if-nez v16, :cond_1e

    if-lez v32, :cond_1d

    .line 56
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v2

    .line 57
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    add-int/lit8 v32, v32, -0x1

    move/from16 v16, v2

    move v10, v3

    goto :goto_13

    :cond_1d
    move/from16 v16, v20

    :cond_1e
    :goto_13
    add-long v2, v36, v4

    add-int/lit8 v30, v30, -0x1

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v5, v23

    move-object/from16 v4, v38

    move-wide/from16 v44, v2

    move/from16 v3, v24

    move-wide/from16 v23, v44

    goto/16 :goto_d

    :cond_1f
    move/from16 v24, v3

    move-object/from16 v38, v4

    move-object/from16 v23, v5

    move-object/from16 v10, v23

    move-object/from16 v15, v38

    :goto_14
    int-to-long v4, v9

    add-long v6, v25, v4

    if-eqz p1, :cond_21

    :goto_15
    if-lez v33, :cond_21

    .line 63
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v2

    if-eqz v2, :cond_20

    move/from16 v2, v20

    goto :goto_16

    .line 64
    :cond_20
    invoke-virtual/range {p1 .. p1}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    add-int/lit8 v33, v33, -0x1

    goto :goto_15

    :cond_21
    move/from16 v2, v22

    :goto_16
    if-nez p3, :cond_27

    if-nez v16, :cond_26

    if-nez v30, :cond_25

    if-nez v32, :cond_24

    if-nez v34, :cond_23

    if-nez v2, :cond_22

    move-object/from16 p0, v0

    move/from16 p1, v3

    move/from16 v0, v20

    move v2, v0

    move v4, v2

    move v5, v4

    move v8, v5

    move v9, v8

    goto/16 :goto_1a

    :cond_22
    move-object/from16 p0, v0

    move/from16 p1, v3

    move-wide/from16 v23, v6

    goto/16 :goto_1c

    :cond_23
    move-object/from16 p0, v0

    move v0, v2

    move/from16 p1, v3

    move/from16 v2, v20

    move v4, v2

    move v5, v4

    move v8, v5

    goto :goto_19

    :cond_24
    move-object/from16 p0, v0

    move v0, v2

    move/from16 p1, v3

    move/from16 v2, v20

    move v4, v2

    move v5, v4

    goto :goto_18

    :cond_25
    move-object/from16 p0, v0

    move v0, v2

    move/from16 p1, v3

    move/from16 v2, v20

    move v4, v2

    goto :goto_17

    :cond_26
    move-object/from16 p0, v0

    move v0, v2

    move/from16 p1, v3

    move/from16 v4, v16

    move/from16 v2, v20

    :goto_17
    move/from16 v5, v30

    :goto_18
    move/from16 v8, v32

    :goto_19
    move/from16 v9, v34

    goto :goto_1a

    :cond_27
    move-object/from16 p0, v0

    move v0, v2

    move/from16 p1, v3

    move/from16 v4, v16

    move/from16 v5, v30

    move/from16 v8, v32

    move/from16 v9, v34

    move/from16 v2, p3

    .line 63
    :goto_1a
    iget v3, v1, Lcom/google/android/gms/internal/ads/zzals;->zza:I

    .line 65
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    add-int/lit8 v16, v16, 0x42

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v19

    add-int v16, v16, v19

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    add-int/lit8 v16, v16, 0x23

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v19

    add-int v16, v16, v19

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    add-int/lit8 v16, v16, 0x1a

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v19

    add-int v16, v16, v19

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    add-int/lit8 v16, v16, 0x21

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v19

    add-int v16, v16, v19

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    add-int/lit8 v16, v16, 0x24

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v19

    move-wide/from16 v23, v6

    move/from16 v6, v22

    if-eq v6, v0, :cond_28

    const-string v0, ", ctts invalid"

    goto :goto_1b

    .line 66
    :cond_28
    const-string v0, ""

    :goto_1b
    add-int v16, v16, v19

    .line 65
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    add-int v7, v16, v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v7, "Inconsistent stbl box for track "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": remainingSynchronizationSamples "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesInChunk "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingTimestampDeltaChanges "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-static {v14, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1c
    move-object/from16 v14, p0

    move/from16 v34, p1

    move-object/from16 v26, v11

    move-wide/from16 v5, v23

    move-wide/from16 v3, v27

    move/from16 v27, v12

    goto/16 :goto_c

    .line 44
    :goto_1d
    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzals;->zzf:J

    cmp-long v0, v7, v17

    const-wide/32 v23, 0x7fffffff

    if-lez v0, :cond_29

    const-wide/16 v9, 0x8

    mul-long v35, v3, v9

    const-wide/32 v37, 0xf4240

    sget-object v41, Ljava/math/RoundingMode;->HALF_DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v39, v7

    .line 67
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    cmp-long v0, v2, v17

    if-lez v0, :cond_29

    cmp-long v0, v2, v23

    if-gez v0, :cond_29

    invoke-virtual/range {v29 .. v29}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v0

    long-to-int v2, v2

    .line 68
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzals;->zzb(Lcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zzals;

    move-result-object v1

    :cond_29
    iget-wide v9, v1, Lcom/google/android/gms/internal/ads/zzals;->zzc:J

    const-wide/32 v7, 0xf4240

    sget-object v11, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 69
    invoke-static/range {v5 .. v11}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v32

    .line 70
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzgzg;->zzf(Ljava/util/Collection;)[I

    move-result-object v30

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzals;->zzi:[J

    const-wide/32 v2, 0xf4240

    if-nez v0, :cond_2a

    .line 71
    invoke-static {v14, v2, v3, v9, v10}, Lcom/google/android/gms/internal/ads/zzfk;->zzu([JJJ)V

    new-instance v23, Lcom/google/android/gms/internal/ads/zzalv;

    move-object/from16 v24, v1

    move-object/from16 v28, v14

    move-object/from16 v29, v15

    .line 72
    invoke-direct/range {v23 .. v34}, Lcom/google/android/gms/internal/ads/zzalv;-><init>(Lcom/google/android/gms/internal/ads/zzals;[J[II[J[I[IZJI)V

    return-object v23

    :cond_2a
    move-object/from16 v29, v15

    array-length v4, v0

    const/4 v7, 0x1

    if-ne v4, v7, :cond_30

    iget v4, v1, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    if-ne v4, v7, :cond_2e

    .line 73
    array-length v4, v14

    const/4 v7, 0x2

    if-lt v4, v7, :cond_2e

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzals;->zzj:[J

    .line 88
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    check-cast v7, [J

    aget-wide v11, v7, v20

    .line 75
    aget-wide v35, v0, v20

    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzals;->zzd:J

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v39, v7

    move-wide/from16 v37, v9

    .line 76
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    move-wide/from16 v9, v39

    move-wide/from16 v39, v37

    add-long/2addr v7, v11

    add-int/lit8 v15, v4, -0x1

    const/4 v2, 0x4

    .line 77
    invoke-static {v2, v15}, Ljava/lang/Math;->min(II)I

    move-result v2

    move/from16 v3, v20

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v4, v4, -0x4

    .line 78
    invoke-static {v4, v15}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 79
    aget-wide v15, v14, v3

    cmp-long v3, v15, v11

    if-gtz v3, :cond_2d

    aget-wide v2, v14, v2

    cmp-long v2, v11, v2

    if-gez v2, :cond_2d

    aget-wide v2, v14, v4

    cmp-long v2, v2, v7

    if-gez v2, :cond_2d

    const-wide/16 v2, 0x2

    add-long/2addr v2, v5

    cmp-long v2, v7, v2

    if-gtz v2, :cond_2d

    sub-long v2, v5, v7

    move-wide/from16 v7, v17

    .line 80
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    const/16 v20, 0x0

    .line 81
    aget-wide v15, v14, v20

    sub-long v35, v11, v15

    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget v4, v4, Lcom/google/android/gms/internal/ads/zzv;->zzH:I

    int-to-long v11, v4

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v37, v11

    .line 82
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v11

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v35, v2

    .line 83
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v2

    move-wide/from16 v7, v39

    cmp-long v4, v11, v17

    if-nez v4, :cond_2b

    cmp-long v4, v2, v17

    if-eqz v4, :cond_2f

    const-wide/16 v11, 0x0

    :cond_2b
    cmp-long v4, v11, v23

    if-gtz v4, :cond_2f

    cmp-long v4, v2, v23

    if-lez v4, :cond_2c

    goto :goto_1e

    :cond_2c
    long-to-int v4, v11

    move-object/from16 v5, p2

    .line 137
    iput v4, v5, Lcom/google/android/gms/internal/ads/zzafy;->zza:I

    long-to-int v2, v2

    iput v2, v5, Lcom/google/android/gms/internal/ads/zzafy;->zzb:I

    const-wide/32 v2, 0xf4240

    .line 84
    invoke-static {v14, v2, v3, v7, v8}, Lcom/google/android/gms/internal/ads/zzfk;->zzu([JJJ)V

    const/16 v20, 0x0

    .line 85
    aget-wide v37, v0, v20

    const-wide/32 v39, 0xf4240

    sget-object v43, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v41, v9

    .line 86
    invoke-static/range {v37 .. v43}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v32

    new-instance v23, Lcom/google/android/gms/internal/ads/zzalv;

    move-object/from16 v24, v1

    move-object/from16 v28, v14

    .line 87
    invoke-direct/range {v23 .. v34}, Lcom/google/android/gms/internal/ads/zzalv;-><init>(Lcom/google/android/gms/internal/ads/zzals;[J[II[J[I[IZJI)V

    return-object v23

    :cond_2d
    move-wide/from16 v7, v39

    goto :goto_1e

    :cond_2e
    move-wide v7, v9

    :cond_2f
    :goto_1e
    const/4 v2, 0x1

    const/4 v4, 0x1

    goto :goto_1f

    :cond_30
    move-wide v7, v9

    const/4 v2, 0x1

    :goto_1f
    if-ne v4, v2, :cond_32

    const/16 v20, 0x0

    .line 89
    aget-wide v2, v0, v20

    const-wide/16 v17, 0x0

    cmp-long v2, v2, v17

    if-nez v2, :cond_32

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzals;->zzj:[J

    .line 97
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 90
    check-cast v0, [J

    aget-wide v2, v0, v20

    const/4 v0, 0x0

    .line 91
    :goto_20
    array-length v4, v14

    if-ge v0, v4, :cond_31

    .line 92
    aget-wide v9, v14, v0

    sub-long v35, v9, v2

    const-wide/32 v37, 0xf4240

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v39, v7

    .line 93
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v7

    .line 94
    aput-wide v7, v14, v0

    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v7, v39

    goto :goto_20

    :cond_31
    move-wide/from16 v39, v7

    sub-long v35, v5, v2

    const-wide/32 v37, 0xf4240

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 95
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v32

    new-instance v23, Lcom/google/android/gms/internal/ads/zzalv;

    move-object/from16 v24, v1

    move-object/from16 v28, v14

    .line 96
    invoke-direct/range {v23 .. v34}, Lcom/google/android/gms/internal/ads/zzalv;-><init>(Lcom/google/android/gms/internal/ads/zzals;[J[II[J[I[IZJI)V

    return-object v23

    :cond_32
    move-wide/from16 v39, v7

    move-object/from16 v10, v25

    move-object/from16 v12, v26

    move-object/from16 v15, v29

    move/from16 v11, v34

    iget v2, v1, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    const/4 v6, 0x1

    if-ne v2, v6, :cond_33

    const/4 v2, 0x1

    goto :goto_21

    :cond_33
    const/4 v2, 0x0

    :goto_21
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzals;->zzj:[J

    new-array v5, v4, [I

    new-array v4, v4, [I

    .line 138
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 98
    move-object v6, v3

    check-cast v6, [J

    move-object/from16 v16, v3

    move-object/from16 v19, v4

    const/4 v3, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_22
    array-length v4, v0

    if-ge v7, v4, :cond_3d

    move-object/from16 v21, v5

    .line 99
    aget-wide v4, v6, v7

    const-wide/16 v23, -0x1

    cmp-long v23, v4, v23

    if-eqz v23, :cond_3c

    .line 100
    aget-wide v35, v0, v7

    move-object/from16 p0, v6

    move/from16 v23, v7

    iget-wide v6, v1, Lcom/google/android/gms/internal/ads/zzals;->zzd:J

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v37, v39

    move-wide/from16 v39, v6

    .line 101
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v6

    move-wide/from16 v39, v37

    add-long/2addr v6, v4

    move/from16 p1, v9

    const/4 v9, 0x1

    .line 102
    invoke-static {v14, v4, v5, v9, v9}, Lcom/google/android/gms/internal/ads/zzfk;->zzm([JJZZ)I

    move-result v4

    aput v4, v21, v23

    const/4 v4, 0x0

    .line 103
    invoke-static {v14, v6, v7, v2, v4}, Lcom/google/android/gms/internal/ads/zzfk;->zzo([JJZZ)I

    move-result v5

    add-int/lit8 v4, v5, -0x1

    move/from16 v24, v2

    move v9, v5

    move v5, v4

    const/4 v4, 0x0

    .line 104
    :goto_23
    array-length v2, v14

    if-ge v9, v2, :cond_36

    .line 105
    aget-wide v25, v14, v9

    cmp-long v2, v25, v6

    if-gez v2, :cond_34

    move v5, v9

    goto :goto_24

    :cond_34
    add-int/lit8 v4, v4, 0x1

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzv;->zzq:I

    if-le v4, v2, :cond_35

    goto :goto_25

    :cond_35
    :goto_24
    add-int/lit8 v9, v9, 0x1

    goto :goto_23

    :cond_36
    :goto_25
    add-int/lit8 v5, v5, 0x1

    .line 106
    aput v5, v19, v23

    .line 107
    aget v2, v21, v23

    .line 108
    :goto_26
    aget v4, v21, v23

    if-lez v4, :cond_37

    aget v5, v15, v4

    const/16 v22, 0x1

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_38

    add-int/lit8 v4, v4, -0x1

    .line 109
    aput v4, v21, v23

    goto :goto_26

    :cond_37
    const/16 v22, 0x1

    :cond_38
    if-nez v4, :cond_39

    const/16 v20, 0x0

    .line 110
    aget v5, v15, v20

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_3a

    .line 111
    aput v2, v21, v23

    .line 112
    :goto_27
    aget v4, v21, v23

    aget v2, v19, v23

    if-ge v4, v2, :cond_3a

    aget v2, v15, v4

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_3a

    add-int/lit8 v4, v4, 0x1

    .line 113
    aput v4, v21, v23

    const/16 v22, 0x1

    goto :goto_27

    :cond_39
    const/16 v20, 0x0

    .line 114
    :cond_3a
    aget v2, v19, v23

    sub-int v5, v2, v4

    add-int/2addr v8, v5

    if-eq v3, v4, :cond_3b

    const/4 v3, 0x1

    goto :goto_28

    :cond_3b
    move/from16 v3, v20

    :goto_28
    or-int v3, p1, v3

    move v9, v3

    move v3, v2

    goto :goto_29

    :cond_3c
    move/from16 v24, v2

    move-object/from16 p0, v6

    move/from16 v23, v7

    move/from16 p1, v9

    const/16 v20, 0x0

    :goto_29
    add-int/lit8 v7, v23, 0x1

    move-object/from16 v6, p0

    move-object/from16 v5, v21

    move/from16 v2, v24

    goto/16 :goto_22

    :cond_3d
    move-object/from16 v21, v5

    move/from16 p1, v9

    const/16 v20, 0x0

    if-eq v8, v11, :cond_3e

    const/4 v2, 0x1

    goto :goto_2a

    :cond_3e
    move/from16 v2, v20

    :goto_2a
    or-int v2, p1, v2

    if-eqz v2, :cond_3f

    .line 115
    new-array v3, v8, [J

    goto :goto_2b

    :cond_3f
    move-object v3, v10

    :goto_2b
    if-eqz v2, :cond_40

    .line 116
    new-array v4, v8, [I

    goto :goto_2c

    :cond_40
    move-object v4, v12

    :goto_2c
    const/4 v6, 0x1

    if-ne v6, v2, :cond_41

    move/from16 v27, v20

    :cond_41
    if-eqz v2, :cond_42

    .line 117
    new-array v5, v8, [I

    goto :goto_2d

    :cond_42
    move-object v5, v15

    :goto_2d
    if-eqz v2, :cond_43

    new-instance v13, Ljava/util/ArrayList;

    .line 118
    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 119
    :cond_43
    new-array v6, v8, [J

    move/from16 p0, v2

    move/from16 v7, v20

    move v8, v7

    move v9, v8

    move/from16 v11, v27

    const-wide/16 v23, 0x0

    :goto_2e
    array-length v2, v0

    if-ge v7, v2, :cond_49

    .line 120
    aget-wide v32, v16, v7

    .line 121
    aget v2, v21, v7

    move-object/from16 v30, v0

    .line 122
    aget v0, v19, v7

    move-object/from16 v34, v6

    if-eqz p0, :cond_44

    sub-int v6, v0, v2

    .line 123
    invoke-static {v10, v2, v3, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    invoke-static {v12, v2, v4, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 125
    invoke-static {v15, v2, v5, v9, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_44
    :goto_2f
    if-ge v2, v0, :cond_48

    move-object v6, v4

    move-object/from16 v42, v5

    iget-wide v4, v1, Lcom/google/android/gms/internal/ads/zzals;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v25, 0xf4240

    move-wide/from16 v27, v4

    .line 126
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v4

    .line 127
    aget-wide v25, v14, v2

    sub-long v35, v25, v32

    const-wide/32 v37, 0xf4240

    sget-object v41, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 128
    invoke-static/range {v35 .. v41}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v25

    const-wide/16 v17, 0x0

    cmp-long v27, v25, v17

    if-gez v27, :cond_45

    move/from16 v22, v20

    goto :goto_30

    :cond_45
    const/16 v22, 0x1

    :goto_30
    const/16 v27, 0x1

    xor-int/lit8 v28, v22, 0x1

    or-int v8, v28, v8

    add-long v4, v4, v25

    .line 129
    aput-wide v4, v34, v9

    if-eqz p0, :cond_46

    .line 130
    aget v4, v6, v9

    if-le v4, v11, :cond_46

    .line 131
    aget v11, v12, v2

    :cond_46
    if-eqz p0, :cond_47

    if-nez v31, :cond_47

    .line 132
    aget v4, v42, v9

    const/16 v22, 0x1

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_47

    .line 133
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_47
    add-int/lit8 v9, v9, 0x1

    add-int/lit8 v2, v2, 0x1

    move-object v4, v6

    move-object/from16 v5, v42

    goto :goto_2f

    :cond_48
    move-object v6, v4

    move-object/from16 v42, v5

    const-wide/16 v17, 0x0

    .line 134
    aget-wide v4, v30, v7

    add-long v23, v23, v4

    add-int/lit8 v7, v7, 0x1

    move-object v4, v6

    move-object/from16 v0, v30

    move-object/from16 v6, v34

    move-object/from16 v5, v42

    goto/16 :goto_2e

    :cond_49
    move-object/from16 v42, v5

    move-object/from16 v34, v6

    move-object v6, v4

    iget-wide v4, v1, Lcom/google/android/gms/internal/ads/zzals;->zzd:J

    sget-object v29, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v25, 0xf4240

    move-wide/from16 v27, v4

    .line 135
    invoke-static/range {v23 .. v29}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v32

    if-eqz v8, :cond_4a

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v0

    const/4 v2, 0x1

    .line 136
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzt(Z)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzals;->zzb(Lcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zzals;

    move-result-object v1

    :cond_4a
    move-object/from16 v24, v1

    new-instance v23, Lcom/google/android/gms/internal/ads/zzalv;

    .line 137
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzgzg;->zzf(Ljava/util/Collection;)[I

    move-result-object v30

    array-length v0, v3

    move-object/from16 v25, v3

    move-object/from16 v26, v6

    move/from16 v27, v11

    move-object/from16 v28, v34

    move-object/from16 v29, v42

    move/from16 v34, v0

    invoke-direct/range {v23 .. v34}, Lcom/google/android/gms/internal/ads/zzalv;-><init>(Lcom/google/android/gms/internal/ads/zzals;[J[II[J[I[IZJI)V

    return-object v23

    .line 3
    :cond_4b
    const-string v0, "Track has no sample table size information"

    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0
.end method

.method private static zzh(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzap;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzv()S

    move-result v0

    const/4 v1, 0x2

    .line 2
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 3
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzK(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2b

    .line 4
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v1, 0x2d

    .line 5
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 6
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    .line 7
    :try_start_0
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .line 8
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    new-instance v0, Lcom/google/android/gms/internal/ads/zzap;

    const/4 v3, 0x1

    new-array v3, v3, [Lcom/google/android/gms/internal/ads/zzao;

    new-instance v4, Lcom/google/android/gms/internal/ads/zzfz;

    .line 9
    invoke-direct {v4, v2, p0}, Lcom/google/android/gms/internal/ads/zzfz;-><init>(FF)V

    aput-object v4, v3, v1

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static zzi(Lcom/google/android/gms/internal/ads/zzes;)I
    .locals 1

    const/16 v0, 0x10

    .line 1
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result p0

    return p0
.end method

.method private static zzj([BII)Ljava/lang/String;
    .locals 11

    .line 1
    array-length v0, p0

    const/16 v1, 0x40

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x10

    .line 2
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    move v4, v3

    .line 3
    :goto_1
    array-length v5, p0

    add-int/lit8 v5, v5, -0x3

    if-ge v4, v5, :cond_1

    .line 4
    aget-byte v5, p0, v4

    add-int/lit8 v6, v4, 0x1

    aget-byte v6, p0, v6

    add-int/lit8 v7, v4, 0x2

    aget-byte v7, p0, v7

    add-int/lit8 v8, v4, 0x3

    aget-byte v8, p0, v8

    invoke-static {v5, v6, v7, v8}, Lcom/google/android/gms/internal/ads/zzgzg;->zze(BBBB)I

    move-result v5

    shr-int/lit8 v6, v5, 0x10

    .line 5
    sget-object v7, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    shr-int/lit8 v7, v5, 0x8

    const/16 v8, 0xff

    and-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x80

    mul-int/lit16 v9, v7, 0x36fb

    and-int/2addr v6, v8

    div-int/lit16 v9, v9, 0x2710

    add-int/2addr v9, v6

    .line 6
    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    shl-int/2addr v9, v1

    and-int/2addr v5, v8

    add-int/lit8 v5, v5, -0x80

    mul-int/lit16 v7, v7, 0x1c01

    mul-int/lit16 v10, v5, 0xd7f

    div-int/lit16 v10, v10, 0x2710

    sub-int v10, v6, v10

    div-int/lit16 v7, v7, 0x2710

    sub-int/2addr v10, v7

    .line 7
    invoke-static {v10, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    shl-int/lit8 v7, v7, 0x8

    mul-int/lit16 v5, v5, 0x457e

    div-int/lit16 v5, v5, 0x2710

    add-int/2addr v6, v5

    .line 8
    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    or-int v6, v9, v7

    or-int/2addr v5, v6

    .line 9
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%06x"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x4

    goto :goto_1

    .line 10
    :cond_1
    const-string p0, ", "

    move-object v1, p0

    check-cast v1, Ljava/lang/String;

    .line 11
    invoke-static {v0, p0}, Lcom/google/android/gms/internal/ads/zzgsd;->zzd(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0xa

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    add-int/2addr v0, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "size: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\npalette: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static zzk(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzi;
    .locals 15

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzh;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzh;-><init>()V

    new-instance v1, Lcom/google/android/gms/internal/ads/zzer;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v2

    array-length v3, v2

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzer;-><init>([BI)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result p0

    const/16 v2, 0x8

    mul-int/2addr p0, v2

    .line 2
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzf(I)V

    const/4 p0, 0x1

    .line 3
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    const/4 v3, 0x3

    .line 4
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v4

    const/4 v5, 0x6

    .line 5
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v5

    .line 7
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v6

    const/16 v7, 0xc

    const/16 v8, 0xa

    const/4 v9, 0x0

    const/4 v10, 0x2

    if-ne v4, v10, :cond_2

    if-eqz v5, :cond_1

    if-eq p0, v6, :cond_0

    goto :goto_0

    :cond_0
    move v8, v7

    .line 10
    :goto_0
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zze(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 11
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zzf(I)Lcom/google/android/gms/internal/ads/zzh;

    goto :goto_1

    :cond_1
    move v5, v9

    move v4, v10

    :cond_2
    if-gt v4, v10, :cond_4

    if-eq p0, v5, :cond_3

    move v8, v2

    .line 8
    :cond_3
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zze(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 9
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zzf(I)Lcom/google/android/gms/internal/ads/zzh;

    :cond_4
    :goto_1
    const/16 v4, 0xd

    .line 12
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 13
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    const/4 v5, 0x4

    .line 14
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    const-string v8, "BoxParsers"

    if-eq v6, p0, :cond_5

    .line 15
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, 0x16

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p0, "Unsupported obu_type: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    .line 17
    :cond_5
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v6

    if-eqz v6, :cond_6

    const-string p0, "Unsupported obu_extension_flag"

    .line 18
    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    .line 20
    :cond_6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v6

    .line 21
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    if-eqz v6, :cond_7

    .line 22
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    const/16 v11, 0x7f

    if-le v6, v11, :cond_7

    const-string p0, "Excessive obu_size"

    .line 23
    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    .line 25
    :cond_7
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    .line 26
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    .line 27
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v11

    if-eqz v11, :cond_8

    const-string p0, "Unsupported reduced_still_picture_header"

    .line 28
    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    .line 30
    :cond_8
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v11

    if-eqz v11, :cond_9

    const-string p0, "Unsupported timing_info_present_flag"

    .line 31
    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    .line 33
    :cond_9
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v11

    if-eqz v11, :cond_a

    const-string p0, "Unsupported initial_display_delay_present_flag"

    .line 34
    invoke-static {v8, p0}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0

    :cond_a
    const/4 v8, 0x5

    .line 36
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v11

    move v12, v9

    :goto_2
    const/4 v13, 0x7

    if-gt v12, v11, :cond_c

    .line 37
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 38
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v14

    if-le v14, v13, :cond_b

    .line 39
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    :cond_b
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 40
    :cond_c
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v7

    .line 41
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v5

    add-int/2addr v7, p0

    .line 42
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    add-int/2addr v5, p0

    .line 43
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 44
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 45
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 46
    :cond_d
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 47
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 48
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 49
    :cond_e
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v7

    if-eqz v7, :cond_f

    goto :goto_3

    .line 50
    :cond_f
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v7

    if-lez v7, :cond_10

    .line 51
    :goto_3
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v7

    if-nez v7, :cond_10

    .line 52
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    :cond_10
    if-eqz v5, :cond_11

    .line 53
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 54
    :cond_11
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 55
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v3

    if-ne v6, v10, :cond_12

    if-eqz v3, :cond_13

    .line 56
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    goto :goto_4

    :cond_12
    if-ne v6, p0, :cond_13

    goto :goto_5

    .line 57
    :cond_13
    :goto_4
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v3

    if-eqz v3, :cond_14

    move v9, p0

    .line 58
    :cond_14
    :goto_5
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v3

    if-eqz v3, :cond_19

    .line 59
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v3

    .line 60
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v5

    .line 61
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v2

    if-nez v9, :cond_17

    if-ne v3, p0, :cond_17

    if-ne v5, v4, :cond_16

    if-nez v2, :cond_15

    move v1, p0

    move v3, v1

    goto :goto_7

    :cond_15
    move v3, p0

    goto :goto_6

    :cond_16
    move v3, p0

    :cond_17
    move v4, v5

    .line 62
    :goto_6
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v1

    .line 63
    :goto_7
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzh;->zza(I)Lcom/google/android/gms/internal/ads/zzh;

    if-ne v1, p0, :cond_18

    goto :goto_8

    :cond_18
    move p0, v10

    .line 64
    :goto_8
    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/ads/zzh;->zzb(I)Lcom/google/android/gms/internal/ads/zzh;

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result p0

    .line 65
    invoke-virtual {v0, p0}, Lcom/google/android/gms/internal/ads/zzh;->zzc(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 66
    :cond_19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0
.end method

.method private static zzl(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzi;
    .locals 11

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzh;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzh;-><init>()V

    new-instance v1, Lcom/google/android/gms/internal/ads/zzer;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v2

    array-length v3, v2

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzer;-><init>([BI)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result p0

    const/16 v2, 0x8

    mul-int/2addr p0, v2

    .line 2
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzf(I)V

    const/4 p0, 0x1

    .line 3
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    .line 4
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    .line 5
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    .line 6
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v6

    move v7, v4

    :goto_1
    if-ge v7, v6, :cond_2

    const/4 v8, 0x6

    .line 7
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 8
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v8

    .line 9
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzg()V

    const/16 v9, 0xb

    .line 10
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    const/4 v9, 0x4

    .line 11
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzer;->zzh(I)V

    .line 12
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v9

    add-int/2addr v9, v2

    .line 13
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzh;->zze(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 14
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzh;->zzf(I)Lcom/google/android/gms/internal/ads/zzh;

    .line 15
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    if-eqz v8, :cond_1

    .line 16
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v8

    .line 17
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v9

    .line 18
    invoke-virtual {v1, p0}, Lcom/google/android/gms/internal/ads/zzer;->zzo(I)V

    .line 19
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzer;->zzi()Z

    move-result v10

    .line 20
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result v8

    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zza(I)Lcom/google/android/gms/internal/ads/zzh;

    if-eq p0, v10, :cond_0

    const/4 v8, 0x2

    goto :goto_2

    :cond_0
    move v8, p0

    .line 21
    :goto_2
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zzb(I)Lcom/google/android/gms/internal/ads/zzh;

    invoke-static {v9}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result v8

    .line 22
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzh;->zzc(I)Lcom/google/android/gms/internal/ads/zzh;

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 23
    :cond_3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzh;->zzg()Lcom/google/android/gms/internal/ads/zzi;

    move-result-object p0

    return-object p0
.end method

.method private static zzm()Ljava/nio/ByteBuffer;
    .locals 2

    const/16 v0, 0x19

    .line 1
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private static zzn(Lcom/google/android/gms/internal/ads/zzes;IIIILjava/lang/String;ZLcom/google/android/gms/internal/ads/zzq;Lcom/google/android/gms/internal/ads/zzakq;I)V
    .locals 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p7

    move-object/from16 v7, p8

    add-int/lit8 v8, v2, 0x10

    .line 1
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v8, 0x6

    const/16 v9, 0x8

    if-eqz p6, :cond_0

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v11

    .line 3
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    const/4 v11, 0x0

    :goto_0
    const/16 v13, 0x18

    const/16 v15, 0x20

    const/4 v12, 0x4

    const/16 v17, 0x3

    const/4 v14, 0x2

    const/4 v10, 0x1

    const/16 v8, 0x10

    if-eqz v11, :cond_a

    if-ne v11, v10, :cond_1

    goto/16 :goto_2

    :cond_1
    if-ne v11, v14, :cond_5c

    .line 11
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v21

    .line 13
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    long-to-int v10, v10

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v11

    .line 15
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    move/from16 v21, v14

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v14

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v22

    and-int/lit8 v24, v22, 0x1

    and-int/lit8 v22, v22, 0x2

    if-nez v24, :cond_8

    if-ne v14, v9, :cond_2

    move/from16 v8, v17

    goto :goto_1

    :cond_2
    if-ne v14, v8, :cond_4

    if-eqz v22, :cond_3

    const/high16 v8, 0x10000000

    goto :goto_1

    :cond_3
    move/from16 v8, v21

    goto :goto_1

    :cond_4
    if-ne v14, v13, :cond_6

    if-eqz v22, :cond_5

    const/high16 v8, 0x50000000

    goto :goto_1

    :cond_5
    const/16 v8, 0x15

    goto :goto_1

    :cond_6
    if-ne v14, v15, :cond_9

    if-eqz v22, :cond_7

    const/high16 v8, 0x60000000

    goto :goto_1

    :cond_7
    const/16 v8, 0x16

    goto :goto_1

    :cond_8
    if-ne v14, v15, :cond_9

    move v8, v12

    goto :goto_1

    :cond_9
    const/4 v8, -0x1

    .line 18
    :goto_1
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    move v9, v11

    move/from16 v22, v15

    const/4 v14, 0x0

    goto :goto_3

    :cond_a
    :goto_2
    move/from16 v21, v14

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v9

    const/4 v10, 0x6

    .line 6
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzF()I

    move-result v10

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v14

    add-int/lit8 v14, v14, -0x4

    .line 8
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v14

    move/from16 v22, v15

    const/4 v15, 0x1

    if-ne v11, v15, :cond_b

    .line 10
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :cond_b
    const/4 v8, -0x1

    :goto_3
    const v11, 0x73616d72

    const v15, 0x73617762

    const v13, 0x69616d66

    if-ne v1, v13, :cond_c

    const/4 v9, -0x1

    const/4 v10, -0x1

    goto :goto_5

    :cond_c
    if-ne v1, v11, :cond_d

    const/16 v9, 0x1f40

    move v10, v9

    :goto_4
    const/4 v9, 0x1

    goto :goto_5

    :cond_d
    if-ne v1, v15, :cond_e

    const/16 v1, 0x3e80

    move v10, v1

    move v1, v15

    goto :goto_4

    :cond_e
    :goto_5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v12

    const v13, 0x656e6361

    if-ne v1, v13, :cond_11

    .line 19
    invoke-static {v0, v2, v3}, Lcom/google/android/gms/internal/ads/zzaku;->zzq(Lcom/google/android/gms/internal/ads/zzes;II)Landroid/util/Pair;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 20
    iget-object v13, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-nez v6, :cond_f

    const/4 v6, 0x0

    goto :goto_6

    .line 21
    :cond_f
    iget-object v15, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v15, Lcom/google/android/gms/internal/ads/zzalt;

    iget-object v15, v15, Lcom/google/android/gms/internal/ads/zzalt;->zzb:Ljava/lang/String;

    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/ads/zzq;->zzb(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzq;

    move-result-object v6

    .line 20
    :goto_6
    iget-object v15, v7, Lcom/google/android/gms/internal/ads/zzakq;->zza:[Lcom/google/android/gms/internal/ads/zzalt;

    .line 22
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/internal/ads/zzalt;

    aput-object v1, v15, p9

    :cond_10
    move v1, v13

    .line 23
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    :cond_11
    const v13, 0x61632d33

    const-string v15, "audio/mhm1"

    const-string v28, "audio/raw"

    if-ne v1, v13, :cond_12

    const-string v11, "audio/ac3"

    :goto_7
    move v13, v1

    goto/16 :goto_c

    :cond_12
    const v13, 0x65632d33

    if-ne v1, v13, :cond_13

    .line 154
    const-string v11, "audio/eac3"

    goto :goto_7

    :cond_13
    const v13, 0x61632d34

    if-ne v1, v13, :cond_14

    const-string v11, "audio/ac4"

    goto :goto_7

    :cond_14
    const v13, 0x64747363

    if-ne v1, v13, :cond_15

    const-string v11, "audio/vnd.dts"

    goto :goto_7

    :cond_15
    const v13, 0x64747368

    if-eq v1, v13, :cond_2a

    const v13, 0x6474736c

    if-ne v1, v13, :cond_16

    goto/16 :goto_b

    :cond_16
    const v13, 0x64747365

    if-ne v1, v13, :cond_17

    const-string v11, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_7

    :cond_17
    const v13, 0x64747378

    if-ne v1, v13, :cond_18

    const-string v11, "audio/vnd.dts.uhd;profile=p2"

    goto :goto_7

    :cond_18
    if-ne v1, v11, :cond_19

    const-string v11, "audio/3gpp"

    goto :goto_7

    :cond_19
    const v11, 0x73617762

    if-ne v1, v11, :cond_1a

    const-string v11, "audio/amr-wb"

    goto :goto_7

    :cond_1a
    const v11, 0x736f7774

    if-ne v1, v11, :cond_1b

    :goto_8
    move v13, v1

    move/from16 v8, v21

    :goto_9
    move-object/from16 v11, v28

    goto/16 :goto_c

    :cond_1b
    const v11, 0x74776f73

    if-ne v1, v11, :cond_1c

    move v13, v1

    move-object/from16 v11, v28

    const/high16 v8, 0x10000000

    goto/16 :goto_c

    :cond_1c
    const v11, 0x6c70636d

    if-ne v1, v11, :cond_1e

    const/4 v11, -0x1

    if-ne v8, v11, :cond_1d

    goto :goto_8

    :cond_1d
    move v13, v1

    goto :goto_9

    :cond_1e
    const v11, 0x2e6d7032

    if-eq v1, v11, :cond_29

    const v11, 0x2e6d7033

    if-ne v1, v11, :cond_1f

    goto :goto_a

    :cond_1f
    const v11, 0x6d686131

    if-ne v1, v11, :cond_20

    const-string v11, "audio/mha1"

    goto :goto_7

    :cond_20
    const v11, 0x6d686d31

    if-ne v1, v11, :cond_21

    move v13, v1

    move-object v11, v15

    goto :goto_c

    :cond_21
    const v11, 0x616c6163

    if-ne v1, v11, :cond_22

    const-string v11, "audio/alac"

    goto/16 :goto_7

    :cond_22
    const v11, 0x616c6177

    if-ne v1, v11, :cond_23

    const-string v11, "audio/g711-alaw"

    goto/16 :goto_7

    :cond_23
    const v11, 0x756c6177

    if-ne v1, v11, :cond_24

    const-string v11, "audio/g711-mlaw"

    goto/16 :goto_7

    :cond_24
    const v11, 0x4f707573

    if-ne v1, v11, :cond_25

    const-string v11, "audio/opus"

    goto/16 :goto_7

    :cond_25
    const v11, 0x664c6143

    if-ne v1, v11, :cond_26

    const-string v11, "audio/flac"

    goto/16 :goto_7

    :cond_26
    const v11, 0x6d6c7061

    if-ne v1, v11, :cond_27

    const-string v11, "audio/true-hd"

    goto/16 :goto_7

    :cond_27
    const v11, 0x69616d66

    if-ne v1, v11, :cond_28

    const-string v1, "audio/iamf"

    move v13, v11

    move-object v11, v1

    goto :goto_c

    :cond_28
    move v13, v1

    const/4 v11, 0x0

    goto :goto_c

    :cond_29
    :goto_a
    const-string v11, "audio/mpeg"

    goto/16 :goto_7

    :cond_2a
    :goto_b
    const-string v11, "audio/vnd.dts.hd"

    goto/16 :goto_7

    :goto_c
    move/from16 v27, v8

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v16, 0x0

    const/16 v26, 0x0

    :goto_d
    sub-int v8, v12, p2

    if-ge v8, v3, :cond_59

    .line 24
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    if-lez v8, :cond_2b

    const/4 v3, 0x1

    goto :goto_e

    :cond_2b
    const/4 v3, 0x0

    :goto_e
    move-object/from16 p7, v1

    .line 26
    const-string v1, "childAtomSize must be positive"

    invoke-static {v3, v1}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    move/from16 p9, v10

    const v10, 0x6d686143

    if-ne v3, v10, :cond_2e

    add-int/lit8 v1, v12, 0x8

    .line 28
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v1, 0x1

    .line 29
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    .line 31
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 32
    invoke-static {v11, v15}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 33
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "mhm1.%02X"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    .line 34
    :cond_2c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "mha1.%02X"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 35
    :goto_f
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v3

    new-array v10, v3, [B

    move-object/from16 p7, v1

    const/4 v1, 0x0

    .line 36
    invoke-virtual {v0, v10, v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    if-nez v2, :cond_2d

    .line 37
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    move/from16 v10, p9

    move/from16 v29, v8

    move/from16 v31, v12

    move/from16 v32, v14

    const/16 v25, 0x4

    move v12, v1

    goto/16 :goto_29

    .line 38
    :cond_2d
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v10, v2}, Lcom/google/android/gms/internal/ads/zzgvm;->zzk(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    goto :goto_10

    :cond_2e
    const v10, 0x6d686150

    if-ne v3, v10, :cond_31

    add-int/lit8 v1, v12, 0x8

    .line 39
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 40
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v1

    if-lez v1, :cond_30

    new-array v3, v1, [B

    const/4 v10, 0x0

    .line 41
    invoke-virtual {v0, v3, v10, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    if-nez v2, :cond_2f

    .line 42
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    move-object/from16 v1, p7

    move/from16 v29, v8

    move/from16 v31, v12

    move/from16 v32, v14

    const/16 v25, 0x4

    move v12, v10

    move/from16 v10, p9

    goto/16 :goto_2a

    .line 43
    :cond_2f
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1, v3}, Lcom/google/android/gms/internal/ads/zzgvm;->zzk(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    :goto_10
    move-object/from16 v1, p7

    move/from16 v10, p9

    move/from16 v29, v8

    :goto_11
    move/from16 v31, v12

    move/from16 v32, v14

    :goto_12
    const/4 v12, 0x0

    const/16 v25, 0x4

    goto/16 :goto_2a

    :cond_30
    :goto_13
    move/from16 v10, p9

    move/from16 v29, v8

    goto/16 :goto_18

    :cond_31
    const v10, 0x65736473

    if-eq v3, v10, :cond_53

    if-eqz p6, :cond_36

    const v10, 0x77617665

    if-ne v3, v10, :cond_36

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v3

    if-lt v3, v12, :cond_32

    const/4 v10, 0x1

    goto :goto_14

    :cond_32
    const/4 v10, 0x0

    :goto_14
    move/from16 v29, v3

    const/4 v3, 0x0

    .line 119
    invoke-static {v10, v3}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    move/from16 v3, v29

    :goto_15
    sub-int v10, v3, v12

    if-ge v10, v8, :cond_35

    .line 120
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 121
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    if-lez v10, :cond_33

    move/from16 v29, v3

    const/4 v3, 0x1

    goto :goto_16

    :cond_33
    move/from16 v29, v3

    const/4 v3, 0x0

    .line 122
    :goto_16
    invoke-static {v3, v1}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 123
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    move-object/from16 v30, v1

    const v1, 0x65736473

    if-eq v3, v1, :cond_34

    add-int v3, v29, v10

    move-object/from16 v1, v30

    goto :goto_15

    :cond_34
    move/from16 v10, p9

    move/from16 v31, v12

    move/from16 v32, v14

    move/from16 v1, v29

    const/4 v3, -0x1

    const/16 v25, 0x4

    move/from16 v29, v8

    move/from16 v8, v22

    goto/16 :goto_24

    :cond_35
    move/from16 v10, p9

    move/from16 v29, v8

    move/from16 v31, v12

    move/from16 v32, v14

    move/from16 v8, v22

    const/4 v1, -0x1

    const/4 v3, -0x1

    const/16 v25, 0x4

    goto/16 :goto_24

    :cond_36
    const v1, 0x62747274

    if-ne v3, v1, :cond_37

    .line 44
    invoke-static {v0, v12}, Lcom/google/android/gms/internal/ads/zzaku;->zzp(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakj;

    move-result-object v26

    goto/16 :goto_10

    :cond_37
    const v1, 0x64616333

    if-ne v3, v1, :cond_38

    add-int/lit8 v1, v12, 0x8

    .line 45
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 46
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v5, v6}, Lcom/google/android/gms/internal/ads/zzaeg;->zza(Lcom/google/android/gms/internal/ads/zzes;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    iput-object v1, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto/16 :goto_13

    :cond_38
    const v1, 0x64656333

    if-ne v3, v1, :cond_39

    add-int/lit8 v1, v12, 0x8

    .line 47
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 48
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v5, v6}, Lcom/google/android/gms/internal/ads/zzaeg;->zzb(Lcom/google/android/gms/internal/ads/zzes;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    iput-object v1, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto/16 :goto_13

    :cond_39
    const v1, 0x64616334

    if-ne v3, v1, :cond_3a

    add-int/lit8 v1, v12, 0x8

    .line 49
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 50
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v5, v6}, Lcom/google/android/gms/internal/ads/zzaej;->zza(Lcom/google/android/gms/internal/ads/zzes;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    iput-object v1, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto/16 :goto_13

    :cond_3a
    const v1, 0x646d6c70

    if-ne v3, v1, :cond_3c

    if-lez v14, :cond_3b

    move-object/from16 v1, p7

    move/from16 v29, v8

    move/from16 v31, v12

    move v10, v14

    move/from16 v32, v10

    move/from16 v9, v21

    goto/16 :goto_12

    .line 140
    :cond_3b
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x31

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Invalid sample rate for Dolby TrueHD MLP stream: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    :cond_3c
    const/4 v1, 0x0

    const v10, 0x64647473

    if-eq v3, v10, :cond_52

    const v10, 0x75647473

    if-ne v3, v10, :cond_3d

    goto/16 :goto_23

    :cond_3d
    const v10, 0x644f7073

    if-ne v3, v10, :cond_3e

    add-int/lit8 v2, v12, 0x8

    add-int/lit8 v3, v8, -0x8

    .line 58
    sget-object v10, Lcom/google/android/gms/internal/ads/zzaku;->zzb:[B

    .line 59
    array-length v1, v10

    move/from16 v29, v8

    add-int v8, v1, v3

    invoke-static {v10, v8}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v8

    .line 60
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 61
    invoke-virtual {v0, v8, v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 62
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzagf;->zza([B)Ljava/util/List;

    move-result-object v2

    :goto_17
    move-object/from16 v1, p7

    move/from16 v10, p9

    goto/16 :goto_11

    :cond_3e
    move/from16 v29, v8

    const v1, 0x64664c61

    if-ne v3, v1, :cond_3f

    add-int/lit8 v1, v12, 0xc

    add-int/lit8 v8, v29, -0xc

    add-int/lit8 v2, v29, -0x8

    .line 63
    new-array v2, v2, [B

    const/16 v3, 0x66

    const/16 v18, 0x0

    .line 64
    aput-byte v3, v2, v18

    const/16 v3, 0x4c

    const/16 v23, 0x1

    .line 65
    aput-byte v3, v2, v23

    const/16 v3, 0x61

    .line 66
    aput-byte v3, v2, v21

    const/16 v3, 0x43

    .line 67
    aput-byte v3, v2, v17

    .line 68
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v1, 0x4

    .line 69
    invoke-virtual {v0, v2, v1, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 70
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    goto :goto_17

    :cond_3f
    const v1, 0x616c6163

    if-ne v3, v1, :cond_40

    add-int/lit8 v1, v12, 0xc

    add-int/lit8 v8, v29, -0xc

    .line 71
    new-array v2, v8, [B

    .line 72
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v10, 0x0

    .line 73
    invoke-virtual {v0, v2, v10, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 74
    sget v1, Lcom/google/android/gms/internal/ads/zzdp;->zza:I

    new-instance v1, Lcom/google/android/gms/internal/ads/zzes;

    .line 75
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    const/4 v3, 0x5

    .line 76
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 77
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    const/16 v8, 0x9

    .line 78
    invoke-virtual {v1, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 79
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v8

    const/16 v9, 0x14

    .line 80
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 81
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v1

    filled-new-array {v1, v8, v3}, [I

    move-result-object v1

    const/16 v18, 0x0

    aget v8, v1, v18

    const/16 v23, 0x1

    aget v1, v1, v23

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 82
    invoke-static {v3, v9}, Lcom/google/android/gms/internal/ads/zzfk;->zzz(ILjava/nio/ByteOrder;)I

    move-result v3

    .line 83
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    move v9, v1

    move/from16 v27, v3

    move v10, v8

    :goto_18
    move/from16 v31, v12

    move/from16 v32, v14

    const/4 v12, 0x0

    const/16 v25, 0x4

    goto/16 :goto_29

    :cond_40
    const v1, 0x69616362

    if-ne v3, v1, :cond_4b

    add-int/lit8 v1, v12, 0x9

    .line 84
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 85
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzP()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgzg;->zza(J)I

    move-result v1

    .line 86
    new-array v2, v1, [B

    const/4 v10, 0x0

    .line 87
    invoke-virtual {v0, v2, v10, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 88
    sget v1, Lcom/google/android/gms/internal/ads/zzdp;->zza:I

    new-instance v1, Lcom/google/android/gms/internal/ads/zzes;

    .line 89
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    const/4 v3, 0x0

    const/4 v8, 0x0

    .line 90
    :goto_19
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v10

    if-lez v10, :cond_49

    if-eqz v3, :cond_41

    if-nez v8, :cond_49

    .line 91
    :cond_41
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v10

    move-object/from16 v30, v2

    shr-int/lit8 v2, v10, 0x3

    and-int/lit8 v31, v10, 0x2

    const/16 v23, 0x1

    and-int/lit8 v10, v10, 0x1

    .line 92
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzP()J

    move-result-wide v32

    invoke-static/range {v32 .. v33}, Lcom/google/android/gms/internal/ads/zzgzg;->zza(J)I

    move-result v32

    move/from16 p7, v10

    const/4 v10, 0x4

    if-le v2, v10, :cond_42

    const/16 v10, 0x18

    if-ge v2, v10, :cond_43

    if-eqz v31, :cond_43

    .line 93
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzQ()V

    .line 94
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzQ()V

    goto :goto_1a

    :cond_42
    const/16 v10, 0x18

    :cond_43
    :goto_1a
    if-eqz p7, :cond_44

    .line 95
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzP()J

    move-result-wide v33

    invoke-static/range {v33 .. v34}, Lcom/google/android/gms/internal/ads/zzgzg;->zza(J)I

    move-result v10

    .line 96
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :cond_44
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v10

    add-int v10, v10, v32

    move/from16 v31, v12

    const/16 v12, 0x1f

    if-ne v2, v12, :cond_45

    const/4 v12, 0x4

    .line 97
    invoke-virtual {v1, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 98
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    .line 99
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    .line 100
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, "iamf.%03X.%03X"

    .line 101
    invoke-static {v3, v12, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    goto :goto_1d

    :cond_45
    if-nez v2, :cond_48

    .line 102
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzQ()V

    .line 103
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v12, 0x4

    invoke-virtual {v1, v12, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzK(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "mp4a"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_47

    .line 104
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzes;->zzQ()V

    move/from16 v12, v21

    .line 105
    invoke-virtual {v1, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    new-instance v8, Lcom/google/android/gms/internal/ads/zzer;

    .line 106
    invoke-direct {v8}, Lcom/google/android/gms/internal/ads/zzer;-><init>()V

    .line 107
    invoke-virtual {v8, v1}, Lcom/google/android/gms/internal/ads/zzer;->zza(Lcom/google/android/gms/internal/ads/zzes;)V

    const/4 v12, 0x5

    .line 108
    invoke-virtual {v8, v12}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v12

    move/from16 v32, v14

    const/16 v14, 0x1f

    if-ne v12, v14, :cond_46

    const/4 v14, 0x6

    .line 109
    invoke-virtual {v8, v14}, Lcom/google/android/gms/internal/ads/zzer;->zzj(I)I

    move-result v8

    add-int/lit8 v12, v8, 0x20

    goto :goto_1b

    :cond_46
    const/4 v14, 0x6

    :goto_1b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v25, 0x4

    add-int/lit8 v8, v8, 0x4

    .line 110
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v20

    new-instance v14, Ljava/lang/StringBuilder;

    add-int v8, v8, v20

    invoke-direct {v14, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".40."

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    :cond_47
    move/from16 v32, v14

    const/16 v25, 0x4

    :goto_1c
    move-object v8, v2

    goto :goto_1e

    :cond_48
    :goto_1d
    move/from16 v32, v14

    const/16 v25, 0x4

    .line 111
    :goto_1e
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    move-object/from16 v2, v30

    move/from16 v12, v31

    move/from16 v14, v32

    const/16 v21, 0x2

    goto/16 :goto_19

    :cond_49
    move-object/from16 v30, v2

    move/from16 v31, v12

    move/from16 v32, v14

    const/16 v25, 0x4

    if-eqz v3, :cond_4a

    if-eqz v8, :cond_4a

    .line 110
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v23, 0x1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v10, Ljava/lang/StringBuilder;

    add-int/2addr v1, v2

    .line 112
    invoke-direct {v10, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1f

    :cond_4a
    const/4 v1, 0x0

    .line 113
    :goto_1f
    invoke-static/range {v30 .. v30}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    move/from16 v10, p9

    const/4 v12, 0x0

    goto/16 :goto_2a

    :cond_4b
    move/from16 v31, v12

    move/from16 v32, v14

    const/16 v25, 0x4

    const v1, 0x70636d43

    if-ne v3, v1, :cond_51

    add-int/lit8 v12, v31, 0xc

    .line 114
    invoke-virtual {v0, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 115
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v1

    const/16 v23, 0x1

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_4c

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    goto :goto_20

    .line 118
    :cond_4c
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 116
    :goto_20
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    const v8, 0x6970636d

    if-ne v13, v8, :cond_4d

    .line 117
    invoke-static {v3, v1}, Lcom/google/android/gms/internal/ads/zzfk;->zzz(ILjava/nio/ByteOrder;)I

    move-result v8

    move v1, v8

    move/from16 v8, v22

    goto :goto_21

    :cond_4d
    const v8, 0x6670636d

    if-ne v13, v8, :cond_4e

    move/from16 v8, v22

    if-ne v3, v8, :cond_4f

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 118
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    move/from16 v1, v25

    goto :goto_21

    :cond_4e
    move/from16 v8, v22

    :cond_4f
    move/from16 v1, v27

    :goto_21
    const/4 v3, -0x1

    move/from16 v10, p9

    move/from16 v27, v1

    if-eq v1, v3, :cond_50

    move-object/from16 v11, v28

    :cond_50
    :goto_22
    const/4 v12, 0x0

    goto/16 :goto_29

    :cond_51
    move/from16 v10, p9

    goto :goto_22

    :cond_52
    :goto_23
    move/from16 v29, v8

    move/from16 v31, v12

    move/from16 v32, v14

    move/from16 v8, v22

    const/16 v25, 0x4

    .line 50
    new-instance v1, Lcom/google/android/gms/internal/ads/zzt;

    .line 51
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    .line 52
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 53
    invoke-virtual {v1, v11}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 54
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzt;->zzF(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v10, p9

    .line 55
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzt;->zzG(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 56
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzr(Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzt;

    .line 57
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzt;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 58
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    iput-object v1, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    goto :goto_22

    :cond_53
    move/from16 v10, p9

    move/from16 v29, v8

    move/from16 v31, v12

    move/from16 v32, v14

    move/from16 v8, v22

    const/16 v25, 0x4

    move/from16 v1, v31

    const/4 v3, -0x1

    :goto_24
    if-eq v1, v3, :cond_50

    .line 124
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzaku;->zzo(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakl;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzakl;->zza()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzakl;->zzb()[B

    move-result-object v11

    if-eqz v11, :cond_58

    const-string v2, "audio/vorbis"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_56

    new-instance v2, Lcom/google/android/gms/internal/ads/zzes;

    .line 125
    invoke-direct {v2, v11}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    const/4 v12, 0x1

    .line 126
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    const/4 v14, 0x0

    .line 127
    :goto_25
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v19

    const/16 v3, 0xff

    if-lez v19, :cond_54

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzn()I

    move-result v8

    if-ne v8, v3, :cond_54

    .line 128
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    add-int/lit16 v14, v14, 0xff

    const/4 v3, -0x1

    const/16 v8, 0x20

    const/4 v12, 0x1

    goto :goto_25

    .line 129
    :cond_54
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v8

    add-int/2addr v14, v8

    const/4 v8, 0x0

    .line 130
    :goto_26
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v12

    if-lez v12, :cond_55

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzn()I

    move-result v12

    if-ne v12, v3, :cond_55

    const/4 v12, 0x1

    .line 131
    invoke-virtual {v2, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    add-int/lit16 v8, v8, 0xff

    goto :goto_26

    :cond_55
    const/4 v12, 0x1

    .line 132
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    add-int/2addr v8, v3

    .line 133
    new-array v3, v14, [B

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v2

    const/4 v12, 0x0

    .line 134
    invoke-static {v11, v2, v3, v12, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v14

    array-length v14, v11

    add-int/2addr v2, v8

    sub-int/2addr v14, v2

    .line 135
    new-array v8, v14, [B

    .line 136
    invoke-static {v11, v2, v8, v12, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 137
    invoke-static {v3, v8}, Lcom/google/android/gms/internal/ads/zzgvm;->zzk(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v2

    goto :goto_28

    :cond_56
    const/4 v12, 0x0

    const-string v2, "audio/mp4a-latm"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 138
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzaee;->zza([B)Lcom/google/android/gms/internal/ads/zzaed;

    move-result-object v2

    iget v10, v2, Lcom/google/android/gms/internal/ads/zzaed;->zza:I

    iget v9, v2, Lcom/google/android/gms/internal/ads/zzaed;->zzb:I

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzaed;->zzc:Ljava/lang/String;

    goto :goto_27

    :cond_57
    move-object/from16 v2, p7

    .line 139
    :goto_27
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v3

    move-object v11, v1

    move-object v1, v2

    move-object v2, v3

    goto :goto_2a

    :cond_58
    const/4 v12, 0x0

    :goto_28
    move-object v11, v1

    :goto_29
    move-object/from16 v1, p7

    :goto_2a
    add-int v3, v31, v29

    move v12, v3

    move/from16 v14, v32

    const/16 v21, 0x2

    const/16 v22, 0x20

    move/from16 v3, p3

    goto/16 :goto_d

    :cond_59
    move-object/from16 p7, v1

    .line 118
    iget-object v0, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    if-nez v0, :cond_5c

    if-eqz v11, :cond_5c

    new-instance v0, Lcom/google/android/gms/internal/ads/zzt;

    .line 141
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    .line 142
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzt;->zzb(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 143
    invoke-virtual {v0, v11}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    move-object/from16 v1, p7

    .line 144
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzk(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 145
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzt;->zzF(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 146
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzt;->zzG(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v8, v27

    .line 147
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzt;->zzH(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 148
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzq(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzt;

    .line 149
    invoke-virtual {v0, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzr(Lcom/google/android/gms/internal/ads/zzq;)Lcom/google/android/gms/internal/ads/zzt;

    .line 150
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzt;->zze(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    if-eqz v16, :cond_5a

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzakl;->zzc()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v1

    .line 151
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/gms/internal/ads/zzakl;->zzd()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v1

    .line 152
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzj(I)Lcom/google/android/gms/internal/ads/zzt;

    goto :goto_2b

    :cond_5a
    if-eqz v26, :cond_5b

    .line 155
    invoke-virtual/range {v26 .. v26}, Lcom/google/android/gms/internal/ads/zzakj;->zza()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v1

    .line 153
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual/range {v26 .. v26}, Lcom/google/android/gms/internal/ads/zzakj;->zzb()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzgzg;->zzb(J)I

    move-result v1

    .line 154
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzj(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 155
    :cond_5b
    :goto_2b
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    iput-object v0, v7, Lcom/google/android/gms/internal/ads/zzakq;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    :cond_5c
    return-void
.end method

.method private static zzo(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakl;
    .locals 9

    add-int/lit8 p1, p1, 0xc

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 p1, 0x1

    .line 2
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 3
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaku;->zzr(Lcom/google/android/gms/internal/ads/zzes;)I

    const/4 v0, 0x2

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 5
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v1

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_0

    .line 6
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :cond_0
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_1

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :cond_1
    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_2

    .line 8
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 9
    :cond_2
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 10
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaku;->zzr(Lcom/google/android/gms/internal/ads/zzes;)I

    .line 11
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    .line 12
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzas;->zze(I)Ljava/lang/String;

    move-result-object v2

    const-string v0, "audio/mpeg"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "audio/vnd.dts"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "audio/vnd.dts.hd"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x4

    .line 13
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 14
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v0

    .line 15
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v3

    .line 16
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 17
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzaku;->zzr(Lcom/google/android/gms/internal/ads/zzes;)I

    move-result p1

    move-wide v4, v3

    .line 18
    new-array v3, p1, [B

    const/4 v6, 0x0

    .line 19
    invoke-virtual {p0, v3, v6, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    const-wide/16 p0, 0x0

    cmp-long v6, v4, p0

    const-wide/16 v7, -0x1

    if-gtz v6, :cond_4

    move-wide v4, v7

    :cond_4
    cmp-long p0, v0, p0

    if-lez p0, :cond_5

    move-wide v6, v0

    goto :goto_0

    :cond_5
    move-wide v6, v7

    :goto_0
    new-instance v1, Lcom/google/android/gms/internal/ads/zzakl;

    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzakl;-><init>(Ljava/lang/String;[BJJ)V

    return-object v1

    .line 12
    :cond_6
    :goto_1
    new-instance v1, Lcom/google/android/gms/internal/ads/zzakl;

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    move-wide v6, v4

    invoke-direct/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzakl;-><init>(Ljava/lang/String;[BJJ)V

    return-object v1
.end method

.method private static zzp(Lcom/google/android/gms/internal/ads/zzes;I)Lcom/google/android/gms/internal/ads/zzakj;
    .locals 3

    add-int/lit8 p1, p1, 0x8

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 p1, 0x4

    .line 2
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v0

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide p0

    new-instance v2, Lcom/google/android/gms/internal/ads/zzakj;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzakj;-><init>(JJ)V

    return-object v2
.end method

.method private static zzq(Lcom/google/android/gms/internal/ads/zzes;II)Landroid/util/Pair;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v1

    :goto_0
    sub-int v2, v1, p1

    move/from16 v4, p2

    if-ge v2, v4, :cond_11

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v2, :cond_0

    move v7, v5

    goto :goto_1

    :cond_0
    move v7, v6

    :goto_1
    const-string v8, "childAtomSize must be positive"

    .line 3
    invoke-static {v7, v8}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    const v8, 0x73696e66

    if-ne v7, v8, :cond_10

    add-int/lit8 v7, v1, 0x8

    const/4 v8, -0x1

    move v12, v6

    move v9, v8

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_2
    sub-int v13, v7, v1

    const/4 v14, 0x4

    if-ge v13, v2, :cond_4

    .line 5
    invoke-virtual {v0, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v13

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v15

    const/16 v16, 0x0

    const v3, 0x66726d61

    if-ne v15, v3, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_3

    :cond_1
    const v3, 0x7363686d

    if-ne v15, v3, :cond_2

    .line 9
    invoke-virtual {v0, v14}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 10
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v14, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzK(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_2
    const v3, 0x73636869

    if-ne v15, v3, :cond_3

    move v9, v7

    move v12, v13

    :cond_3
    :goto_3
    add-int/2addr v7, v13

    goto :goto_2

    :cond_4
    const/16 v16, 0x0

    const-string v3, "cenc"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cbc1"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cens"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "cbcs"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    move-object/from16 v3, v16

    goto/16 :goto_c

    :cond_6
    :goto_4
    if-eqz v10, :cond_7

    move v3, v5

    goto :goto_5

    :cond_7
    move v3, v6

    :goto_5
    const-string v7, "frma atom is mandatory"

    .line 11
    invoke-static {v3, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    if-eq v9, v8, :cond_8

    move v3, v5

    goto :goto_6

    :cond_8
    move v3, v6

    :goto_6
    const-string v7, "schi atom is mandatory"

    .line 12
    invoke-static {v3, v7}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    add-int/lit8 v3, v9, 0x8

    :goto_7
    sub-int v7, v3, v9

    if-ge v7, v12, :cond_d

    .line 13
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    .line 15
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    const v13, 0x74656e63

    if-ne v8, v13, :cond_c

    .line 16
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v3

    .line 17
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    if-nez v3, :cond_9

    .line 18
    invoke-virtual {v0, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    move v14, v6

    move v15, v14

    goto :goto_8

    .line 19
    :cond_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    and-int/lit16 v7, v3, 0xf0

    shr-int/2addr v7, v14

    and-int/lit8 v3, v3, 0xf

    move v15, v3

    move v14, v7

    .line 20
    :goto_8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v3

    if-ne v3, v5, :cond_a

    move-object v3, v10

    move v10, v5

    goto :goto_9

    :cond_a
    move-object v3, v10

    move v10, v6

    .line 21
    :goto_9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v12

    const/16 v7, 0x10

    new-array v13, v7, [B

    .line 22
    invoke-virtual {v0, v13, v6, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    if-eqz v10, :cond_b

    if-nez v12, :cond_b

    .line 23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v7

    new-array v8, v7, [B

    .line 24
    invoke-virtual {v0, v8, v6, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    move-object/from16 v16, v8

    :cond_b
    new-instance v9, Lcom/google/android/gms/internal/ads/zzalt;

    move-object v8, v3

    .line 25
    invoke-direct/range {v9 .. v16}, Lcom/google/android/gms/internal/ads/zzalt;-><init>(ZLjava/lang/String;I[BII[B)V

    move-object v3, v9

    goto :goto_a

    :cond_c
    move-object v8, v10

    add-int/2addr v3, v7

    goto :goto_7

    :cond_d
    move-object v8, v10

    move-object/from16 v3, v16

    :goto_a
    if-eqz v3, :cond_e

    goto :goto_b

    :cond_e
    move v5, v6

    :goto_b
    const-string v6, "tenc atom is mandatory"

    .line 26
    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzafj;->zza(ZLjava/lang/String;)V

    .line 27
    sget-object v5, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    move-object v5, v3

    check-cast v5, Lcom/google/android/gms/internal/ads/zzalt;

    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    :goto_c
    if-nez v3, :cond_f

    goto :goto_d

    :cond_f
    return-object v3

    :cond_10
    :goto_d
    add-int/2addr v1, v2

    goto/16 :goto_0

    :cond_11
    const/16 v16, 0x0

    return-object v16
.end method

.method private static zzr(Lcom/google/android/gms/internal/ads/zzes;)I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    :goto_0
    const/16 v2, 0x80

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v0

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method
