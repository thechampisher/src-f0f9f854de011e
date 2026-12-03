.class public Lorg/conscrypt/ConscryptNetworkSecurityPolicy;
.super Ljava/lang/Object;
.source "ConscryptNetworkSecurityPolicy.java"

# interfaces
.implements Lorg/conscrypt/NetworkSecurityPolicy;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefault()Lorg/conscrypt/ConscryptNetworkSecurityPolicy;
    .locals 1

    .line 27
    new-instance v0, Lorg/conscrypt/ConscryptNetworkSecurityPolicy;

    invoke-direct {v0}, Lorg/conscrypt/ConscryptNetworkSecurityPolicy;-><init>()V

    return-object v0
.end method


# virtual methods
.method public getCertificateTransparencyVerificationReason(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .locals 0

    .line 38
    sget-object p1, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->UNKNOWN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object p1
.end method

.method public getDomainEncryptionMode(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;
    .locals 0

    .line 43
    sget-object p1, Lorg/conscrypt/DomainEncryptionMode;->UNKNOWN:Lorg/conscrypt/DomainEncryptionMode;

    return-object p1
.end method

.method public isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
