.class public Lorg/conscrypt/ct/CertificateTransparency;
.super Ljava/lang/Object;
.source "CertificateTransparency.java"


# instance fields
.field private logStore:Lorg/conscrypt/ct/LogStore;

.field private policy:Lorg/conscrypt/ct/Policy;

.field private policySupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Lorg/conscrypt/NetworkSecurityPolicy;",
            ">;"
        }
    .end annotation
.end field

.field private statsLog:Lorg/conscrypt/metrics/StatsLog;

.field private verifier:Lorg/conscrypt/ct/Verifier;


# direct methods
.method public constructor <init>(Lorg/conscrypt/ct/LogStore;Lorg/conscrypt/ct/Policy;Lorg/conscrypt/ct/Verifier;Lorg/conscrypt/metrics/StatsLog;Ljava/util/function/Supplier;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/conscrypt/ct/LogStore;",
            "Lorg/conscrypt/ct/Policy;",
            "Lorg/conscrypt/ct/Verifier;",
            "Lorg/conscrypt/metrics/StatsLog;",
            "Ljava/util/function/Supplier<",
            "Lorg/conscrypt/NetworkSecurityPolicy;",
            ">;)V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    iput-object p1, p0, Lorg/conscrypt/ct/CertificateTransparency;->logStore:Lorg/conscrypt/ct/LogStore;

    .line 52
    iput-object p2, p0, Lorg/conscrypt/ct/CertificateTransparency;->policy:Lorg/conscrypt/ct/Policy;

    .line 53
    iput-object p3, p0, Lorg/conscrypt/ct/CertificateTransparency;->verifier:Lorg/conscrypt/ct/Verifier;

    .line 54
    iput-object p4, p0, Lorg/conscrypt/ct/CertificateTransparency;->statsLog:Lorg/conscrypt/metrics/StatsLog;

    .line 55
    iput-object p5, p0, Lorg/conscrypt/ct/CertificateTransparency;->policySupplier:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public checkCT(Ljava/util/List;[B[BLjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;[B[B",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/conscrypt/ct/CertificateTransparency;->logStore:Lorg/conscrypt/ct/LogStore;

    invoke-interface {v0}, Lorg/conscrypt/ct/LogStore;->getState()Lorg/conscrypt/ct/LogStore$State;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/ct/LogStore$State;->COMPLIANT:Lorg/conscrypt/ct/LogStore$State;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 68
    iget-object p1, p0, Lorg/conscrypt/ct/CertificateTransparency;->statsLog:Lorg/conscrypt/metrics/StatsLog;

    iget-object p2, p0, Lorg/conscrypt/ct/CertificateTransparency;->logStore:Lorg/conscrypt/ct/LogStore;

    .line 71
    invoke-virtual {p0, p4}, Lorg/conscrypt/ct/CertificateTransparency;->getVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object p3

    .line 68
    invoke-interface {p1, p2, v2, v2, p3}, Lorg/conscrypt/metrics/StatsLog;->reportCTVerificationResult(Lorg/conscrypt/ct/LogStore;Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;)V

    return-void

    .line 76
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/conscrypt/ct/CertificateTransparency;->verifier:Lorg/conscrypt/ct/Verifier;

    invoke-virtual {v0, p1, p3, p2}, Lorg/conscrypt/ct/Verifier;->verifySignedCertificateTimestamps(Ljava/util/List;[B[B)Lorg/conscrypt/ct/VerificationResult;

    move-result-object p2
    :try_end_0
    .catch Lorg/conscrypt/ct/LogStore$InvalidLogException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p3, 0x0

    .line 88
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 89
    iget-object p3, p0, Lorg/conscrypt/ct/CertificateTransparency;->policy:Lorg/conscrypt/ct/Policy;

    invoke-interface {p3, p2, p1}, Lorg/conscrypt/ct/Policy;->doesResultConformToPolicy(Lorg/conscrypt/ct/VerificationResult;Ljava/security/cert/X509Certificate;)Lorg/conscrypt/ct/PolicyCompliance;

    move-result-object p1

    .line 90
    iget-object p3, p0, Lorg/conscrypt/ct/CertificateTransparency;->statsLog:Lorg/conscrypt/metrics/StatsLog;

    iget-object v0, p0, Lorg/conscrypt/ct/CertificateTransparency;->logStore:Lorg/conscrypt/ct/LogStore;

    .line 91
    invoke-virtual {p0, p4}, Lorg/conscrypt/ct/CertificateTransparency;->getVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object p4

    .line 90
    invoke-interface {p3, v0, p2, p1, p4}, Lorg/conscrypt/metrics/StatsLog;->reportCTVerificationResult(Lorg/conscrypt/ct/LogStore;Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;)V

    .line 92
    sget-object p2, Lorg/conscrypt/ct/PolicyCompliance;->COMPLY:Lorg/conscrypt/ct/PolicyCompliance;

    if-ne p1, p2, :cond_1

    return-void

    .line 93
    :cond_1
    new-instance p2, Ljava/security/cert/CertificateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Certificate chain does not conform to required transparency policy: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p1}, Lorg/conscrypt/ct/PolicyCompliance;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 81
    :catch_0
    iget-object p1, p0, Lorg/conscrypt/ct/CertificateTransparency;->statsLog:Lorg/conscrypt/metrics/StatsLog;

    iget-object p2, p0, Lorg/conscrypt/ct/CertificateTransparency;->logStore:Lorg/conscrypt/ct/LogStore;

    .line 84
    invoke-virtual {p0, p4}, Lorg/conscrypt/ct/CertificateTransparency;->getVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object p3

    .line 81
    invoke-interface {p1, p2, v2, v2, p3}, Lorg/conscrypt/metrics/StatsLog;->reportCTVerificationResult(Lorg/conscrypt/ct/LogStore;Lorg/conscrypt/ct/VerificationResult;Lorg/conscrypt/ct/PolicyCompliance;Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;)V

    return-void
.end method

.method public getVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .locals 1

    .line 59
    iget-object v0, p0, Lorg/conscrypt/ct/CertificateTransparency;->policySupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/conscrypt/NetworkSecurityPolicy;

    invoke-interface {v0, p1}, Lorg/conscrypt/NetworkSecurityPolicy;->getCertificateTransparencyVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object p1

    return-object p1
.end method
