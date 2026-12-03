.class public abstract Lcom/google/android/gms/internal/ads/zzvc;
.super Lcom/google/android/gms/internal/ads/zziq;
.source "com.google.android.gms:play-services-ads@@25.0.0"


# static fields
.field private static final zzb:[B


# instance fields
.field private zzA:Z

.field private zzB:F

.field private zzC:Ljava/util/ArrayDeque;

.field private zzD:Lcom/google/android/gms/internal/ads/zzuy;

.field private zzE:Lcom/google/android/gms/internal/ads/zzuv;

.field private zzF:I

.field private zzG:Z

.field private zzH:Z

.field private zzI:Z

.field private zzJ:Z

.field private zzK:Z

.field private zzL:J

.field private zzM:Z

.field private zzN:J

.field private zzO:I

.field private zzP:I

.field private zzQ:Ljava/nio/ByteBuffer;

.field private zzR:Z

.field private zzS:Z

.field private zzT:Z

.field private zzU:Z

.field private zzV:Z

.field private zzW:Z

.field private zzX:I

.field private zzY:I

.field private zzZ:I

.field protected zza:Lcom/google/android/gms/internal/ads/zziu;

.field private zzaa:Z

.field private zzab:Z

.field private zzac:Z

.field private zzad:J

.field private zzae:Z

.field private zzaf:Z

.field private zzag:Z

.field private zzah:Lcom/google/android/gms/internal/ads/zzvb;

.field private zzai:J

.field private zzaj:Z

.field private zzak:Z

.field private zzal:Z

.field private zzam:J

.field private zzan:Lcom/google/android/gms/internal/ads/zzis;

.field private zzao:Lcom/google/android/gms/internal/ads/zzis;

.field private zzap:Lcom/google/android/gms/internal/ads/zzgvw;

.field private final zzc:Landroid/content/Context;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzuq;

.field private final zze:Lcom/google/android/gms/internal/ads/zzve;

.field private final zzf:F

.field private final zzg:Lcom/google/android/gms/internal/ads/zzio;

.field private final zzh:Lcom/google/android/gms/internal/ads/zzio;

.field private final zzi:Lcom/google/android/gms/internal/ads/zzio;

.field private final zzj:Lcom/google/android/gms/internal/ads/zzuj;

.field private final zzk:Landroid/media/MediaCodec$BufferInfo;

.field private final zzl:Ljava/util/ArrayDeque;

.field private final zzm:Lcom/google/android/gms/internal/ads/zztj;

.field private final zzn:Ljava/util/concurrent/atomic/AtomicInteger;

.field private zzo:Lcom/google/android/gms/internal/ads/zzv;

.field private zzp:Lcom/google/android/gms/internal/ads/zzv;

.field private zzq:Lcom/google/android/gms/internal/ads/zztp;

.field private zzr:Lcom/google/android/gms/internal/ads/zztp;

.field private zzs:Lcom/google/android/gms/internal/ads/zzms;

.field private zzt:Landroid/media/MediaCrypto;

.field private zzu:J

.field private zzv:F

.field private zzw:F

.field private zzx:Lcom/google/android/gms/internal/ads/zzus;

.field private zzy:Lcom/google/android/gms/internal/ads/zzv;

.field private zzz:Landroid/media/MediaFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x26

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzvc;->zzb:[B

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x67t
        0x42t
        -0x40t
        0xbt
        -0x26t
        0x25t
        -0x70t
        0x0t
        0x0t
        0x1t
        0x68t
        -0x32t
        0xft
        0x13t
        0x20t
        0x0t
        0x0t
        0x1t
        0x65t
        -0x78t
        -0x7ct
        0xdt
        -0x32t
        0x71t
        0x18t
        -0x60t
        0x0t
        0x2ft
        -0x41t
        0x1ct
        0x31t
        -0x3dt
        0x27t
        0x5dt
        0x78t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/google/android/gms/internal/ads/zzuq;Lcom/google/android/gms/internal/ads/zzve;ZF)V
    .locals 0

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziq;-><init>(I)V

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzc:Landroid/content/Context;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzd:Lcom/google/android/gms/internal/ads/zzuq;

    .line 17
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object p1, p4

    check-cast p1, Lcom/google/android/gms/internal/ads/zzve;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzvc;->zze:Lcom/google/android/gms/internal/ads/zzve;

    iput p6, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzf:F

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 4
    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzn:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 5
    new-instance p1, Lcom/google/android/gms/internal/ads/zzio;

    const/4 p2, 0x0

    .line 6
    invoke-direct {p1, p2, p2}, Lcom/google/android/gms/internal/ads/zzio;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzg:Lcom/google/android/gms/internal/ads/zzio;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzio;

    .line 7
    invoke-direct {p1, p2, p2}, Lcom/google/android/gms/internal/ads/zzio;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzio;

    const/4 p3, 0x2

    .line 8
    invoke-direct {p1, p3, p2}, Lcom/google/android/gms/internal/ads/zzio;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzi:Lcom/google/android/gms/internal/ads/zzio;

    .line 9
    new-instance p1, Lcom/google/android/gms/internal/ads/zzuj;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzuj;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzj:Lcom/google/android/gms/internal/ads/zzuj;

    .line 10
    new-instance p3, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {p3}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzk:Landroid/media/MediaCodec$BufferInfo;

    const/high16 p3, 0x3f800000    # 1.0f

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzv:F

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzw:F

    const-wide p3, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzu:J

    new-instance p5, Ljava/util/ArrayDeque;

    .line 11
    invoke-direct {p5}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    sget-object p5, Lcom/google/android/gms/internal/ads/zzvb;->zza:Lcom/google/android/gms/internal/ads/zzvb;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 12
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzio;->zzj(I)V

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzuj;->zzc:Ljava/nio/ByteBuffer;

    .line 13
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object p5

    invoke-virtual {p1, p5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 14
    new-instance p1, Lcom/google/android/gms/internal/ads/zztj;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zztj;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzm:Lcom/google/android/gms/internal/ads/zztj;

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzB:F

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzF:I

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzN:J

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzai:J

    iput-wide p3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzL:J

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    new-instance p1, Lcom/google/android/gms/internal/ads/zziu;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zziu;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    iput-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    .line 15
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzgvw;->zzh()Lcom/google/android/gms/internal/ads/zzgvw;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzap:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 16
    sget-object p1, Lcom/google/android/gms/internal/ads/zzis;->zza:Lcom/google/android/gms/internal/ads/zzis;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzan:Lcom/google/android/gms/internal/ads/zzis;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzao:Lcom/google/android/gms/internal/ads/zzis;

    return-void
.end method

.method private final zzaA(I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zzI()Lcom/google/android/gms/internal/ads/zzlp;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzg:Lcom/google/android/gms/internal/ads/zzio;

    .line 2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    or-int/lit8 p1, p1, 0x4

    .line 3
    invoke-virtual {p0, v0, v1, p1}, Lcom/google/android/gms/internal/ads/zziq;->zzQ(Lcom/google/android/gms/internal/ads/zzlp;Lcom/google/android/gms/internal/ads/zzio;I)I

    move-result p1

    const/4 v2, -0x5

    const/4 v3, 0x1

    if-ne p1, v2, :cond_0

    .line 4
    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzao(Lcom/google/android/gms/internal/ads/zzlp;)Lcom/google/android/gms/internal/ads/zziv;

    return v3

    :cond_0
    const/4 v0, -0x4

    if-ne p1, v0, :cond_1

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzij;->zzb()Z

    move-result p1

    if-eqz p1, :cond_1

    iput-boolean v3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    .line 5
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private final zzaB(J)Z
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzu:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v0

    sub-long/2addr v0, p1

    iget-wide p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzu:J

    cmp-long p1, v0, p1

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final zzaC()Z
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private final zzaq()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaw()V

    return-void
.end method

.method private final zzaw()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaz()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzV:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzj:Lcom/google/android/gms/internal/ads/zzuj;

    .line 2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzi:Lcom/google/android/gms/internal/ads/zzio;

    .line 3
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzU:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzm:Lcom/google/android/gms/internal/ads/zztj;

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zztj;->zzb()V

    return-void
.end method

.method private final zzax()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaO()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaM()V

    return v1

    .line 3
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaP()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzay()V

    goto :goto_0

    :cond_2
    iput-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private final zzay()V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v0, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzus;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzus;->zzk()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaR()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 3
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaR()V

    .line 4
    throw v0
.end method

.method private final zzaz()V
    .locals 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 1
    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v2

    iput-wide v0, v2, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzai:J

    return-void
.end method

.method protected static zzbj(Lcom/google/android/gms/internal/ads/zzv;)Z
    .locals 0

    .line 1
    iget p0, p0, Lcom/google/android/gms/internal/ads/zzv;->zzN:I

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private final zzbm()V
    .locals 2

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private final zzbn()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzQ:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private final zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zze()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzw:F

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzv;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zzJ()[Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v2

    invoke-virtual {p0, v0, p1, v2}, Lcom/google/android/gms/internal/ads/zzvc;->zzak(FLcom/google/android/gms/internal/ads/zzv;[Lcom/google/android/gms/internal/ads/zzv;)F

    move-result p1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzB:F

    cmpl-float v2, v0, p1

    if-eqz v2, :cond_3

    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v3, p1, v2

    if-nez v3, :cond_1

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbq()V

    const/4 p1, 0x0

    return p1

    :cond_1
    cmpl-float v0, v0, v2

    if-nez v0, :cond_2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzf:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_3

    :cond_2
    new-instance v0, Landroid/os/Bundle;

    .line 3
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "operating-rate"

    .line 4
    invoke-virtual {v0, v2, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    .line 6
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzus;

    invoke-interface {v2, v0}, Lcom/google/android/gms/internal/ads/zzus;->zzp(Landroid/os/Bundle;)V

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzB:F

    :cond_3
    :goto_0
    return v1
.end method

.method private final zzbp()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzH:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbu()V

    :goto_0
    return v1
.end method

.method private final zzbq()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaM()V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    return-void
.end method

.method private final zzbr()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 6
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    iput-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzau()V

    return-void

    .line 1
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaM()V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    return-void

    .line 3
    :cond_1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzay()V

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbu()V

    return-void

    .line 5
    :cond_2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzay()V

    return-void
.end method

.method private final zzbs(Lcom/google/android/gms/internal/ads/zzvb;)V
    .locals 4

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v0, p1, Lcom/google/android/gms/internal/ads/zzvb;->zzd:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaj:Z

    :cond_0
    return-void
.end method

.method private final zzbt()Lcom/google/android/gms/internal/ads/zzvb;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzvb;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    return-object v0
.end method

.method private final zzbu()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zztp;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    return-void
.end method

.method private final zzbv(JJ)Z
    .locals 4

    cmp-long v0, p3, p1

    const/4 v1, 0x0

    if-gez v0, :cond_1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v3, "audio/opus"

    invoke-static {v0, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1, p2, p3, p4}, Lcom/google/android/gms/internal/ads/zzagf;->zzf(JJ)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    return v1
.end method


# virtual methods
.method protected zzA(JZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 2
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/ads/zzvb;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 3
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    if-nez p4, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    if-eqz p1, :cond_2

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaw()V

    goto :goto_0

    .line 5
    :cond_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaN()Z

    .line 4
    :goto_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 6
    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzvb;->zze:Lcom/google/android/gms/internal/ads/zzfg;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzfg;->zzc()I

    move-result p2

    if-lez p2, :cond_3

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z

    .line 7
    :cond_3
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzfg;->zzb()V

    return-void
.end method

.method protected zzD()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    sget-object v0, Lcom/google/android/gms/internal/ads/zzvb;->zza:Lcom/google/android/gms/internal/ads/zzvb;

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbs(Lcom/google/android/gms/internal/ads/zzvb;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    if-eqz v0, :cond_0

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaq()V

    return-void

    .line 4
    :cond_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzax()Z

    return-void
.end method

.method protected zzE()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaq()V

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaM()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    return-void

    :catchall_0
    move-exception v1

    .line 2
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    .line 3
    throw v1
.end method

.method public final zzV(JJ)J
    .locals 6

    .line 1
    iget-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzM:Z

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zzvc;->zzaj(JJZ)J

    move-result-wide p1

    return-wide p1
.end method

.method public zzX(FF)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzv:F

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzw:F

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z

    return-void
.end method

.method public zzZ(JJ)V
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    move-object/from16 v1, p0

    const/4 v3, 0x1

    .line 1
    :try_start_0
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzau()V

    return-void

    :cond_0
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    const/4 v4, 0x2

    if-nez v0, :cond_1

    .line 2
    invoke-direct {v1, v4}, Lcom/google/android/gms/internal/ads/zzvc;->zzaA(I)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_22

    .line 3
    :cond_1
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z
    :try_end_0
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_0 .. :try_end_0} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_b

    const/4 v5, -0x5

    const/4 v6, 0x0

    if-eqz v0, :cond_1a

    :try_start_1
    const-string v0, "bypassRender"

    .line 4
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :goto_0
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z

    xor-int/2addr v0, v3

    .line 5
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzj:Lcom/google/android/gms/internal/ads/zzuj;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzp()Z

    move-result v4
    :try_end_1
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_2

    if-eqz v4, :cond_4

    :try_start_2
    iget-object v7, v0, Lcom/google/android/gms/internal/ads/zzuj;->zzc:Ljava/nio/ByteBuffer;

    iget v8, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzo()I

    move-result v10

    iget-wide v11, v0, Lcom/google/android/gms/internal/ads/zzuj;->zze:J

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzH()J

    move-result-wide v13

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzn()J

    move-result-wide v2

    .line 6
    invoke-direct {v1, v13, v14, v2, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzbv(JJ)Z

    move-result v13

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzij;->zzb()Z

    move-result v14

    const/4 v2, 0x1

    iget-object v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v15, :cond_3

    .line 7
    move-object v3, v15

    check-cast v3, Lcom/google/android/gms/internal/ads/zzv;

    move-object v3, v6

    const/4 v6, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    .line 8
    invoke-virtual/range {v1 .. v15}, Lcom/google/android/gms/internal/ads/zzvc;->zzas(JJLcom/google/android/gms/internal/ads/zzus;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/gms/internal/ads/zzv;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzn()J

    move-result-wide v2

    .line 9
    invoke-virtual {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaZ(J)V

    .line 10
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    move-object v2, v6

    .line 39
    throw v2
    :try_end_2
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_2 .. :try_end_2} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    const/4 v10, 0x0

    :goto_1
    const/4 v15, 0x1

    goto/16 :goto_26

    :cond_4
    move-object v2, v6

    .line 10
    :goto_2
    :try_start_3
    iget-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z
    :try_end_3
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    :try_start_4
    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z
    :try_end_4
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_4 .. :try_end_4} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_b

    :goto_3
    const/4 v5, 0x0

    goto/16 :goto_8

    :cond_5
    const/4 v3, 0x1

    .line 145
    :try_start_5
    iget-boolean v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzU:Z

    if-eqz v4, :cond_6

    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzi:Lcom/google/android/gms/internal/ads/zzio;

    .line 11
    invoke-virtual {v0, v4}, Lcom/google/android/gms/internal/ads/zzuj;->zzq(Lcom/google/android/gms/internal/ads/zzio;)Z

    move-result v4

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V
    :try_end_5
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_2

    const/4 v5, 0x0

    :try_start_6
    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzU:Z

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    iget-boolean v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzV:Z

    if-eqz v4, :cond_8

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzp()Z

    move-result v4

    if-eqz v4, :cond_7

    const/4 v8, -0x5

    goto/16 :goto_9

    .line 12
    :cond_7
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaq()V

    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzV:Z

    .line 13
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    iget-boolean v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    if-nez v4, :cond_8

    goto/16 :goto_8

    :cond_8
    iget-boolean v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    xor-int/2addr v4, v3

    .line 14
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    .line 15
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzI()Lcom/google/android/gms/internal/ads/zzlp;

    move-result-object v4

    iget-object v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzi:Lcom/google/android/gms/internal/ads/zzio;

    .line 16
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    .line 17
    :cond_9
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    .line 18
    invoke-virtual {v1, v4, v6, v5}, Lcom/google/android/gms/internal/ads/zziq;->zzQ(Lcom/google/android/gms/internal/ads/zzlp;Lcom/google/android/gms/internal/ads/zzio;I)I

    move-result v7

    const/4 v8, -0x5

    if-eq v7, v8, :cond_15

    const/4 v9, -0x4

    if-eq v7, v9, :cond_a

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzcW()Z

    move-result v4

    if-eqz v4, :cond_16

    .line 36
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v4

    iget-wide v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v6, v4, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    goto/16 :goto_7

    .line 38
    :cond_a
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzij;->zzb()Z

    move-result v7

    if-eqz v7, :cond_b

    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    .line 35
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v4

    iget-wide v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v6, v4, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    goto/16 :goto_7

    :cond_b
    iget-wide v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iget-wide v11, v6, Lcom/google/android/gms/internal/ads/zzio;->zze:J

    .line 19
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    iput-wide v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzcW()Z

    move-result v7

    if-nez v7, :cond_c

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzij;->zzd()Z

    move-result v7

    if-eqz v7, :cond_d

    .line 20
    :cond_c
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v7

    iget-wide v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v9, v7, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    :cond_d
    iget-boolean v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z
    :try_end_6
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_6 .. :try_end_6} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_9

    const-string v9, "audio/opus"

    if-eqz v7, :cond_10

    :try_start_7
    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v7, :cond_f

    .line 21
    move-object v10, v7

    check-cast v10, Lcom/google/android/gms/internal/ads/zzv;

    iput-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    .line 22
    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    .line 23
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    .line 24
    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    .line 25
    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v7}, Lcom/google/android/gms/internal/ads/zzagf;->zze([B)I

    move-result v7

    iget-object v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    .line 26
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v10

    invoke-virtual {v10, v7}, Lcom/google/android/gms/internal/ads/zzt;->zzI(I)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v7

    iput-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    :cond_e
    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    .line 27
    invoke-virtual {v1, v7, v2}, Lcom/google/android/gms/internal/ads/zzvc;->zzap(Lcom/google/android/gms/internal/ads/zzv;Landroid/media/MediaFormat;)V

    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z

    goto :goto_5

    .line 40
    :cond_f
    throw v2

    .line 28
    :cond_10
    :goto_5
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzio;->zzl()V

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v7, :cond_12

    iget-object v7, v7, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    .line 29
    invoke-static {v7, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzij;->zze()Z

    move-result v7

    if-eqz v7, :cond_11

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    iput-object v7, v6, Lcom/google/android/gms/internal/ads/zzio;->zza:Lcom/google/android/gms/internal/ads/zzv;

    .line 30
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzvc;->zzav(Lcom/google/android/gms/internal/ads/zzio;)V

    :cond_11
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzH()J

    move-result-wide v9

    iget-wide v11, v6, Lcom/google/android/gms/internal/ads/zzio;->zze:J

    invoke-static {v9, v10, v11, v12}, Lcom/google/android/gms/internal/ads/zzagf;->zzf(JJ)Z

    move-result v7

    if-eqz v7, :cond_12

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzm:Lcom/google/android/gms/internal/ads/zztj;

    iget-object v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    .line 31
    iget-object v9, v9, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    invoke-virtual {v7, v6, v9}, Lcom/google/android/gms/internal/ads/zztj;->zza(Lcom/google/android/gms/internal/ads/zzio;Ljava/util/List;)V

    :cond_12
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzp()Z

    move-result v7

    if-nez v7, :cond_13

    goto :goto_6

    .line 34
    :cond_13
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzH()J

    move-result-wide v9

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzn()J

    move-result-wide v11

    .line 32
    invoke-direct {v1, v9, v10, v11, v12}, Lcom/google/android/gms/internal/ads/zzvc;->zzbv(JJ)Z

    move-result v7

    iget-wide v11, v6, Lcom/google/android/gms/internal/ads/zzio;->zze:J

    .line 33
    invoke-direct {v1, v9, v10, v11, v12}, Lcom/google/android/gms/internal/ads/zzvc;->zzbv(JJ)Z

    move-result v9

    if-ne v7, v9, :cond_14

    .line 34
    :goto_6
    invoke-virtual {v0, v6}, Lcom/google/android/gms/internal/ads/zzuj;->zzq(Lcom/google/android/gms/internal/ads/zzio;)Z

    move-result v7

    if-nez v7, :cond_9

    :cond_14
    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzU:Z

    goto :goto_7

    .line 37
    :cond_15
    invoke-virtual {v1, v4}, Lcom/google/android/gms/internal/ads/zzvc;->zzao(Lcom/google/android/gms/internal/ads/zzlp;)Lcom/google/android/gms/internal/ads/zziv;

    .line 36
    :cond_16
    :goto_7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzp()Z

    move-result v4

    if-eqz v4, :cond_17

    .line 38
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzio;->zzl()V

    :cond_17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzuj;->zzp()Z

    move-result v0

    if-nez v0, :cond_19

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    if-nez v0, :cond_19

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzV:Z

    if-eqz v0, :cond_18

    goto :goto_9

    .line 41
    :cond_18
    :goto_8
    invoke-static {}, Landroid/os/Trace;->endSection()V

    move v15, v3

    move v10, v5

    goto/16 :goto_21

    :cond_19
    :goto_9
    move-object v6, v2

    move v5, v8

    goto/16 :goto_0

    :catch_1
    move-exception v0

    const/4 v3, 0x1

    goto :goto_a

    :catch_2
    move-exception v0

    :goto_a
    const/4 v5, 0x0

    goto/16 :goto_23

    :catch_3
    move-exception v0

    const/4 v5, 0x0

    goto/16 :goto_24

    :cond_1a
    move v8, v5

    move-object v2, v6

    const/4 v5, 0x0

    .line 37
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v0, :cond_5c

    .line 42
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v6

    const-string v0, "drainAndFeed"

    .line 43
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    move-wide v9, v6

    :goto_b
    iget-object v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v6, :cond_5b

    .line 44
    move-object v0, v6

    check-cast v0, Lcom/google/android/gms/internal/ads/zzus;

    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaC()Z

    move-result v0
    :try_end_7
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_7 .. :try_end_7} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_7} :catch_9

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v7, 0x4

    if-nez v0, :cond_31

    :try_start_8
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzk:Landroid/media/MediaCodec$BufferInfo;

    .line 45
    invoke-interface {v6, v0}, Lcom/google/android/gms/internal/ads/zzus;->zzf(Landroid/media/MediaCodec$BufferInfo;)I

    move-result v13
    :try_end_8
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_8 .. :try_end_8} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_6

    if-gez v13, :cond_2a

    const/4 v0, -0x2

    if-ne v13, v0, :cond_26

    :try_start_9
    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzac:Z

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v0, :cond_25

    .line 56
    move-object v6, v0

    check-cast v6, Lcom/google/android/gms/internal/ads/zzus;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzus;->zzg()Landroid/media/MediaFormat;

    move-result-object v0

    iget v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzF:I

    if-eqz v6, :cond_1b

    const-string v6, "width"

    .line 57
    invoke-virtual {v0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    const/16 v11, 0x20

    if-ne v6, v11, :cond_1b

    const-string v6, "height"

    .line 58
    invoke-virtual {v0, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v6

    if-ne v6, v11, :cond_1b

    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzJ:Z

    goto/16 :goto_e

    .line 119
    :cond_1b
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1d

    if-lt v6, v11, :cond_24

    iget-object v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzap:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 59
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzgvw;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1c

    goto/16 :goto_d

    :cond_1c
    iget-object v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzap:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 60
    sget-object v11, Lcom/google/android/gms/internal/ads/zzis;->zza:Lcom/google/android/gms/internal/ads/zzis;

    new-instance v11, Lcom/google/android/gms/internal/ads/zzir;

    .line 61
    invoke-direct {v11}, Lcom/google/android/gms/internal/ads/zzir;-><init>()V

    .line 62
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1d
    :goto_c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_23

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 63
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1d

    .line 64
    invoke-static {v0, v12}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/MediaFormat;Ljava/lang/String;)I

    move-result v13

    if-eq v13, v3, :cond_22

    if-eq v13, v4, :cond_21

    const/4 v14, 0x3

    if-eq v13, v14, :cond_20

    if-eq v13, v7, :cond_1f

    const/4 v14, 0x5

    if-eq v13, v14, :cond_1e

    goto :goto_c

    .line 65
    :cond_1e
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getByteBuffer(Ljava/lang/String;)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lcom/google/android/gms/internal/ads/zzir;->zze(Ljava/lang/String;Ljava/nio/ByteBuffer;)Lcom/google/android/gms/internal/ads/zzir;

    goto :goto_c

    .line 66
    :cond_1f
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v12, v13}, Lcom/google/android/gms/internal/ads/zzir;->zzd(Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/ads/zzir;

    goto :goto_c

    .line 67
    :cond_20
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getFloat(Ljava/lang/String;)F

    move-result v13

    invoke-virtual {v11, v12, v13}, Lcom/google/android/gms/internal/ads/zzir;->zzc(Ljava/lang/String;F)Lcom/google/android/gms/internal/ads/zzir;

    goto :goto_c

    .line 68
    :cond_21
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    invoke-virtual {v11, v12, v13, v14}, Lcom/google/android/gms/internal/ads/zzir;->zzb(Ljava/lang/String;J)Lcom/google/android/gms/internal/ads/zzir;

    goto :goto_c

    .line 69
    :cond_22
    invoke-virtual {v0, v12}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v11, v12, v13}, Lcom/google/android/gms/internal/ads/zzir;->zza(Ljava/lang/String;I)Lcom/google/android/gms/internal/ads/zzir;

    goto :goto_c

    .line 60
    :cond_23
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzir;->zzg()Lcom/google/android/gms/internal/ads/zzis;

    move-result-object v6

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzao:Lcom/google/android/gms/internal/ads/zzis;

    .line 70
    invoke-virtual {v6, v7}, Lcom/google/android/gms/internal/ads/zzis;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_24

    iput-object v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzao:Lcom/google/android/gms/internal/ads/zzis;

    .line 71
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzvc;->zzat(Lcom/google/android/gms/internal/ads/zzis;)V

    .line 59
    :cond_24
    :goto_d
    iput-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzz:Landroid/media/MediaFormat;

    iput-boolean v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzA:Z

    :goto_e
    move-object/from16 v18, v2

    goto :goto_10

    .line 84
    :cond_25
    throw v2

    .line 71
    :cond_26
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzK:Z

    if-eqz v0, :cond_28

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    if-nez v0, :cond_27

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    if-ne v0, v4, :cond_28

    .line 85
    :cond_27
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V

    :cond_28
    iget-wide v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzL:J

    cmp-long v0, v6, v11

    if-eqz v0, :cond_29

    const-wide/16 v11, 0x64

    add-long/2addr v6, v11

    .line 86
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zza()J

    move-result-wide v11

    cmp-long v0, v6, v11

    if-gez v0, :cond_29

    .line 87
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V
    :try_end_9
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_9 .. :try_end_9} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_9} :catch_9

    :cond_29
    move-object/from16 v18, v2

    :goto_f
    move-wide v13, v9

    goto/16 :goto_19

    .line 46
    :cond_2a
    :try_start_a
    iget-wide v14, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-object/from16 v18, v2

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    sub-long/2addr v14, v2

    iput-wide v14, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzJ:Z

    if-eqz v2, :cond_2b

    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzJ:Z

    .line 55
    invoke-interface {v6, v13, v5}, Lcom/google/android/gms/internal/ads/zzus;->zzc(IZ)V

    :goto_10
    move-wide v13, v9

    goto/16 :goto_17

    .line 47
    :cond_2b
    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-nez v2, :cond_2c

    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v2, v7

    if-eqz v2, :cond_2c

    .line 82
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V

    goto :goto_f

    :cond_2c
    iput v13, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    .line 48
    invoke-interface {v6, v13}, Lcom/google/android/gms/internal/ads/zzus;->zzj(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzQ:Ljava/nio/ByteBuffer;

    if-eqz v2, :cond_2d

    .line 49
    iget v3, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzQ:Ljava/nio/ByteBuffer;

    .line 50
    iget v3, v0, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v13, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v3, v13

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 51
    :cond_2d
    iget-wide v2, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 52
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zze:Lcom/google/android/gms/internal/ads/zzfg;

    invoke-virtual {v0, v2, v3}, Lcom/google/android/gms/internal/ads/zzfg;->zze(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzv;

    if-nez v0, :cond_2e

    iget-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaj:Z

    if-eqz v2, :cond_2e

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzz:Landroid/media/MediaFormat;

    if-eqz v2, :cond_2e

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 53
    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zze:Lcom/google/android/gms/internal/ads/zzfg;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfg;->zzd()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzv;

    :cond_2e
    if-eqz v0, :cond_2f

    iput-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    goto :goto_11

    .line 88
    :cond_2f
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzA:Z

    if-eqz v0, :cond_32

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v0, :cond_32

    .line 53
    :goto_11
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v0, :cond_30

    .line 54
    move-object v2, v0

    check-cast v2, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzz:Landroid/media/MediaFormat;

    invoke-virtual {v1, v0, v2}, Lcom/google/android/gms/internal/ads/zzvc;->zzap(Lcom/google/android/gms/internal/ads/zzv;Landroid/media/MediaFormat;)V

    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzA:Z

    iput-boolean v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaj:Z

    goto :goto_12

    .line 83
    :cond_30
    throw v18

    :cond_31
    move-object/from16 v18, v2

    .line 54
    :cond_32
    :goto_12
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    if-nez v0, :cond_34

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzk:Landroid/media/MediaCodec$BufferInfo;

    .line 72
    iget-wide v2, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzH()J

    move-result-wide v13

    cmp-long v0, v2, v13

    if-gez v0, :cond_33

    goto :goto_13

    :cond_33
    move v2, v5

    goto :goto_14

    :cond_34
    :goto_13
    const/4 v2, 0x1

    :goto_14
    iput-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzR:Z

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 73
    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    cmp-long v0, v2, v11

    if-eqz v0, :cond_35

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzk:Landroid/media/MediaCodec$BufferInfo;

    iget-wide v11, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v0, v2, v11

    if-gtz v0, :cond_35

    const/4 v2, 0x1

    goto :goto_15

    :cond_35
    move v2, v5

    :goto_15
    iput-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzS:Z

    move v0, v7

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzQ:Ljava/nio/ByteBuffer;

    move/from16 v17, v8

    iget v8, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzP:I

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzk:Landroid/media/MediaCodec$BufferInfo;

    move-wide v10, v9

    .line 74
    iget v9, v2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    move-wide v13, v10

    iget-wide v11, v2, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-wide v14, v13

    iget-boolean v13, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzR:Z

    move-wide v15, v14

    iget-boolean v14, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzS:Z

    move-wide/from16 v20, v15

    iget-object v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzp:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v15, :cond_5a

    .line 75
    move-object v3, v15

    check-cast v3, Lcom/google/android/gms/internal/ads/zzv;
    :try_end_a
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_a .. :try_end_a} :catch_a
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_6

    const/4 v10, 0x1

    move-wide/from16 v4, p3

    move/from16 v16, v0

    move-object v0, v2

    move-wide/from16 v22, v20

    move-wide/from16 v2, p1

    .line 76
    :try_start_b
    invoke-virtual/range {v1 .. v15}, Lcom/google/android/gms/internal/ads/zzvc;->zzas(JJLcom/google/android/gms/internal/ads/zzus;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/gms/internal/ads/zzv;)Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 77
    iget-wide v2, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaZ(J)V

    .line 78
    iget v0, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_36

    const/4 v2, 0x1

    goto :goto_16

    :cond_36
    const/4 v2, 0x0

    :goto_16
    if-nez v2, :cond_37

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzab:Z

    if-eqz v0, :cond_37

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzS:Z

    if-eqz v0, :cond_37

    .line 79
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zza()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzL:J

    .line 80
    :cond_37
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbn()V

    if-eqz v2, :cond_38

    .line 88
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V

    goto :goto_18

    :cond_38
    move-wide/from16 v13, v22

    .line 81
    :goto_17
    invoke-direct {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zzvc;->zzaB(J)Z

    move-result v0

    if-nez v0, :cond_39

    goto :goto_19

    :cond_39
    move-wide v9, v13

    move-object/from16 v2, v18

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v8, -0x5

    goto/16 :goto_b

    :cond_3a
    :goto_18
    move-wide/from16 v13, v22

    :goto_19
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v2, :cond_58

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    const/4 v9, 0x2

    if-eq v0, v9, :cond_58

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    if-eqz v0, :cond_3b

    goto/16 :goto_1f

    .line 89
    :cond_3b
    move-object v0, v2

    check-cast v0, Lcom/google/android/gms/internal/ads/zzus;

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    if-gez v0, :cond_3c

    .line 90
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zzus;->zze()I

    move-result v0

    iput v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    if-ltz v0, :cond_58

    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    .line 91
    invoke-interface {v2, v0}, Lcom/google/android/gms/internal/ads/zzus;->zzh(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, v3, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    .line 92
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    :cond_3c
    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I
    :try_end_b
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_b .. :try_end_b} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_b} :catch_0

    const/4 v15, 0x1

    if-ne v0, v15, :cond_3e

    :try_start_c
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzK:Z

    if-nez v0, :cond_3d

    iput-boolean v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzab:Z

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 126
    invoke-interface/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzus;->zza(IIIJI)V

    .line 127
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbm()V

    :cond_3d
    iput v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    const/4 v10, 0x0

    goto/16 :goto_20

    :cond_3e
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzI:Z
    :try_end_c
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_c .. :try_end_c} :catch_c
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_c} :catch_5

    if-eqz v0, :cond_40

    const/4 v10, 0x0

    :try_start_d
    iput-boolean v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzI:Z

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_3f

    .line 93
    move-object v3, v0

    check-cast v3, Ljava/nio/ByteBuffer;

    sget-object v3, Lcom/google/android/gms/internal/ads/zzvc;->zzb:[B

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x26

    .line 94
    invoke-interface/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzus;->zza(IIIJI)V

    .line 95
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbm()V

    iput-boolean v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    goto/16 :goto_1e

    .line 128
    :cond_3f
    throw v18

    :cond_40
    const/4 v10, 0x0

    .line 125
    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    if-ne v0, v15, :cond_44

    move v0, v10

    :goto_1a
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v3, :cond_43

    .line 96
    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_42

    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    .line 97
    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    iget-object v4, v4, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    if-eqz v4, :cond_41

    .line 98
    move-object v5, v4

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 129
    :cond_41
    throw v18

    .line 98
    :cond_42
    iput v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    goto :goto_1b

    .line 130
    :cond_43
    throw v18

    .line 98
    :cond_44
    :goto_1b
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_57

    .line 99
    move-object v3, v0

    check-cast v3, Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 100
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzI()Lcom/google/android/gms/internal/ads/zzlp;

    move-result-object v3
    :try_end_d
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_d .. :try_end_d} :catch_8
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_d} :catch_7

    :try_start_e
    new-instance v4, Lcom/google/android/gms/internal/ads/zzuz;

    invoke-direct {v4, v1, v3}, Lcom/google/android/gms/internal/ads/zzuz;-><init>(Lcom/google/android/gms/internal/ads/zzvc;Lcom/google/android/gms/internal/ads/zzlp;)V

    .line 101
    invoke-interface {v2, v4}, Lcom/google/android/gms/internal/ads/zzus;->zzi(Ljava/lang/Runnable;)V
    :try_end_e
    .catch Lcom/google/android/gms/internal/ads/zzin; {:try_start_e .. :try_end_e} :catch_4
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_e .. :try_end_e} :catch_8
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_e} :catch_7

    :try_start_f
    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzn:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 105
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    const/4 v5, -0x3

    if-ne v4, v5, :cond_45

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzcW()Z

    move-result v0

    if-eqz v0, :cond_59

    .line 131
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v0

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v2, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    goto/16 :goto_20

    :cond_45
    const/4 v11, -0x5

    if-ne v4, v11, :cond_47

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    if-ne v0, v9, :cond_46

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    .line 106
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    iput v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    .line 107
    :cond_46
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzao(Lcom/google/android/gms/internal/ads/zzlp;)Lcom/google/android/gms/internal/ads/zziv;

    goto/16 :goto_1e

    :cond_47
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zzb()Z

    move-result v4

    if-eqz v4, :cond_4a

    .line 132
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v0

    iget-wide v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v4, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    if-ne v0, v9, :cond_48

    .line 133
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    iput v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    :cond_48
    iput-boolean v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzae:Z

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    if-nez v0, :cond_49

    .line 134
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbr()V

    goto/16 :goto_20

    :cond_49
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzK:Z

    if-nez v0, :cond_59

    iput-boolean v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzab:Z

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 135
    invoke-interface/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzus;->zza(IIIJI)V

    .line 136
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbm()V

    goto/16 :goto_20

    :cond_4a
    iget-boolean v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    if-nez v4, :cond_4b

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zzc()Z

    move-result v4

    if-nez v4, :cond_4b

    .line 124
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zza()V

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    if-ne v0, v9, :cond_56

    iput v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    goto/16 :goto_1e

    :cond_4b
    iget-wide v4, v3, Lcom/google/android/gms/internal/ads/zzio;->zze:J

    .line 108
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaX(Lcom/google/android/gms/internal/ads/zzio;)Z

    move-result v6

    if-nez v6, :cond_56

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzio;->zzk()Z

    move-result v6

    if-eqz v6, :cond_4c

    iget-object v7, v3, Lcom/google/android/gms/internal/ads/zzio;->zzb:Lcom/google/android/gms/internal/ads/zzil;

    .line 109
    invoke-virtual {v7, v0}, Lcom/google/android/gms/internal/ads/zzil;->zzc(I)V

    :cond_4c
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z

    if-eqz v0, :cond_4e

    .line 110
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v0

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zze:Lcom/google/android/gms/internal/ads/zzfg;

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v7, :cond_4d

    move-object v8, v7

    check-cast v8, Lcom/google/android/gms/internal/ads/zzv;

    invoke-virtual {v0, v4, v5, v7}, Lcom/google/android/gms/internal/ads/zzfg;->zza(JLjava/lang/Object;)V

    iput-boolean v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z

    goto :goto_1c

    .line 137
    :cond_4d
    throw v18

    .line 110
    :cond_4e
    :goto_1c
    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    .line 111
    invoke-static {v7, v8, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    iput-wide v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzcW()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zzd()Z

    move-result v0

    if-eqz v0, :cond_50

    .line 112
    :cond_4f
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbt()Lcom/google/android/gms/internal/ads/zzvb;

    move-result-object v0

    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-wide v7, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    .line 113
    :cond_50
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzio;->zzl()V

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzij;->zze()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 114
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzav(Lcom/google/android/gms/internal/ads/zzio;)V

    :cond_51
    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    if-eqz v0, :cond_53

    iget-wide v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    cmp-long v0, v4, v7

    if-gtz v0, :cond_52

    iget-wide v11, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    sub-long/2addr v7, v4

    const-wide/16 v19, 0x1

    add-long v7, v7, v19

    add-long/2addr v11, v7

    iput-wide v11, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    :cond_52
    iput-wide v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    iput-boolean v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    .line 115
    :cond_53
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaV(Lcom/google/android/gms/internal/ads/zzio;)V

    .line 116
    invoke-virtual {v1, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaW(Lcom/google/android/gms/internal/ads/zzio;)I

    move-result v8

    iget-wide v11, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    add-long/2addr v4, v11

    if-eqz v6, :cond_54

    .line 120
    move-object v0, v2

    check-cast v0, Lcom/google/android/gms/internal/ads/zzus;

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    move-wide v6, v4

    iget-object v5, v3, Lcom/google/android/gms/internal/ads/zzio;->zzb:Lcom/google/android/gms/internal/ads/zzil;

    const/4 v4, 0x0

    move v3, v0

    .line 121
    invoke-interface/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzus;->zzb(IILcom/google/android/gms/internal/ads/zzil;JI)V

    goto :goto_1d

    :cond_54
    move-wide v6, v4

    .line 117
    move-object v0, v2

    check-cast v0, Lcom/google/android/gms/internal/ads/zzus;

    iget v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzO:I

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zzio;->zzc:Ljava/nio/ByteBuffer;

    if-eqz v3, :cond_55

    .line 118
    move-object v4, v3

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    const/4 v4, 0x0

    move v3, v0

    .line 119
    invoke-interface/range {v2 .. v8}, Lcom/google/android/gms/internal/ads/zzus;->zza(IIIJI)V

    .line 122
    :goto_1d
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzbm()V

    iput-boolean v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    iput v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    .line 123
    iget v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zzc:I

    add-int/2addr v2, v15

    iput v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zzc:I

    goto :goto_1e

    .line 138
    :cond_55
    throw v18

    :catch_4
    move-exception v0

    .line 102
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzan(Ljava/lang/Exception;)V

    .line 103
    invoke-direct {v1, v10}, Lcom/google/android/gms/internal/ads/zzvc;->zzaA(I)Z

    .line 104
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzay()V

    .line 125
    :cond_56
    :goto_1e
    invoke-direct {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zzvc;->zzaB(J)Z

    move-result v0

    if-eqz v0, :cond_59

    goto/16 :goto_19

    .line 140
    :cond_57
    throw v18

    :catch_5
    move-exception v0

    goto :goto_25

    :cond_58
    :goto_1f
    const/4 v10, 0x0

    const/4 v15, 0x1

    .line 139
    :cond_59
    :goto_20
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_21

    :cond_5a
    move v10, v5

    const/4 v15, 0x1

    .line 141
    throw v18

    :catch_6
    move-exception v0

    move v10, v5

    goto/16 :goto_1

    :cond_5b
    move-object/from16 v18, v2

    move v15, v3

    move v10, v5

    .line 142
    throw v18

    :cond_5c
    move v15, v3

    move v10, v5

    .line 88
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    .line 143
    iget v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zzd:I

    invoke-virtual/range {p0 .. p2}, Lcom/google/android/gms/internal/ads/zziq;->zzR(J)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zzd:I

    .line 144
    invoke-direct {v1, v15}, Lcom/google/android/gms/internal/ads/zzvc;->zzaA(I)Z

    .line 41
    :goto_21
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    .line 145
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziu;->zza()V
    :try_end_f
    .catch Landroid/media/MediaCodec$CryptoException; {:try_start_f .. :try_end_f} :catch_8
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_f} :catch_7

    :goto_22
    return-void

    :catch_7
    move-exception v0

    goto :goto_26

    :catch_8
    move-exception v0

    goto :goto_2a

    :catch_9
    move-exception v0

    :goto_23
    move v15, v3

    move v10, v5

    goto :goto_26

    :catch_a
    move-exception v0

    :goto_24
    move v10, v5

    goto :goto_2a

    :catch_b
    move-exception v0

    move v15, v3

    :goto_25
    const/4 v10, 0x0

    .line 146
    :goto_26
    instance-of v2, v0, Landroid/media/MediaCodec$CodecException;

    if-eqz v2, :cond_5d

    goto :goto_27

    .line 147
    :cond_5d
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    .line 148
    array-length v4, v3

    if-lez v4, :cond_61

    aget-object v3, v3, v10

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.media.MediaCodec"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_61

    .line 149
    :goto_27
    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzan(Ljava/lang/Exception;)V

    if-eqz v2, :cond_5e

    .line 150
    move-object v2, v0

    check-cast v2, Landroid/media/MediaCodec$CodecException;

    .line 151
    invoke-virtual {v2}, Landroid/media/MediaCodec$CodecException;->isRecoverable()Z

    move-result v2

    if-eqz v2, :cond_5e

    move v2, v15

    goto :goto_28

    :cond_5e
    move v2, v10

    :goto_28
    if-eqz v2, :cond_5f

    .line 152
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaM()V

    :cond_5f
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    .line 153
    invoke-virtual {v1, v0, v3}, Lcom/google/android/gms/internal/ads/zzvc;->zzaT(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzuv;)Lcom/google/android/gms/internal/ads/zzuu;

    move-result-object v0

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzuu;->zza:I

    const/16 v4, 0x44d

    if-ne v3, v4, :cond_60

    const/16 v3, 0xfa6

    goto :goto_29

    :cond_60
    const/16 v3, 0xfa3

    :goto_29
    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    .line 154
    invoke-virtual {v1, v0, v4, v2, v3}, Lcom/google/android/gms/internal/ads/zziq;->zzP(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzv;ZI)Lcom/google/android/gms/internal/ads/zzjd;

    move-result-object v0

    throw v0

    .line 155
    :cond_61
    throw v0

    :catch_c
    move-exception v0

    const/4 v10, 0x0

    .line 144
    :goto_2a
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    .line 156
    invoke-virtual {v0}, Landroid/media/MediaCodec$CryptoException;->getErrorCode()I

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzfk;->zzE(I)I

    move-result v3

    .line 157
    invoke-virtual {v1, v0, v2, v10, v3}, Lcom/google/android/gms/internal/ads/zziq;->zzP(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzv;ZI)Lcom/google/android/gms/internal/ads/zzjd;

    move-result-object v0

    .line 158
    throw v0
.end method

.method public final zzaD()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzak:Z

    return-void
.end method

.method protected final zzaE()V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 1
    const-string v8, "MediaCodecRenderer"

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-nez v0, :cond_1c

    iget-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    if-nez v0, :cond_1c

    iget-object v9, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    if-nez v9, :cond_0

    goto/16 :goto_10

    :cond_0
    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzvc;->zzaF(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v0

    const/4 v10, 0x1

    if-eqz v0, :cond_2

    .line 2
    invoke-direct {v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzaq()V

    iget-object v0, v9, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const-string v2, "audio/mp4a-latm"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "audio/mpeg"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "audio/opus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzj:Lcom/google/android/gms/internal/ads/zzuj;

    .line 3
    invoke-virtual {v0, v10}, Lcom/google/android/gms/internal/ads/zzuj;->zzm(I)V

    goto :goto_0

    :cond_1
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzj:Lcom/google/android/gms/internal/ads/zzuj;

    const/16 v2, 0x20

    .line 4
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzuj;->zzm(I)V

    .line 3
    :goto_0
    iput-boolean v10, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    return-void

    .line 4
    :cond_2
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    iput-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    if-eqz v0, :cond_3

    .line 5
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzgsj;->zzi(Z)V

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    .line 6
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zztp;->zza()Lcom/google/android/gms/internal/ads/zzto;

    :cond_3
    const/4 v11, 0x0

    :try_start_0
    const-string v12, "Failed to initialize decoder: "

    iget-object v13, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    const/4 v14, 0x0

    if-eqz v13, :cond_1b

    .line 7
    move-object v0, v13

    check-cast v0, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;
    :try_end_0
    .catch Lcom/google/android/gms/internal/ads/zzuy; {:try_start_0 .. :try_end_0} :catch_6

    if-nez v0, :cond_5

    :try_start_1
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zze:Lcom/google/android/gms/internal/ads/zzve;

    .line 8
    invoke-virtual {v1, v0, v13, v11}, Lcom/google/android/gms/internal/ads/zzvc;->zzaf(Lcom/google/android/gms/internal/ads/zzve;Lcom/google/android/gms/internal/ads/zzv;Z)Ljava/util/List;

    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    new-instance v2, Ljava/util/ArrayDeque;

    .line 10
    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    .line 11
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    .line 12
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzuv;

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    :cond_4
    iput-object v14, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzD:Lcom/google/android/gms/internal/ads/zzuy;
    :try_end_1
    .catch Lcom/google/android/gms/internal/ads/zzvg; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/google/android/gms/internal/ads/zzuy; {:try_start_1 .. :try_end_1} :catch_6

    goto :goto_1

    :catch_0
    move-exception v0

    .line 64
    :try_start_2
    new-instance v2, Lcom/google/android/gms/internal/ads/zzuy;

    const v3, -0xc34e

    .line 13
    invoke-direct {v2, v13, v0, v11, v3}, Lcom/google/android/gms/internal/ads/zzuy;-><init>(Lcom/google/android/gms/internal/ads/zzv;Ljava/lang/Throwable;ZI)V

    throw v2

    .line 12
    :cond_5
    :goto_1
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    .line 14
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 15
    iget-object v15, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    if-eqz v15, :cond_19

    .line 16
    move-object v0, v15

    check-cast v0, Ljava/util/ArrayDeque;

    :goto_2
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-nez v0, :cond_18

    .line 17
    invoke-virtual {v15}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/google/android/gms/internal/ads/zzuv;

    if-eqz v2, :cond_17

    move-object v0, v2

    check-cast v0, Lcom/google/android/gms/internal/ads/zzuv;

    .line 18
    invoke-virtual {v1, v13}, Lcom/google/android/gms/internal/ads/zzvc;->zzaU(Lcom/google/android/gms/internal/ads/zzv;)Z

    .line 19
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzvc;->zzaG(Lcom/google/android/gms/internal/ads/zzuv;)Z

    move-result v0
    :try_end_2
    .catch Lcom/google/android/gms/internal/ads/zzuy; {:try_start_2 .. :try_end_2} :catch_6

    if-eqz v0, :cond_1c

    :try_start_3
    const-string v0, "createCodec:"

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    if-eqz v3, :cond_14

    .line 20
    move-object v4, v3

    check-cast v4, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    iget v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzw:F

    .line 21
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzJ()[Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v6

    invoke-virtual {v1, v5, v3, v6}, Lcom/google/android/gms/internal/ads/zzvc;->zzak(FLcom/google/android/gms/internal/ads/zzv;[Lcom/google/android/gms/internal/ads/zzv;)F

    move-result v5

    iget v6, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzf:F

    cmpg-float v6, v5, v6

    if-gtz v6, :cond_6

    const/high16 v5, -0x40800000    # -1.0f

    .line 22
    :cond_6
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v6

    invoke-interface {v6}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5

    move/from16 v16, v10

    .line 23
    :try_start_4
    invoke-virtual {v1, v2, v3, v14, v5}, Lcom/google/android/gms/internal/ads/zzvc;->zzah(Lcom/google/android/gms/internal/ads/zzuv;Lcom/google/android/gms/internal/ads/zzv;Landroid/media/MediaCrypto;F)Lcom/google/android/gms/internal/ads/zzup;

    move-result-object v10

    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x1f

    if-lt v11, v14, :cond_7

    .line 24
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzL()Lcom/google/android/gms/internal/ads/zzpy;

    move-result-object v11

    .line 25
    invoke-virtual {v11}, Lcom/google/android/gms/internal/ads/zzpy;->zza()Landroid/media/metrics/LogSessionId;

    move-result-object v11

    .line 26
    invoke-static {}, Landroidx/media3/exoplayer/drm/FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0;->m()Landroid/media/metrics/LogSessionId;

    move-result-object v14

    invoke-static {v11, v14}, Landroidx/media3/exoplayer/drm/FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/metrics/LogSessionId;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    iget-object v14, v10, Lcom/google/android/gms/internal/ads/zzup;->zzb:Landroid/media/MediaFormat;

    move-wide/from16 v18, v6

    const-string v6, "log-session-id"

    .line 27
    invoke-static {v11}, Landroidx/media3/exoplayer/drm/FrameworkMediaDrm$$ExternalSyntheticApiModelOutline0;->m(Landroid/media/metrics/LogSessionId;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v6, v7}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :cond_7
    move-wide/from16 v18, v6

    :goto_3
    :try_start_5
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0xc

    new-instance v7, Ljava/lang/StringBuilder;

    .line 28
    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 29
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzd:Lcom/google/android/gms/internal/ads/zzuq;

    .line 30
    invoke-interface {v0, v10}, Lcom/google/android/gms/internal/ads/zzuq;->zzc(Lcom/google/android/gms/internal/ads/zzup;)Lcom/google/android/gms/internal/ads/zzus;

    move-result-object v0

    iput-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    new-instance v6, Lcom/google/android/gms/internal/ads/zzva;

    const/4 v7, 0x0

    .line 31
    invoke-direct {v6, v1, v7}, Lcom/google/android/gms/internal/ads/zzva;-><init>(Lcom/google/android/gms/internal/ads/zzvc;[B)V

    .line 32
    invoke-interface {v0, v6}, Lcom/google/android/gms/internal/ads/zzus;->zzm(Lcom/google/android/gms/internal/ads/zzur;)Z

    move-result v0

    iput-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzM:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 33
    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 35
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v6

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzc:Landroid/content/Context;

    .line 36
    invoke-virtual {v2, v0, v3}, Lcom/google/android/gms/internal/ads/zzuv;->zzc(Landroid/content/Context;Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "Format exceeds selected codec\'s capabilities [%s, %s]"

    .line 37
    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzv;->zze(Lcom/google/android/gms/internal/ads/zzv;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v11, v4}, [Ljava/lang/Object;

    move-result-object v11

    .line 38
    sget-object v14, Lcom/google/android/gms/internal/ads/zzfk;->zza:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 39
    invoke-static {v14, v0, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-static {v8, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    iput v5, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzB:F

    iput-object v3, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x19

    const/4 v5, 0x2

    if-gt v0, v3, :cond_a

    const-string v0, "OMX.Exynos.avc.dec.secure"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v11, "SM-T585"

    .line 41
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v11, "SM-A510"

    .line 42
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v11, "SM-A520"

    .line 43
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v11, "SM-J700"

    .line 44
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    :cond_9
    move v0, v5

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    :goto_4
    iput v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzF:I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1d

    if-ne v0, v11, :cond_b

    const-string v0, "c2.android.aac.decoder"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    move/from16 v0, v16

    goto :goto_5

    :cond_b
    const/4 v0, 0x0

    :goto_5
    iput-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzG:Z

    const/4 v14, 0x0

    iput-boolean v14, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzH:Z

    iget-object v0, v2, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v14, v3, :cond_d

    const-string v3, "OMX.rk.video_decoder.avc"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    goto :goto_7

    :cond_c
    :goto_6
    move/from16 v0, v16

    goto :goto_8

    :cond_d
    :goto_7
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v3, v11, :cond_e

    const-string v3, "OMX.broadcom.video_decoder.tunnel"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "OMX.broadcom.video_decoder.tunnel.secure"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "OMX.bcm.vdec.avc.tunnel"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "OMX.bcm.vdec.avc.tunnel.secure"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "OMX.bcm.vdec.hevc.tunnel"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string v3, "OMX.bcm.vdec.hevc.tunnel.secure"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    :cond_e
    const-string v0, "Amazon"

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "AFTS"

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, v2, Lcom/google/android/gms/internal/ads/zzuv;->zzf:Z

    if-eqz v0, :cond_f

    goto :goto_6

    :cond_f
    const/4 v0, 0x0

    :goto_8
    iput-boolean v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzK:Z

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v0, :cond_13

    .line 45
    check-cast v0, Lcom/google/android/gms/internal/ads/zzus;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zze()I

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    if-ne v0, v5, :cond_10

    .line 46
    :try_start_7
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v20
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    const-wide/16 v22, 0x3e8

    move-object v5, v2

    add-long v2, v20, v22

    :try_start_8
    iput-wide v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzN:J

    goto :goto_9

    :catch_1
    move-exception v0

    move-object v5, v2

    goto :goto_b

    :cond_10
    move-object v5, v2

    :goto_9
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    .line 47
    iget v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zza:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lcom/google/android/gms/internal/ads/zziu;->zza:I

    sub-long v2, v6, v18

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x1f

    if-lt v0, v11, :cond_12

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzap:Lcom/google/android/gms/internal/ads/zzgvw;

    .line 48
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgvw;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v0, :cond_11

    .line 49
    move-object v11, v0

    check-cast v11, Lcom/google/android/gms/internal/ads/zzus;

    new-instance v11, Ljava/util/ArrayList;

    iget-object v14, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzap:Lcom/google/android/gms/internal/ads/zzgvw;

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 50
    invoke-interface {v0, v11}, Lcom/google/android/gms/internal/ads/zzus;->zzr(Ljava/util/List;)V

    goto :goto_a

    :cond_11
    const/16 v17, 0x0

    .line 51
    throw v17
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    :cond_12
    :goto_a
    move-wide/from16 v24, v2

    move-object v2, v4

    move-object v3, v10

    move-object v10, v5

    move-wide v4, v6

    move-wide/from16 v6, v24

    .line 52
    :try_start_9
    invoke-virtual/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzvc;->zzal(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzup;JJ)V

    goto :goto_f

    :catch_2
    move-exception v0

    :goto_b
    move-object v10, v5

    goto :goto_d

    :cond_13
    move-object v10, v2

    const/16 v17, 0x0

    .line 53
    throw v17

    :catchall_0
    move-exception v0

    move-object v10, v2

    .line 33
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 34
    throw v0

    :catch_3
    move-exception v0

    goto :goto_c

    :cond_14
    move/from16 v16, v10

    move-object/from16 v17, v14

    move-object v10, v2

    .line 54
    throw v17
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    :catch_4
    move-exception v0

    goto :goto_d

    :catch_5
    move-exception v0

    move/from16 v16, v10

    :goto_c
    move-object v10, v2

    .line 62
    :goto_d
    :try_start_a
    iget-object v2, v10, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    invoke-virtual {v12, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 55
    invoke-static {v8, v2, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 56
    invoke-virtual {v15}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzuy;

    const/4 v14, 0x0

    .line 57
    invoke-direct {v2, v13, v0, v14, v10}, Lcom/google/android/gms/internal/ads/zzuy;-><init>(Lcom/google/android/gms/internal/ads/zzv;Ljava/lang/Throwable;ZLcom/google/android/gms/internal/ads/zzuv;)V

    .line 58
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzvc;->zzan(Ljava/lang/Exception;)V

    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzD:Lcom/google/android/gms/internal/ads/zzuy;

    if-nez v0, :cond_15

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzD:Lcom/google/android/gms/internal/ads/zzuy;

    goto :goto_e

    .line 59
    :cond_15
    invoke-virtual {v0, v2}, Lcom/google/android/gms/internal/ads/zzuy;->zza(Lcom/google/android/gms/internal/ads/zzuy;)Lcom/google/android/gms/internal/ads/zzuy;

    move-result-object v0

    iput-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzD:Lcom/google/android/gms/internal/ads/zzuy;

    .line 60
    :goto_e
    invoke-virtual {v15}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    :goto_f
    move/from16 v10, v16

    const/4 v11, 0x0

    const/4 v14, 0x0

    goto/16 :goto_2

    :cond_16
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzD:Lcom/google/android/gms/internal/ads/zzuy;

    .line 61
    throw v0

    :cond_17
    move-object v7, v14

    .line 62
    throw v7

    :cond_18
    move-object v7, v14

    .line 52
    iput-object v7, v1, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    goto :goto_10

    :cond_19
    move-object v7, v14

    .line 63
    throw v7

    :cond_1a
    move-object v7, v14

    .line 14
    new-instance v0, Lcom/google/android/gms/internal/ads/zzuy;

    const v2, -0xc34f

    const/4 v14, 0x0

    .line 15
    invoke-direct {v0, v13, v7, v14, v2}, Lcom/google/android/gms/internal/ads/zzuy;-><init>(Lcom/google/android/gms/internal/ads/zzv;Ljava/lang/Throwable;ZI)V

    throw v0

    :cond_1b
    move-object/from16 v17, v14

    .line 64
    throw v17
    :try_end_a
    .catch Lcom/google/android/gms/internal/ads/zzuy; {:try_start_a .. :try_end_a} :catch_6

    :catch_6
    move-exception v0

    const/16 v2, 0xfa1

    const/4 v14, 0x0

    .line 65
    invoke-virtual {v1, v0, v9, v14, v2}, Lcom/google/android/gms/internal/ads/zziq;->zzP(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzv;ZI)Lcom/google/android/gms/internal/ads/zzjd;

    move-result-object v0

    .line 66
    throw v0

    :cond_1c
    :goto_10
    return-void
.end method

.method protected final zzaF(Lcom/google/android/gms/internal/ads/zzv;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzvc;->zzag(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected zzaG(Lcom/google/android/gms/internal/ads/zzuv;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected final zzaH()Z
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    return v0
.end method

.method protected final zzaI()Lcom/google/android/gms/internal/ads/zzus;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    return-object v0
.end method

.method protected final zzaJ()Lcom/google/android/gms/internal/ads/zzv;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    return-object v0
.end method

.method protected final zzaK()Landroid/media/MediaFormat;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzz:Landroid/media/MediaFormat;

    return-object v0
.end method

.method protected final zzaL()Lcom/google/android/gms/internal/ads/zzuv;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    return-object v0
.end method

.method protected final zzaM()V
    .locals 3

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zzus;->zzl()V

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    .line 2
    iget v2, v1, Lcom/google/android/gms/internal/ads/zziu;->zzb:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/google/android/gms/internal/ads/zziu;->zzb:I

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    if-eqz v1, :cond_0

    .line 3
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzuv;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/ads/zzvc;->zzam(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    :cond_1
    :goto_0
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzt:Landroid/media/MediaCrypto;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaS()V

    return-void

    :catchall_0
    move-exception v1

    .line 5
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzt:Landroid/media/MediaCrypto;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaS()V

    .line 6
    throw v1
.end method

.method protected final zzaN()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzax()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    :cond_0
    return v0
.end method

.method protected zzaO()Z
    .locals 4

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v0, v1, :cond_3

    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzG:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzac:Z

    if-eqz v1, :cond_3

    :cond_0
    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzH:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzab:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    :try_start_0
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbu()V
    :try_end_0
    .catch Lcom/google/android/gms/internal/ads/zzjd; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MediaCodecRenderer"

    const-string v3, "Failed to update the DRM session, releasing the codec instead."

    .line 2
    invoke-static {v1, v3, v0}, Lcom/google/android/gms/internal/ads/zzef;->zzd(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v2

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0

    :cond_3
    :goto_1
    return v2
.end method

.method protected zzaP()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected final zzaQ()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    return-wide v0
.end method

.method protected zzaR()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbm()V

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbn()V

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaz()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzN:J

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzab:Z

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzL:J

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzI:Z

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzJ:Z

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzR:Z

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzS:Z

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzW:Z

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    iput-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzal:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzam:J

    return-void
.end method

.method protected final zzaS()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaR()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzz:Landroid/media/MediaFormat;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzA:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzac:Z

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzB:F

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzF:I

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzG:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzH:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzK:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzM:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzW:Z

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    return-void
.end method

.method protected zzaT(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzuv;)Lcom/google/android/gms/internal/ads/zzuu;
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzuu;

    invoke-direct {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzuu;-><init>(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzuv;)V

    return-object v0
.end method

.method protected zzaU(Lcom/google/android/gms/internal/ads/zzv;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method protected zzaV(Lcom/google/android/gms/internal/ads/zzio;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    return-void
.end method

.method protected zzaW(Lcom/google/android/gms/internal/ads/zzio;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected zzaX(Lcom/google/android/gms/internal/ads/zzio;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected final zzaY()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzai:J

    return-wide v0
.end method

.method protected zzaZ(J)V
    .locals 3

    .line 1
    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzai:J

    :goto_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v1, v1, Lcom/google/android/gms/internal/ads/zzvb;->zzb:J

    cmp-long v1, p1, v1

    if-ltz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzvb;

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object v1, v0

    check-cast v1, Lcom/google/android/gms/internal/ads/zzvb;

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbs(Lcom/google/android/gms/internal/ads/zzvb;)V

    .line 4
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzar()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public zzaa()Z
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method public zzab()Z
    .locals 1

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaf:Z

    return v0
.end method

.method public final zzad(Lcom/google/android/gms/internal/ads/zzv;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zze:Lcom/google/android/gms/internal/ads/zzve;

    invoke-virtual {p0, v0, p1}, Lcom/google/android/gms/internal/ads/zzvc;->zzae(Lcom/google/android/gms/internal/ads/zzve;Lcom/google/android/gms/internal/ads/zzv;)I

    move-result p1
    :try_end_0
    .catch Lcom/google/android/gms/internal/ads/zzvg; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    const/16 v2, 0xfa2

    .line 2
    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/google/android/gms/internal/ads/zziq;->zzP(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzv;ZI)Lcom/google/android/gms/internal/ads/zzjd;

    move-result-object p1

    .line 3
    throw p1
.end method

.method protected abstract zzae(Lcom/google/android/gms/internal/ads/zzve;Lcom/google/android/gms/internal/ads/zzv;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzvg;
        }
    .end annotation
.end method

.method protected abstract zzaf(Lcom/google/android/gms/internal/ads/zzve;Lcom/google/android/gms/internal/ads/zzv;Z)Ljava/util/List;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzvg;
        }
    .end annotation
.end method

.method protected zzag(Lcom/google/android/gms/internal/ads/zzv;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected abstract zzah(Lcom/google/android/gms/internal/ads/zzuv;Lcom/google/android/gms/internal/ads/zzv;Landroid/media/MediaCrypto;F)Lcom/google/android/gms/internal/ads/zzup;
.end method

.method protected zzai(Lcom/google/android/gms/internal/ads/zzuv;Lcom/google/android/gms/internal/ads/zzv;Lcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zziv;
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzaj(JJZ)J
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/ads/zziq;->zzV(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method protected zzak(FLcom/google/android/gms/internal/ads/zzv;[Lcom/google/android/gms/internal/ads/zzv;)F
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzal(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzup;JJ)V
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzam(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzan(Ljava/lang/Exception;)V
    .locals 0

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzao(Lcom/google/android/gms/internal/ads/zzlp;)Lcom/google/android/gms/internal/ads/zziv;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzag:Z

    iget-object v1, p1, Lcom/google/android/gms/internal/ads/zzlp;->zzb:Lcom/google/android/gms/internal/ads/zzv;

    .line 24
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzv;->zzo:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_12

    .line 2
    const-string v4, "video/av01"

    .line 4
    invoke-static {v2, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    const-string v4, "video/x-vnd.on2.vp9"

    .line 5
    invoke-static {v2, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzv;->zzr:Ljava/util/List;

    .line 6
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzv;->zza()Lcom/google/android/gms/internal/ads/zzt;

    move-result-object v1

    .line 7
    invoke-virtual {v1, v5}, Lcom/google/android/gms/internal/ads/zzt;->zzq(Ljava/util/List;)Lcom/google/android/gms/internal/ads/zzt;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzt;->zzN()Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v1

    :cond_1
    move-object v9, v1

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzlp;->zza:Lcom/google/android/gms/internal/ads/zztp;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    iput-object v9, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzT:Z

    if-eqz p1, :cond_2

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzV:Z

    return-object v5

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-nez p1, :cond_3

    iput-object v5, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzC:Ljava/util/ArrayDeque;

    .line 8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaE()V

    return-object v5

    :cond_3
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzE:Lcom/google/android/gms/internal/ads/zzuv;

    .line 23
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzuv;

    iget-object v8, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    .line 22
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    move-object v2, v8

    check-cast v2, Lcom/google/android/gms/internal/ads/zzv;

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzq:Lcom/google/android/gms/internal/ads/zztp;

    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzr:Lcom/google/android/gms/internal/ads/zztp;

    if-ne v2, v4, :cond_11

    .line 11
    invoke-virtual {p0, v1, v8, v9}, Lcom/google/android/gms/internal/ads/zzvc;->zzai(Lcom/google/android/gms/internal/ads/zzuv;Lcom/google/android/gms/internal/ads/zzv;Lcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zziv;

    move-result-object v5

    iget v6, v5, Lcom/google/android/gms/internal/ads/zziv;->zzd:I

    const/4 v7, 0x3

    if-eqz v6, :cond_d

    const/16 v10, 0x10

    const/4 v11, 0x2

    if-eq v6, v0, :cond_9

    if-eq v6, v11, :cond_5

    .line 12
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zzvc;->zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 19
    :cond_4
    iput-object v9, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    if-eq v4, v2, :cond_e

    .line 13
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbp()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_3

    .line 14
    :cond_5
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zzvc;->zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v12

    if-nez v12, :cond_6

    goto :goto_1

    :cond_6
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzW:Z

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzX:I

    iget v10, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzF:I

    if-eq v10, v11, :cond_8

    if-ne v10, v0, :cond_7

    iget v10, v9, Lcom/google/android/gms/internal/ads/zzv;->zzv:I

    iget v12, v8, Lcom/google/android/gms/internal/ads/zzv;->zzv:I

    if-ne v10, v12, :cond_7

    iget v10, v9, Lcom/google/android/gms/internal/ads/zzv;->zzw:I

    iget v12, v8, Lcom/google/android/gms/internal/ads/zzv;->zzw:I

    if-ne v10, v12, :cond_7

    goto :goto_0

    :cond_7
    move v0, v3

    :cond_8
    :goto_0
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzI:Z

    iput-object v9, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    if-eq v4, v2, :cond_e

    .line 15
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbp()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_3

    .line 16
    :cond_9
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zzvc;->zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v12

    if-nez v12, :cond_a

    :goto_1
    move v11, v10

    goto :goto_3

    :cond_a
    iput-object v9, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    if-eq v4, v2, :cond_b

    .line 17
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbp()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_3

    :cond_b
    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzaa:Z

    if-eqz v2, :cond_e

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzY:I

    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzH:Z

    if-eqz v2, :cond_c

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    goto :goto_3

    :cond_c
    iput v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    goto :goto_2

    .line 18
    :cond_d
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbq()V

    :cond_e
    :goto_2
    move v11, v3

    :goto_3
    if-eqz v6, :cond_10

    .line 12
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzx:Lcom/google/android/gms/internal/ads/zzus;

    if-ne v0, p1, :cond_f

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzZ:I

    if-ne p1, v7, :cond_10

    :cond_f
    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    new-instance v6, Lcom/google/android/gms/internal/ads/zziv;

    const/4 v10, 0x0

    .line 19
    invoke-direct/range {v6 .. v11}, Lcom/google/android/gms/internal/ads/zziv;-><init>(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzv;Lcom/google/android/gms/internal/ads/zzv;II)V

    return-object v6

    :cond_10
    return-object v5

    .line 20
    :cond_11
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbq()V

    iget-object v7, v1, Lcom/google/android/gms/internal/ads/zzuv;->zza:Ljava/lang/String;

    new-instance v6, Lcom/google/android/gms/internal/ads/zziv;

    const/4 v10, 0x0

    const/16 v11, 0x80

    .line 21
    invoke-direct/range {v6 .. v11}, Lcom/google/android/gms/internal/ads/zziv;-><init>(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzv;Lcom/google/android/gms/internal/ads/zzv;II)V

    return-object v6

    .line 1
    :cond_12
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Sample MIME type is null."

    .line 2
    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    const/16 v0, 0xfa5

    .line 3
    invoke-virtual {p0, p1, v1, v3, v0}, Lcom/google/android/gms/internal/ads/zziq;->zzP(Ljava/lang/Throwable;Lcom/google/android/gms/internal/ads/zzv;ZI)Lcom/google/android/gms/internal/ads/zzjd;

    move-result-object p1

    .line 2
    throw p1
.end method

.method protected zzap(Lcom/google/android/gms/internal/ads/zzv;Landroid/media/MediaFormat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/4 p1, 0x0

    throw p1
.end method

.method protected zzar()V
    .locals 0

    return-void
.end method

.method protected abstract zzas(JJLcom/google/android/gms/internal/ads/zzus;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/gms/internal/ads/zzv;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation
.end method

.method protected abstract zzat(Lcom/google/android/gms/internal/ads/zzis;)V
.end method

.method protected zzau()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/4 v0, 0x0

    throw v0
.end method

.method protected zzav(Lcom/google/android/gms/internal/ads/zzio;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/4 p1, 0x0

    throw p1
.end method

.method protected final zzba()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzo:Lcom/google/android/gms/internal/ads/zzv;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zzS()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzaC()Z

    move-result v0

    if-nez v0, :cond_2

    iget-wide v3, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzN:J

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v3, v5

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziq;->zzM()Lcom/google/android/gms/internal/ads/zzdo;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzdo;->zzb()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzN:J

    cmp-long v0, v3, v5

    if-ltz v0, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    return v1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method protected final zzbb()F
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzv:F

    return v0
.end method

.method protected final zzbc()Lcom/google/android/gms/internal/ads/zzms;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzs:Lcom/google/android/gms/internal/ads/zzms;

    return-object v0
.end method

.method protected final zzbd()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzy:Lcom/google/android/gms/internal/ads/zzv;

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zzvc;->zzbo(Lcom/google/android/gms/internal/ads/zzv;)Z

    move-result v0

    return v0
.end method

.method protected final zzbe()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzf:J

    return-wide v0
.end method

.method protected final zzbf()J
    .locals 2

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    return-wide v0
.end method

.method protected final zzbg()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzd:J

    return-wide v0
.end method

.method protected final zzbh()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v0, v0, Lcom/google/android/gms/internal/ads/zzvb;->zzc:J

    return-wide v0
.end method

.method protected final zzbi(Landroid/media/MediaFormat;)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzan:Lcom/google/android/gms/internal/ads/zzis;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzis;->zzb(Landroid/media/MediaFormat;)V

    :cond_0
    return-void
.end method

.method final synthetic zzbk(Lcom/google/android/gms/internal/ads/zzlp;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzh:Lcom/google/android/gms/internal/ads/zzio;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzn:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2}, Lcom/google/android/gms/internal/ads/zziq;->zzQ(Lcom/google/android/gms/internal/ads/zzlp;Lcom/google/android/gms/internal/ads/zzio;I)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method final synthetic zzbl()Lcom/google/android/gms/internal/ads/zzms;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzs:Lcom/google/android/gms/internal/ads/zzms;

    return-object v0
.end method

.method public final zzu()I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method

.method public zzx(ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    return-void

    .line 1
    :cond_0
    check-cast p2, Lcom/google/android/gms/internal/ads/zzms;

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object p1, p2

    check-cast p1, Lcom/google/android/gms/internal/ads/zzms;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzs:Lcom/google/android/gms/internal/ads/zzms;

    return-void
.end method

.method protected zzy(ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    new-instance p1, Lcom/google/android/gms/internal/ads/zziu;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zziu;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zza:Lcom/google/android/gms/internal/ads/zziu;

    return-void
.end method

.method protected zzz([Lcom/google/android/gms/internal/ads/zzv;JJLcom/google/android/gms/internal/ads/zzwt;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzjd;
        }
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v0, p1, Lcom/google/android/gms/internal/ads/zzvb;->zzd:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    new-instance v4, Lcom/google/android/gms/internal/ads/zzvb;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v7, p2

    move-wide v9, p4

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzvb;-><init>(JJJ)V

    .line 2
    invoke-direct {p0, v4}, Lcom/google/android/gms/internal/ads/zzvc;->zzbs(Lcom/google/android/gms/internal/ads/zzvb;)V

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzak:Z

    if-eqz p1, :cond_2

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzar()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzl:Ljava/util/ArrayDeque;

    .line 4
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    iget-wide v4, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzai:J

    cmp-long v6, v4, v2

    if-eqz v6, :cond_3

    cmp-long v0, v4, v0

    if-ltz v0, :cond_3

    :cond_1
    new-instance v4, Lcom/google/android/gms/internal/ads/zzvb;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v7, p2

    move-wide v9, p4

    invoke-direct/range {v4 .. v10}, Lcom/google/android/gms/internal/ads/zzvb;-><init>(JJJ)V

    .line 5
    invoke-direct {p0, v4}, Lcom/google/android/gms/internal/ads/zzvc;->zzbs(Lcom/google/android/gms/internal/ads/zzvb;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzah:Lcom/google/android/gms/internal/ads/zzvb;

    .line 6
    iget-wide p1, p1, Lcom/google/android/gms/internal/ads/zzvb;->zzd:J

    cmp-long p1, p1, v2

    if-eqz p1, :cond_2

    .line 7
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzvc;->zzar()V

    :cond_2
    return-void

    :cond_3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzvb;

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzvc;->zzad:J

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zzvb;-><init>(JJJ)V

    .line 8
    invoke-virtual {p1, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-void
.end method
