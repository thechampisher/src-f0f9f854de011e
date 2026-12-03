.class public final Lorg/conscrypt/OpenSSLECDHKeyAgreement;
.super Lorg/conscrypt/OpenSSLBaseDHKeyAgreement;
.source "OpenSSLECDHKeyAgreement.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/conscrypt/OpenSSLBaseDHKeyAgreement<",
        "Lorg/conscrypt/OpenSSLKey;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lorg/conscrypt/OpenSSLBaseDHKeyAgreement;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic computeKey([BLjava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 26
    check-cast p2, Lorg/conscrypt/OpenSSLKey;

    check-cast p3, Lorg/conscrypt/OpenSSLKey;

    invoke-virtual {p0, p1, p2, p3}, Lorg/conscrypt/OpenSSLECDHKeyAgreement;->computeKey([BLorg/conscrypt/OpenSSLKey;Lorg/conscrypt/OpenSSLKey;)I

    move-result p1

    return p1
.end method

.method protected computeKey([BLorg/conscrypt/OpenSSLKey;Lorg/conscrypt/OpenSSLKey;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 43
    invoke-virtual {p2}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object p2

    .line 44
    invoke-virtual {p3}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object p3

    const/4 v0, 0x0

    .line 43
    invoke-static {p1, v0, p2, p3}, Lorg/conscrypt/NativeCrypto;->ECDH_compute_key([BILorg/conscrypt/NativeRef$EVP_PKEY;Lorg/conscrypt/NativeRef$EVP_PKEY;)I

    move-result p1

    return p1
.end method

.method protected bridge synthetic convertPrivateKey(Ljava/security/PrivateKey;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1}, Lorg/conscrypt/OpenSSLECDHKeyAgreement;->convertPrivateKey(Ljava/security/PrivateKey;)Lorg/conscrypt/OpenSSLKey;

    move-result-object p1

    return-object p1
.end method

.method protected convertPrivateKey(Ljava/security/PrivateKey;)Lorg/conscrypt/OpenSSLKey;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 37
    invoke-static {p1}, Lorg/conscrypt/OpenSSLKey;->fromPrivateKey(Ljava/security/PrivateKey;)Lorg/conscrypt/OpenSSLKey;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic convertPublicKey(Ljava/security/PublicKey;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1}, Lorg/conscrypt/OpenSSLECDHKeyAgreement;->convertPublicKey(Ljava/security/PublicKey;)Lorg/conscrypt/OpenSSLKey;

    move-result-object p1

    return-object p1
.end method

.method protected convertPublicKey(Ljava/security/PublicKey;)Lorg/conscrypt/OpenSSLKey;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 32
    invoke-static {p1}, Lorg/conscrypt/OpenSSLKey;->fromPublicKey(Ljava/security/PublicKey;)Lorg/conscrypt/OpenSSLKey;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic getOutputSize(Ljava/lang/Object;)I
    .locals 0

    .line 26
    check-cast p1, Lorg/conscrypt/OpenSSLKey;

    invoke-virtual {p0, p1}, Lorg/conscrypt/OpenSSLECDHKeyAgreement;->getOutputSize(Lorg/conscrypt/OpenSSLKey;)I

    move-result p1

    return p1
.end method

.method protected getOutputSize(Lorg/conscrypt/OpenSSLKey;)I
    .locals 3

    .line 49
    new-instance v0, Lorg/conscrypt/NativeRef$EC_GROUP;

    .line 50
    invoke-virtual {p1}, Lorg/conscrypt/OpenSSLKey;->getNativeRef()Lorg/conscrypt/NativeRef$EVP_PKEY;

    move-result-object p1

    invoke-static {p1}, Lorg/conscrypt/NativeCrypto;->EC_KEY_get1_group(Lorg/conscrypt/NativeRef$EVP_PKEY;)J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/NativeRef$EC_GROUP;-><init>(J)V

    .line 49
    invoke-static {v0}, Lorg/conscrypt/NativeCrypto;->EC_GROUP_get_degree(Lorg/conscrypt/NativeRef$EC_GROUP;)I

    move-result p1

    add-int/lit8 p1, p1, 0x7

    .line 51
    div-int/lit8 p1, p1, 0x8

    return p1
.end method
