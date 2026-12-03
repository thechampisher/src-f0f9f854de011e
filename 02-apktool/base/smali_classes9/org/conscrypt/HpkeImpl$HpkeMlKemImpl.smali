.class Lorg/conscrypt/HpkeImpl$HpkeMlKemImpl;
.super Lorg/conscrypt/HpkeImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HpkeMlKemImpl"
.end annotation


# direct methods
.method constructor <init>(Lorg/conscrypt/HpkeSuite;)V
    .locals 0

    .line 275
    invoke-direct {p0, p1}, Lorg/conscrypt/HpkeImpl;-><init>(Lorg/conscrypt/HpkeSuite;)V

    return-void
.end method


# virtual methods
.method getPrivateRecipientKeyBytes(Ljava/security/PrivateKey;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 289
    instance-of v0, p1, Lorg/conscrypt/OpenSslMlKemPrivateKey;

    if-eqz v0, :cond_0

    .line 293
    check-cast p1, Lorg/conscrypt/OpenSslMlKemPrivateKey;

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslMlKemPrivateKey;->getSeed()[B

    move-result-object p1

    return-object p1

    .line 290
    :cond_0
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported recipient private key class: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 291
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getRecipientPublicKeyBytes(Ljava/security/PublicKey;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 280
    instance-of v0, p1, Lorg/conscrypt/OpenSslMlKemPublicKey;

    if-eqz v0, :cond_0

    .line 284
    check-cast p1, Lorg/conscrypt/OpenSslMlKemPublicKey;

    invoke-virtual {p1}, Lorg/conscrypt/OpenSslMlKemPublicKey;->getRaw()[B

    move-result-object p1

    return-object p1

    .line 281
    :cond_0
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported recipient key class: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 282
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
