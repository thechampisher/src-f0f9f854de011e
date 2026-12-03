.class public Lorg/conscrypt/OpenSslMlKemKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslMlKemKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$MlKem1024;,
        Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$MlKem;,
        Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$MlKem768;
    }
.end annotation


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lorg/conscrypt/OpenSslMlKemKeyPairGenerator$1;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lorg/conscrypt/OpenSslMlKemKeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public initialize(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 82
    :cond_0
    new-instance p1, Ljava/security/InvalidParameterException;

    const-string v0, "ML-DSA only supports -1 for bits"

    invoke-direct {p1, v0}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
