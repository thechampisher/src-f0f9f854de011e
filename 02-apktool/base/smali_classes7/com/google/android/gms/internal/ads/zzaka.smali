.class public final Lcom/google/android/gms/internal/ads/zzaka;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaff;


# static fields
.field public static final synthetic zza:I


# instance fields
.field private final zzb:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzagc;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzafy;

.field private final zze:Lcom/google/android/gms/internal/ads/zzaga;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzags;

.field private zzg:Lcom/google/android/gms/internal/ads/zzafi;

.field private zzh:Lcom/google/android/gms/internal/ads/zzags;

.field private zzi:Lcom/google/android/gms/internal/ads/zzags;

.field private zzj:I

.field private zzk:Lcom/google/android/gms/internal/ads/zzap;

.field private zzl:Lcom/google/android/gms/internal/ads/zzap;

.field private zzm:J

.field private zzn:J

.field private zzo:J

.field private zzp:J

.field private zzq:I

.field private zzr:Lcom/google/android/gms/internal/ads/zzake;

.field private zzs:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget v0, Lcom/google/android/gms/internal/ads/zzajy;->zza:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method public constructor <init>(I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzb:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzagc;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzagc;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzafy;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzafy;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzd:Lcom/google/android/gms/internal/ads/zzafy;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzm:J

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaga;

    .line 2
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzaga;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zze:Lcom/google/android/gms/internal/ads/zzaga;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzafc;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzafc;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzf:Lcom/google/android/gms/internal/ads/zzags;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzi:Lcom/google/android/gms/internal/ads/zzags;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzp:J

    return-void
.end method

.method private final zzi(Lcom/google/android/gms/internal/ads/zzafg;)I
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "extractorOutput",
            "realTrackOutput"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzj:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    :try_start_0
    invoke-direct {v0, v1, v4}, Lcom/google/android/gms/internal/ads/zzaka;->zzk(Lcom/google/android/gms/internal/ads/zzafg;Z)Z
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    return v3

    :cond_0
    :goto_0
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x1

    if-nez v2, :cond_1a

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    .line 2
    new-instance v14, Lcom/google/android/gms/internal/ads/zzes;

    iget v2, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    invoke-direct {v14, v2}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v2

    iget v9, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    .line 3
    invoke-interface {v1, v2, v4, v9}, Lcom/google/android/gms/internal/ads/zzafg;->zzi([BII)V

    iget v2, v13, Lcom/google/android/gms/internal/ads/zzagc;->zza:I

    and-int/2addr v2, v7

    const/16 v9, 0x24

    const/16 v10, 0x15

    if-eqz v2, :cond_1

    iget v2, v13, Lcom/google/android/gms/internal/ads/zzagc;->zze:I

    if-eq v2, v7, :cond_3

    move v10, v9

    goto :goto_1

    .line 7
    :cond_1
    iget v2, v13, Lcom/google/android/gms/internal/ads/zzagc;->zze:I

    if-eq v2, v7, :cond_2

    goto :goto_1

    :cond_2
    const/16 v10, 0xd

    .line 3
    :cond_3
    :goto_1
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v2

    add-int/lit8 v11, v10, 0x4

    const v12, 0x496e666f

    const v15, 0x56425249

    const/16 v16, 0x0

    const v8, 0x58696e67

    if-lt v2, v11, :cond_4

    .line 4
    invoke-virtual {v14, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 5
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    if-eq v2, v8, :cond_6

    if-ne v2, v12, :cond_4

    move v2, v12

    goto :goto_2

    .line 19
    :cond_4
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v2

    const/16 v10, 0x28

    if-lt v2, v10, :cond_5

    .line 6
    invoke-virtual {v14, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 7
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    if-ne v2, v15, :cond_5

    move v2, v15

    goto :goto_2

    :cond_5
    move v2, v4

    :cond_6
    :goto_2
    if-eq v2, v12, :cond_9

    if-eq v2, v15, :cond_8

    if-eq v2, v8, :cond_9

    .line 20
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    move-wide/from16 v19, v5

    :cond_7
    :goto_3
    move-object/from16 v2, v16

    goto/16 :goto_8

    .line 24
    :cond_8
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v9

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v11

    .line 8
    invoke-static/range {v9 .. v14}, Lcom/google/android/gms/internal/ads/zzakf;->zzd(JJLcom/google/android/gms/internal/ads/zzagc;Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzakf;

    move-result-object v2

    iget v8, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    .line 9
    invoke-interface {v1, v8}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    move-wide/from16 v19, v5

    goto/16 :goto_8

    .line 10
    :cond_9
    invoke-static {v13, v14}, Lcom/google/android/gms/internal/ads/zzakg;->zza(Lcom/google/android/gms/internal/ads/zzagc;Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzakg;

    move-result-object v9

    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzd:Lcom/google/android/gms/internal/ads/zzafy;

    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzafy;->zzb()Z

    move-result v11

    if-nez v11, :cond_a

    iget v11, v9, Lcom/google/android/gms/internal/ads/zzakg;->zze:I

    if-eq v11, v3, :cond_a

    iget v12, v9, Lcom/google/android/gms/internal/ads/zzakg;->zzf:I

    if-eq v12, v3, :cond_a

    iput v11, v10, Lcom/google/android/gms/internal/ads/zzafy;->zza:I

    iput v12, v10, Lcom/google/android/gms/internal/ads/zzafy;->zzb:I

    :cond_a
    iget-object v10, v9, Lcom/google/android/gms/internal/ads/zzakg;->zzd:Lcom/google/android/gms/internal/ads/zzakc;

    if-eqz v10, :cond_b

    new-instance v11, Lcom/google/android/gms/internal/ads/zzap;

    new-array v12, v7, [Lcom/google/android/gms/internal/ads/zzao;

    aput-object v10, v12, v4

    invoke-direct {v11, v5, v6, v12}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    goto :goto_4

    :cond_b
    move-object/from16 v11, v16

    :goto_4
    iput-object v11, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v10

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v14

    const-wide/16 v17, -0x1

    cmp-long v12, v14, v17

    if-eqz v12, :cond_c

    iget-wide v14, v9, Lcom/google/android/gms/internal/ads/zzakg;->zzc:J

    cmp-long v12, v14, v17

    if-eqz v12, :cond_c

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v19

    add-long/2addr v14, v10

    cmp-long v12, v19, v14

    if-eqz v12, :cond_c

    move-wide/from16 v19, v5

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v5

    .line 11
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v14, v15}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v21

    add-int/lit8 v12, v12, 0x35

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v21

    add-int v12, v12, v21

    new-instance v7, Ljava/lang/StringBuilder;

    add-int/lit8 v12, v12, 0x14

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v12, "Data size mismatch between stream ("

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ") and Xing frame ("

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "), using Xing value."

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Mp3Extractor"

    .line 12
    invoke-static {v6, v5}, Lcom/google/android/gms/internal/ads/zzef;->zzb(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_c
    move-wide/from16 v19, v5

    :goto_5
    iget v5, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    .line 13
    invoke-interface {v1, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    if-ne v2, v8, :cond_d

    .line 14
    invoke-static {v9, v10, v11}, Lcom/google/android/gms/internal/ads/zzakh;->zzd(Lcom/google/android/gms/internal/ads/zzakg;J)Lcom/google/android/gms/internal/ads/zzakh;

    move-result-object v2

    goto :goto_8

    :cond_d
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v5

    .line 15
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzakg;->zzb()J

    move-result-wide v26

    cmp-long v2, v26, v19

    if-nez v2, :cond_e

    goto/16 :goto_3

    :cond_e
    iget-wide v7, v9, Lcom/google/android/gms/internal/ads/zzakg;->zzc:J

    cmp-long v2, v7, v17

    if-eqz v2, :cond_f

    add-long v5, v10, v7

    iget-object v2, v9, Lcom/google/android/gms/internal/ads/zzakg;->zza:Lcom/google/android/gms/internal/ads/zzagc;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    :goto_6
    int-to-long v14, v2

    sub-long/2addr v7, v14

    move-wide/from16 v29, v5

    move-wide/from16 v22, v7

    goto :goto_7

    :cond_f
    cmp-long v2, v5, v17

    if-eqz v2, :cond_7

    sub-long v7, v5, v10

    .line 19
    iget-object v2, v9, Lcom/google/android/gms/internal/ads/zzakg;->zza:Lcom/google/android/gms/internal/ads/zzagc;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    goto :goto_6

    :goto_7
    const-wide/32 v24, 0x7a1200

    .line 15
    sget-object v28, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 16
    invoke-static/range {v22 .. v28}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v5

    move-wide/from16 v7, v22

    .line 17
    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzgzg;->zza(J)I

    move-result v33

    iget-wide v5, v9, Lcom/google/android/gms/internal/ads/zzakg;->zzb:J

    sget-object v2, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 18
    invoke-static {v7, v8, v5, v6, v2}, Lcom/google/android/gms/internal/ads/zzgzb;->zza(JJLjava/math/RoundingMode;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/google/android/gms/internal/ads/zzgzg;->zza(J)I

    move-result v34

    iget-object v2, v9, Lcom/google/android/gms/internal/ads/zzakg;->zza:Lcom/google/android/gms/internal/ads/zzagc;

    new-instance v28, Lcom/google/android/gms/internal/ads/zzajv;

    iget v2, v2, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    int-to-long v5, v2

    add-long v31, v10, v5

    const/16 v35, 0x0

    .line 19
    invoke-direct/range {v28 .. v35}, Lcom/google/android/gms/internal/ads/zzajv;-><init>(JJIIZ)V

    move-object/from16 v2, v28

    .line 20
    :goto_8
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzk:Lcom/google/android/gms/internal/ads/zzap;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v6

    if-nez v5, :cond_10

    :goto_9
    move-object/from16 v5, v16

    goto :goto_b

    .line 31
    :cond_10
    const-class v8, Lcom/google/android/gms/internal/ads/zzajb;

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgsn;->zza()Lcom/google/android/gms/internal/ads/zzgsk;

    move-result-object v9

    .line 21
    invoke-virtual {v5, v8, v9}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsk;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v8

    .line 22
    check-cast v8, Lcom/google/android/gms/internal/ads/zzajb;

    if-nez v8, :cond_11

    goto :goto_9

    :cond_11
    const-class v9, Lcom/google/android/gms/internal/ads/zzajd;

    sget-object v10, Lcom/google/android/gms/internal/ads/zzajz;->zza:Lcom/google/android/gms/internal/ads/zzajz;

    .line 23
    invoke-virtual {v5, v9, v10}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsk;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzajd;

    if-nez v5, :cond_12

    move-wide/from16 v9, v19

    goto :goto_a

    .line 25
    :cond_12
    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzajd;->zzb:Lcom/google/android/gms/internal/ads/zzgvm;

    .line 24
    invoke-virtual {v5, v4}, Lcom/google/android/gms/internal/ads/zzgvm;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/google/android/gms/internal/ads/zzfk;->zzq(J)J

    move-result-wide v9

    .line 25
    :goto_a
    invoke-static {v6, v7, v8, v9, v10}, Lcom/google/android/gms/internal/ads/zzajx;->zzd(JLcom/google/android/gms/internal/ads/zzajb;J)Lcom/google/android/gms/internal/ads/zzajx;

    move-result-object v5

    .line 20
    :goto_b
    iget-boolean v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzs:Z

    if-eqz v6, :cond_13

    new-instance v2, Lcom/google/android/gms/internal/ads/zzakd;

    .line 26
    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzakd;-><init>()V

    goto :goto_d

    :cond_13
    if-eqz v5, :cond_14

    move-object v2, v5

    goto :goto_c

    :cond_14
    if-nez v2, :cond_15

    move-object/from16 v2, v16

    :cond_15
    :goto_c
    if-nez v2, :cond_16

    .line 59
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzb:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    const/4 v6, 0x4

    .line 27
    invoke-interface {v1, v5, v4, v6}, Lcom/google/android/gms/internal/ads/zzafg;->zzi([BII)V

    .line 28
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 29
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    invoke-virtual {v13, v2}, Lcom/google/android/gms/internal/ads/zzagc;->zza(I)Z

    new-instance v5, Lcom/google/android/gms/internal/ads/zzajv;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v6

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v8

    iget v10, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzf:I

    iget v11, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    const/4 v12, 0x0

    .line 30
    invoke-direct/range {v5 .. v12}, Lcom/google/android/gms/internal/ads/zzajv;-><init>(JJIIZ)V

    move-object v2, v5

    :cond_16
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzh:Lcom/google/android/gms/internal/ads/zzags;

    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzake;->zza()J

    move-result-wide v6

    .line 31
    invoke-interface {v5, v6, v7}, Lcom/google/android/gms/internal/ads/zzags;->zzN(J)V

    .line 26
    :goto_d
    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzg:Lcom/google/android/gms/internal/ads/zzafi;

    .line 32
    invoke-interface {v5, v2}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzk:Lcom/google/android/gms/internal/ads/zzap;

    if-eqz v2, :cond_17

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    if-eqz v5, :cond_18

    .line 33
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzap;->zzf(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v2

    goto :goto_e

    .line 59
    :cond_17
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    .line 33
    :cond_18
    :goto_e
    new-instance v5, Lcom/google/android/gms/internal/ads/zzt;

    .line 34
    invoke-direct {v5}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    const-string v6, "audio/mpeg"

    .line 35
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzm(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    iget-object v6, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzb:Ljava/lang/String;

    .line 36
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    const/16 v6, 0x1000

    .line 37
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzo(I)Lcom/google/android/gms/internal/ads/zzt;

    iget v6, v13, Lcom/google/android/gms/internal/ads/zzagc;->zze:I

    .line 38
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzF(I)Lcom/google/android/gms/internal/ads/zzt;

    iget v6, v13, Lcom/google/android/gms/internal/ads/zzagc;->zzd:I

    .line 39
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzG(I)Lcom/google/android/gms/internal/ads/zzt;

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzd:Lcom/google/android/gms/internal/ads/zzafy;

    iget v7, v6, Lcom/google/android/gms/internal/ads/zzafy;->zza:I

    .line 40
    invoke-virtual {v5, v7}, Lcom/google/android/gms/internal/ads/zzt;->zzI(I)Lcom/google/android/gms/internal/ads/zzt;

    iget v6, v6, Lcom/google/android/gms/internal/ads/zzafy;->zzb:I

    .line 41
    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzJ(I)Lcom/google/android/gms/internal/ads/zzt;

    .line 42
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzl(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzt;

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 43
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzake;->zzg()I

    move-result v2

    const v6, -0x7fffffff

    if-eq v2, v6, :cond_19

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 44
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzake;->zzg()I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzt;->zzi(I)Lcom/google/android/gms/internal/ads/zzt;

    :cond_19
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzi:Lcom/google/android/gms/internal/ads/zzags;

    .line 45
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v5

    invoke-interface {v2, v5}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzo:J

    goto :goto_f

    :cond_1a
    move-wide/from16 v19, v5

    const/16 v16, 0x0

    .line 7
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzo:J

    const-wide/16 v7, 0x0

    cmp-long v2, v5, v7

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-gez v2, :cond_1b

    sub-long/2addr v5, v7

    long-to-int v2, v5

    .line 46
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 45
    :cond_1b
    :goto_f
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    if-nez v2, :cond_21

    .line 47
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    .line 48
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzaka;->zzl(Lcom/google/android/gms/internal/ads/zzafg;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return v3

    :cond_1c
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzb:Lcom/google/android/gms/internal/ads/zzes;

    .line 49
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 50
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzj:I

    int-to-long v5, v5

    invoke-static {v2, v5, v6}, Lcom/google/android/gms/internal/ads/zzaka;->zzn(IJ)Z

    move-result v5

    if-eqz v5, :cond_20

    .line 51
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzagd;->zza(I)I

    move-result v5

    if-ne v5, v3, :cond_1d

    goto :goto_10

    .line 60
    :cond_1d
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    .line 52
    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzagc;->zza(I)Z

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzm:J

    cmp-long v2, v6, v19

    if-nez v2, :cond_1e

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v6

    .line 53
    invoke-interface {v2, v6, v7}, Lcom/google/android/gms/internal/ads/zzake;->zze(J)J

    move-result-wide v6

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzm:J

    :cond_1e
    iget v2, v5, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v6

    int-to-long v8, v2

    add-long/2addr v6, v8

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzp:J

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    instance-of v7, v6, Lcom/google/android/gms/internal/ads/zzajw;

    if-nez v7, :cond_1f

    goto :goto_11

    .line 54
    :cond_1f
    check-cast v6, Lcom/google/android/gms/internal/ads/zzajw;

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    iget v3, v5, Lcom/google/android/gms/internal/ads/zzagc;->zzg:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 55
    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzaka;->zzj(J)J

    .line 56
    throw v16

    :cond_20
    :goto_10
    const/4 v5, 0x1

    .line 60
    invoke-interface {v1, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzj:I

    return v4

    :cond_21
    :goto_11
    const/4 v5, 0x1

    .line 53
    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzi:Lcom/google/android/gms/internal/ads/zzags;

    .line 57
    invoke-interface {v6, v1, v2, v5}, Lcom/google/android/gms/internal/ads/zzags;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v1

    if-ne v1, v3, :cond_22

    return v3

    :cond_22
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    if-lez v2, :cond_23

    return v4

    :cond_23
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzi:Lcom/google/android/gms/internal/ads/zzags;

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    .line 58
    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzaka;->zzj(J)J

    move-result-wide v6

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    iget v9, v1, Lcom/google/android/gms/internal/ads/zzagc;->zzc:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    .line 59
    invoke-interface/range {v5 .. v11}, Lcom/google/android/gms/internal/ads/zzags;->zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V

    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    iget v1, v1, Lcom/google/android/gms/internal/ads/zzagc;->zzg:I

    int-to-long v5, v1

    add-long/2addr v2, v5

    iput-wide v2, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    return v4
.end method

.method private final zzj(J)J
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzm:J

    iget v0, v0, Lcom/google/android/gms/internal/ads/zzagc;->zzd:I

    int-to-long v3, v0

    const-wide/32 v5, 0xf4240

    mul-long/2addr p1, v5

    div-long/2addr p1, v3

    add-long/2addr v1, p1

    return-wide v1
.end method

.method private final zzk(Lcom/google/android/gms/internal/ads/zzafg;Z)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/high16 v1, 0x20000

    const/4 v2, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zze:Lcom/google/android/gms/internal/ads/zzaga;

    const/4 v3, 0x0

    .line 2
    invoke-virtual {v0, p1, v3, v1}, Lcom/google/android/gms/internal/ads/zzaga;->zza(Lcom/google/android/gms/internal/ads/zzafg;Lcom/google/android/gms/internal/ads/zzaiu;I)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzk:Lcom/google/android/gms/internal/ads/zzap;

    if-eqz v0, :cond_0

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzd:Lcom/google/android/gms/internal/ads/zzafy;

    .line 3
    invoke-virtual {v3, v0}, Lcom/google/android/gms/internal/ads/zzafy;->zza(Lcom/google/android/gms/internal/ads/zzap;)Z

    :cond_0
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzm()J

    move-result-wide v3

    long-to-int v0, v3

    if-nez p2, :cond_1

    .line 4
    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    :cond_1
    move v3, v2

    goto :goto_0

    :cond_2
    move v0, v2

    move v3, v0

    :goto_0
    move v4, v3

    move v5, v4

    .line 5
    :goto_1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzaka;->zzl(Lcom/google/android/gms/internal/ads/zzafg;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    if-lez v4, :cond_3

    goto :goto_3

    .line 14
    :cond_3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzaka;->zzm()V

    .line 15
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    .line 17
    :cond_4
    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzb:Lcom/google/android/gms/internal/ads/zzes;

    .line 6
    invoke-virtual {v6, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 7
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v6

    if-eqz v3, :cond_5

    int-to-long v8, v3

    invoke-static {v6, v8, v9}, Lcom/google/android/gms/internal/ads/zzaka;->zzn(IJ)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 8
    :cond_5
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzagd;->zza(I)I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_a

    :cond_6
    add-int/lit8 v3, v5, 0x1

    if-ne v5, v1, :cond_8

    if-eqz p2, :cond_7

    return v2

    .line 18
    :cond_7
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzaka;->zzm()V

    .line 19
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_8
    if-eqz p2, :cond_9

    .line 11
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    add-int v4, v0, v3

    .line 12
    invoke-interface {p1, v4}, Lcom/google/android/gms/internal/ads/zzafg;->zzk(I)V

    goto :goto_2

    .line 13
    :cond_9
    invoke-interface {p1, v7}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    :goto_2
    move v4, v2

    move v5, v3

    move v3, v4

    goto :goto_1

    :cond_a
    add-int/lit8 v4, v4, 0x1

    if-ne v4, v7, :cond_b

    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzc:Lcom/google/android/gms/internal/ads/zzagc;

    .line 9
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzagc;->zza(I)Z

    move v3, v6

    goto :goto_5

    :cond_b
    const/4 v6, 0x4

    if-ne v4, v6, :cond_d

    :goto_3
    if-eqz p2, :cond_c

    add-int/2addr v0, v5

    .line 16
    invoke-interface {p1, v0}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    goto :goto_4

    .line 17
    :cond_c
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    .line 16
    :goto_4
    iput v3, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzj:I

    return v7

    :cond_d
    :goto_5
    add-int/lit8 v8, v8, -0x4

    .line 10
    invoke-interface {p1, v8}, Lcom/google/android/gms/internal/ads/zzafg;->zzk(I)V

    goto :goto_1
.end method

.method private final zzl(Lcom/google/android/gms/internal/ads/zzafg;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzake;->zzf()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafg;->zzm()J

    move-result-wide v4

    const-wide/16 v6, -0x4

    add-long/2addr v2, v6

    cmp-long v0, v4, v2

    if-lez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzb:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v0

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p1, v0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzh([BIIZ)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    return v1

    :cond_1
    return v3

    :catch_0
    return v1
.end method

.method private final zzm()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    instance-of v1, v0, Lcom/google/android/gms/internal/ads/zzajv;

    if-eqz v1, :cond_0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzake;->zzb()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzp:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 2
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzake;->zzf()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 3
    check-cast v0, Lcom/google/android/gms/internal/ads/zzajv;

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzp:J

    .line 4
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzajv;->zzh(J)Lcom/google/android/gms/internal/ads/zzajv;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzg:Lcom/google/android/gms/internal/ads/zzafi;

    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzafi;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzh:Lcom/google/android/gms/internal/ads/zzags;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    check-cast v0, Lcom/google/android/gms/internal/ads/zzags;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzake;->zza()J

    :cond_0
    return-void
.end method

.method private static zzn(IJ)Z
    .locals 4

    const v0, -0x1f400

    and-int/2addr p0, v0

    int-to-long v0, p0

    const-wide/32 v2, -0x1f400

    and-long p0, p1, v2

    cmp-long p0, v0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzafg;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zzaka;->zzk(Lcom/google/android/gms/internal/ads/zzafg;Z)Z

    move-result p1

    return p1
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzafi;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzg:Lcom/google/android/gms/internal/ads/zzafi;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzh:Lcom/google/android/gms/internal/ads/zzags;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzi:Lcom/google/android/gms/internal/ads/zzags;

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzg:Lcom/google/android/gms/internal/ads/zzafi;

    .line 2
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzafi;->zzv()V

    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzafg;Lcom/google/android/gms/internal/ads/zzagg;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzh:Lcom/google/android/gms/internal/ads/zzags;

    .line 7
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    sget-object p2, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    .line 2
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzaka;->zzi(Lcom/google/android/gms/internal/ads/zzafg;)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_1

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    instance-of p2, p2, Lcom/google/android/gms/internal/ads/zzajw;

    if-eqz p2, :cond_1

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    .line 3
    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzaka;->zzj(J)J

    move-result-wide v0

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 4
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zzake;->zza()J

    move-result-wide v2

    cmp-long p2, v2, v0

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    .line 5
    check-cast p1, Lcom/google/android/gms/internal/ads/zzajw;

    const/4 p1, 0x0

    .line 6
    throw p1

    :cond_1
    :goto_0
    return p1
.end method

.method public final zze(JJ)V
    .locals 0

    const/4 p1, 0x0

    .line 1
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzj:I

    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzm:J

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzn:J

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzq:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzp:J

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzr:Lcom/google/android/gms/internal/ads/zzake;

    instance-of p2, p1, Lcom/google/android/gms/internal/ads/zzajw;

    if-nez p2, :cond_0

    return-void

    :cond_0
    check-cast p1, Lcom/google/android/gms/internal/ads/zzajw;

    const/4 p1, 0x0

    .line 2
    throw p1
.end method

.method public final zzf()V
    .locals 0

    return-void
.end method

.method public final zzh()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzaka;->zzs:Z

    return-void
.end method
