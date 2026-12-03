.class Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SamplingRunnable"
.end annotation


# instance fields
.field private mBufferOverflowed:Z

.field public final mInterval:I

.field private final mMainThreadId:J

.field private final mSampleCount:I

.field private mSamplePos:I

.field private final mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

.field private final mThreadsToProfile:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmBufferOverflowed(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMainThreadId(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)J
    .locals 2

    iget-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mMainThreadId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmSamplePos(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreadsToProfile(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetSample(Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Ljava/util/List;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;II)V"
        }
    .end annotation

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mMainThreadId:J

    const/4 v0, 0x0

    .line 335
    iput-boolean v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    .line 351
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    const/4 p1, 0x1

    .line 353
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mInterval:I

    .line 354
    iput p3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    .line 355
    new-array p1, p3, [Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    .line 356
    iput v0, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    return-void
.end method

.method private getSample(I)Lorg/mozilla/gecko/GeckoJavaSampler$Sample;
    .locals 3

    .line 390
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    .line 391
    :try_start_0
    iget v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    if-lt p1, v1, :cond_0

    const/4 p1, 0x0

    .line 393
    monitor-exit v0

    return-object p1

    .line 397
    :cond_0
    iget-boolean v2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    if-eqz v2, :cond_1

    .line 400
    iget v2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    add-int/2addr p1, v2

    rem-int/2addr p1, v1

    .line 406
    :cond_1
    iget-object v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    aget-object p1, v1, p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 407
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 361
    const-class v0, Lorg/mozilla/gecko/GeckoJavaSampler;

    monitor-enter v0

    const/4 v1, 0x0

    move v2, v1

    .line 367
    :goto_0
    :try_start_0
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 368
    iget-object v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mThreadsToProfile:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Thread;

    .line 372
    invoke-virtual {v3}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    .line 373
    array-length v5, v4

    if-nez v5, :cond_0

    goto :goto_1

    .line 377
    :cond_0
    iget-object v5, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamples:[Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    iget v6, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    new-instance v7, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v8

    invoke-direct {v7, v8, v9, v4}, Lorg/mozilla/gecko/GeckoJavaSampler$Sample;-><init>(J[Ljava/lang/StackTraceElement;)V

    aput-object v7, v5, v6

    .line 378
    iget v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    .line 379
    iget v5, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSampleCount:I

    if-ne v3, v5, :cond_1

    .line 382
    iput v1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mSamplePos:I

    .line 383
    iput-boolean v4, p0, Lorg/mozilla/gecko/GeckoJavaSampler$SamplingRunnable;->mBufferOverflowed:Z

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 386
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
