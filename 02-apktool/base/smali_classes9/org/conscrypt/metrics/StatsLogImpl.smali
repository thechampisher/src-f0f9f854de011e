.class public final Lorg/conscrypt/metrics/StatsLogImpl;
.super Ljava/lang/Object;
.source "StatsLogImpl.java"

# interfaces
.implements Lorg/conscrypt/metrics/StatsLog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/metrics/StatsLogImpl$LowPriorityThreadFactory;,
        Lorg/conscrypt/metrics/StatsLogImpl$Holder;
    }
.end annotation


# static fields
.field private static final QUEUE_CAPACITY:I = 0x64

.field private static final sdkVersionBiggerThan32:Z


# instance fields
.field private final logQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final writerThreadExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    .line 270
    invoke-static {v0}, Lorg/conscrypt/Platform;->isSdkGreater(I)Z

    move-result v0

    sput-boolean v0, Lorg/conscrypt/metrics/StatsLogImpl;->sdkVersionBiggerThan32:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    .line 82
    new-instance v0, Lorg/conscrypt/metrics/StatsLogImpl$LowPriorityThreadFactory;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/conscrypt/metrics/StatsLogImpl$LowPriorityThreadFactory;-><init>(Lorg/conscrypt/metrics/StatsLogImpl$1;)V

    .line 83
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->writerThreadExecutor:Ljava/util/concurrent/ExecutorService;

    .line 84
    invoke-direct {p0}, Lorg/conscrypt/metrics/StatsLogImpl;->startWriterThread()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/metrics/StatsLogImpl$1;)V
    .locals 0

    .line 62
    invoke-direct {p0}, Lorg/conscrypt/metrics/StatsLogImpl;-><init>()V

    return-void
.end method

