.class public Lorg/conscrypt/OpenSslXwingPublicKey;
.super Ljava/lang/Object;
.source "OpenSslXwingPublicKey.java"

# interfaces
.implements Ljava/security/PublicKey;


# static fields
.field static final PUBLIC_KEY_SIZE_BYTES:I = 0x4c0

.field private static final serialVersionUID:J = 0x1L

.field private static final x509Preamble:[B


# instance fields
.field private final raw:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x18

    .line 34
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lorg/conscrypt/OpenSslXwingPublicKey;->x509Preamble:[B

    return-void

    :array_0
    .array-data 1
        0x30t
        -0x7et
        0x4t
        -0x2ct
        0x30t
        0xdt
        0x6t
        0xbt
        0x2bt
        0x6t
        0x1t
        0x4t
        0x1t
        -0x7dt
        -0x1at
        0x2dt
        -0x7ft
        -0x38t
        0x7at
        0x3t
        -0x7et
        0x4t
        -0x3ft
        0x0t
    .end array-data
.end method

.method public constructor <init>(Ljava/security/spec/EncodedKeySpec;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getEncoded()[B

    move-result-object v0

    .line 45
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X.509"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Invalid key size"

    const/16 v3, 0x4c0

    if-eqz v1, :cond_2

    .line 46
    sget-object p1, Lorg/conscrypt/OpenSslXwingPublicKey;->x509Preamble:[B

    invoke-static {v0, p1}, Lorg/conscrypt/ArrayUtils;->startsWith([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 49
    array-length p1, p1

    array-length v1, v0

    invoke-static {v0, p1, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    .line 50
    array-length p1, p1

    if-ne p1, v3, :cond_0

    return-void

    .line 51
    :cond_0
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {p1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 47
    :cond_1
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Invalid X-Wing X.509 key preamble"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 53
    :cond_2
    invoke-virtual {p1}, Ljava/security/spec/EncodedKeySpec;->getFormat()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "raw"

    invoke-static {p1, v1}, Lorg/conscrypt/AddressUtils;->asciiEqualsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 54
    array-length p1, v0

    if-ne p1, v3, :cond_3

    .line 57
    iput-object v0, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    return-void

    .line 55
    :cond_3
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    invoke-direct {p1, v2}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 59
    :cond_4
    new-instance p1, Ljava/security/spec/InvalidKeySpecException;

    const-string v0, "Encoding must be in raw format"

    invoke-direct {p1, v0}, Ljava/security/spec/InvalidKeySpecException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>([B)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    array-length v0, p1

    const/16 v1, 0x4c0

    if-ne v0, v1, :cond_0

    .line 67
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    return-void

    .line 65
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid key size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1

    .line 120
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1

    .line 124
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string/jumbo v0, "serialization not supported"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 97
    iget-object v0, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 104
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/OpenSslXwingPublicKey;

    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 107
    :cond_1
    check-cast p1, Lorg/conscrypt/OpenSslXwingPublicKey;

    .line 108
    iget-object p1, p1, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1

    .line 98
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "key is destroyed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 72
    const-string v0, "XWING"

    return-object v0
.end method

.method public getEncoded()[B
    .locals 2

    .line 82
    iget-object v0, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 85
    sget-object v1, Lorg/conscrypt/OpenSslXwingPublicKey;->x509Preamble:[B

    invoke-static {v1, v0}, Lorg/conscrypt/ArrayUtils;->concat([B[B)[B

    move-result-object v0

    return-object v0

    .line 83
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getFormat()Ljava/lang/String;
    .locals 1

    .line 77
    const-string v0, "X.509"

    return-object v0
.end method

.method public getRaw()[B
    .locals 2

    .line 89
    iget-object v0, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 2

    .line 113
    iget-object v0, p0, Lorg/conscrypt/OpenSslXwingPublicKey;->raw:[B

    if-eqz v0, :cond_0

    .line 116
    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0

    .line 114
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "key is destroyed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
