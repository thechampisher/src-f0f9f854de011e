.class public abstract Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;
.super Ljava/security/SignatureSpi;
.source "OpenSslSignatureCompositeMlDsa.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa87EcdsaP521Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa87EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa87Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa87Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65EcdsaP384Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65EcdsaP256Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65Ed25519Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65Rsa4096Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65Rsa4096PssSha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65Rsa3072Pkcs15Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa65Rsa3072PssSha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa44EcdsaP256Sha256;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa44Ed25519Sha512;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa44Rsa2048Pkcs15Sha256;,
        Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$Mldsa44Rsa2048PssSha256;
    }
.end annotation


# instance fields
.field private final algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field private messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

.field private signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

.field private verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;


# direct methods
.method private constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 40
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;Lorg/conscrypt/OpenSslSignatureCompositeMlDsa$1;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;-><init>(Lorg/conscrypt/CompositeMlDsaAlgorithm;)V

    return-void
.end method

.method private createMessageRepresentative()[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 226
    const-string v0, "CompositeAlgorithmSignatures2025"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 227
    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getLabel()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 229
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v2, :cond_0

    .line 233
    invoke-virtual {v2}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineDigest()[B

    move-result-object v2

    .line 235
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 237
    :try_start_0
    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 238
    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    const/4 v0, 0x0

    .line 239
    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 240
    invoke-virtual {v3, v2}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 242
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "Failed to create message representative"

    invoke-direct {v1, v2, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 230
    :cond_0
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Not initialized"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private resetDigest()V
    .locals 4

    const-string v0, "Unsupported pre-hash algorithm: "

    .line 150
    :try_start_0
    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getPreHashAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x5ad4ae6e

    if-eq v2, v3, :cond_0

    const v3, -0x5ad4a3ab

    if-ne v2, v3, :cond_1

    const-string v2, "SHA-512"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 152
    new-instance v0, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA512;

    invoke-direct {v0}, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA512;-><init>()V

    iput-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    return-void

    .line 150
    :cond_0
    const-string v2, "SHA-256"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 155
    new-instance v0, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA256;

    invoke-direct {v0}, Lorg/conscrypt/OpenSSLMessageDigestJDK$SHA256;-><init>()V

    iput-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    return-void

    .line 158
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 159
    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getPreHashAlgorithm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 162
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to create message digest"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method protected engineGetParameter(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method protected engineInitSign(Ljava/security/PrivateKey;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 190
    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    if-eqz v0, :cond_1

    .line 193
    check-cast p1, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    if-ne v0, v1, :cond_0

    .line 199
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    const/4 p1, 0x0

    .line 200
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    .line 201
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->resetDigest()V

    return-void

    .line 195
    :cond_0
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Algorithm mismatch: expected "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", got "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_1
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Require OpenSslCompositeMlDsaPrivateKey"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineInitVerify(Ljava/security/PublicKey;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 206
    instance-of v0, p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    if-eqz v0, :cond_1

    .line 209
    check-cast p1, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    if-ne v0, v1, :cond_0

    .line 215
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    const/4 p1, 0x0

    .line 216
    iput-object p1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    .line 217
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->resetDigest()V

    return-void

    .line 211
    :cond_0
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Algorithm mismatch: expected "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", got "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 213
    invoke-virtual {p1}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getCompositeMlDsaAlgorithm()Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_1
    new-instance p1, Ljava/security/InvalidKeyException;

    const-string v0, "Require OpenSslCompositeMlDsaPublicKey"

    invoke-direct {p1, v0}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineSetParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method protected engineSign()[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 250
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    if-eqz v0, :cond_f

    .line 256
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->createMessageRepresentative()[B

    move-result-object v0

    .line 261
    new-instance v1, Lorg/conscrypt/NativeRef$EVP_MD_CTX;

    invoke-static {}, Lorg/conscrypt/NativeCrypto;->EVP_MD_CTX_create()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lorg/conscrypt/NativeRef$EVP_MD_CTX;-><init>(J)V

    .line 262
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    .line 263
    invoke-virtual {v2}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getMlDsaPrivateKey()Lorg/conscrypt/OpenSslMlDsaPrivateKey;

    move-result-object v2

    invoke-virtual {v2}, Lorg/conscrypt/OpenSslMlDsaPrivateKey;->getOpenSSLKey()Lorg/conscrypt/OpenSSLKey;

    move-result-object v2

    invoke-virtual {v2}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v2

    const-wide/16 v3, 0x0

    .line 262
    invoke-static {v1, v3, v4, v2}, Lorg/conscrypt/NativeCrypto;->EVP_DigestSignInit(Lorg/conscrypt/NativeRef$EVP_MD_CTX;JLorg/conscrypt/NativeRef$EVP_PKEY;)J

    move-result-wide v2

    .line 264
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v4}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getLabel()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 265
    invoke-static {v2, v3, v4}, Lorg/conscrypt/NativeCrypto;->EVP_PKEY_CTX_set1_signature_context_string(J[B)V

    .line 266
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v1, v0, v3, v2}, Lorg/conscrypt/NativeCrypto;->EVP_DigestSign(Lorg/conscrypt/NativeRef$EVP_MD_CTX;[BII)[B

    move-result-object v1

    .line 271
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    sparse-switch v4, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v4, "RSA"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_1
    const-string v4, "EC"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_2
    const-string v4, "Ed25519"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move v5, v3

    .line 345
    :goto_0
    const-string v2, "Classic signature digest is null"

    const-string v4, "Unsupported digest: "

    const-string v6, "SHA-512"

    const-string v7, "SHA-384"

    const-string v8, "SHA-256"

    packed-switch v5, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported classic algorithm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 346
    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 284
    :pswitch_0
    iget-object v5, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v5}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicSignatureDigest()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 288
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v2}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->isPss()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 289
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 290
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA256RSAPSS;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA256RSAPSS;-><init>()V

    goto :goto_1

    .line 291
    :cond_3
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 292
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA384RSAPSS;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA384RSAPSS;-><init>()V

    goto :goto_1

    .line 293
    :cond_4
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 294
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA512RSAPSS;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA512RSAPSS;-><init>()V

    goto :goto_1

    .line 296
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 301
    :cond_6
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 302
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA256RSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA256RSA;-><init>()V

    goto :goto_1

    .line 303
    :cond_7
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 304
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA384RSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA384RSA;-><init>()V

    goto :goto_1

    .line 305
    :cond_8
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 306
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA512RSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA512RSA;-><init>()V

    .line 313
    :goto_1
    :try_start_0
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    invoke-virtual {v4}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getClassicPrivateKey()Ljava/security/PrivateKey;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/conscrypt/OpenSSLSignature;->engineInitSign(Ljava/security/PrivateKey;)V
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    .line 317
    array-length v4, v0

    invoke-virtual {v2, v0, v3, v4}, Lorg/conscrypt/OpenSSLSignature;->engineUpdate([BII)V

    .line 318
    invoke-virtual {v2}, Lorg/conscrypt/OpenSSLSignature;->engineSign()[B

    move-result-object v0

    goto/16 :goto_3

    :catch_0
    move-exception v0

    .line 315
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "Failed to initialize RSA signature"

    invoke-direct {v1, v2, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 308
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 286
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 322
    :pswitch_1
    iget-object v5, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v5}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicSignatureDigest()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_e

    .line 326
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 327
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA256ECDSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA256ECDSA;-><init>()V

    goto :goto_2

    .line 328
    :cond_b
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 329
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA384ECDSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA384ECDSA;-><init>()V

    goto :goto_2

    .line 330
    :cond_c
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 331
    new-instance v2, Lorg/conscrypt/OpenSSLSignature$SHA512ECDSA;

    invoke-direct {v2}, Lorg/conscrypt/OpenSSLSignature$SHA512ECDSA;-><init>()V

    .line 337
    :goto_2
    :try_start_1
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    invoke-virtual {v4}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getClassicPrivateKey()Ljava/security/PrivateKey;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/conscrypt/OpenSSLSignature;->engineInitSign(Ljava/security/PrivateKey;)V
    :try_end_1
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_1

    .line 341
    array-length v4, v0

    invoke-virtual {v2, v0, v3, v4}, Lorg/conscrypt/OpenSSLSignature;->engineUpdate([BII)V

    .line 342
    invoke-virtual {v2}, Lorg/conscrypt/OpenSSLSignature;->engineSign()[B

    move-result-object v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 339
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "Failed to initialize EC signature"

    invoke-direct {v1, v2, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 333
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 324
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 273
    :pswitch_2
    new-instance v2, Lorg/conscrypt/OpenSslSignatureEdDsa;

    invoke-direct {v2}, Lorg/conscrypt/OpenSslSignatureEdDsa;-><init>()V

    .line 275
    :try_start_2
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->signKey:Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;

    invoke-virtual {v4}, Lorg/conscrypt/OpenSslCompositeMlDsaPrivateKey;->getClassicPrivateKey()Ljava/security/PrivateKey;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineInitSign(Ljava/security/PrivateKey;)V
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_2

    .line 279
    array-length v4, v0

    invoke-virtual {v2, v0, v3, v4}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineUpdate([BII)V

    .line 280
    invoke-virtual {v2}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineSign()[B

    move-result-object v0

    .line 349
    :goto_3
    array-length v2, v1

    array-length v4, v0

    add-int/2addr v2, v4

    new-array v2, v2, [B

    .line 350
    array-length v4, v1

    invoke-static {v1, v3, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 351
    array-length v1, v1

    array-length v4, v0

    invoke-static {v0, v3, v2, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2

    :catch_2
    move-exception v0

    .line 277
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "Failed to initialize Ed25519 signature"

    invoke-direct {v1, v2, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 252
    :cond_f
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No key provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x1073ed65 -> :sswitch_2
        0x89e -> :sswitch_1
        0x13e20 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected engineUpdate(B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_0

    .line 171
    invoke-virtual {v0, p1}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineUpdate(B)V

    return-void

    .line 169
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

    .line 176
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->messageDigest:Lorg/conscrypt/OpenSSLMessageDigestJDK;

    if-eqz v0, :cond_0

    .line 179
    invoke-virtual {v0, p1, p2, p3}, Lorg/conscrypt/OpenSSLMessageDigestJDK;->engineUpdate([BII)V

    return-void

    .line 177
    :cond_0
    new-instance p1, Ljava/security/SignatureException;

    const-string p2, "Not initialized"

    invoke-direct {p1, p2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected engineVerify([B)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 358
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    if-eqz v0, :cond_14

    .line 363
    invoke-direct {p0}, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->createMessageRepresentative()[B

    move-result-object v5

    .line 366
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v0, v1}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x974

    goto :goto_0

    .line 368
    :cond_0
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v0, v1}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xced

    goto :goto_0

    .line 370
    :cond_1
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    sget-object v1, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v0, v1}, Lorg/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0x1213

    .line 377
    :goto_0
    array-length v1, p1

    const/4 v8, 0x0

    if-gt v1, v0, :cond_2

    return v8

    .line 381
    :cond_2
    invoke-static {p1, v8, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 382
    array-length v1, p1

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    .line 385
    new-instance v1, Lorg/conscrypt/NativeRef$EVP_MD_CTX;

    invoke-static {}, Lorg/conscrypt/NativeCrypto;->EVP_MD_CTX_create()J

    move-result-wide v3

    invoke-direct {v1, v3, v4}, Lorg/conscrypt/NativeRef$EVP_MD_CTX;-><init>(J)V

    .line 386
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    .line 387
    invoke-virtual {v0}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getMlDsaPublicKey()Lorg/conscrypt/OpenSslMlDsaPublicKey;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/OpenSslMlDsaPublicKey;->getOpenSSLKey()Lorg/conscrypt/OpenSSLKey;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    const-wide/16 v3, 0x0

    .line 386
    invoke-static {v1, v3, v4, v0}, Lorg/conscrypt/NativeCrypto;->EVP_DigestVerifyInit(Lorg/conscrypt/NativeRef$EVP_MD_CTX;JLorg/conscrypt/NativeRef$EVP_PKEY;)J

    move-result-wide v3

    .line 388
    iget-object v0, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getLabel()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 389
    invoke-static {v3, v4, v0}, Lorg/conscrypt/NativeCrypto;->EVP_PKEY_CTX_set1_signature_context_string(J[B)V

    .line 390
    array-length v4, v2

    const/4 v6, 0x0

    array-length v7, v5

    const/4 v3, 0x0

    invoke-static/range {v1 .. v7}, Lorg/conscrypt/NativeCrypto;->EVP_DigestVerify(Lorg/conscrypt/NativeRef$EVP_MD_CTX;[BII[BII)Z

    move-result v0

    .line 395
    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v2, "RSA"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v4, 0x2

    goto :goto_1

    :sswitch_1
    const-string v2, "EC"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    move v4, v3

    goto :goto_1

    :sswitch_2
    const-string v2, "Ed25519"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_1

    :cond_5
    move v4, v8

    .line 469
    :goto_1
    const-string v1, "Classic signature digest is null"

    const-string v2, "Unsupported digest: "

    const-string v6, "SHA-512"

    const-string v7, "SHA-384"

    const-string v9, "SHA-256"

    packed-switch v4, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported classic algorithm: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 470
    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 408
    :pswitch_0
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v4}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicSignatureDigest()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 412
    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->isPss()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 413
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 414
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA256RSAPSS;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA256RSAPSS;-><init>()V

    goto :goto_2

    .line 415
    :cond_6
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 416
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA384RSAPSS;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA384RSAPSS;-><init>()V

    goto :goto_2

    .line 417
    :cond_7
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 418
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA512RSAPSS;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA512RSAPSS;-><init>()V

    goto :goto_2

    .line 420
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 425
    :cond_9
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 426
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA256RSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA256RSA;-><init>()V

    goto :goto_2

    .line 427
    :cond_a
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 428
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA384RSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA384RSA;-><init>()V

    goto :goto_2

    .line 429
    :cond_b
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 430
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA512RSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA512RSA;-><init>()V

    .line 437
    :goto_2
    :try_start_0
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    invoke-virtual {v2}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getClassicPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/conscrypt/OpenSSLSignature;->engineInitVerify(Ljava/security/PublicKey;)V
    :try_end_0
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_0} :catch_0

    .line 441
    array-length v2, v5

    invoke-virtual {v1, v5, v8, v2}, Lorg/conscrypt/OpenSSLSignature;->engineUpdate([BII)V

    .line 442
    invoke-virtual {v1, p1}, Lorg/conscrypt/OpenSSLSignature;->engineVerify([B)Z

    move-result p1

    goto/16 :goto_4

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 439
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Failed to initialize RSA signature"

    invoke-direct {v0, v1, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 432
    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 410
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 446
    :pswitch_1
    iget-object v4, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v4}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getClassicSignatureDigest()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_11

    .line 450
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 451
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA256ECDSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA256ECDSA;-><init>()V

    goto :goto_3

    .line 452
    :cond_e
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 453
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA384ECDSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA384ECDSA;-><init>()V

    goto :goto_3

    .line 454
    :cond_f
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 455
    new-instance v1, Lorg/conscrypt/OpenSSLSignature$SHA512ECDSA;

    invoke-direct {v1}, Lorg/conscrypt/OpenSSLSignature$SHA512ECDSA;-><init>()V

    .line 461
    :goto_3
    :try_start_1
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    invoke-virtual {v2}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getClassicPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/conscrypt/OpenSSLSignature;->engineInitVerify(Ljava/security/PublicKey;)V
    :try_end_1
    .catch Ljava/security/InvalidKeyException; {:try_start_1 .. :try_end_1} :catch_1

    .line 465
    array-length v2, v5

    invoke-virtual {v1, v5, v8, v2}, Lorg/conscrypt/OpenSSLSignature;->engineUpdate([BII)V

    .line 466
    invoke-virtual {v1, p1}, Lorg/conscrypt/OpenSSLSignature;->engineVerify([B)Z

    move-result p1

    goto :goto_4

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 463
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Failed to initialize EC signature"

    invoke-direct {v0, v1, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 457
    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 448
    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 397
    :pswitch_2
    new-instance v1, Lorg/conscrypt/OpenSslSignatureEdDsa;

    invoke-direct {v1}, Lorg/conscrypt/OpenSslSignatureEdDsa;-><init>()V

    .line 399
    :try_start_2
    iget-object v2, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->verifyKey:Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;

    invoke-virtual {v2}, Lorg/conscrypt/OpenSslCompositeMlDsaPublicKey;->getClassicPublicKey()Ljava/security/PublicKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineInitVerify(Ljava/security/PublicKey;)V
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_2

    .line 403
    array-length v2, v5

    invoke-virtual {v1, v5, v8, v2}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineUpdate([BII)V

    .line 404
    invoke-virtual {v1, p1}, Lorg/conscrypt/OpenSslSignatureEdDsa;->engineVerify([B)Z

    move-result p1

    :goto_4
    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    return v3

    :cond_12
    return v8

    :catch_2
    move-exception v0

    move-object p1, v0

    .line 401
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "Failed to initialize Ed25519 signature"

    invoke-direct {v0, v1, p1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 373
    :cond_13
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported ML-DSA algorithm: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/conscrypt/OpenSslSignatureCompositeMlDsa;->algorithm:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 374
    invoke-virtual {v1}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 360
    :cond_14
    new-instance p1, Ljava/security/SignatureException;

    const-string v0, "No verify key provided"

    invoke-direct {p1, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1073ed65 -> :sswitch_2
        0x89e -> :sswitch_1
        0x13e20 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