.method private static blocklistOriginToMetrics(Lorg/conscrypt/CertBlocklistEntry$Origin;)I
    .locals 1

    .line 226
    sget-object v0, Lorg/conscrypt/metrics/StatsLogImpl$1;->$SwitchMap$org$conscrypt$CertBlocklistEntry$Origin:[I

    invoke-virtual {p0}, Lorg/conscrypt/CertBlocklistEntry$Origin;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/4 p0, 0x6

    return p0

    :pswitch_1
    const/4 p0, 0x5

    return p0

    :pswitch_2
    const/4 p0, 0x4

    return p0

    :pswitch_3
    const/4 p0, 0x3

    return p0

    :pswitch_4
    const/4 p0, 0x2

    return p0

    :pswitch_5
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getInstance()Lorg/conscrypt/metrics/StatsLog;
    .locals 1

    .line 94
    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl$Holder;->access$200()Lorg/conscrypt/metrics/StatsLogImpl;

    move-result-object v0

    return-object v0
.end method

.method private static getUid()I
    .locals 3

    .line 194
    invoke-static {}, Lorg/conscrypt/Platform;->getUids()[I

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 195
    array-length v2, v0

    if-eqz v2, :cond_0

    .line 196
    aget v0, v0, v1

    return v0

    :cond_0
    return v1
.end method

.method static synthetic lambda$write$1(IZIIII[I)V
    .locals 0

    .line 289
    invoke-static/range {p0 .. p6}, Lorg/conscrypt/metrics/ConscryptStatsLog;->write(IZIIII[I)V

    return-void
.end method

.method private static logStoreStateToMetricsState(Lorg/conscrypt/ct/LogStore$State;)I
    .locals 2

    .line 155
    sget-object v0, Lorg/conscrypt/metrics/StatsLogImpl$1;->$SwitchMap$org$conscrypt$ct$LogStore$State:[I

    invoke-virtual {p0}, Lorg/conscrypt/ct/LogStore$State;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    const/4 v1, 0x4

    if-eq p0, v1, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1

    const/4 v0, 0x6

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v1

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0

    :cond_3
    const/4 p0, 0x2

    return p0
.end method

.method private static policyComplianceToMetrics(Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;)I
    .locals 1

    .line 181
    sget-object v0, Lorg/conscrypt/ct/PolicyCompliance;->COMPLY:Lorg/conscrypt/ct/PolicyCompliance;

    if-ne p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lorg/conscrypt/ct/VerificationResult;->getValidSCTs()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x3

    return p0

    .line 185
    :cond_1
    sget-object p0, Lorg/conscrypt/ct/PolicyCompliance;->NOT_ENOUGH_SCTS:Lorg/conscrypt/ct/PolicyCompliance;

    if-eq p1, p0, :cond_3

    sget-object p0, Lorg/conscrypt/ct/PolicyCompliance;->NOT_ENOUGH_DIVERSE_SCTS:Lorg/conscrypt/ct/PolicyCompliance;

    if-eq p1, p0, :cond_3

    sget-object p0, Lorg/conscrypt/ct/PolicyCompliance;->NO_RFC6962_LOG:Lorg/conscrypt/ct/PolicyCompliance;

    if-ne p1, p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x4

    return p0
.end method

.method private startWriterThread()V
    .locals 2

    .line 108
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->writerThreadExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda1;-><init>(Lorg/conscrypt/metrics/StatsLogImpl;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private write(IIII)V
    .locals 0

    .line 310
    invoke-static {p1, p2, p3, p4}, Lorg/conscrypt/metrics/ConscryptStatsLog;->write(IIII)V

    return-void
.end method

.method private write(IIIIII)V
    .locals 0

    .line 296
    invoke-static/range {p1 .. p6}, Lorg/conscrypt/metrics/ConscryptStatsLog;->write(IIIIII)V

    return-void
.end method

.method private write(IIIIIII)V
    .locals 0

    .line 315
    invoke-static/range {p1 .. p7}, Lorg/conscrypt/metrics/ConscryptStatsLog;->write(IIIIIII)V

    return-void
.end method

.method private write(IIIIIIIIIIJ)V
    .locals 0

    .line 304
    invoke-static/range {p1 .. p12}, Lorg/conscrypt/metrics/ConscryptStatsLog;->write(IIIIIIIIIIJ)V

    return-void
.end method

.method private write(IZIIII[I)V
    .locals 9

    .line 276
    sget-boolean v0, Lorg/conscrypt/metrics/StatsLogImpl;->sdkVersionBiggerThan32:Z

    if-nez v0, :cond_0

    .line 277
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->newBuilder()Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    move-result-object v0

    .line 278
    invoke-virtual {v0, p1}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 279
    invoke-virtual {v0, p2}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeBoolean(Z)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 280
    invoke-virtual {v0, p3}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 281
    invoke-virtual {v0, p4}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 282
    invoke-virtual {v0, p5}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 283
    invoke-virtual {v0, p6}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->writeInt(I)Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;

    .line 285
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->usePooledBuffer()V

    .line 286
    invoke-virtual {v0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent$Builder;->build()Lorg/conscrypt/metrics/ReflexiveStatsEvent;

    move-result-object p1

    invoke-static {p1}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V

    return-void

    .line 288
    :cond_0
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    new-instance v1, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda0;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lorg/conscrypt/metrics/StatsLogImpl$$ExternalSyntheticLambda0;-><init>(IZIIII[I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public countTlsHandshake(ZLjava/lang/String;Ljava/lang/String;J)V
    .locals 8

    .line 147
    invoke-static {p2}, Lorg/conscrypt/metrics/Protocol;->forName(Ljava/lang/String;)Lorg/conscrypt/metrics/Protocol;

    move-result-object p2

    .line 148
    invoke-static {p3}, Lorg/conscrypt/metrics/CipherSuite;->forName(Ljava/lang/String;)Lorg/conscrypt/metrics/CipherSuite;

    move-result-object p3

    .line 150
    invoke-virtual {p2}, Lorg/conscrypt/metrics/Protocol;->getId()I

    move-result v3

    invoke-virtual {p3}, Lorg/conscrypt/metrics/CipherSuite;->getId()I

    move-result v4

    long-to-int v5, p4

    .line 151
    invoke-static {}, Lorg/conscrypt/Platform;->getStatsSource()Lorg/conscrypt/metrics/Source;

    move-result-object p2

    invoke-virtual {p2}, Lorg/conscrypt/metrics/Source;->getId()I

    move-result v6

    invoke-static {}, Lorg/conscrypt/Platform;->getUids()[I

    move-result-object v7

    const/16 v1, 0x13d

    move-object v0, p0

    move v2, p1

    .line 150
    invoke-direct/range {v0 .. v7}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IZIIII[I)V

    return-void
.end method

.method synthetic lambda$startWriterThread$0$org-conscrypt-metrics-StatsLogImpl()V
    .locals 2

    .line 111
    :goto_0
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 114
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 115
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 125
    :cond_0
    :goto_1
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 126
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 128
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 125
    :cond_1
    :goto_2
    iget-object v1, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 126
    iget-object v1, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    .line 128
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_2

    .line 131
    :cond_2
    throw v0

    .line 125
    :catch_0
    :cond_3
    :goto_3
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 126
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->logQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 128
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_3

    :cond_4
    return-void
.end method

.method public reportBlocklistHit(Lorg/conscrypt/CertBlocklistEntry;)V
    .locals 3

    .line 245
    invoke-interface {p1}, Lorg/conscrypt/CertBlocklistEntry;->getOrigin()Lorg/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    invoke-static {v0}, Lorg/conscrypt/metrics/StatsLogImpl;->blocklistOriginToMetrics(Lorg/conscrypt/CertBlocklistEntry$Origin;)I

    move-result v0

    .line 246
    invoke-interface {p1}, Lorg/conscrypt/CertBlocklistEntry;->getIndex()I

    move-result p1

    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v1

    const/16 v2, 0x477

    .line 245
    invoke-direct {p0, v2, v0, p1, v1}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIII)V

    return-void
.end method

.method public reportCTVerificationResult(Lorg/conscrypt/ct/LogStore;Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;)V
    .locals 28

    .line 205
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/ct/LogStore$State;->NOT_FOUND:Lorg/conscrypt/ct/LogStore$State;

    if-eq v0, v1, :cond_3

    .line 206
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/ct/LogStore$State;->MALFORMED:Lorg/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/ct/LogStore$State;->NON_COMPLIANT:Lorg/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_1

    .line 214
    invoke-virtual/range {p4 .. p4}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v5

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v6

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v7

    .line 215
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v8

    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v12

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getTimestamp()J

    move-result-wide v13

    const/16 v3, 0x3dd

    const/4 v4, 0x6

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p0

    .line 212
    invoke-direct/range {v2 .. v14}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIIIJ)V

    return-void

    .line 216
    :cond_1
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/ct/LogStore$State;->COMPLIANT:Lorg/conscrypt/ct/LogStore$State;

    if-ne v0, v1, :cond_2

    .line 217
    invoke-static/range {p2 .. p3}, Lorg/conscrypt/metrics/StatsLogImpl;->policyComplianceToMetrics(Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;)I

    move-result v17

    .line 218
    invoke-virtual/range {p4 .. p4}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v18

    .line 219
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v19

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v20

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v21

    .line 220
    invoke-virtual/range {p2 .. p2}, Lorg/conscrypt/ct/VerificationResult;->numCertSCTs()I

    move-result v22

    invoke-virtual/range {p2 .. p2}, Lorg/conscrypt/ct/VerificationResult;->numOCSPSCTs()I

    move-result v23

    invoke-virtual/range {p2 .. p2}, Lorg/conscrypt/ct/VerificationResult;->numTlsSCTs()I

    move-result v24

    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v25

    .line 221
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getTimestamp()J

    move-result-wide v26

    const/16 v16, 0x3dd

    move-object/from16 v15, p0

    .line 218
    invoke-direct/range {v15 .. v27}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIIIJ)V

    :cond_2
    return-void

    .line 209
    :cond_3
    :goto_0
    invoke-virtual/range {p4 .. p4}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->getId()I

    move-result v18

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v19

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v20

    .line 210
    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v21

    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v25

    invoke-interface/range {p1 .. p1}, Lorg/conscrypt/ct/LogStore;->getTimestamp()J

    move-result-wide v26

    const/16 v16, 0x3dd

    const/16 v17, 0x5

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v15, p0

    .line 207
    invoke-direct/range {v15 .. v27}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIIIIIIIIIJ)V

    return-void
.end method

.method public reportCertificationValidationFailure(Lorg/conscrypt/metrics/CertificateValidationFailureReason;I)V
    .locals 2

    .line 252
    invoke-virtual {p1}, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->getId()I

    move-result p1

    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v0

    const/16 v1, 0x52e

    invoke-direct {p0, v1, p1, p2, v0}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIII)V

    return-void
.end method

.method public reportTlsEchHandshake(Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;)V
    .locals 9

    .line 259
    invoke-virtual {p1}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;->getResult()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->getMetricsValue()I

    move-result v3

    .line 260
    invoke-virtual {p1}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;->getUsageReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->getMetricsValue()I

    move-result v4

    .line 261
    invoke-virtual {p1}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;->getSkipReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->getMetricsValue()I

    move-result v5

    .line 262
    invoke-virtual {p1}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;->getFailureReason()Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->getMetricsValue()I

    move-result v6

    .line 263
    invoke-virtual {p1}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;->getHandshakeDurationMillis()I

    move-result v7

    .line 264
    invoke-static {}, Lorg/conscrypt/metrics/StatsLogImpl;->getUid()I

    move-result v8

    const/16 v2, 0x52f

    move-object v1, p0

    .line 257
    invoke-direct/range {v1 .. v8}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIIIIII)V

    return-void
.end method

.method public stop()V
    .locals 4

    .line 99
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->writerThreadExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 101
    :try_start_0
    iget-object v0, p0, Lorg/conscrypt/metrics/StatsLogImpl;->writerThreadExecutor:Ljava/util/concurrent/ExecutorService;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    invoke-interface {v0, v2, v3, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 103
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method public updateCTLogListStatusChanged(Lorg/conscrypt/ct/LogStore;)V
    .locals 8

    .line 173
    invoke-interface {p1}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    invoke-static {v0}, Lorg/conscrypt/metrics/StatsLogImpl;->logStoreStateToMetricsState(Lorg/conscrypt/ct/LogStore$State;)I

    move-result v3

    .line 174
    invoke-interface {p1}, Lorg/conscrypt/ct/LogStore;->getCompatVersion()I

    move-result v4

    .line 175
    invoke-interface {p1}, Lorg/conscrypt/ct/LogStore;->getMinCompatVersionAvailable()I

    move-result v5

    invoke-interface {p1}, Lorg/conscrypt/ct/LogStore;->getMajorVersion()I

    move-result v6

    .line 176
    invoke-interface {p1}, Lorg/conscrypt/ct/LogStore;->getMinorVersion()I

    move-result v7

    const/16 v2, 0x3a6

    move-object v1, p0

    .line 174
    invoke-direct/range {v1 .. v7}, Lorg/conscrypt/metrics/StatsLogImpl;->write(IIIIII)V

    return-void
.end method
