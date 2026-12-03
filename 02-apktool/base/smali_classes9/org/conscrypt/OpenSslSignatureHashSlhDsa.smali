.class public Lorg/conscrypt/OpenSslSignatureHashSlhDsa;
.super Ljava/security/SignatureSpi;
.source "OpenSslSignatureHashSlhDsa.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/OpenSslSignatureHashSlhDsa$Sha384;
    }
.end annotation


# instance fields
.field private final hashNid:I

.field private messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

.field private privateKey:Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

.field private publicKey:Lorg/conscrypt/OpenSslSlhDsaPublicKey;


# direct methods
.method protected constructor <init>(I)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 40
    iput p1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->hashNid:I

    return-void
.end method

.method private resetDigest()V
    .locals 3

    const-string v0, "Unsupported hash NID: "

    .line 52
    :try_start_0
    iget v1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->hashNid:I

    const/16 v2, 0x2a1

    if-ne v1, v2, :cond_0

    .line 53
    new-instance v0, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA384;

    invoke-direct {v0}, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA384;-><init>()V

    iput-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    return-void

    .line 55
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->hashNid:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 58
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "Failed to create message digest"

    invoke-direct {v1, v2, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method protected engineGetParameter(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected engineInitSign(Ljava/security/PrivateKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 88
    instance-of v0, p1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    if-eqz v0, :cond_0

    .line 91
    check-cast p1, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->privateKey:Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->publicKey:Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    .line 93
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->resetDigest()V

    return-void

    .line 89
    :cond_0
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Must be OpenSslSlhDsaPrivateKey"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineInitVerify(Ljava/security/PublicKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 99
    instance-of v0, p1, Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    if-eqz v0, :cond_0

    .line 102
    check-cast p1, Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->publicKey:Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    const/4 p1, 0x0

    .line 103
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->privateKey:Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 104
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->resetDigest()V

    return-void

    .line 100
    :cond_0
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Must be OpenSslSlhDsaPublicKey"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineSetParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method protected engineSign()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->privateKey:Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineDigest()[B

    move-result-object v0

    .line 118
    array-length v1, v0

    iget v2, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->hashNid:I

    iget-object v3, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->privateKey:Lorg/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 119
    invoke-virtual {v3}, Lorg/conscrypt/OpenSslSlhDsaPrivateKey;->getRaw()[B

    move-result-object v3

    .line 118
    invoke-static {v0, v1, v2, v3}, Lorg/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_prehash_sign([BII[B)[B

    move-result-object v0

    return-object v0

    .line 115
    :cond_0
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Not initialized for signing"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected engineUpdate(B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0, p1}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineUpdate(B)V

    return-void

    .line 65
    :cond_0
    new-instance p1, Ljava/security/SignatureException;

    const-string v0, "Not initialized"

    invoke-direct {p1, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineUpdate([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_0

    .line 75
    invoke-virtual {v0, p1, p2, p3}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineUpdate([BII)V

    return-void

    .line 73
    :cond_0
    new-instance p1, Ljava/security/SignatureException;

    const-string p2, "Not initialized"

    invoke-direct {p1, p2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineVerify([B)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->publicKey:Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_1

    .line 127
    invoke-virtual {v0}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineDigest()[B

    move-result-object v0

    .line 128
    array-length v1, v0

    iget v2, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->hashNid:I

    iget-object v3, p0, Lorg/conscrypt/OpenSslSignatureHashSlhDsa;->publicKey:Lorg/conscrypt/OpenSslSlhDsaPublicKey;

    .line 130
    invoke-virtual {v3}, Lorg/conscrypt/OpenSslSlhDsaPublicKey;->getRaw()[B

    move-result-object v3

    .line 129
    invoke-static {v0, v1, p1, v2, v3}, Lorg/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_prehash_verify([BI[BI[B)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 125
    :cond_1
    new-instance p1, Ljava/security/SignatureException;

    const-string v0, "Not initialized for verification"

    invoke-direct {p1, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
