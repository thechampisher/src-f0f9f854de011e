.class public final Lcom/google/android/gms/internal/ads/zzalb;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.0.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzaff;


# static fields
.field private static final zza:[B

.field private static final zzb:Lcom/google/android/gms/internal/ads/zzv;


# instance fields
.field private zzA:J

.field private zzB:J

.field private zzC:Lcom/google/android/gms/internal/ads/zzala;

.field private zzD:I

.field private zzE:I

.field private zzF:I

.field private zzG:Z

.field private zzH:Z

.field private zzI:Lcom/google/android/gms/internal/ads/zzafi;

.field private zzJ:[Lcom/google/android/gms/internal/ads/zzags;

.field private zzK:[Lcom/google/android/gms/internal/ads/zzags;

.field private zzL:Z

.field private zzM:J

.field private final zzc:Lcom/google/android/gms/internal/ads/zzamt;

.field private final zzd:I

.field private final zze:Ljava/util/List;

.field private final zzf:Landroid/util/SparseArray;

.field private final zzg:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzh:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzi:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzj:[B

.field private final zzk:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzl:Lcom/google/android/gms/internal/ads/zzaik;

.field private final zzm:Lcom/google/android/gms/internal/ads/zzes;

.field private final zzn:Ljava/util/ArrayDeque;

.field private final zzo:Ljava/util/ArrayDeque;

.field private final zzp:Lcom/google/android/gms/internal/ads/zzgx;

.field private final zzq:Lcom/google/android/gms/internal/ads/zzaeu;

.field private zzr:Lcom/google/android/gms/internal/ads/zzgvm;

.field private zzs:I

.field private zzt:I

.field private zzu:J

.field private zzv:I

.field private zzw:Lcom/google/android/gms/internal/ads/zzes;

.field private zzx:J

.field private zzy:I

.field private zzz:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Lcom/google/android/gms/internal/ads/zzakx;->zza:I

    const/16 v0, 0x10

    .line 1
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzalb;->zza:[B

    new-instance v0, Lcom/google/android/gms/internal/ads/zzt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzt;-><init>()V

    const-string v1, "application/x-emsg"

    .line 2
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzt;->zzn(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzalb;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    return-void

    :array_0
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>()V
    .locals 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    sget-object v1, Lcom/google/android/gms/internal/ads/zzamt;->zza:Lcom/google/android/gms/internal/ads/zzamt;

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v2, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    .line 2
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zzalb;-><init>(Lcom/google/android/gms/internal/ads/zzamt;ILcom/google/android/gms/internal/ads/zzfh;Lcom/google/android/gms/internal/ads/zzals;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzags;)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzamt;ILcom/google/android/gms/internal/ads/zzfh;Lcom/google/android/gms/internal/ads/zzals;Ljava/util/List;Lcom/google/android/gms/internal/ads/zzags;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzc:Lcom/google/android/gms/internal/ads/zzamt;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zze:Ljava/util/List;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaik;

    .line 4
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzaik;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzl:Lcom/google/android/gms/internal/ads/zzaik;

    .line 5
    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzm:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    .line 6
    sget-object p3, Lcom/google/android/gms/internal/ads/zzgo;->zza:[B

    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    const/4 p3, 0x6

    .line 7
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzh:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzes;

    .line 8
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzes;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzi:Lcom/google/android/gms/internal/ads/zzes;

    new-array p1, p2, [B

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzj:[B

    new-instance p2, Lcom/google/android/gms/internal/ads/zzes;

    .line 9
    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzk:Lcom/google/android/gms/internal/ads/zzes;

    new-instance p1, Ljava/util/ArrayDeque;

    .line 10
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    new-instance p1, Ljava/util/ArrayDeque;

    .line 11
    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzo:Ljava/util/ArrayDeque;

    new-instance p1, Landroid/util/SparseArray;

    .line 12
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    .line 13
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzr:Lcom/google/android/gms/internal/ads/zzgvm;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzA:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzz:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzB:J

    sget-object p1, Lcom/google/android/gms/internal/ads/zzafi;->zza:Lcom/google/android/gms/internal/ads/zzafi;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    const/4 p1, 0x0

    new-array p2, p1, [Lcom/google/android/gms/internal/ads/zzags;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    new-array p1, p1, [Lcom/google/android/gms/internal/ads/zzags;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzgx;

    new-instance p2, Lcom/google/android/gms/internal/ads/zzaky;

    invoke-direct {p2, p0}, Lcom/google/android/gms/internal/ads/zzaky;-><init>(Lcom/google/android/gms/internal/ads/zzalb;)V

    .line 14
    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzgx;-><init>(Lcom/google/android/gms/internal/ads/zzgw;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzaeu;

    .line 15
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzaeu;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzq:Lcom/google/android/gms/internal/ads/zzaeu;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzM:J

    return-void
.end method

.method private final zzi()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    return-void
.end method

.method private final zzj(J)V
    .locals 57
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    :cond_0
    :goto_0
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_52

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzfw;

    iget-wide v2, v2, Lcom/google/android/gms/internal/ads/zzfw;->zza:J

    cmp-long v2, v2, p1

    if-nez v2, :cond_52

    .line 2
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    .line 3
    iget v2, v3, Lcom/google/android/gms/internal/ads/zzfw;->zzd:I

    const v4, 0x6d6f6f76

    const/16 v5, 0xc

    const/16 v10, 0x8

    const/4 v13, 0x1

    if-ne v2, v4, :cond_b

    .line 4
    iget-object v1, v3, Lcom/google/android/gms/internal/ads/zzfw;->zzb:Ljava/util/List;

    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzalb;->zzn(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzq;

    move-result-object v1

    const v2, 0x6d766578

    .line 5
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v2

    .line 184
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    move-object v4, v2

    check-cast v4, Lcom/google/android/gms/internal/ads/zzfw;

    new-instance v15, Landroid/util/SparseArray;

    .line 6
    invoke-direct {v15}, Landroid/util/SparseArray;-><init>()V

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzfw;->zzb:Ljava/util/List;

    .line 7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v11, 0x0

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :goto_1
    if-ge v11, v4, :cond_4

    .line 8
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    const/16 v19, 0x10

    move-object/from16 v8, v18

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfx;

    .line 9
    iget v9, v8, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    const/16 v20, 0x0

    const v14, 0x74726578

    if-ne v9, v14, :cond_1

    .line 10
    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 11
    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 12
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    .line 13
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v14

    add-int/lit8 v14, v14, -0x1

    .line 14
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v5

    .line 15
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v12

    .line 16
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    .line 17
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v6, Lcom/google/android/gms/internal/ads/zzakv;

    invoke-direct {v6, v14, v5, v12, v8}, Lcom/google/android/gms/internal/ads/zzakv;-><init>(IIII)V

    .line 18
    invoke-static {v9, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    .line 19
    iget-object v6, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lcom/google/android/gms/internal/ads/zzakv;

    invoke-virtual {v15, v6, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_3

    :cond_1
    const v5, 0x6d656864

    if-ne v9, v5, :cond_3

    .line 20
    iget-object v5, v8, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 21
    invoke-virtual {v5, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 22
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v6

    .line 23
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v6

    if-nez v6, :cond_2

    .line 24
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v5

    goto :goto_2

    :cond_2
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v5

    :goto_2
    move-wide/from16 v16, v5

    :cond_3
    :goto_3
    add-int/lit8 v11, v11, 0x1

    const/16 v5, 0xc

    goto :goto_1

    :cond_4
    const/16 v19, 0x10

    const/16 v20, 0x0

    const v2, 0x6d657461

    .line 25
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zzd(I)Lcom/google/android/gms/internal/ads/zzfw;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 26
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzaku;->zze(Lcom/google/android/gms/internal/ads/zzfw;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v2

    goto :goto_4

    :cond_5
    const/4 v2, 0x0

    :goto_4
    new-instance v4, Lcom/google/android/gms/internal/ads/zzafy;

    invoke-direct {v4}, Lcom/google/android/gms/internal/ads/zzafy;-><init>()V

    const v5, 0x75647461

    .line 27
    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 28
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzaku;->zzc(Lcom/google/android/gms/internal/ads/zzfx;)Lcom/google/android/gms/internal/ads/zzap;

    move-result-object v9

    .line 29
    invoke-virtual {v4, v9}, Lcom/google/android/gms/internal/ads/zzafy;->zza(Lcom/google/android/gms/internal/ads/zzap;)Z

    move-object/from16 v18, v9

    goto :goto_5

    :cond_6
    const/16 v18, 0x0

    :goto_5
    new-instance v12, Lcom/google/android/gms/internal/ads/zzap;

    new-array v5, v13, [Lcom/google/android/gms/internal/ads/zzao;

    const v6, 0x6d766864

    .line 30
    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v6

    .line 183
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    move-object v7, v6

    check-cast v7, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzaku;->zzd(Lcom/google/android/gms/internal/ads/zzes;)Lcom/google/android/gms/internal/ads/zzga;

    move-result-object v6

    aput-object v6, v5, v20

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v12, v6, v7, v5}, Lcom/google/android/gms/internal/ads/zzap;-><init>(J[Lcom/google/android/gms/internal/ads/zzao;)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    and-int/lit8 v5, v5, 0x10

    if-eqz v5, :cond_7

    move v8, v13

    goto :goto_6

    :cond_7
    move/from16 v8, v20

    :goto_6
    new-instance v10, Lcom/google/android/gms/internal/ads/zzakw;

    invoke-direct {v10, v0}, Lcom/google/android/gms/internal/ads/zzakw;-><init>(Lcom/google/android/gms/internal/ads/zzalb;)V

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v7, v1

    move-wide/from16 v5, v16

    .line 31
    invoke-static/range {v3 .. v11}, Lcom/google/android/gms/internal/ads/zzaku;->zzb(Lcom/google/android/gms/internal/ads/zzfw;Lcom/google/android/gms/internal/ads/zzafy;JLcom/google/android/gms/internal/ads/zzq;ZZLcom/google/android/gms/internal/ads/zzgsa;Z)Ljava/util/List;

    move-result-object v1

    .line 32
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    .line 33
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    if-nez v6, :cond_9

    .line 34
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzale;->zza(Ljava/util/List;)Ljava/lang/String;

    move-result-object v6

    move/from16 v7, v20

    :goto_7
    if-ge v7, v3, :cond_8

    .line 35
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzalv;

    .line 36
    iget-object v9, v8, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    iget v11, v9, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    .line 37
    invoke-interface {v10, v7, v11}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object v10

    move/from16 v16, v13

    iget-wide v13, v9, Lcom/google/android/gms/internal/ads/zzals;->zze:J

    .line 38
    invoke-interface {v10, v13, v14}, Lcom/google/android/gms/internal/ads/zzags;->zzN(J)V

    move/from16 v17, v7

    iget-object v7, v9, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    move-object/from16 v21, v12

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v12

    .line 39
    invoke-virtual {v12, v6}, Lcom/google/android/gms/internal/ads/zzt;->zzm(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzt;

    .line 40
    invoke-static {v11, v4, v12}, Lcom/google/android/gms/internal/ads/zzald;->zzb(ILcom/google/android/gms/internal/ads/zzafy;Lcom/google/android/gms/internal/ads/zzt;)V

    move-object/from16 v19, v4

    move-object/from16 v23, v6

    const/4 v4, 0x2

    new-array v6, v4, [Lcom/google/android/gms/internal/ads/zzap;

    aput-object v18, v6, v20

    aput-object v21, v6, v16

    iget-object v4, v7, Lcom/google/android/gms/internal/ads/zzv;->zzl:Lcom/google/android/gms/internal/ads/zzap;

    .line 41
    invoke-static {v11, v2, v12, v4, v6}, Lcom/google/android/gms/internal/ads/zzald;->zza(ILcom/google/android/gms/internal/ads/zzap;Lcom/google/android/gms/internal/ads/zzt;Lcom/google/android/gms/internal/ads/zzap;[Lcom/google/android/gms/internal/ads/zzap;)V

    iget v4, v9, Lcom/google/android/gms/internal/ads/zzals;->zza:I

    new-instance v6, Lcom/google/android/gms/internal/ads/zzala;

    .line 42
    invoke-static {v15, v4}, Lcom/google/android/gms/internal/ads/zzalb;->zzo(Landroid/util/SparseArray;I)Lcom/google/android/gms/internal/ads/zzakv;

    move-result-object v7

    .line 43
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v9

    invoke-direct {v6, v10, v8, v7, v9}, Lcom/google/android/gms/internal/ads/zzala;-><init>(Lcom/google/android/gms/internal/ads/zzags;Lcom/google/android/gms/internal/ads/zzalv;Lcom/google/android/gms/internal/ads/zzakv;Lcom/google/android/gms/internal/ads/zzv;)V

    .line 44
    invoke-virtual {v5, v4, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzA:J

    .line 45
    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzA:J

    add-int/lit8 v7, v17, 0x1

    move/from16 v13, v16

    move-object/from16 v4, v19

    move-object/from16 v12, v21

    move-object/from16 v6, v23

    goto :goto_7

    :cond_8
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    .line 46
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafi;->zzv()V

    goto/16 :goto_0

    :cond_9
    move/from16 v16, v13

    .line 47
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ne v2, v3, :cond_a

    move/from16 v13, v16

    goto :goto_8

    :cond_a
    move/from16 v13, v20

    :goto_8
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    move/from16 v14, v20

    :goto_9
    if-ge v14, v3, :cond_0

    .line 48
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzalv;

    .line 49
    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget v4, v4, Lcom/google/android/gms/internal/ads/zzals;->zza:I

    .line 50
    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/ads/zzala;

    .line 51
    invoke-static {v15, v4}, Lcom/google/android/gms/internal/ads/zzalb;->zzo(Landroid/util/SparseArray;I)Lcom/google/android/gms/internal/ads/zzakv;

    move-result-object v4

    invoke-virtual {v6, v2, v4}, Lcom/google/android/gms/internal/ads/zzala;->zza(Lcom/google/android/gms/internal/ads/zzalv;Lcom/google/android/gms/internal/ads/zzakv;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    :cond_b
    move/from16 v16, v13

    const/16 v19, 0x10

    const/16 v20, 0x0

    const v4, 0x6d6f6f66

    if-ne v2, v4, :cond_51

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzj:[B

    .line 52
    iget-object v5, v3, Lcom/google/android/gms/internal/ads/zzfw;->zzc:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    move/from16 v7, v20

    :goto_a
    if-ge v7, v6, :cond_4c

    .line 53
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfw;

    .line 54
    iget v9, v8, Lcom/google/android/gms/internal/ads/zzfw;->zzd:I

    const v11, 0x74726166

    if-ne v9, v11, :cond_4b

    const v9, 0x74666864

    .line 55
    invoke-virtual {v8, v9}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v9

    .line 192
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    move-object v11, v9

    check-cast v11, Lcom/google/android/gms/internal/ads/zzfx;

    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 56
    invoke-virtual {v9, v10}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 57
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v11

    .line 58
    sget v12, Lcom/google/android/gms/internal/ads/zzaku;->zza:I

    .line 59
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v12

    .line 60
    invoke-virtual {v1, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzala;

    if-nez v12, :cond_c

    const/4 v12, 0x0

    goto :goto_f

    :cond_c
    and-int/lit8 v13, v11, 0x1

    if-eqz v13, :cond_d

    .line 61
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v13

    iget-object v15, v12, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iput-wide v13, v15, Lcom/google/android/gms/internal/ads/zzalu;->zzb:J

    iput-wide v13, v15, Lcom/google/android/gms/internal/ads/zzalu;->zzc:J

    :cond_d
    iget-object v13, v12, Lcom/google/android/gms/internal/ads/zzala;->zze:Lcom/google/android/gms/internal/ads/zzakv;

    and-int/lit8 v14, v11, 0x2

    if-eqz v14, :cond_e

    .line 62
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v14

    add-int/lit8 v14, v14, -0x1

    goto :goto_b

    .line 63
    :cond_e
    iget v14, v13, Lcom/google/android/gms/internal/ads/zzakv;->zza:I

    :goto_b
    and-int/lit8 v15, v11, 0x8

    if-eqz v15, :cond_f

    .line 64
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v15

    goto :goto_c

    .line 65
    :cond_f
    iget v15, v13, Lcom/google/android/gms/internal/ads/zzakv;->zzb:I

    :goto_c
    and-int/lit8 v17, v11, 0x10

    if-eqz v17, :cond_10

    .line 66
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v17

    move/from16 v10, v17

    goto :goto_d

    .line 67
    :cond_10
    iget v10, v13, Lcom/google/android/gms/internal/ads/zzakv;->zzc:I

    :goto_d
    and-int/lit8 v11, v11, 0x20

    if-eqz v11, :cond_11

    .line 68
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    goto :goto_e

    .line 69
    :cond_11
    iget v9, v13, Lcom/google/android/gms/internal/ads/zzakv;->zzd:I

    .line 68
    :goto_e
    iget-object v11, v12, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    new-instance v13, Lcom/google/android/gms/internal/ads/zzakv;

    invoke-direct {v13, v14, v15, v10, v9}, Lcom/google/android/gms/internal/ads/zzakv;-><init>(IIII)V

    iput-object v13, v11, Lcom/google/android/gms/internal/ads/zzalu;->zza:Lcom/google/android/gms/internal/ads/zzakv;

    :goto_f
    if-nez v12, :cond_12

    move/from16 v25, v2

    move-object/from16 v27, v5

    move/from16 v26, v6

    move/from16 v33, v7

    move/from16 v14, v16

    move/from16 v15, v19

    move/from16 v13, v20

    const/4 v7, 0x2

    const/16 v11, 0x8

    goto/16 :goto_31

    .line 60
    :cond_12
    iget-object v9, v12, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget-wide v10, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzp:J

    iget-boolean v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzq:Z

    .line 70
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzala;->zzc()V

    move/from16 v14, v16

    .line 71
    invoke-virtual {v12, v14}, Lcom/google/android/gms/internal/ads/zzala;->zzl(Z)V

    const v15, 0x74666474

    .line 72
    invoke-virtual {v8, v15}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v15

    if-eqz v15, :cond_14

    and-int/lit8 v16, v2, 0x2

    if-nez v16, :cond_14

    iget-object v10, v15, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v11, 0x8

    .line 73
    invoke-virtual {v10, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 74
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v11

    invoke-static {v11}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v11

    if-ne v11, v14, :cond_13

    .line 75
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v10

    goto :goto_10

    :cond_13
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v10

    :goto_10
    iput-wide v10, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzp:J

    iput-boolean v14, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzq:Z

    goto :goto_11

    :cond_14
    iput-wide v10, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzp:J

    iput-boolean v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzq:Z

    .line 76
    :goto_11
    iget-object v10, v8, Lcom/google/android/gms/internal/ads/zzfw;->zzb:Ljava/util/List;

    .line 77
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    move/from16 v25, v2

    move/from16 v13, v20

    move v14, v13

    move v15, v14

    :goto_12
    const v2, 0x7472756e

    if-ge v13, v11, :cond_16

    .line 78
    invoke-interface {v10, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v27, v5

    move-object/from16 v5, v26

    check-cast v5, Lcom/google/android/gms/internal/ads/zzfx;

    move/from16 v26, v6

    .line 79
    iget v6, v5, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    if-ne v6, v2, :cond_15

    .line 80
    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v5, 0xc

    .line 81
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 82
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v2

    if-lez v2, :cond_15

    add-int/2addr v15, v2

    add-int/lit8 v14, v14, 0x1

    :cond_15
    add-int/lit8 v13, v13, 0x1

    move/from16 v6, v26

    move-object/from16 v5, v27

    goto :goto_12

    :cond_16
    move-object/from16 v27, v5

    move/from16 v26, v6

    move/from16 v5, v20

    iput v5, v12, Lcom/google/android/gms/internal/ads/zzala;->zzh:I

    iput v5, v12, Lcom/google/android/gms/internal/ads/zzala;->zzg:I

    iput v5, v12, Lcom/google/android/gms/internal/ads/zzala;->zzf:I

    iput v14, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzd:I

    iput v15, v9, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    iget-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzg:[I

    .line 83
    array-length v5, v5

    if-ge v5, v14, :cond_17

    new-array v5, v14, [J

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzf:[J

    new-array v5, v14, [I

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzg:[I

    :cond_17
    iget-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzh:[I

    .line 84
    array-length v5, v5

    if-ge v5, v15, :cond_18

    mul-int/lit8 v15, v15, 0x7d

    div-int/lit8 v15, v15, 0x64

    .line 85
    new-array v5, v15, [I

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzh:[I

    .line 86
    new-array v5, v15, [J

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzi:[J

    .line 87
    new-array v5, v15, [Z

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzj:[Z

    .line 88
    new-array v5, v15, [Z

    iput-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    :cond_18
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v13, 0x0

    :goto_13
    if-ge v5, v11, :cond_2d

    .line 89
    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v28

    const-wide/16 v29, 0x0

    move-object/from16 v14, v28

    check-cast v14, Lcom/google/android/gms/internal/ads/zzfx;

    .line 90
    iget v15, v14, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    if-ne v15, v2, :cond_2c

    add-int/lit8 v15, v6, 0x1

    .line 91
    iget-object v14, v14, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v2, 0x8

    .line 92
    invoke-virtual {v14, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 93
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    move/from16 v31, v5

    iget-object v5, v12, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    .line 94
    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    move/from16 v32, v6

    iget-object v6, v9, Lcom/google/android/gms/internal/ads/zzalu;->zza:Lcom/google/android/gms/internal/ads/zzakv;

    .line 95
    sget-object v33, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    move-object/from16 v33, v6

    check-cast v33, Lcom/google/android/gms/internal/ads/zzakv;

    move/from16 v33, v7

    iget-object v7, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzg:[I

    .line 96
    invoke-virtual {v14}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v34

    aput v34, v7, v32

    iget-object v7, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzf:[J

    move/from16 v34, v13

    move-object/from16 v35, v14

    iget-wide v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzb:J

    .line 97
    aput-wide v13, v7, v32

    and-int/lit8 v36, v2, 0x1

    if-eqz v36, :cond_19

    move-object/from16 v36, v7

    .line 98
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    move-wide/from16 v37, v13

    int-to-long v13, v7

    add-long v13, v37, v13

    aput-wide v13, v36, v32

    :cond_19
    and-int/lit8 v7, v2, 0x4

    if-eqz v7, :cond_1a

    const/4 v7, 0x1

    goto :goto_14

    :cond_1a
    const/4 v7, 0x0

    .line 99
    :goto_14
    iget v13, v6, Lcom/google/android/gms/internal/ads/zzakv;->zzd:I

    if-eqz v7, :cond_1b

    .line 100
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v14

    goto :goto_15

    :cond_1b
    move v14, v13

    :goto_15
    move/from16 v36, v7

    and-int/lit16 v7, v2, 0x100

    move/from16 v37, v7

    and-int/lit16 v7, v2, 0x200

    move/from16 v38, v7

    and-int/lit16 v7, v2, 0x400

    and-int/lit16 v2, v2, 0x800

    move/from16 v39, v2

    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzals;->zzi:[J

    if-eqz v2, :cond_1f

    move/from16 v40, v7

    array-length v7, v2

    move-object/from16 v41, v2

    const/4 v2, 0x1

    if-ne v7, v2, :cond_20

    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzals;->zzj:[J

    if-nez v2, :cond_1c

    goto :goto_17

    :cond_1c
    const/16 v20, 0x0

    .line 101
    aget-wide v42, v41, v20

    cmp-long v7, v42, v29

    if-nez v7, :cond_1d

    move v7, v13

    move/from16 v41, v14

    goto :goto_16

    :cond_1d
    move v7, v13

    move/from16 v41, v14

    .line 105
    iget-wide v13, v5, Lcom/google/android/gms/internal/ads/zzals;->zzd:J

    sget-object v48, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    const-wide/32 v44, 0xf4240

    move-wide/from16 v46, v13

    .line 102
    invoke-static/range {v42 .. v48}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v13

    .line 103
    aget-wide v42, v2, v20

    move-wide/from16 v49, v13

    iget-wide v13, v5, Lcom/google/android/gms/internal/ads/zzals;->zzc:J

    sget-object v48, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide/from16 v46, v13

    .line 104
    invoke-static/range {v42 .. v48}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v13

    add-long v13, v49, v13

    move-wide/from16 v42, v13

    iget-wide v13, v5, Lcom/google/android/gms/internal/ads/zzals;->zze:J

    cmp-long v13, v42, v13

    if-gez v13, :cond_1e

    goto :goto_18

    .line 105
    :cond_1e
    :goto_16
    check-cast v2, [J

    const/16 v20, 0x0

    aget-wide v13, v2, v20

    move-wide/from16 v29, v13

    goto :goto_18

    :cond_1f
    move/from16 v40, v7

    :cond_20
    :goto_17
    move v7, v13

    move/from16 v41, v14

    .line 100
    :goto_18
    iget-object v2, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzh:[I

    iget-object v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzi:[J

    iget-object v14, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzj:[Z

    move-object/from16 v42, v2

    iget v2, v5, Lcom/google/android/gms/internal/ads/zzals;->zzb:I

    move/from16 v43, v7

    const/4 v7, 0x2

    if-ne v2, v7, :cond_21

    and-int/lit8 v2, v25, 0x1

    if-eqz v2, :cond_21

    const/4 v2, 0x1

    goto :goto_19

    :cond_21
    const/4 v2, 0x0

    :goto_19
    iget-object v7, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzg:[I

    .line 106
    aget v7, v7, v32

    add-int v7, v34, v7

    move-object/from16 v51, v13

    move-object/from16 v52, v14

    iget-wide v13, v5, Lcom/google/android/gms/internal/ads/zzals;->zzc:J

    move-wide/from16 v48, v13

    iget-wide v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzp:J

    move/from16 v5, v34

    :goto_1a
    if-ge v5, v7, :cond_2b

    if-eqz v37, :cond_22

    .line 107
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v32

    move/from16 v53, v2

    move/from16 v2, v32

    goto :goto_1b

    :cond_22
    move/from16 v53, v2

    iget v2, v6, Lcom/google/android/gms/internal/ads/zzakv;->zzb:I

    :goto_1b
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzalb;->zzk(I)I

    if-eqz v38, :cond_23

    .line 108
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v32

    move/from16 v56, v32

    move/from16 v32, v5

    move/from16 v5, v56

    goto :goto_1c

    :cond_23
    move/from16 v32, v5

    iget v5, v6, Lcom/google/android/gms/internal/ads/zzakv;->zzc:I

    :goto_1c
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzalb;->zzk(I)I

    if-eqz v40, :cond_24

    .line 109
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v34

    goto :goto_1d

    :cond_24
    if-nez v32, :cond_26

    if-eqz v36, :cond_25

    move/from16 v34, v41

    const/16 v32, 0x0

    goto :goto_1d

    :cond_25
    const/16 v32, 0x0

    :cond_26
    move/from16 v34, v43

    :goto_1d
    if-eqz v39, :cond_27

    .line 110
    invoke-virtual/range {v35 .. v35}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v44

    move/from16 v54, v5

    move/from16 v5, v44

    goto :goto_1e

    :cond_27
    move/from16 v54, v5

    const/4 v5, 0x0

    :goto_1e
    move-object/from16 v55, v6

    int-to-long v5, v5

    add-long/2addr v5, v13

    sub-long v44, v5, v29

    const-wide/32 v46, 0xf4240

    sget-object v50, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 111
    invoke-static/range {v44 .. v50}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v5

    .line 112
    aput-wide v5, v51, v32

    move-wide/from16 v44, v5

    iget-boolean v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzq:Z

    if-nez v5, :cond_28

    iget-object v5, v12, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    .line 113
    iget-wide v5, v5, Lcom/google/android/gms/internal/ads/zzalv;->zzi:J

    add-long v5, v44, v5

    aput-wide v5, v51, v32

    .line 114
    :cond_28
    aput v54, v42, v32

    shr-int/lit8 v5, v34, 0x10

    const/16 v16, 0x1

    and-int/lit8 v5, v5, 0x1

    if-nez v5, :cond_2a

    if-eqz v53, :cond_29

    if-nez v32, :cond_2a

    move/from16 v5, v16

    const/16 v32, 0x0

    goto :goto_1f

    :cond_29
    move/from16 v5, v16

    goto :goto_1f

    :cond_2a
    const/4 v5, 0x0

    .line 115
    :goto_1f
    aput-boolean v5, v52, v32

    int-to-long v5, v2

    add-long/2addr v13, v5

    add-int/lit8 v5, v32, 0x1

    move/from16 v2, v53

    move-object/from16 v6, v55

    goto/16 :goto_1a

    .line 107
    :cond_2b
    iput-wide v13, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzp:J

    move v13, v7

    move v6, v15

    goto :goto_20

    :cond_2c
    move/from16 v31, v5

    move/from16 v32, v6

    move/from16 v33, v7

    move/from16 v34, v13

    :goto_20
    add-int/lit8 v5, v31, 0x1

    move/from16 v7, v33

    const v2, 0x7472756e

    goto/16 :goto_13

    :cond_2d
    move/from16 v33, v7

    const-wide/16 v29, 0x0

    .line 104
    iget-object v2, v12, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    .line 116
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zza:Lcom/google/android/gms/internal/ads/zzakv;

    .line 191
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 117
    move-object v6, v5

    check-cast v6, Lcom/google/android/gms/internal/ads/zzakv;

    iget v5, v5, Lcom/google/android/gms/internal/ads/zzakv;->zza:I

    .line 118
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzals;->zza(I)Lcom/google/android/gms/internal/ads/zzalt;

    move-result-object v2

    const v5, 0x7361697a

    .line 119
    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v5

    if-eqz v5, :cond_34

    .line 190
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    move-object v6, v2

    check-cast v6, Lcom/google/android/gms/internal/ads/zzalt;

    iget v6, v2, Lcom/google/android/gms/internal/ads/zzalt;->zzd:I

    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v11, 0x8

    .line 121
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 122
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    const/4 v14, 0x1

    and-int/2addr v7, v14

    if-ne v7, v14, :cond_2e

    .line 123
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 124
    :cond_2e
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v7

    .line 125
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v11

    iget v12, v9, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    if-gt v11, v12, :cond_33

    if-nez v7, :cond_31

    .line 185
    iget-object v7, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_21
    if-ge v12, v11, :cond_30

    .line 126
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v14

    add-int/2addr v13, v14

    if-le v14, v6, :cond_2f

    const/4 v14, 0x1

    goto :goto_22

    :cond_2f
    const/4 v14, 0x0

    .line 127
    :goto_22
    aput-boolean v14, v7, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_21

    :cond_30
    const/4 v7, 0x0

    goto :goto_24

    :cond_31
    if-le v7, v6, :cond_32

    const/4 v5, 0x1

    goto :goto_23

    :cond_32
    const/4 v5, 0x0

    :goto_23
    mul-int v13, v7, v11

    .line 136
    iget-object v6, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    const/4 v7, 0x0

    .line 128
    invoke-static {v6, v7, v11, v5}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 127
    :goto_24
    iget-object v5, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    iget v6, v9, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    .line 129
    invoke-static {v5, v11, v6, v7}, Ljava/util/Arrays;->fill([ZIIZ)V

    if-lez v13, :cond_34

    .line 130
    invoke-virtual {v9, v13}, Lcom/google/android/gms/internal/ads/zzalu;->zza(I)V

    goto :goto_25

    .line 185
    :cond_33
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v1, v1, 0x38

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/2addr v1, v2

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Saiz sample count "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is greater than fragment sample count"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_34
    :goto_25
    const v5, 0x7361696f

    .line 131
    invoke-virtual {v8, v5}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v5

    if-eqz v5, :cond_38

    iget-object v5, v5, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v11, 0x8

    .line 132
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 133
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v6

    and-int/lit8 v7, v6, 0x1

    const/4 v14, 0x1

    if-ne v7, v14, :cond_35

    .line 134
    invoke-virtual {v5, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 135
    :cond_35
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v7

    if-ne v7, v14, :cond_37

    .line 186
    invoke-static {v6}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v6

    iget-wide v11, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzc:J

    if-nez v6, :cond_36

    .line 136
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v5

    goto :goto_26

    :cond_36
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v5

    :goto_26
    add-long/2addr v11, v5

    iput-wide v11, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzc:J

    goto :goto_27

    .line 186
    :cond_37
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1d

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Unexpected saio entry count: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    invoke-static {v1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_38
    :goto_27
    const/4 v5, 0x0

    const v6, 0x73656e63

    .line 137
    invoke-virtual {v8, v6}, Lcom/google/android/gms/internal/ads/zzfw;->zzc(I)Lcom/google/android/gms/internal/ads/zzfx;

    move-result-object v6

    if-eqz v6, :cond_39

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v7, 0x0

    .line 138
    invoke-static {v6, v7, v9}, Lcom/google/android/gms/internal/ads/zzalb;->zzl(Lcom/google/android/gms/internal/ads/zzes;ILcom/google/android/gms/internal/ads/zzalu;)V

    :cond_39
    if-eqz v2, :cond_3a

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzalt;->zzb:Ljava/lang/String;

    move-object/from16 v36, v2

    goto :goto_28

    :cond_3a
    move-object/from16 v36, v5

    :goto_28
    move-object v2, v5

    move-object v6, v2

    const/4 v7, 0x0

    .line 139
    :goto_29
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_3d

    .line 140
    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfx;

    .line 141
    iget-object v11, v8, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    .line 142
    iget v8, v8, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    const v12, 0x73626770

    const v13, 0x73656967

    if-ne v8, v12, :cond_3b

    const/16 v12, 0xc

    .line 143
    invoke-virtual {v11, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 144
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    if-ne v8, v13, :cond_3c

    move-object v2, v11

    goto :goto_2a

    :cond_3b
    const/16 v12, 0xc

    const v14, 0x73677064

    if-ne v8, v14, :cond_3c

    .line 145
    invoke-virtual {v11, v12}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 146
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    if-ne v8, v13, :cond_3c

    move-object v6, v11

    :cond_3c
    :goto_2a
    add-int/lit8 v7, v7, 0x1

    goto :goto_29

    :cond_3d
    const/16 v12, 0xc

    if-eqz v2, :cond_46

    if-nez v6, :cond_3e

    goto/16 :goto_2d

    :cond_3e
    const/16 v11, 0x8

    .line 147
    invoke-virtual {v2, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 148
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v7

    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v7

    const/4 v8, 0x4

    .line 149
    invoke-virtual {v2, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    const/4 v14, 0x1

    if-ne v7, v14, :cond_3f

    .line 150
    invoke-virtual {v2, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 151
    :cond_3f
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    if-ne v2, v14, :cond_45

    .line 152
    invoke-virtual {v6, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 153
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v2

    .line 154
    invoke-virtual {v6, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    if-ne v2, v14, :cond_41

    .line 155
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v13

    cmp-long v2, v13, v29

    if-eqz v2, :cond_40

    const/4 v7, 0x2

    goto :goto_2b

    :cond_40
    const-string v1, "Variable length description in sgpd found (unsupported)"

    .line 188
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_41
    const/4 v7, 0x2

    if-lt v2, v7, :cond_42

    .line 156
    invoke-virtual {v6, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 157
    :cond_42
    :goto_2b
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v13

    const-wide/16 v21, 0x1

    cmp-long v2, v13, v21

    if-nez v2, :cond_44

    const/4 v14, 0x1

    .line 158
    invoke-virtual {v6, v14}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 159
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    and-int/lit16 v11, v2, 0xf0

    shr-int/lit8 v39, v11, 0x4

    and-int/lit8 v40, v2, 0xf

    .line 160
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    if-ne v2, v14, :cond_47

    .line 161
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v37

    move/from16 v2, v19

    new-array v8, v2, [B

    const/4 v11, 0x0

    .line 162
    invoke-virtual {v6, v8, v11, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    if-nez v37, :cond_43

    .line 163
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzs()I

    move-result v2

    new-array v13, v2, [B

    .line 164
    invoke-virtual {v6, v13, v11, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    move-object/from16 v41, v13

    goto :goto_2c

    :cond_43
    move-object/from16 v41, v5

    :goto_2c
    iput-boolean v14, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzk:Z

    new-instance v34, Lcom/google/android/gms/internal/ads/zzalt;

    const/16 v35, 0x1

    move-object/from16 v38, v8

    .line 165
    invoke-direct/range {v34 .. v41}, Lcom/google/android/gms/internal/ads/zzalt;-><init>(ZLjava/lang/String;I[BII[B)V

    move-object/from16 v2, v34

    iput-object v2, v9, Lcom/google/android/gms/internal/ads/zzalu;->zzm:Lcom/google/android/gms/internal/ads/zzalt;

    goto :goto_2e

    .line 157
    :cond_44
    const-string v1, "Entry count in sgpd != 1 (unsupported)."

    .line 189
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 151
    :cond_45
    const-string v1, "Entry count in sbgp != 1 (unsupported)."

    .line 187
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_46
    :goto_2d
    const/4 v7, 0x2

    const/4 v14, 0x1

    .line 166
    :cond_47
    :goto_2e
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    const/4 v6, 0x0

    :goto_2f
    if-ge v6, v2, :cond_4a

    .line 167
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/ads/zzfx;

    .line 168
    iget v11, v8, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    const v13, 0x75756964

    if-ne v11, v13, :cond_48

    .line 169
    iget-object v8, v8, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    const/16 v11, 0x8

    .line 170
    invoke-virtual {v8, v11}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    const/4 v13, 0x0

    const/16 v15, 0x10

    .line 171
    invoke-virtual {v8, v4, v13, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    sget-object v5, Lcom/google/android/gms/internal/ads/zzalb;->zza:[B

    .line 172
    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_49

    .line 173
    invoke-static {v8, v15, v9}, Lcom/google/android/gms/internal/ads/zzalb;->zzl(Lcom/google/android/gms/internal/ads/zzes;ILcom/google/android/gms/internal/ads/zzalu;)V

    goto :goto_30

    :cond_48
    const/16 v11, 0x8

    const/4 v13, 0x0

    const/16 v15, 0x10

    :cond_49
    :goto_30
    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    goto :goto_2f

    :cond_4a
    const/16 v11, 0x8

    const/4 v13, 0x0

    const/16 v15, 0x10

    goto :goto_32

    :cond_4b
    move/from16 v25, v2

    move-object/from16 v27, v5

    move/from16 v26, v6

    move/from16 v33, v7

    move v11, v10

    move/from16 v14, v16

    move/from16 v15, v19

    move/from16 v13, v20

    const/4 v7, 0x2

    :goto_31
    const/16 v12, 0xc

    :goto_32
    add-int/lit8 v2, v33, 0x1

    move v7, v2

    move v10, v11

    move/from16 v20, v13

    move/from16 v16, v14

    move/from16 v19, v15

    move/from16 v2, v25

    move/from16 v6, v26

    move-object/from16 v5, v27

    goto/16 :goto_a

    :cond_4c
    move/from16 v13, v20

    .line 174
    iget-object v2, v3, Lcom/google/android/gms/internal/ads/zzfw;->zzb:Ljava/util/List;

    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzalb;->zzn(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzq;

    move-result-object v2

    if-eqz v2, :cond_4d

    .line 175
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    move v5, v13

    :goto_33
    if-ge v5, v3, :cond_4d

    .line 176
    invoke-virtual {v1, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzala;

    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzala;->zzb(Lcom/google/android/gms/internal/ads/zzq;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    :cond_4d
    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzz:J

    const-wide v23, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v2, v23

    if-eqz v2, :cond_0

    .line 177
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    move v14, v13

    :goto_34
    if-ge v14, v2, :cond_50

    .line 178
    invoke-virtual {v1, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzala;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzz:J

    iget v6, v3, Lcom/google/android/gms/internal/ads/zzala;->zzf:I

    :goto_35
    iget-object v7, v3, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    if-ge v6, v8, :cond_4f

    iget-object v8, v7, Lcom/google/android/gms/internal/ads/zzalu;->zzi:[J

    .line 179
    aget-wide v9, v8, v6

    cmp-long v8, v9, v4

    if-gtz v8, :cond_4f

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzalu;->zzj:[Z

    .line 180
    aget-boolean v7, v7, v6

    if-eqz v7, :cond_4e

    iput v6, v3, Lcom/google/android/gms/internal/ads/zzala;->zzi:I

    :cond_4e
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    :cond_4f
    add-int/lit8 v14, v14, 0x1

    goto :goto_34

    :cond_50
    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzz:J

    goto/16 :goto_0

    .line 181
    :cond_51
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 182
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzfw;

    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzfw;->zzb(Lcom/google/android/gms/internal/ads/zzfw;)V

    goto/16 :goto_0

    .line 193
    :cond_52
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    return-void
.end method

.method private static zzk(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    if-ltz p0, :cond_0

    return p0

    .line 1
    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1b

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Unexpected negative value: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p0

    throw p0
.end method

.method private static zzl(Lcom/google/android/gms/internal/ads/zzes;ILcom/google/android/gms/internal/ads/zzalu;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    add-int/lit8 p1, p1, 0x8

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result p1

    .line 3
    sget v0, Lcom/google/android/gms/internal/ads/zzaku;->zza:I

    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_3

    and-int/lit8 p1, p1, 0x2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 5
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v1

    if-nez v1, :cond_1

    iget-object p0, p2, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    iget p1, p2, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    .line 6
    invoke-static {p0, v0, p1, v0}, Ljava/util/Arrays;->fill([ZIIZ)V

    return-void

    :cond_1
    iget v2, p2, Lcom/google/android/gms/internal/ads/zzalu;->zze:I

    if-ne v1, v2, :cond_2

    .line 7
    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzalu;->zzl:[Z

    .line 8
    invoke-static {v2, v0, v1, p1}, Ljava/util/Arrays;->fill([ZIIZ)V

    .line 9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzalu;->zza(I)V

    iget-object p1, p2, Lcom/google/android/gms/internal/ads/zzalu;->zzn:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v1

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v2

    .line 10
    invoke-virtual {p0, v1, v0, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 11
    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    iput-boolean v0, p2, Lcom/google/android/gms/internal/ads/zzalu;->zzo:Z

    return-void

    .line 7
    :cond_2
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p0, p0, 0x3a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    add-int/2addr p0, p1

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p0, "Senc sample count "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is different from fragment sample count"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p0

    throw p0

    .line 3
    :cond_3
    const-string p0, "Overriding TrackEncryptionBox parameters is unsupported."

    .line 4
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p0

    throw p0
.end method

.method private static zzm(Lcom/google/android/gms/internal/ads/zzes;J)Landroid/util/Pair;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, 0x8

    .line 1
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v1

    .line 3
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v1

    const/4 v2, 0x4

    .line 4
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v7

    if-nez v1, :cond_0

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v3

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v5

    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v3

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v5

    :goto_0
    add-long v5, p1, v5

    move-wide v10, v5

    const-wide/32 v5, 0xf4240

    .line 7
    sget-object v9, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 10
    invoke-static/range {v3 .. v9}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v12

    const/4 v1, 0x2

    .line 11
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v1

    new-array v14, v1, [I

    new-array v15, v1, [J

    new-array v5, v1, [J

    new-array v6, v1, [J

    const/4 v9, 0x0

    move-wide/from16 v16, v10

    move-wide/from16 v18, v12

    move v10, v9

    :goto_1
    if-ge v10, v1, :cond_2

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    const/high16 v11, -0x80000000

    and-int/2addr v11, v9

    if-nez v11, :cond_1

    .line 14
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v20

    const v11, 0x7fffffff

    and-int/2addr v9, v11

    .line 15
    aput v9, v14, v10

    .line 16
    aput-wide v16, v15, v10

    .line 17
    aput-wide v18, v6, v10

    add-long v3, v3, v20

    move-object v9, v5

    move-object v11, v6

    const-wide/32 v5, 0xf4240

    move-object/from16 v18, v9

    sget-object v9, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-object v2, v11

    move-object/from16 v11, v18

    .line 18
    invoke-static/range {v3 .. v9}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v5

    .line 19
    aget-wide v19, v2, v10

    sub-long v19, v5, v19

    aput-wide v19, v11, v10

    const/4 v9, 0x4

    .line 20
    invoke-virtual {v0, v9}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 21
    aget v9, v14, v10

    move/from16 p1, v1

    int-to-long v0, v9

    add-long v16, v16, v0

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v18, v5

    move-object v5, v11

    move-object v6, v2

    const/4 v2, 0x4

    goto :goto_1

    .line 13
    :cond_1
    const-string v0, "Unhandled indirect reference"

    const/4 v1, 0x0

    .line 22
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0

    :cond_2
    move-object v11, v5

    move-object v2, v6

    .line 23
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzaet;

    invoke-direct {v1, v14, v15, v11, v2}, Lcom/google/android/gms/internal/ads/zzaet;-><init>([I[J[J[J)V

    .line 24
    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static zzn(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzq;
    .locals 19

    .line 1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v0, :cond_b

    move-object/from16 v5, p0

    .line 2
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/ads/zzfx;

    .line 3
    iget v7, v6, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    const v8, 0x70737368    # 3.013775E29f

    if-ne v7, v8, :cond_a

    if-nez v4, :cond_0

    new-instance v4, Ljava/util/ArrayList;

    .line 4
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 5
    :cond_0
    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v6

    new-instance v7, Lcom/google/android/gms/internal/ads/zzes;

    .line 6
    invoke-direct {v7, v6}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v9

    const/16 v10, 0x20

    if-ge v9, v10, :cond_1

    :goto_1
    move/from16 v16, v3

    :goto_2
    const/4 v2, 0x0

    goto/16 :goto_5

    .line 7
    :cond_1
    invoke-virtual {v7, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 8
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v9

    .line 9
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v10

    const-string v11, "PsshAtomUtil"

    if-eq v10, v9, :cond_2

    .line 10
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v7, v7, 0x34

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    new-instance v12, Ljava/lang/StringBuilder;

    add-int/2addr v7, v8

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v7, "Advertised atom size ("

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ") does not match buffer size: "

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 11
    :cond_2
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    if-eq v9, v8, :cond_3

    .line 12
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x17

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v7, "Atom type is not pssh: "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 13
    :cond_3
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v8

    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_4

    .line 14
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    new-instance v9, Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1a

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v7, "Unsupported pssh version: "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v7}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_4
    new-instance v10, Ljava/util/UUID;

    .line 15
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v12

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v14

    invoke-direct {v10, v12, v13, v14, v15}, Ljava/util/UUID;-><init>(JJ)V

    if-ne v8, v9, :cond_6

    .line 16
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v9

    new-array v12, v9, [Ljava/util/UUID;

    move v13, v1

    :goto_3
    if-ge v13, v9, :cond_5

    new-instance v14, Ljava/util/UUID;

    move/from16 v16, v3

    .line 17
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v2

    move-object/from16 v17, v12

    move/from16 v18, v13

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzD()J

    move-result-wide v12

    invoke-direct {v14, v2, v3, v12, v13}, Ljava/util/UUID;-><init>(JJ)V

    aput-object v14, v17, v18

    add-int/lit8 v13, v18, 0x1

    move/from16 v3, v16

    move-object/from16 v12, v17

    goto :goto_3

    :cond_5
    move-object/from16 v17, v12

    goto :goto_4

    :cond_6
    const/4 v12, 0x0

    :goto_4
    move/from16 v16, v3

    .line 18
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzH()I

    move-result v2

    .line 19
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v3

    if-eq v2, v3, :cond_7

    .line 20
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    add-int/lit8 v7, v7, 0x31

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    add-int/2addr v7, v8

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v7, "Atom data size ("

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") does not match the bytes left: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_7
    new-array v3, v2, [B

    .line 21
    invoke-virtual {v7, v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    new-instance v2, Lcom/google/android/gms/internal/ads/zzalo;

    invoke-direct {v2, v10, v8, v3, v12}, Lcom/google/android/gms/internal/ads/zzalo;-><init>(Ljava/util/UUID;I[B[Ljava/util/UUID;)V

    :goto_5
    if-nez v2, :cond_8

    const/4 v2, 0x0

    goto :goto_6

    .line 24
    :cond_8
    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzalo;->zza:Ljava/util/UUID;

    :goto_6
    if-nez v2, :cond_9

    .line 6
    const-string v2, "FragmentedMp4Extractor"

    const-string v3, "Skipped pssh atom (failed to extract uuid)"

    .line 22
    invoke-static {v2, v3}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_9
    new-instance v3, Lcom/google/android/gms/internal/ads/zzp;

    .line 23
    const-string v7, "video/mp4"

    const/4 v15, 0x0

    invoke-direct {v3, v2, v15, v7, v6}, Lcom/google/android/gms/internal/ads/zzp;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 24
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_a
    move/from16 v16, v3

    :goto_7
    const/4 v15, 0x0

    :goto_8
    add-int/lit8 v3, v16, 0x1

    goto/16 :goto_0

    :cond_b
    const/4 v15, 0x0

    if-nez v4, :cond_c

    return-object v15

    .line 21
    :cond_c
    new-instance v0, Lcom/google/android/gms/internal/ads/zzq;

    .line 25
    invoke-direct {v0, v4}, Lcom/google/android/gms/internal/ads/zzq;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private static final zzo(Landroid/util/SparseArray;I)Lcom/google/android/gms/internal/ads/zzakv;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 p1, 0x0

    .line 2
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/ads/zzakv;

    return-object p0

    .line 3
    :cond_0
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/ads/zzakv;

    .line 4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/ads/zzakv;

    return-object p0
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzafg;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzalr;->zza(Lcom/google/android/gms/internal/ads/zzafg;)Lcom/google/android/gms/internal/ads/zzagn;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzgvm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvm;->zzi()Lcom/google/android/gms/internal/ads/zzgvm;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzr:Lcom/google/android/gms/internal/ads/zzgvm;

    if-nez p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final synthetic zzb()Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzr:Lcom/google/android/gms/internal/ads/zzgvm;

    return-object v0
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzafi;)V
    .locals 6

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    and-int/lit8 v1, v0, 0x20

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzc:Lcom/google/android/gms/internal/ads/zzamt;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzamw;

    invoke-direct {v2, p1, v1}, Lcom/google/android/gms/internal/ads/zzamw;-><init>(Lcom/google/android/gms/internal/ads/zzafi;Lcom/google/android/gms/internal/ads/zzamt;)V

    move-object p1, v2

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    const/4 p1, 0x2

    new-array p1, p1, [Lcom/google/android/gms/internal/ads/zzags;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    and-int/lit8 v0, v0, 0x4

    const/16 v1, 0x64

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    const/4 v3, 0x5

    .line 3
    invoke-interface {v0, v1, v3}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object v0

    aput-object v0, p1, v2

    const/4 p1, 0x1

    const/16 v1, 0x65

    goto :goto_0

    :cond_1
    move p1, v2

    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 4
    invoke-static {v0, p1}, Lcom/google/android/gms/internal/ads/zzfk;->zzb([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/google/android/gms/internal/ads/zzags;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 5
    array-length v0, p1

    move v3, v2

    :goto_1
    if-ge v3, v0, :cond_2

    aget-object v4, p1, v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzalb;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    .line 6
    invoke-interface {v4, v5}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zze:Ljava/util/List;

    .line 7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/google/android/gms/internal/ads/zzags;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    :goto_2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    .line 8
    array-length v0, v0

    if-ge v2, v0, :cond_3

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    add-int/lit8 v3, v1, 0x1

    const/4 v4, 0x3

    .line 9
    invoke-interface {v0, v1, v4}, Lcom/google/android/gms/internal/ads/zzafi;->zzu(II)Lcom/google/android/gms/internal/ads/zzags;

    move-result-object v0

    .line 10
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzv;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/ads/zzags;->zzz(Lcom/google/android/gms/internal/ads/zzv;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    .line 11
    aput-object v0, v1, v2

    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_2

    :cond_3
    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzafg;Lcom/google/android/gms/internal/ads/zzagg;)I
    .locals 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    :goto_0
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    const v4, 0x656d7367

    const/4 v5, 0x2

    const v6, 0x73696478

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x1

    if-eqz v2, :cond_35

    const-string v11, "FragmentedMp4Extractor"

    if-eq v2, v9, :cond_2a

    const-wide v12, 0x7fffffffffffffffL

    const/4 v4, 0x3

    if-eq v2, v5, :cond_25

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzC:Lcom/google/android/gms/internal/ads/zzala;

    if-nez v2, :cond_7

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v6

    move-wide v13, v12

    const/4 v15, 0x0

    move-object v12, v7

    :goto_1
    if-ge v15, v6, :cond_3

    .line 2
    invoke-virtual {v2, v15}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 v17, v5

    move-object/from16 v5, v16

    check-cast v5, Lcom/google/android/gms/internal/ads/zzala;

    .line 3
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzala;->zzk()Z

    move-result v16

    if-nez v16, :cond_0

    iget v3, v5, Lcom/google/android/gms/internal/ads/zzala;->zzf:I

    iget-object v10, v5, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    iget v10, v10, Lcom/google/android/gms/internal/ads/zzalv;->zzb:I

    if-eq v3, v10, :cond_2

    :cond_0
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzala;->zzk()Z

    move-result v3

    if-eqz v3, :cond_1

    iget v3, v5, Lcom/google/android/gms/internal/ads/zzala;->zzh:I

    iget-object v10, v5, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget v10, v10, Lcom/google/android/gms/internal/ads/zzalu;->zzd:I

    if-ne v3, v10, :cond_1

    goto :goto_2

    .line 4
    :cond_1
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzala;->zze()J

    move-result-wide v19

    cmp-long v3, v19, v13

    if-gez v3, :cond_2

    move-object v12, v5

    move-wide/from16 v13, v19

    :cond_2
    :goto_2
    add-int/lit8 v15, v15, 0x1

    move/from16 v5, v17

    goto :goto_1

    :cond_3
    move/from16 v17, v5

    if-nez v12, :cond_5

    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzx:J

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v2, v2

    if-ltz v2, :cond_4

    .line 5
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 6
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    goto :goto_0

    .line 4
    :cond_4
    const-string v1, "Offset to end of mdat was negative."

    .line 152
    invoke-static {v1, v7}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 7
    :cond_5
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzala;->zze()J

    move-result-wide v2

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v5

    sub-long/2addr v2, v5

    long-to-int v2, v2

    if-gez v2, :cond_6

    const-string v2, "Ignoring negative offset to sample data."

    .line 8
    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 9
    :cond_6
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    iput-object v12, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzC:Lcom/google/android/gms/internal/ads/zzala;

    move-object v2, v12

    goto :goto_3

    :cond_7
    move/from16 v17, v5

    :goto_3
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    const/4 v5, 0x4

    if-ne v3, v4, :cond_11

    .line 10
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzf()I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    .line 11
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v6, "video/avc"

    .line 12
    invoke-static {v3, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_9

    :goto_4
    move v3, v9

    goto :goto_5

    .line 27
    :cond_8
    const-string v6, "video/hevc"

    .line 13
    invoke-static {v3, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzd:I

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_9

    goto :goto_4

    :cond_9
    const/4 v3, 0x0

    :goto_5
    xor-int/2addr v3, v9

    .line 12
    iput-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzG:Z

    .line 14
    iget v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzf:I

    iget v6, v2, Lcom/google/android/gms/internal/ads/zzala;->zzi:I

    if-ge v3, v6, :cond_e

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    .line 15
    invoke-interface {v1, v3}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 16
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzj()Lcom/google/android/gms/internal/ads/zzalt;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_6

    .line 20
    :cond_a
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget-object v5, v3, Lcom/google/android/gms/internal/ads/zzalu;->zzn:Lcom/google/android/gms/internal/ads/zzes;

    iget v1, v1, Lcom/google/android/gms/internal/ads/zzalt;->zzd:I

    if-eqz v1, :cond_b

    .line 17
    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    :cond_b
    iget v1, v2, Lcom/google/android/gms/internal/ads/zzala;->zzf:I

    .line 18
    invoke-virtual {v3, v1}, Lcom/google/android/gms/internal/ads/zzalu;->zzb(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 19
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzt()I

    move-result v1

    mul-int/lit8 v1, v1, 0x6

    invoke-virtual {v5, v1}, Lcom/google/android/gms/internal/ads/zzes;->zzk(I)V

    .line 20
    :cond_c
    :goto_6
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzh()Z

    move-result v1

    if-nez v1, :cond_d

    iput-object v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzC:Lcom/google/android/gms/internal/ads/zzala;

    :cond_d
    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    :goto_7
    const/16 v18, 0x0

    goto/16 :goto_10

    .line 21
    :cond_e
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget v3, v3, Lcom/google/android/gms/internal/ads/zzals;->zzh:I

    if-ne v3, v9, :cond_f

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    add-int/lit8 v3, v3, -0x8

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    .line 22
    invoke-interface {v1, v8}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 23
    :cond_f
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    const-string v6, "audio/ac4"

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    const/4 v6, 0x7

    .line 24
    invoke-virtual {v2, v3, v6}, Lcom/google/android/gms/internal/ads/zzala;->zzi(II)I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    iget-object v8, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzk:Lcom/google/android/gms/internal/ads/zzes;

    .line 25
    invoke-static {v3, v8}, Lcom/google/android/gms/internal/ads/zzaej;->zzc(ILcom/google/android/gms/internal/ads/zzes;)V

    .line 26
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zza:Lcom/google/android/gms/internal/ads/zzags;

    invoke-interface {v3, v8, v6}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    add-int/2addr v3, v6

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    const/4 v6, 0x0

    goto :goto_8

    .line 59
    :cond_10
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    const/4 v6, 0x0

    .line 27
    invoke-virtual {v2, v3, v6}, Lcom/google/android/gms/internal/ads/zzala;->zzi(II)I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    .line 26
    :goto_8
    iget v8, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    add-int/2addr v8, v3

    iput v8, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    iput v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    .line 28
    :cond_11
    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzala;->zzd:Lcom/google/android/gms/internal/ads/zzalv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzalv;->zza:Lcom/google/android/gms/internal/ads/zzals;

    .line 29
    iget-object v6, v2, Lcom/google/android/gms/internal/ads/zzala;->zza:Lcom/google/android/gms/internal/ads/zzags;

    .line 30
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzd()J

    move-result-wide v10

    iget v8, v3, Lcom/google/android/gms/internal/ads/zzals;->zzk:I

    if-nez v8, :cond_12

    :goto_9
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    if-ge v3, v5, :cond_1e

    sub-int/2addr v5, v3

    const/4 v12, 0x0

    .line 31
    invoke-interface {v6, v1, v5, v12}, Lcom/google/android/gms/internal/ads/zzags;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v3

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    add-int/2addr v5, v3

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    goto :goto_9

    :cond_12
    const/4 v12, 0x0

    .line 70
    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzh:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v14

    .line 32
    aput-byte v12, v14, v12

    .line 33
    aput-byte v12, v14, v9

    .line 34
    aput-byte v12, v14, v17

    rsub-int/lit8 v12, v8, 0x4

    :goto_a
    iget v15, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    if-ge v15, v4, :cond_1e

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    if-nez v4, :cond_18

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    .line 35
    array-length v4, v4

    if-gtz v4, :cond_13

    iget-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzG:Z

    if-nez v4, :cond_14

    :cond_13
    iget-object v4, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    .line 36
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzgo;->zzc(Lcom/google/android/gms/internal/ads/zzv;)I

    move-result v4

    add-int v15, v8, v4

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    sub-int/2addr v7, v9

    if-le v15, v7, :cond_15

    :cond_14
    const/4 v4, 0x0

    :cond_15
    add-int v7, v8, v4

    .line 37
    invoke-interface {v1, v14, v12, v7}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    const/4 v7, 0x0

    .line 38
    invoke-virtual {v13, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 39
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v9

    if-ltz v9, :cond_17

    sub-int/2addr v9, v4

    .line 153
    iput v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzg:Lcom/google/android/gms/internal/ads/zzes;

    .line 40
    invoke-virtual {v9, v7}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 41
    invoke-interface {v6, v9, v5}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    add-int/2addr v7, v5

    iput v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    add-int/2addr v7, v12

    iput v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    .line 42
    array-length v7, v7

    if-lez v7, :cond_16

    if-lez v4, :cond_16

    iget-object v7, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    aget-byte v9, v14, v5

    .line 43
    invoke-static {v7, v9}, Lcom/google/android/gms/internal/ads/zzgo;->zzb(Lcom/google/android/gms/internal/ads/zzv;B)Z

    move-result v7

    if-eqz v7, :cond_16

    const/4 v7, 0x1

    goto :goto_b

    :cond_16
    const/4 v7, 0x0

    :goto_b
    iput-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzH:Z

    .line 44
    invoke-interface {v6, v13, v4}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    add-int/2addr v7, v4

    iput v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    if-lez v4, :cond_1d

    iget-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzG:Z

    if-nez v7, :cond_1d

    iget-object v7, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    .line 45
    invoke-static {v14, v5, v4, v7}, Lcom/google/android/gms/internal/ads/zzgo;->zzd([BIILcom/google/android/gms/internal/ads/zzv;)Z

    move-result v4

    if-eqz v4, :cond_1d

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzG:Z

    move v9, v4

    const/4 v4, 0x3

    const/4 v7, 0x0

    goto :goto_a

    .line 39
    :cond_17
    const-string v1, "Invalid NAL length"

    const/4 v2, 0x0

    .line 153
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 45
    :cond_18
    iget-boolean v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzH:Z

    if-eqz v7, :cond_1b

    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzi:Lcom/google/android/gms/internal/ads/zzes;

    .line 46
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    const/4 v15, 0x0

    .line 47
    invoke-interface {v1, v4, v15, v9}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    .line 48
    invoke-interface {v6, v7, v4}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v9

    move/from16 p2, v5

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v5

    .line 49
    invoke-static {v9, v5}, Lcom/google/android/gms/internal/ads/zzgo;->zza([BI)I

    move-result v5

    .line 50
    invoke-virtual {v7, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 51
    invoke-virtual {v7, v5}, Lcom/google/android/gms/internal/ads/zzes;->zzf(I)V

    iget-object v5, v3, Lcom/google/android/gms/internal/ads/zzals;->zzg:Lcom/google/android/gms/internal/ads/zzv;

    iget v5, v5, Lcom/google/android/gms/internal/ads/zzv;->zzq:I

    const/4 v9, -0x1

    if-ne v5, v9, :cond_19

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    .line 52
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzgx;->zzb()I

    move-result v9

    if-eqz v9, :cond_1a

    .line 53
    invoke-virtual {v5, v15}, Lcom/google/android/gms/internal/ads/zzgx;->zza(I)V

    goto :goto_c

    .line 58
    :cond_19
    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    .line 54
    invoke-virtual {v9}, Lcom/google/android/gms/internal/ads/zzgx;->zzb()I

    move-result v15

    if-eq v15, v5, :cond_1a

    .line 55
    invoke-virtual {v9, v5}, Lcom/google/android/gms/internal/ads/zzgx;->zza(I)V

    .line 53
    :cond_1a
    :goto_c
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    .line 56
    invoke-virtual {v5, v10, v11, v7}, Lcom/google/android/gms/internal/ads/zzgx;->zzc(JLcom/google/android/gms/internal/ads/zzes;)V

    .line 57
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzg()I

    move-result v7

    and-int/lit8 v7, v7, 0x4

    if-eqz v7, :cond_1c

    .line 58
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzgx;->zze()V

    goto :goto_d

    :cond_1b
    move/from16 p2, v5

    const/4 v15, 0x0

    .line 59
    invoke-interface {v6, v1, v4, v15}, Lcom/google/android/gms/internal/ads/zzags;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result v4

    .line 58
    :cond_1c
    :goto_d
    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    add-int/2addr v5, v4

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzE:I

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    sub-int/2addr v5, v4

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzF:I

    move/from16 v5, p2

    :cond_1d
    const/4 v4, 0x3

    const/4 v7, 0x0

    const/4 v9, 0x1

    goto/16 :goto_a

    .line 60
    :cond_1e
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzg()I

    move-result v1

    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzG:Z

    if-nez v3, :cond_1f

    const/high16 v3, 0x4000000

    or-int/2addr v1, v3

    :cond_1f
    move/from16 v22, v1

    .line 61
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzj()Lcom/google/android/gms/internal/ads/zzalt;

    move-result-object v1

    if-eqz v1, :cond_20

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzalt;->zzc:Lcom/google/android/gms/internal/ads/zzagr;

    move-object/from16 v25, v1

    goto :goto_e

    :cond_20
    const/16 v25, 0x0

    :goto_e
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzD:I

    const/16 v24, 0x0

    move/from16 v23, v1

    move-object/from16 v19, v6

    move-wide/from16 v20, v10

    .line 62
    invoke-interface/range {v19 .. v25}, Lcom/google/android/gms/internal/ads/zzags;->zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V

    :cond_21
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzo:Ljava/util/ArrayDeque;

    .line 63
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    .line 64
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    .line 65
    iget v8, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:I

    sub-int/2addr v3, v8

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    .line 66
    iget-wide v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zza:J

    .line 67
    iget-boolean v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzb:Z

    if-eqz v1, :cond_22

    add-long v3, v3, v20

    :cond_22
    move-wide v5, v3

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 68
    array-length v3, v1

    const/4 v11, 0x0

    :goto_f
    if-ge v11, v3, :cond_21

    aget-object v4, v1, v11

    iget v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    const/4 v10, 0x0

    const/4 v7, 0x1

    .line 69
    invoke-interface/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzags;->zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_f

    .line 70
    :cond_23
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzh()Z

    move-result v1

    if-nez v1, :cond_24

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzC:Lcom/google/android/gms/internal/ads/zzala;

    :cond_24
    const/4 v1, 0x3

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    goto/16 :goto_7

    :goto_10
    return v18

    .line 78
    :cond_25
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    .line 146
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_11
    if-ge v4, v3, :cond_27

    .line 147
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/ads/zzala;

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget-boolean v7, v6, Lcom/google/android/gms/internal/ads/zzalu;->zzo:Z

    if-eqz v7, :cond_26

    iget-wide v6, v6, Lcom/google/android/gms/internal/ads/zzalu;->zzc:J

    cmp-long v8, v6, v12

    if-gez v8, :cond_26

    .line 148
    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzala;

    move-wide v12, v6

    :cond_26
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_27
    if-nez v5, :cond_28

    const/4 v2, 0x3

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    goto/16 :goto_0

    :cond_28
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v2

    sub-long/2addr v12, v2

    long-to-int v2, v12

    if-ltz v2, :cond_29

    .line 149
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    iget-object v2, v5, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzalu;->zzn:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzes;->zze()I

    move-result v5

    const/4 v15, 0x0

    .line 150
    invoke-interface {v1, v4, v15, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    .line 151
    invoke-virtual {v3, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    iput-boolean v15, v2, Lcom/google/android/gms/internal/ads/zzalu;->zzo:Z

    goto/16 :goto_0

    .line 148
    :cond_29
    const-string v1, "Offset to encryption data was negative."

    const/4 v2, 0x0

    .line 164
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 13
    :cond_2a
    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v9, v5

    sub-long/2addr v2, v9

    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzw:Lcom/google/android/gms/internal/ads/zzes;

    long-to-int v2, v2

    if-eqz v5, :cond_33

    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v3

    .line 99
    invoke-interface {v1, v3, v8, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    new-instance v2, Lcom/google/android/gms/internal/ads/zzfx;

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    invoke-direct {v2, v3, v5}, Lcom/google/android/gms/internal/ads/zzfx;-><init>(ILcom/google/android/gms/internal/ads/zzes;)V

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    .line 100
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2b

    .line 101
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzfw;

    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzfw;->zza(Lcom/google/android/gms/internal/ads/zzfx;)V

    goto/16 :goto_17

    .line 145
    :cond_2b
    iget v3, v2, Lcom/google/android/gms/internal/ads/zzfx;->zzd:I

    if-ne v3, v6, :cond_2c

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v3

    .line 102
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzalb;->zzm(Lcom/google/android/gms/internal/ads/zzes;J)Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzq:Lcom/google/android/gms/internal/ads/zzaeu;

    .line 103
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lcom/google/android/gms/internal/ads/zzaet;

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzaeu;->zza(Lcom/google/android/gms/internal/ads/zzaet;)V

    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzL:Z

    if-nez v3, :cond_34

    .line 104
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzB:J

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    .line 105
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/internal/ads/zzagj;

    invoke-interface {v3, v2}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzL:Z

    goto/16 :goto_17

    :cond_2c
    if-ne v3, v4, :cond_34

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 106
    array-length v3, v3

    if-eqz v3, :cond_34

    .line 107
    invoke-virtual {v2, v8}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 108
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v3

    .line 109
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzaku;->zza(I)I

    move-result v3

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_2e

    const/4 v6, 0x1

    if-eq v3, v6, :cond_2d

    .line 143
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x23

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Skipping unsupported emsg version: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_17

    .line 120
    :cond_2d
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v24

    .line 121
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v20

    const-wide/32 v22, 0xf4240

    sget-object v26, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 122
    invoke-static/range {v20 .. v26}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v6

    .line 123
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v20

    const-wide/16 v22, 0x3e8

    sget-object v26, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 124
    invoke-static/range {v20 .. v26}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v8

    .line 125
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v10

    const/4 v15, 0x0

    .line 126
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    move-result-object v3

    .line 163
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    move-object v12, v3

    check-cast v12, Ljava/lang/String;

    .line 128
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    move-result-object v12

    .line 162
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 129
    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    move-wide/from16 v23, v8

    move-wide/from16 v25, v10

    move-wide v9, v4

    move-wide v7, v6

    :goto_12
    move-object/from16 v21, v3

    move-object/from16 v22, v12

    goto :goto_14

    :cond_2e
    const/4 v15, 0x0

    .line 110
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    move-result-object v3

    .line 161
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    move-object v6, v3

    check-cast v6, Ljava/lang/String;

    .line 112
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzM(C)Ljava/lang/String;

    move-result-object v12

    .line 160
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    move-object v6, v12

    check-cast v6, Ljava/lang/String;

    .line 114
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v24

    .line 115
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v20

    const-wide/32 v22, 0xf4240

    sget-object v26, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 116
    invoke-static/range {v20 .. v26}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v6

    iget-wide v8, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzB:J

    cmp-long v10, v8, v4

    if-eqz v10, :cond_2f

    add-long/2addr v8, v6

    goto :goto_13

    :cond_2f
    move-wide v8, v4

    .line 117
    :goto_13
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v20

    const-wide/16 v22, 0x3e8

    sget-object v26, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    .line 118
    invoke-static/range {v20 .. v26}, Lcom/google/android/gms/internal/ads/zzfk;->zzt(JJJLjava/math/RoundingMode;)J

    move-result-wide v10

    .line 119
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v13

    move-wide/from16 v23, v10

    move-wide/from16 v25, v13

    move-wide/from16 v28, v8

    move-wide v9, v6

    move-wide/from16 v7, v28

    goto :goto_12

    .line 130
    :goto_14
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v3

    new-array v3, v3, [B

    .line 131
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v6

    const/4 v15, 0x0

    invoke-virtual {v2, v3, v15, v6}, Lcom/google/android/gms/internal/ads/zzes;->zzm([BII)V

    .line 132
    new-instance v20, Lcom/google/android/gms/internal/ads/zzaij;

    move-object/from16 v27, v3

    invoke-direct/range {v20 .. v27}, Lcom/google/android/gms/internal/ads/zzaij;-><init>(Ljava/lang/String;Ljava/lang/String;JJ[B)V

    move-object/from16 v2, v20

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzl:Lcom/google/android/gms/internal/ads/zzaik;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzes;

    .line 133
    invoke-virtual {v3, v2}, Lcom/google/android/gms/internal/ads/zzaik;->zza(Lcom/google/android/gms/internal/ads/zzaij;)[B

    move-result-object v2

    invoke-direct {v6, v2}, Lcom/google/android/gms/internal/ads/zzes;-><init>([B)V

    .line 134
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzes;->zzd()I

    move-result v2

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 135
    array-length v11, v3

    const/4 v12, 0x0

    :goto_15
    if-ge v12, v11, :cond_30

    aget-object v13, v3, v12

    const/4 v15, 0x0

    .line 136
    invoke-virtual {v6, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 137
    invoke-interface {v13, v6, v2}, Lcom/google/android/gms/internal/ads/zzags;->zzc(Lcom/google/android/gms/internal/ads/zzes;I)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    :cond_30
    cmp-long v3, v7, v4

    if-nez v3, :cond_31

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzo:Ljava/util/ArrayDeque;

    new-instance v4, Lcom/google/android/gms/internal/ads/zzakz;

    const/4 v6, 0x1

    invoke-direct {v4, v9, v10, v6, v2}, Lcom/google/android/gms/internal/ads/zzakz;-><init>(JZI)V

    .line 138
    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    goto :goto_17

    :cond_31
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzo:Ljava/util/ArrayDeque;

    .line 139
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_32

    new-instance v4, Lcom/google/android/gms/internal/ads/zzakz;

    const/4 v15, 0x0

    invoke-direct {v4, v7, v8, v15, v2}, Lcom/google/android/gms/internal/ads/zzakz;-><init>(JZI)V

    .line 140
    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    add-int/2addr v3, v2

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    goto :goto_17

    :cond_32
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzJ:[Lcom/google/android/gms/internal/ads/zzags;

    .line 141
    array-length v4, v3

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v4, :cond_34

    aget-object v6, v3, v5

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    move v10, v2

    .line 142
    invoke-interface/range {v6 .. v12}, Lcom/google/android/gms/internal/ads/zzags;->zze(JIIILcom/google/android/gms/internal/ads/zzagr;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 144
    :cond_33
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 101
    :cond_34
    :goto_17
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v2

    .line 145
    invoke-direct {v0, v2, v3}, Lcom/google/android/gms/internal/ads/zzalb;->zzj(J)V

    goto/16 :goto_0

    :cond_35
    move/from16 v17, v5

    .line 144
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    const-wide/16 v9, 0x0

    const-wide/16 v11, -0x1

    if-nez v2, :cond_38

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzm:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v3

    const/4 v5, 0x1

    const/4 v15, 0x0

    .line 71
    invoke-interface {v1, v3, v15, v8, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzb([BIIZ)Z

    move-result v3

    if-nez v3, :cond_37

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzM:J

    cmp-long v1, v1, v11

    if-eqz v1, :cond_36

    move-object/from16 v3, p2

    iput-wide v9, v3, Lcom/google/android/gms/internal/ads/zzagg;->zza:J

    iput-wide v11, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzM:J

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzq:Lcom/google/android/gms/internal/ads/zzaeu;

    .line 157
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzaeu;->zzb()Lcom/google/android/gms/internal/ads/zzaet;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    return v5

    :cond_36
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    .line 158
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzgx;->zze()V

    const/16 v16, -0x1

    return v16

    :cond_37
    move-object/from16 v3, p2

    iput v8, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    const/4 v15, 0x0

    .line 72
    invoke-virtual {v2, v15}, Lcom/google/android/gms/internal/ads/zzes;->zzh(I)V

    .line 73
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzz()J

    move-result-wide v13

    iput-wide v13, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    .line 74
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzB()I

    move-result v2

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    goto :goto_18

    :cond_38
    move-object/from16 v3, p2

    :goto_18
    iget-wide v13, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    const-wide/16 v15, 0x1

    cmp-long v2, v13, v15

    if-nez v2, :cond_39

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzm:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    .line 75
    invoke-interface {v1, v5, v8, v8}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    add-int/2addr v5, v8

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    .line 76
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzJ()J

    move-result-wide v9

    iput-wide v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    goto :goto_1a

    :cond_39
    cmp-long v2, v13, v9

    if-nez v2, :cond_3c

    .line 156
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzo()J

    move-result-wide v9

    cmp-long v2, v9, v11

    if-nez v2, :cond_3b

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    .line 77
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3a

    .line 78
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzfw;

    iget-wide v9, v2, Lcom/google/android/gms/internal/ads/zzfw;->zza:J

    goto :goto_19

    :cond_3a
    move-wide v9, v11

    :cond_3b
    :goto_19
    cmp-long v2, v9, v11

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v13

    sub-long/2addr v9, v13

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v13, v2

    add-long/2addr v9, v13

    iput-wide v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    .line 76
    :cond_3c
    :goto_1a
    iget-wide v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v13, v2

    cmp-long v5, v9, v13

    if-gez v5, :cond_3e

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    const v7, 0x66726565

    if-ne v5, v7, :cond_3d

    if-ne v2, v8, :cond_3d

    iput-wide v13, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    move-wide v9, v13

    goto :goto_1b

    .line 164
    :cond_3d
    const-string v1, "Atom size less than header length (unsupported)."

    .line 159
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_3e
    :goto_1b
    move-wide v15, v11

    .line 76
    iget-wide v11, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzM:J

    cmp-long v2, v11, v15

    if-eqz v2, :cond_40

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    if-ne v2, v6, :cond_3f

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzk:Lcom/google/android/gms/internal/ads/zzes;

    long-to-int v4, v9

    .line 79
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzm:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    const/4 v15, 0x0

    .line 80
    invoke-static {v4, v15, v5, v15, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    iget-wide v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v11, v5

    sub-long/2addr v9, v11

    long-to-int v5, v9

    .line 81
    invoke-interface {v1, v4, v8, v5}, Lcom/google/android/gms/internal/ads/zzafg;->zzc([BII)V

    new-instance v4, Lcom/google/android/gms/internal/ads/zzfx;

    invoke-direct {v4, v6, v2}, Lcom/google/android/gms/internal/ads/zzfx;-><init>(ILcom/google/android/gms/internal/ads/zzes;)V

    iget-object v2, v4, Lcom/google/android/gms/internal/ads/zzfx;->zza:Lcom/google/android/gms/internal/ads/zzes;

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzm()J

    move-result-wide v4

    .line 82
    invoke-static {v2, v4, v5}, Lcom/google/android/gms/internal/ads/zzalb;->zzm(Lcom/google/android/gms/internal/ads/zzes;J)Landroid/util/Pair;

    move-result-object v2

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzq:Lcom/google/android/gms/internal/ads/zzaeu;

    .line 83
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/gms/internal/ads/zzaet;

    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzaeu;->zza(Lcom/google/android/gms/internal/ads/zzaet;)V

    goto :goto_1c

    :cond_3f
    sub-long/2addr v9, v13

    long-to-int v2, v9

    const/4 v4, 0x1

    .line 84
    invoke-interface {v1, v2, v4}, Lcom/google/android/gms/internal/ads/zzafg;->zze(IZ)Z

    .line 85
    :goto_1c
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    goto/16 :goto_0

    .line 84
    :cond_40
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v9

    sub-long/2addr v9, v13

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    const v5, 0x6d646174

    const v7, 0x6d6f6f66

    if-eq v2, v7, :cond_41

    if-ne v2, v5, :cond_42

    :cond_41
    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzL:Z

    if-nez v2, :cond_42

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzI:Lcom/google/android/gms/internal/ads/zzafi;

    new-instance v11, Lcom/google/android/gms/internal/ads/zzagi;

    iget-wide v12, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzA:J

    .line 86
    invoke-direct {v11, v12, v13, v9, v10}, Lcom/google/android/gms/internal/ads/zzagi;-><init>(JJ)V

    invoke-interface {v2, v11}, Lcom/google/android/gms/internal/ads/zzafi;->zzw(Lcom/google/android/gms/internal/ads/zzagj;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzL:Z

    :cond_42
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    if-ne v2, v7, :cond_43

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    .line 87
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_1d
    if-ge v12, v11, :cond_43

    .line 88
    invoke-virtual {v2, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/google/android/gms/internal/ads/zzala;

    iget-object v13, v13, Lcom/google/android/gms/internal/ads/zzala;->zzb:Lcom/google/android/gms/internal/ads/zzalu;

    iput-wide v9, v13, Lcom/google/android/gms/internal/ads/zzalu;->zzc:J

    iput-wide v9, v13, Lcom/google/android/gms/internal/ads/zzalu;->zzb:J

    add-int/lit8 v12, v12, 0x1

    goto :goto_1d

    :cond_43
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    if-ne v2, v5, :cond_44

    const/4 v5, 0x0

    iput-object v5, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzC:Lcom/google/android/gms/internal/ads/zzala;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    add-long/2addr v9, v4

    iput-wide v9, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzx:J

    move/from16 v2, v17

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    goto/16 :goto_0

    :cond_44
    const v5, 0x6d6f6f76

    const v9, 0x6d657461

    if-eq v2, v5, :cond_4b

    const v5, 0x7472616b

    if-eq v2, v5, :cond_4b

    const v5, 0x6d646961

    if-eq v2, v5, :cond_4b

    const v5, 0x6d696e66

    if-eq v2, v5, :cond_4b

    const v5, 0x7374626c

    if-eq v2, v5, :cond_4b

    if-eq v2, v7, :cond_4b

    const v5, 0x74726166

    if-eq v2, v5, :cond_4b

    const v5, 0x6d766578

    if-eq v2, v5, :cond_4b

    const v5, 0x65647473

    if-eq v2, v5, :cond_4b

    if-ne v2, v9, :cond_45

    goto/16 :goto_1f

    :cond_45
    const v5, 0x68646c72    # 4.3148E24f

    const-wide/32 v9, 0x7fffffff

    if-eq v2, v5, :cond_48

    const v5, 0x6d646864

    if-eq v2, v5, :cond_48

    const v5, 0x6d766864

    if-eq v2, v5, :cond_48

    if-eq v2, v6, :cond_48

    const v5, 0x73747364

    if-eq v2, v5, :cond_48

    const v5, 0x73747473

    if-eq v2, v5, :cond_48

    const v5, 0x63747473

    if-eq v2, v5, :cond_48

    const v5, 0x73747363

    if-eq v2, v5, :cond_48

    const v5, 0x7374737a

    if-eq v2, v5, :cond_48

    const v5, 0x73747a32

    if-eq v2, v5, :cond_48

    const v5, 0x7374636f

    if-eq v2, v5, :cond_48

    const v5, 0x636f3634

    if-eq v2, v5, :cond_48

    const v5, 0x73747373

    if-eq v2, v5, :cond_48

    const v5, 0x74666474

    if-eq v2, v5, :cond_48

    const v5, 0x74666864

    if-eq v2, v5, :cond_48

    const v5, 0x746b6864

    if-eq v2, v5, :cond_48

    const v5, 0x74726578

    if-eq v2, v5, :cond_48

    const v5, 0x7472756e

    if-eq v2, v5, :cond_48

    const v5, 0x70737368    # 3.013775E29f

    if-eq v2, v5, :cond_48

    const v5, 0x7361697a

    if-eq v2, v5, :cond_48

    const v5, 0x7361696f

    if-eq v2, v5, :cond_48

    const v5, 0x73656e63

    if-eq v2, v5, :cond_48

    const v5, 0x75756964

    if-eq v2, v5, :cond_48

    const v5, 0x73626770

    if-eq v2, v5, :cond_48

    const v5, 0x73677064

    if-eq v2, v5, :cond_48

    const v5, 0x656c7374

    if-eq v2, v5, :cond_48

    const v5, 0x6d656864

    if-eq v2, v5, :cond_48

    if-eq v2, v4, :cond_48

    const v4, 0x75647461

    if-eq v2, v4, :cond_48

    const v4, 0x6b657973

    if-eq v2, v4, :cond_48

    const v4, 0x696c7374

    if-ne v2, v4, :cond_46

    goto :goto_1e

    .line 98
    :cond_46
    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    cmp-long v2, v4, v9

    if-gtz v2, :cond_47

    const/4 v2, 0x0

    .line 156
    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzw:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v4, 0x1

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    goto/16 :goto_0

    .line 98
    :cond_47
    const-string v1, "Skipping atom with length > 2147483647 (unsupported)."

    .line 156
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 96
    :cond_48
    :goto_1e
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    if-ne v2, v8, :cond_4a

    .line 154
    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    cmp-long v2, v4, v9

    if-gtz v2, :cond_49

    .line 97
    new-instance v2, Lcom/google/android/gms/internal/ads/zzes;

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    long-to-int v4, v4

    invoke-direct {v2, v4}, Lcom/google/android/gms/internal/ads/zzes;-><init>(I)V

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzm:Lcom/google/android/gms/internal/ads/zzes;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v4

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v5

    const/4 v15, 0x0

    .line 98
    invoke-static {v4, v15, v5, v15, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzw:Lcom/google/android/gms/internal/ads/zzes;

    const/4 v4, 0x1

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzs:I

    goto/16 :goto_0

    .line 154
    :cond_49
    const-string v1, "Leaf atom with length > 2147483647 (unsupported)."

    .line 155
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 96
    :cond_4a
    const-string v1, "Leaf atom defines extended atom size (unsupported)."

    .line 154
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zzat;->zzc(Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 88
    :cond_4b
    :goto_1f
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzn()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    add-long/2addr v4, v6

    iget v10, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v10, v10

    cmp-long v6, v6, v10

    if-eqz v6, :cond_4c

    if-ne v2, v9, :cond_4c

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzk:Lcom/google/android/gms/internal/ads/zzes;

    .line 89
    invoke-virtual {v2, v8}, Lcom/google/android/gms/internal/ads/zzes;->zza(I)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzi()[B

    move-result-object v6

    const/4 v15, 0x0

    .line 90
    invoke-interface {v1, v6, v15, v8}, Lcom/google/android/gms/internal/ads/zzafg;->zzi([BII)V

    .line 91
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzaku;->zzf(Lcom/google/android/gms/internal/ads/zzes;)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzes;->zzg()I

    move-result v2

    .line 92
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzafg;->zzf(I)V

    .line 93
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzafg;->zzl()V

    :cond_4c
    const-wide/16 v6, -0x8

    add-long/2addr v4, v6

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzfw;

    iget v7, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzt:I

    .line 94
    invoke-direct {v6, v7, v4, v5}, Lcom/google/android/gms/internal/ads/zzfw;-><init>(IJ)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v6, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzu:J

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzalb;->zzv:I

    int-to-long v8, v2

    cmp-long v2, v6, v8

    if-nez v2, :cond_4d

    .line 95
    invoke-direct {v0, v4, v5}, Lcom/google/android/gms/internal/ads/zzalb;->zzj(J)V

    goto/16 :goto_0

    .line 96
    :cond_4d
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    goto/16 :goto_0
.end method

.method public final zze(JJ)V
    .locals 3

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzf:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_0

    .line 2
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzala;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzala;->zzc()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzo:Ljava/util/ArrayDeque;

    .line 3
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzy:I

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzp:Lcom/google/android/gms/internal/ads/zzgx;

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgx;->zzd()V

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzz:J

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzn:Ljava/util/ArrayDeque;

    .line 5
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    .line 6
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzalb;->zzi()V

    return-void
.end method

.method public final zzf()V
    .locals 0

    return-void
.end method

.method final synthetic zzh(JLcom/google/android/gms/internal/ads/zzes;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzalb;->zzK:[Lcom/google/android/gms/internal/ads/zzags;

    invoke-static {p1, p2, p3, v0}, Lcom/google/android/gms/internal/ads/zzaes;->zza(JLcom/google/android/gms/internal/ads/zzes;[Lcom/google/android/gms/internal/ads/zzags;)V

    return-void
.end method
