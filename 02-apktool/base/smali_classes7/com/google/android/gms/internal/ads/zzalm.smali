.class public final Lcom/google/android/gms/internal/ads/zzalm;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaff;


# static fields
.field public static final synthetic zza:I


# instance fields
.field private zzA:Lcom/google/android/gms/internal/ads/zzafi;

.field private zzB:[Lcom/google/android/gms/internal/ads/zzall;

.field private zzC:[[J

.field private zzD:I

.field private zzE:Lcom/google/android/gms/internal/ads/zzaig;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzamt;

.field private final zzc:I

.field private final zzd:Lcom/google/android/gms/internal/ads/zzes;

.field private final zze:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzf:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzh:Ljava/util/ArrayDeque;

.field private final zzi:Lcom/google/android/gms/internal/ads/zzalq;

.field private final zzj:Ljava/util/List;

.field private zzk:Lcom/google/android/gms/internal/ads/zzgvm;

.field private zzl:I

.field private zzm:I

.field private zzn:J

.field private zzo:I

.field private zzp:Lcom/google/android/gms/internal/ads/zzes;

.field private zzq:I

.field private zzr:I

.field private zzs:I

.field private zzt:I

.field private zzu:Z

.field private zzv:Z

.field private zzw:Z

.field private zzx:J

.field private zzy:Z

.field private zzz:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget v0, Lcom/google/android/gms/internal/ads/zzali;->zza:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzamt;->zza:Lcom/google/android/gms/internal/ads/zzamt;

    const/16 v1, 0x10

    invoke-direct {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzalm;-><init>(Lcom/google/android/gms/internal/ads/zzamt;I)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzamt;I)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzb:Lcom/google/android/gms/internal/ads/zzamt;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzk:Lcom/google/android/gms/internal/ads/zzgvm;

    and-int/lit8 p1, p2, 0x4

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    .line 3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzalq;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzalq;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzi:Lcom/google/android/gms/internal/ads/zzalq;

    new-instance p1, Ljava/util/ArrayList;

    .line 4
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzj:Ljava/util/List;

    .line 5
    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Ljava/util/ArrayDeque;

    .line 6
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    .line 7
    sget-object v0, Lcom/google/android/gms/internal/ads/zzgo;->zza:[B

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzd:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    const/4 v0, 0x6

    .line 8
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zze:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    .line 9
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzes;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzf:Lcom/google/android/gms/internal/ads/zzes;

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzq:I

    sget-object p1, Lcom/google/android/gms/internal/ads/zzafi;->zza:Lcom/google/android/gms/internal/ads/zzafi;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    new-array p1, p2, [Lcom/google/android/gms/internal/ads/zzall;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    return-void
.end method

.method static synthetic zzh(Lcom/google/android/gms/internal/ads/zzalv;JJ)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzalm;->zzl(Lcom/google/android/gms/internal/ads/zzalv;J)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return-wide p3

    .line 2
    :cond_0
    iget-object p0, p0, Lcom/google/android/gms/internal/ads/zzalv;->zzc:[J

    aget-wide p1, p0, p1

    .line 3
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic zzi(Lcom/google/android/gms/internal/ads/zzalv;J)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzalm;->zzl(Lcom/google/android/gms/internal/ads/zzalv;J)I

    move-result p0

    return p0
.end method

.method private final zzj()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    return-void
.end method

.method private final zzk(J)V
    .locals 44
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    :cond_0
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_2d

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzfw;

    iget-wide v4, v2, Lcom/google/android/gms/internal/ads/zzfw;->zza:J

    cmp-long v2, v4, p1

    if-nez v2, :cond_2d

    .line 2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/google/android/gms/internal/ads/zzfw;

    .line 3
    iget v2, v4, Lcom/google/android/gms/internal/ads/zzfw;->zzd:I

    const v5, 0x6d6f6f76

    if-ne v2, v5, :cond_2c

    const v2, 0x6d657461

    .line 4
    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    .line 5
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x3

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_b

    .line 6
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzaku;->zze(Lcom/google/android/gms/internal/ads/zzfw;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v2

    iget-boolean v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzy:Z

    if-eqz v8, :cond_7

    .line 85
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    const-class v5, Lcom/google/android/gms/internal/ads/zzfu;

    sget-object v8, Lcom/google/android/gms/internal/ads/zzalg;->zza:Lcom/google/android/gms/internal/ads/zzalg;

    .line 9
    invoke-virtual {v2, v5, v8}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsk;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzfu;

    if-eqz v5, :cond_1

    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzfu;->zzb:[B

    .line 10
    aget-byte v5, v5, v6

    if-nez v5, :cond_1

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzx:J

    const-wide/16 v10, 0x10

    add-long/2addr v8, v10

    iput-wide v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzz:J

    :cond_1
    const-class v5, Lcom/google/android/gms/internal/ads/zzfu;

    sget-object v8, Lcom/google/android/gms/internal/ads/zzalh;->zza:Lcom/google/android/gms/internal/ads/zzalh;

    .line 11
    invoke-virtual {v2, v5, v8}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsk;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzfu;

    .line 84
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    move-object v8, v5

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfu;

    .line 13
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzfu;->zzb()Ljava/util/List;

    move-result-object v5

    new-instance v8, Ljava/util/ArrayList;

    .line 14
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    move v9, v6

    .line 15
    :goto_1
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_6

    .line 16
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eqz v10, :cond_5

    if-eq v10, v7, :cond_4

    if-eq v10, v3, :cond_3

    if-eq v10, v14, :cond_2

    move v10, v6

    goto :goto_2

    :cond_2
    const/4 v10, 0x4

    goto :goto_2

    :cond_3
    move v10, v14

    goto :goto_2

    :cond_4
    move v10, v3

    goto :goto_2

    :cond_5
    move v10, v7

    .line 17
    :goto_2
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v8, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_6
    move-object v5, v8

    goto :goto_3

    :cond_7
    if-eqz v2, :cond_c

    .line 80
    iget v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit8 v8, v8, 0x40

    if-nez v8, :cond_8

    goto :goto_3

    :cond_8
    const-class v8, Lcom/google/android/gms/internal/ads/zzfu;

    sget-object v9, Lcom/google/android/gms/internal/ads/zzalf;->zza:Lcom/google/android/gms/internal/ads/zzalf;

    .line 7
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzap;->zzc(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzgsk;)Lcom/google/android/gms/internal/ads/zzao;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfu;

    if-nez v8, :cond_9

    goto :goto_3

    .line 8
    :cond_9
    new-instance v9, Lcom/google/android/gms/internal/ads/zzes;

    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzfu;->zzb:[B

    invoke-direct {v9, v8}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v8

    cmp-long v10, v8, v15

    if-gtz v10, :cond_a

    goto :goto_3

    :cond_a
    iput-wide v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzx:J

    iput-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzw:Z

    move-object/from16 v32, v1

    goto/16 :goto_1d

    :cond_b
    move-object/from16 v2, v17

    .line 17
    :cond_c
    :goto_3
    new-instance v8, Ljava/util/ArrayList;

    .line 18
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzD:I

    if-ne v9, v7, :cond_d

    move v10, v7

    goto :goto_4

    :cond_d
    move v10, v6

    :goto_4
    move-object v9, v5

    new-instance v5, Lcom/google/android/gms/internal/ads/zzafy;

    invoke-direct {v5}, Lcom/google/android/gms/internal/ads/zzafy;-><init>()V

    const v11, 0x75647461

    .line 19
    invoke-virtual {v4, v11}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v11

    if-eqz v11, :cond_e

    .line 20
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzaku;->zzc(Lcom/google/android/gms/internal/ads/zzfx;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v11

    .line 21
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzafy;->zza(Lcom/google/android/gms/internal/ads/zzap;)Z

    move-object/from16 v18, v11

    goto :goto_5

    :cond_e
    move-object/from16 v18, v17

    :goto_5
    new-instance v11, Lcom/google/android/gms/internal/ads/zzap;

    new-array v12, v7, [Lcom/google/android/gms/internal/ads/zzao;

    move/from16 v19, v6

    const v6, 0x6d766864

    .line 22
    invoke-virtual {v4, v6}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v6

    .line 83
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    move-object/from16 v20, v6

    check-cast v20, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzaku;->zzd(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzga;

    move-result-object v6

    aput-object v6, v12, v19

    move/from16 v20, v14

    move-wide/from16 v21, v15

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v11, v14, v15, v12}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit8 v12, v6, 0x1

    if-eq v7, v12, :cond_f

    move-object v12, v9

    move/from16 v9, v19

    goto :goto_6

    :cond_f
    move-object v12, v9

    move v9, v7

    :goto_6
    move-object/from16 v16, v11

    sget-object v11, Lcom/google/android/gms/internal/ads/zzalj;->zza:Lcom/google/android/gms/internal/ads/zzalj;

    move-object/from16 v23, v12

    const/4 v12, 0x0

    move/from16 v24, v6

    move/from16 v25, v7

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v26, v8

    const/4 v8, 0x0

    move/from16 v13, v25

    .line 23
    invoke-static/range {v4 .. v12}, Lcom/google/android/gms/internal/ads/zzaku;->zzb(Lcom/google/android/gms/internal/ads/zzfw;Lcom/google/android/gms/internal/ads/zzafy;JLcom/google/android/gms/internal/ads/zzq;ZZLcom/google/android/gms/internal/ads/zzgsa;Z)Ljava/util/List;

    move-result-object v4

    iget-boolean v6, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzy:Z

    if-eqz v6, :cond_11

    .line 24
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ne v6, v7, :cond_10

    move v6, v13

    goto :goto_7

    :cond_10
    move/from16 v6, v19

    :goto_7
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 25
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 26
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "The number of auxiliary track types from metadata (%d) is not same as the number of auxiliary tracks (%d)"

    .line 27
    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 28
    invoke-static {v6, v7}, Lcom/google/android/gms/internal/ads/zzgsj;->zzj(ZLjava/lang/Object;)V

    .line 29
    :cond_11
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzale;->zza(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    move-wide v10, v14

    move-wide/from16 v28, v10

    move/from16 v8, v19

    move v9, v8

    const/4 v12, -0x1

    .line 30
    :goto_8
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v14

    if-ge v8, v14, :cond_26

    .line 31
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/google/android/gms/internal/ads/zzalv;

    .line 32
    iget v15, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    if-nez v15, :cond_12

    move-object/from16 v32, v1

    move-object/from16 v33, v4

    move v3, v12

    move-object/from16 v38, v23

    move-object/from16 v4, v26

    const/4 v1, -0x1

    const/4 v12, 0x4

    move/from16 v23, v8

    goto/16 :goto_18

    .line 33
    :cond_12
    iget-object v13, v14, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    new-instance v7, Lcom/google/android/gms/internal/ads/zzall;

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    add-int/lit8 v31, v9, 0x1

    move-object/from16 v32, v1

    iget v1, v13, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    .line 34
    invoke-interface {v3, v9, v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object v3

    invoke-direct {v7, v13, v14, v3}, Lcom/google/android/gms/internal/ads/zzall;-><init>(Lcom/google/android/gms/internal/ads/zzals;Lcom/google/android/gms/internal/ads/zzalv;Lcom/google/android/gms/internal/ads/zzags;)V

    move-object v9, v4

    iget-wide v3, v13, Lcom/google/android/gms/internal/ads/zzals;->zze:J

    cmp-long v33, v3, v28

    if-nez v33, :cond_13

    .line 35
    iget-wide v3, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzi:J

    :cond_13
    move-object/from16 v33, v9

    iget-object v9, v7, Lcom/google/android/gms/internal/ads/zzall;->zzc:Lcom/google/android/gms/internal/ads/zzags;

    .line 36
    invoke-interface {v9, v3, v4}, Lcom/google/android/gms/internal/ads/zzags;->zzN(J)V

    .line 37
    invoke-static {v10, v11, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    move-wide/from16 v34, v10

    iget-object v10, v13, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v11, "audio/true-hd"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 38
    iget v11, v14, Lcom/google/android/gms/internal/ads/zzalv;->zze:I

    mul-int/lit8 v11, v11, 0x10

    goto :goto_9

    .line 39
    :cond_14
    iget v11, v14, Lcom/google/android/gms/internal/ads/zzalv;->zze:I

    add-int/lit8 v11, v11, 0x1e

    :goto_9
    move/from16 v36, v15

    .line 38
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v15

    .line 40
    invoke-virtual {v15, v11}, Lcom/google/android/gms/internal/ads/zzt;->zzo(I)Lcom/google/android/gms/internal/ads/zzt;

    const/4 v11, 0x2

    if-ne v1, v11, :cond_18

    iget v1, v13, Lcom/google/android/gms/internal/ads/zzv;->zzf:I

    and-int/lit8 v11, v24, 0x8

    if-eqz v11, :cond_16

    const/4 v11, -0x1

    if-ne v12, v11, :cond_15

    const/4 v11, 0x1

    goto :goto_a

    :cond_15
    const/4 v11, 0x2

    :goto_a
    or-int/2addr v1, v11

    :cond_16
    iget-boolean v11, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzy:Z

    if-eqz v11, :cond_17

    const v11, 0x8000

    or-int/2addr v1, v11

    move-object/from16 v11, v23

    .line 41
    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Ljava/lang/Integer;

    move/from16 v37, v1

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v15, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzh(I)Lcom/google/android/gms/internal/ads/zzt;

    move/from16 v1, v37

    goto :goto_b

    :cond_17
    move-object/from16 v11, v23

    .line 42
    :goto_b
    invoke-virtual {v15, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzg(I)Lcom/google/android/gms/internal/ads/zzt;

    const/4 v1, 0x2

    goto :goto_c

    :cond_18
    move-object/from16 v11, v23

    .line 43
    :goto_c
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzas;->zzb(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_19

    move/from16 v23, v8

    move-object/from16 v38, v11

    move/from16 v36, v12

    :goto_d
    move-wide/from16 v3, v28

    goto/16 :goto_13

    :cond_19
    move/from16 v23, v8

    .line 44
    iget-boolean v8, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzj:Z

    move/from16 v37, v8

    if-nez v8, :cond_1a

    .line 45
    iget-object v8, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzh:[I

    array-length v8, v8

    goto :goto_e

    :cond_1a
    move/from16 v8, v36

    :goto_e
    cmp-long v36, v3, v28

    move-object/from16 v38, v11

    const/16 v11, 0x14

    .line 46
    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    if-eqz v36, :cond_1b

    const/4 v11, 0x1

    goto :goto_f

    :cond_1b
    move/from16 v11, v19

    .line 47
    :goto_f
    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    move/from16 v36, v12

    const-wide/32 v11, 0x989680

    .line 48
    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    move-wide/from16 v39, v3

    move/from16 v11, v19

    move v12, v11

    const/4 v3, -0x1

    :goto_10
    if-ge v11, v8, :cond_1f

    if-eqz v37, :cond_1c

    move/from16 v41, v11

    goto :goto_11

    .line 49
    :cond_1c
    iget-object v4, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzh:[I

    aget v4, v4, v11

    move/from16 v41, v4

    .line 50
    :goto_11
    iget-object v4, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    aget-wide v42, v4, v41

    cmp-long v4, v42, v39

    if-lez v4, :cond_1d

    goto :goto_12

    :cond_1d
    cmp-long v4, v42, v21

    if-ltz v4, :cond_1e

    .line 51
    iget-object v4, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzd:[I

    aget v4, v4, v41

    if-le v4, v12, :cond_1e

    move v12, v4

    move/from16 v3, v41

    :cond_1e
    add-int/lit8 v11, v11, 0x1

    goto :goto_10

    :cond_1f
    :goto_12
    const/4 v11, -0x1

    if-ne v3, v11, :cond_20

    goto :goto_d

    .line 52
    :cond_20
    iget-object v4, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    aget-wide v3, v4, v3

    :goto_13
    cmp-long v8, v3, v28

    if-eqz v8, :cond_21

    .line 43
    new-instance v8, Lcom/google/android/gms/internal/ads/zzap;

    const/4 v11, 0x1

    new-array v12, v11, [Lcom/google/android/gms/internal/ads/zzao;

    new-instance v11, Lcom/google/android/gms/internal/ads/zzaii;

    invoke-direct {v11, v3, v4}, Lcom/google/android/gms/internal/ads/zzaii;-><init>(J)V

    aput-object v11, v12, v19

    move-wide/from16 v3, v28

    .line 53
    invoke-direct {v8, v3, v4, v12}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    goto :goto_14

    :cond_21
    move-wide/from16 v3, v28

    move-object/from16 v8, v17

    .line 54
    :goto_14
    invoke-static {v1, v5, v15}, Lcom/google/android/gms/internal/ads/zzald;->zzb(ILcom/google/android/gms/internal/ads/zzafy;Lcom/google/android/gms/internal/ads/zzt;)V

    iget-object v11, v13, Lcom/google/android/gms/internal/ads/zzv;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    const/4 v12, 0x4

    new-array v13, v12, [Lcom/google/android/gms/internal/ads/zzap;

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzj:Ljava/util/List;

    .line 55
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v27

    if-eqz v27, :cond_22

    move-object/from16 v3, v17

    goto :goto_15

    .line 60
    :cond_22
    new-instance v3, Lcom/google/android/gms/internal/ads/zzap;

    .line 55
    invoke-direct {v3, v14}, Lcom/google/android/gms/internal/ads/zzap;-><init>(Ljava/util/List;)V

    :goto_15
    aput-object v3, v13, v19

    const/16 v25, 0x1

    aput-object v18, v13, v25

    const/16 v30, 0x2

    aput-object v16, v13, v30

    aput-object v8, v13, v20

    .line 56
    invoke-static {v1, v2, v15, v11, v13}, Lcom/google/android/gms/internal/ads/zzald;->zza(ILcom/google/android/gms/internal/ads/zzap;Lcom/google/android/gms/internal/ads/zzt;Lcom/google/android/gms/internal/ads/zzap;[Lcom/google/android/gms/internal/ads/zzap;)V

    .line 57
    invoke-virtual {v15, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzm(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    const-string v3, "audio/mpeg"

    .line 58
    invoke-static {v10, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    .line 59
    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v3

    iput-object v3, v7, Lcom/google/android/gms/internal/ads/zzall;->zzf:Lcom/google/android/gms/internal/ads/zzv;

    goto :goto_16

    .line 60
    :cond_23
    invoke-virtual {v15}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v3

    invoke-interface {v9, v3}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    :goto_16
    const/4 v11, 0x2

    move/from16 v3, v36

    if-ne v1, v11, :cond_24

    const/4 v1, -0x1

    if-ne v3, v1, :cond_25

    .line 61
    invoke-interface/range {v26 .. v26}, Ljava/util/List;->size()I

    move-result v3

    goto :goto_17

    :cond_24
    const/4 v1, -0x1

    :cond_25
    :goto_17
    move-object/from16 v4, v26

    .line 62
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v9, v31

    move-wide/from16 v10, v34

    :goto_18
    add-int/lit8 v8, v23, 0x1

    move v12, v3

    move-object/from16 v26, v4

    move-object/from16 v1, v32

    move-object/from16 v4, v33

    move-object/from16 v23, v38

    const/4 v3, 0x2

    const/4 v13, 0x1

    const-wide v28, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_8

    :cond_26
    move-object/from16 v32, v1

    move v3, v12

    move/from16 v7, v19

    move-object/from16 v4, v26

    const/4 v1, -0x1

    .line 39
    new-array v2, v7, [Lcom/google/android/gms/internal/ads/zzall;

    .line 63
    invoke-interface {v4, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/google/android/gms/internal/ads/zzall;

    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    .line 64
    array-length v4, v2

    new-array v5, v4, [[J

    new-array v6, v4, [I

    new-array v7, v4, [J

    new-array v4, v4, [Z

    const/4 v8, 0x0

    .line 65
    :goto_19
    array-length v9, v2

    if-ge v8, v9, :cond_27

    .line 66
    aget-object v9, v2, v8

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    iget v9, v9, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    new-array v9, v9, [J

    aput-object v9, v5, v8

    .line 67
    aget-object v9, v2, v8

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    const/16 v19, 0x0

    aget-wide v12, v9, v19

    aput-wide v12, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_19

    :cond_27
    const/16 v19, 0x0

    move/from16 v8, v19

    move-wide/from16 v15, v21

    .line 68
    :goto_1a
    array-length v9, v2

    if-ge v8, v9, :cond_2b

    const-wide v12, 0x7fffffffffffffffL

    move-wide v13, v12

    move/from16 v9, v19

    move v12, v1

    .line 69
    :goto_1b
    array-length v1, v2

    if-ge v9, v1, :cond_29

    .line 70
    aget-boolean v1, v4, v9

    if-nez v1, :cond_28

    aget-wide v17, v7, v9

    cmp-long v1, v17, v13

    if-gtz v1, :cond_28

    move v12, v9

    move-wide/from16 v13, v17

    :cond_28
    add-int/lit8 v9, v9, 0x1

    goto :goto_1b

    .line 71
    :cond_29
    aget v1, v6, v12

    .line 72
    aget-object v9, v5, v12

    aput-wide v15, v9, v1

    .line 73
    aget-object v13, v2, v12

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v14, v13, Lcom/google/android/gms/internal/ads/zzalv;->zzd:[I

    aget v14, v14, v1

    move/from16 v18, v1

    move-object/from16 v17, v2

    int-to-long v1, v14

    add-long/2addr v15, v1

    const/16 v25, 0x1

    add-int/lit8 v1, v18, 0x1

    .line 74
    aput v1, v6, v12

    .line 75
    array-length v2, v9

    if-ge v1, v2, :cond_2a

    .line 76
    iget-object v2, v13, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    aget-wide v1, v2, v1

    aput-wide v1, v7, v12

    goto :goto_1c

    .line 77
    :cond_2a
    aput-boolean v25, v4, v12

    add-int/lit8 v8, v8, 0x1

    :goto_1c
    move-object/from16 v2, v17

    const/4 v1, -0x1

    goto :goto_1a

    :cond_2b
    iput-object v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzC:[[J

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    .line 78
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzv()V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzalk;

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    invoke-direct {v2, v10, v11, v4, v3}, Lcom/google/android/gms/internal/ads/zzalk;-><init>(J[Lcom/google/android/gms/internal/ads/zzall;I)V

    .line 79
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    .line 80
    :goto_1d
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->clear()V

    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzw:Z

    if-nez v1, :cond_0

    const/4 v11, 0x2

    iput v11, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    goto/16 :goto_0

    :cond_2c
    move-object/from16 v32, v1

    .line 81
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 82
    invoke-virtual/range {v32 .. v32}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzfw;

    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzfw;->zzb(Lcom/google/android/gms/internal/ads/zzfw;)V

    goto/16 :goto_0

    :cond_2d
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    const/4 v11, 0x2

    if-eq v1, v11, :cond_2e

    .line 86
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalm;->zzj()V

    :cond_2e
    return-void
.end method

.method private static zzl(Lcom/google/android/gms/internal/ads/zzalv;J)I
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzalv;->zza(J)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzalv;->zzb(J)I

    move-result p0

    return p0

    :cond_0
    return v0
.end method

.method private static zzm(I)I
    .locals 1

    const v0, 0x68656963

    if-eq p0, v0, :cond_1

    const v0, 0x71742020

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzafg;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzalr;->zzb(Lcom/google/android/gms/internal/ads/zzafg;Z)Lcom/google/android/gms/internal/ads/zzagn;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzk:Lcom/google/android/gms/internal/ads/zzgvm;

    if-nez p1, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method public final synthetic zzb()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzk:Lcom/google/android/gms/internal/ads/zzgvm;

    return-object v0
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzafi;)V
    .locals 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit8 v0, v0, 0x10

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzb:Lcom/google/android/gms/internal/ads/zzamt;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzamw;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/ads/zzamw;-><init>(Lcom/google/android/gms/internal/ads/zzafi;Lcom/google/android/gms/internal/ads/zzamt;)V

    move-object p1, v1

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzafg;Lcom/google/android/gms/internal/ads/zzagg;)I
    .locals 34
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 99
    :cond_0
    :goto_0
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    const v4, 0x66747970

    const-wide/16 v6, 0x0

    const/4 v8, 0x2

    const/4 v9, -0x1

    const/16 v11, 0x8

    const/4 v12, 0x1

    if-eqz v3, :cond_2e

    if-eq v3, v12, :cond_23

    if-eq v3, v8, :cond_2

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzi:Lcom/google/android/gms/internal/ads/zzalq;

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzj:Ljava/util/List;

    invoke-virtual {v3, v1, v2, v4}, Lcom/google/android/gms/internal/ads/zzalq;->zzb(Lcom/google/android/gms/internal/ads/zzafg;Lcom/google/android/gms/internal/ads/zzagg;Ljava/util/List;)I

    iget-wide v1, v2, Lcom/google/android/gms/internal/ads/zzagg;->zza:J

    cmp-long v1, v1, v6

    if-nez v1, :cond_1

    .line 100
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalm;->zzj()V

    :cond_1
    return v12

    .line 42
    :cond_2
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v3

    iget v11, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzq:I

    if-ne v11, v9, :cond_c

    const-wide v16, 0x7fffffffffffffffL

    move/from16 v25, v9

    move/from16 v26, v25

    move/from16 v20, v12

    move/from16 v27, v20

    move-wide/from16 v18, v16

    move-wide/from16 v21, v18

    move-wide/from16 v23, v21

    const/4 v11, 0x0

    const-wide/32 v28, 0x40000

    :goto_1
    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    .line 43
    array-length v15, v14

    if-ge v11, v15, :cond_a

    .line 44
    aget-object v14, v14, v11

    .line 45
    iget v15, v14, Lcom/google/android/gms/internal/ads/zzall;->zze:I

    .line 46
    iget-object v14, v14, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    move-wide/from16 v30, v6

    iget v6, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    if-ne v15, v6, :cond_3

    goto :goto_6

    .line 47
    :cond_3
    iget-object v6, v14, Lcom/google/android/gms/internal/ads/zzalv;->zzc:[J

    aget-wide v32, v6, v15

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzC:[[J

    .line 49
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    check-cast v6, [[J

    aget-object v6, v6, v11

    aget-wide v14, v6, v15

    sub-long v32, v32, v3

    cmp-long v6, v32, v30

    if-ltz v6, :cond_5

    cmp-long v6, v32, v28

    if-ltz v6, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x0

    goto :goto_3

    :cond_5
    :goto_2
    move v6, v12

    :goto_3
    if-nez v6, :cond_6

    if-nez v27, :cond_7

    const/4 v7, 0x0

    goto :goto_4

    :cond_6
    move/from16 v7, v27

    :goto_4
    if-ne v6, v7, :cond_8

    cmp-long v27, v32, v23

    if-gez v27, :cond_8

    :cond_7
    move/from16 v27, v6

    move/from16 v26, v11

    move-wide/from16 v21, v14

    move-wide/from16 v23, v32

    goto :goto_5

    :cond_8
    move/from16 v27, v7

    :goto_5
    cmp-long v7, v14, v18

    if-gez v7, :cond_9

    move/from16 v20, v6

    move/from16 v25, v11

    move-wide/from16 v18, v14

    :cond_9
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v6, v30

    goto :goto_1

    :cond_a
    move-wide/from16 v30, v6

    cmp-long v6, v18, v16

    if-eqz v6, :cond_b

    if-eqz v20, :cond_b

    const-wide/32 v6, 0xa00000

    add-long v18, v18, v6

    cmp-long v6, v21, v18

    if-ltz v6, :cond_b

    move/from16 v11, v25

    goto :goto_7

    :cond_b
    move/from16 v11, v26

    :goto_7
    iput v11, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzq:I

    if-ne v11, v9, :cond_d

    return v9

    :cond_c
    move-wide/from16 v30, v6

    const-wide/32 v28, 0x40000

    :cond_d
    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    .line 50
    aget-object v6, v6, v11

    .line 51
    iget-object v14, v6, Lcom/google/android/gms/internal/ads/zzall;->zzc:Lcom/google/android/gms/internal/ads/zzags;

    .line 52
    iget v7, v6, Lcom/google/android/gms/internal/ads/zzall;->zze:I

    .line 53
    iget-object v11, v6, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v15, v11, Lcom/google/android/gms/internal/ads/zzalv;->zzc:[J

    aget-wide v16, v15, v7

    move v15, v8

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzz:J

    add-long v8, v16, v8

    move/from16 v16, v15

    .line 54
    iget-object v15, v11, Lcom/google/android/gms/internal/ads/zzalv;->zzd:[I

    aget v17, v15, v7

    .line 55
    iget-object v5, v6, Lcom/google/android/gms/internal/ads/zzall;->zzd:Lcom/google/android/gms/internal/ads/zzagt;

    sub-long v3, v8, v3

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    move-object/from16 v19, v14

    const/16 v24, 0x0

    int-to-long v13, v10

    add-long/2addr v3, v13

    cmp-long v10, v3, v30

    if-ltz v10, :cond_22

    cmp-long v10, v3, v28

    if-ltz v10, :cond_e

    goto/16 :goto_10

    .line 56
    :cond_e
    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zzall;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget v8, v2, Lcom/google/android/gms/internal/ads/zzals;->zzh:I

    if-ne v8, v12, :cond_f

    const-wide/16 v8, 0x8

    add-long/2addr v3, v8

    add-int/lit8 v17, v17, -0x8

    :cond_f
    move/from16 v8, v17

    long-to-int v3, v3

    .line 57
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v4, v3, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v9, "video/avc"

    .line 58
    invoke-static {v4, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit8 v9, v9, 0x20

    if-nez v9, :cond_12

    goto :goto_8

    .line 90
    :cond_10
    const-string v9, "video/hevc"

    .line 59
    invoke-static {v4, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/lit16 v9, v9, 0x80

    if-nez v9, :cond_12

    .line 58
    :cond_11
    :goto_8
    iput-boolean v12, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    :cond_12
    iget v2, v2, Lcom/google/android/gms/internal/ads/zzals;->zzk:I

    if-eqz v2, :cond_19

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zze:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v9

    .line 60
    aput-byte v24, v9, v24

    .line 61
    aput-byte v24, v9, v12

    .line 62
    aput-byte v24, v9, v16

    rsub-int/lit8 v10, v2, 0x4

    add-int/2addr v8, v10

    :goto_9
    iget v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    if-ge v13, v8, :cond_17

    iget v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    if-nez v13, :cond_16

    iget-boolean v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    if-nez v13, :cond_13

    .line 63
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzc(Lcom/google/android/gms/internal/ads/zzv;)I

    move-result v13

    add-int/2addr v13, v2

    aget v14, v15, v7

    iget v12, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    sub-int/2addr v14, v12

    if-gt v13, v14, :cond_13

    .line 64
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzc(Lcom/google/android/gms/internal/ads/zzv;)I

    move-result v12

    add-int v13, v2, v12

    goto :goto_a

    :cond_13
    move v13, v2

    move/from16 v12, v24

    .line 65
    :goto_a
    invoke-interface {v1, v9, v10, v13}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    add-int/2addr v14, v13

    iput v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    move/from16 v13, v24

    .line 66
    invoke-virtual {v4, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 67
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v14

    if-ltz v14, :cond_15

    sub-int/2addr v14, v12

    .line 73
    iput v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzd:Lcom/google/android/gms/internal/ads/zzes;

    .line 68
    invoke-virtual {v14, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    move/from16 v17, v2

    move-object/from16 v13, v19

    const/4 v2, 0x4

    .line 69
    invoke-interface {v13, v14, v2}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    add-int/2addr v14, v2

    iput v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    if-lez v12, :cond_14

    .line 70
    invoke-interface {v13, v4, v12}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    add-int/2addr v14, v12

    iput v14, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    .line 71
    invoke-static {v9, v2, v12, v3}, Lcom/google/android/gms/internal/ads/zzgo;->zzd([BIILcom/google/android/gms/internal/ads/zzv;)Z

    move-result v12

    if-eqz v12, :cond_14

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    move v12, v2

    move-object/from16 v19, v13

    move/from16 v2, v17

    goto :goto_c

    :cond_14
    move-object/from16 v19, v13

    goto :goto_b

    .line 67
    :cond_15
    const-string v1, "Invalid NAL length"

    const/4 v2, 0x0

    .line 73
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_16
    move/from16 v17, v2

    move-object/from16 v14, v19

    move/from16 v2, v24

    .line 72
    invoke-interface {v14, v1, v13, v2}, Lcom/google/android/gms/internal/ads/zzags;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v12

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    add-int/2addr v2, v12

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    add-int/2addr v2, v12

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    sub-int/2addr v2, v12

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    :goto_b
    move/from16 v2, v17

    const/4 v12, 0x1

    :goto_c
    const/16 v24, 0x0

    goto/16 :goto_9

    :cond_17
    move-object/from16 v14, v19

    :cond_18
    move/from16 v18, v8

    goto/16 :goto_e

    :cond_19
    move-object/from16 v14, v19

    .line 97
    const-string v2, "audio/ac4"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    if-nez v2, :cond_1a

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzf:Lcom/google/android/gms/internal/ads/zzes;

    .line 74
    invoke-static {v8, v2}, Lcom/google/android/gms/internal/ads/zzaej;->zzc(ILcom/google/android/gms/internal/ads/zzes;)V

    const/4 v3, 0x7

    .line 75
    invoke-interface {v14, v2, v3}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    :cond_1a
    add-int/lit8 v8, v8, 0x7

    goto :goto_d

    .line 76
    :cond_1b
    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zzall;->zzf:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v2, :cond_1d

    const-string v2, "audio/mpeg"

    .line 77
    invoke-static {v4, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 78
    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zzall;->zzf:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzf:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v4, 0x4

    .line 79
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v9

    const/4 v13, 0x0

    .line 80
    invoke-interface {v1, v9, v13, v4}, Lcom/google/android/gms/internal/ads/zzafg;->zzi([BII)V

    .line 81
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    new-instance v4, Lcom/google/android/gms/internal/ads/zzagc;

    invoke-direct {v4}, Lcom/google/android/gms/internal/ads/zzagc;-><init>()V

    .line 82
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/google/android/gms/internal/ads/zzagc;->zza(I)Z

    move-result v3

    if-eqz v3, :cond_1c

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    iget-object v9, v4, Lcom/google/android/gms/internal/ads/zzagc;->zzb:Ljava/lang/String;

    .line 83
    invoke-static {v3, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 84
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v2

    iget-object v3, v4, Lcom/google/android/gms/internal/ads/zzagc;->zzb:Ljava/lang/String;

    .line 89
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 86
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    .line 87
    :cond_1c
    invoke-interface {v14, v2}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    const/4 v2, 0x0

    .line 88
    iput-object v2, v6, Lcom/google/android/gms/internal/ads/zzall;->zzf:Lcom/google/android/gms/internal/ads/zzv;

    goto :goto_d

    :cond_1d
    if-eqz v5, :cond_1e

    .line 90
    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzagt;->zzb(Lcom/google/android/gms/internal/ads/zzafg;)V

    .line 75
    :cond_1e
    :goto_d
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    if-ge v2, v8, :cond_18

    sub-int v2, v8, v2

    const/4 v13, 0x0

    .line 91
    invoke-interface {v14, v1, v2, v13}, Lcom/google/android/gms/internal/ads/zzags;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v2

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    sub-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    goto :goto_d

    .line 92
    :goto_e
    iget-object v1, v11, Lcom/google/android/gms/internal/ads/zzalv;->zzf:[J

    aget-wide v15, v1, v7

    .line 93
    iget-object v1, v11, Lcom/google/android/gms/internal/ads/zzalv;->zzg:[I

    aget v1, v1, v7

    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    if-nez v2, :cond_1f

    const/high16 v2, 0x4000000

    or-int/2addr v1, v2

    :cond_1f
    move/from16 v17, v1

    if-eqz v5, :cond_20

    const/16 v20, 0x0

    const/16 v21, 0x0

    move/from16 v19, v18

    move/from16 v18, v17

    move-wide/from16 v16, v15

    move-object v15, v14

    move-object v14, v5

    .line 94
    invoke-virtual/range {v14 .. v21}, Lcom/google/android/gms/internal/ads/zzagt;->zzc(Lcom/google/android/gms/internal/ads/zzags;JIIILcom/google/android/gms/internal/ads/zzagr;)V

    move-object v1, v14

    move-object v14, v15

    const/16 v25, 0x1

    add-int/lit8 v7, v7, 0x1

    .line 95
    iget v2, v11, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    if-ne v7, v2, :cond_21

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v1, v14, v2}, Lcom/google/android/gms/internal/ads/zzagt;->zzd(Lcom/google/android/gms/internal/ads/zzags;Lcom/google/android/gms/internal/ads/zzagr;)V

    goto :goto_f

    :cond_20
    const/16 v25, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    .line 97
    invoke-interface/range {v14 .. v20}, Lcom/google/android/gms/internal/ads/zzags;->zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V

    .line 98
    :cond_21
    :goto_f
    iget v1, v6, Lcom/google/android/gms/internal/ads/zzall;->zze:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v6, Lcom/google/android/gms/internal/ads/zzall;->zze:I

    const/4 v1, -0x1

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzq:I

    const/4 v13, 0x0

    iput v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    iput v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    iput v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    iput-boolean v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    return v13

    :cond_22
    :goto_10
    move/from16 v25, v12

    .line 55
    iput-wide v8, v2, Lcom/google/android/gms/internal/ads/zzagg;->zza:J

    return v25

    :cond_23
    move/from16 v16, v8

    const-wide/32 v28, 0x40000

    .line 59
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v7, v3

    sub-long/2addr v5, v7

    .line 30
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v7

    add-long/2addr v7, v5

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzp:Lcom/google/android/gms/internal/ads/zzes;

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v9

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    long-to-int v5, v5

    .line 31
    invoke-interface {v1, v9, v10, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    if-ne v5, v4, :cond_27

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzv:Z

    .line 32
    invoke-virtual {v3, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 33
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzalm;->zzm(I)I

    move-result v4

    if-eqz v4, :cond_24

    goto :goto_11

    :cond_24
    const/4 v4, 0x4

    .line 34
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 35
    :cond_25
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v4

    if-lez v4, :cond_26

    .line 36
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzalm;->zzm(I)I

    move-result v4

    if-eqz v4, :cond_25

    goto :goto_11

    :cond_26
    const/4 v4, 0x0

    .line 33
    :goto_11
    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzD:I

    goto :goto_12

    .line 36
    :cond_27
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    .line 37
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2a

    .line 38
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzfw;

    new-instance v5, Lcom/google/android/gms/internal/ads/zzfx;

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    invoke-direct {v5, v6, v3}, Lcom/google/android/gms/internal/ads/zzfx;-><init>(ILcom/google/android/gms/internal/ads/zzes;)V

    invoke-virtual {v4, v5}, Lcom/google/android/gms/internal/ads/zzfw;->zza(Lcom/google/android/gms/internal/ads/zzfx;)V

    goto :goto_12

    :cond_28
    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzv:Z

    if-nez v3, :cond_29

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    const v4, 0x6d646174

    if-ne v3, v4, :cond_29

    const/4 v4, 0x1

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzD:I

    :cond_29
    cmp-long v3, v5, v28

    if-gez v3, :cond_2b

    long-to-int v3, v5

    .line 39
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    :cond_2a
    :goto_12
    const/4 v3, 0x0

    goto :goto_13

    .line 40
    :cond_2b
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v3

    add-long/2addr v3, v5

    iput-wide v3, v2, Lcom/google/android/gms/internal/ads/zzagg;->zza:J

    const/4 v3, 0x1

    .line 41
    :goto_13
    invoke-direct {v0, v7, v8}, Lcom/google/android/gms/internal/ads/zzalm;->zzk(J)V

    iget-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzw:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_2c

    iput-boolean v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzy:Z

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzx:J

    iput-wide v3, v2, Lcom/google/android/gms/internal/ads/zzagg;->zza:J

    const/4 v13, 0x0

    iput-boolean v13, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzw:Z

    goto :goto_14

    :cond_2c
    if-nez v3, :cond_2d

    goto/16 :goto_0

    :cond_2d
    :goto_14
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    move/from16 v15, v16

    if-eq v3, v15, :cond_0

    return v5

    :cond_2e
    move-wide/from16 v30, v6

    move v15, v8

    move v5, v12

    .line 40
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    if-nez v3, :cond_32

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v6

    const/4 v13, 0x0

    .line 1
    invoke-interface {v1, v6, v13, v11, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzb([BIIZ)Z

    move-result v6

    if-nez v6, :cond_31

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzD:I

    if-ne v1, v15, :cond_30

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzc:I

    and-int/2addr v1, v15

    if-eqz v1, :cond_30

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    const/4 v4, 0x4

    .line 2
    invoke-interface {v1, v13, v4}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object v1

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzE:Lcom/google/android/gms/internal/ads/zzaig;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v2, :cond_2f

    const/4 v5, 0x0

    goto :goto_15

    .line 7
    :cond_2f
    new-instance v5, Lcom/google/android/gms/internal/ads/zzap;

    const/4 v6, 0x1

    new-array v6, v6, [Lcom/google/android/gms/internal/ads/zzao;

    aput-object v2, v6, v13

    .line 3
    invoke-direct {v5, v3, v4, v6}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    .line 2
    :goto_15
    new-instance v2, Lcom/google/android/gms/internal/ads/zzt;

    .line 4
    invoke-direct {v2}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzl(Lcom/google/android/gms/internal/ads/zzap;)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    .line 5
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzv()V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzA:Lcom/google/android/gms/internal/ads/zzafi;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzagi;

    move-wide/from16 v5, v30

    .line 6
    invoke-direct {v2, v3, v4, v5, v6}, Lcom/google/android/gms/internal/ads/zzagi;-><init>(JJ)V

    .line 7
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    :cond_30
    const/16 v22, -0x1

    return v22

    .line 3
    :cond_31
    iput v11, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    const/4 v13, 0x0

    .line 8
    invoke-virtual {v3, v13}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 9
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    .line 10
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    :cond_32
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    const-wide/16 v7, 0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_33

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    .line 11
    invoke-interface {v1, v5, v11, v11}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    add-int/2addr v5, v11

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    .line 12
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    goto :goto_17

    :cond_33
    const-wide/16 v30, 0x0

    cmp-long v3, v5, v30

    if-nez v3, :cond_36

    .line 13
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v3, v5, v7

    if-nez v3, :cond_35

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    .line 14
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    if-eqz v3, :cond_34

    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzfw;->zza:J

    goto :goto_16

    :cond_34
    move-wide v5, v7

    :cond_35
    :goto_16
    cmp-long v3, v5, v7

    if-eqz v3, :cond_36

    .line 15
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v7, v3

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    .line 12
    :cond_36
    :goto_17
    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v7, v3

    cmp-long v5, v5, v7

    if-gez v5, :cond_38

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    const v6, 0x66726565

    if-ne v5, v6, :cond_37

    if-ne v3, v11, :cond_37

    iput-wide v7, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    move v3, v11

    goto :goto_18

    .line 15
    :cond_37
    const-string v1, "Atom size less than header length (unsupported)."

    .line 101
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 12
    :cond_38
    :goto_18
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    const v6, 0x6d6f6f76

    const v7, 0x6d657461

    if-eq v5, v6, :cond_3f

    const v6, 0x7472616b

    if-eq v5, v6, :cond_3f

    const v6, 0x6d646961

    if-eq v5, v6, :cond_3f

    const v6, 0x6d696e66

    if-eq v5, v6, :cond_3f

    const v6, 0x7374626c

    if-eq v5, v6, :cond_3f

    const v6, 0x65647473

    if-eq v5, v6, :cond_3f

    if-eq v5, v7, :cond_3f

    const v6, 0x61787465

    if-ne v5, v6, :cond_39

    goto/16 :goto_1c

    :cond_39
    const v6, 0x6d646864

    if-eq v5, v6, :cond_3c

    const v6, 0x6d766864

    if-eq v5, v6, :cond_3c

    const v6, 0x68646c72    # 4.3148E24f

    if-eq v5, v6, :cond_3c

    const v6, 0x73747364

    if-eq v5, v6, :cond_3c

    const v6, 0x73747473

    if-eq v5, v6, :cond_3c

    const v6, 0x73747373

    if-eq v5, v6, :cond_3c

    const v6, 0x63747473

    if-eq v5, v6, :cond_3c

    const v6, 0x656c7374

    if-eq v5, v6, :cond_3c

    const v6, 0x73747363

    if-eq v5, v6, :cond_3c

    const v6, 0x7374737a

    if-eq v5, v6, :cond_3c

    const v6, 0x73747a32

    if-eq v5, v6, :cond_3c

    const v6, 0x7374636f

    if-eq v5, v6, :cond_3c

    const v6, 0x636f3634

    if-eq v5, v6, :cond_3c

    const v6, 0x746b6864

    if-eq v5, v6, :cond_3c

    if-eq v5, v4, :cond_3c

    const v4, 0x75647461

    if-eq v5, v4, :cond_3c

    const v4, 0x6b657973

    if-eq v5, v4, :cond_3c

    const v4, 0x696c7374

    if-ne v5, v4, :cond_3a

    goto :goto_19

    .line 29
    :cond_3a
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v3

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v5, v5

    sub-long v10, v3, v5

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    const v4, 0x6d707664

    if-ne v3, v4, :cond_3b

    add-long v14, v10, v5

    new-instance v7, Lcom/google/android/gms/internal/ads/zzaig;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    sub-long v16, v3, v5

    const-wide/16 v8, 0x0

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v7 .. v17}, Lcom/google/android/gms/internal/ads/zzaig;-><init>(JJJJJ)V

    iput-object v7, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzE:Lcom/google/android/gms/internal/ads/zzaig;

    :cond_3b
    const/4 v3, 0x0

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzp:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v4, 0x1

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    goto/16 :goto_0

    :cond_3c
    :goto_19
    if-ne v3, v11, :cond_3d

    const/4 v3, 0x1

    goto :goto_1a

    :cond_3d
    const/4 v3, 0x0

    .line 25
    :goto_1a
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_3e

    const/4 v3, 0x1

    goto :goto_1b

    :cond_3e
    const/4 v3, 0x0

    .line 26
    :goto_1b
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    .line 27
    new-instance v3, Lcom/google/android/gms/internal/ads/zzes;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    long-to-int v4, v4

    invoke-direct {v3, v4}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    const/4 v13, 0x0

    .line 28
    invoke-static {v4, v13, v5, v13, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzp:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v4, 0x1

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    goto/16 :goto_0

    .line 16
    :cond_3f
    :goto_1c
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    add-long/2addr v3, v5

    iget v8, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v8, v8

    cmp-long v5, v5, v8

    if-eqz v5, :cond_40

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    if-ne v5, v7, :cond_40

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzf:Lcom/google/android/gms/internal/ads/zzes;

    .line 17
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v6

    const/4 v13, 0x0

    .line 18
    invoke-interface {v1, v6, v13, v11}, Lcom/google/android/gms/internal/ads/zzafg;->zzi([BII)V

    .line 19
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzaku;->zzf(Lcom/google/android/gms/internal/ads/zzes;)V

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v5

    .line 20
    invoke-interface {v1, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 21
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    :cond_40
    sub-long/2addr v3, v8

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzfw;

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzm:I

    .line 22
    invoke-direct {v6, v7, v3, v4}, Lcom/google/android/gms/internal/ads/zzfw;-><init>(IJ)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzn:J

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    int-to-long v7, v7

    cmp-long v5, v5, v7

    if-nez v5, :cond_41

    .line 23
    invoke-direct {v0, v3, v4}, Lcom/google/android/gms/internal/ads/zzalm;->zzk(J)V

    goto/16 :goto_0

    .line 24
    :cond_41
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalm;->zzj()V

    goto/16 :goto_0
.end method

.method public final zze(JJ)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzh:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzo:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzq:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzr:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzs:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzt:I

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzu:Z

    const-wide/16 v2, 0x0

    cmp-long p1, p1, v2

    if-nez p1, :cond_1

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzl:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzalm;->zzj()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzi:Lcom/google/android/gms/internal/ads/zzalq;

    .line 3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzalq;->zza()V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzj:Ljava/util/List;

    .line 4
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalm;->zzB:[Lcom/google/android/gms/internal/ads/zzall;

    .line 5
    array-length p2, p1

    :goto_0
    if-ge v0, p2, :cond_4

    aget-object v2, p1, v0

    .line 6
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzall;->zzb:Lcom/google/android/gms/internal/ads/zzalv;

    .line 7
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzalv;->zza(J)I

    move-result v4

    if-ne v4, v1, :cond_2

    .line 8
    invoke-virtual {v3, p3, p4}, Lcom/google/android/gms/internal/ads/zzalv;->zzb(J)I

    move-result v4

    .line 9
    :cond_2
    iput v4, v2, Lcom/google/android/gms/internal/ads/zzall;->zze:I

    .line 10
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzall;->zzd:Lcom/google/android/gms/internal/ads/zzagt;

    if-eqz v2, :cond_3

    .line 11
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzagt;->zza()V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final zzf()V
    .locals 0

    return-void
.end method
