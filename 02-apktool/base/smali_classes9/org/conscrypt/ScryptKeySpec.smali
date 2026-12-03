.class public Lorg/conscrypt/ScryptKeySpec;
.super Ljava/lang/Object;
.source "ScryptKeySpec.java"

# interfaces
.implements Ljava/security/spec/KeySpec;


# instance fields
.field private final blockSize:I

.field private final costParameter:I

.field private final keyOutputBits:I

.field private final parallelizationParameter:I

.field private final password:[C

.field private final salt:[B


# direct methods
.method public constructor <init>([C[BIIII)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/conscrypt/ScryptKeySpec;->password:[C

    .line 37
    iput-object p2, p0, Lorg/conscrypt/ScryptKeySpec;->salt:[B

    .line 38
    iput p3, p0, Lorg/conscrypt/ScryptKeySpec;->costParameter:I

    .line 39
    iput p4, p0, Lorg/conscrypt/ScryptKeySpec;->blockSize:I

    .line 40
    iput p5, p0, Lorg/conscrypt/ScryptKeySpec;->parallelizationParameter:I

    .line 41
    iput p6, p0, Lorg/conscrypt/ScryptKeySpec;->keyOutputBits:I

    return-void
.end method


# virtual methods
.method public getBlockSize()I
    .locals 1

    .line 57
    iget v0, p0, Lorg/conscrypt/ScryptKeySpec;->blockSize:I

    return v0
.end method

.method public getCostParameter()I
    .locals 1

    .line 53
    iget v0, p0, Lorg/conscrypt/ScryptKeySpec;->costParameter:I

    return v0
.end method

.method public getKeyLength()I
    .locals 1

    .line 65
    iget v0, p0, Lorg/conscrypt/ScryptKeySpec;->keyOutputBits:I

    return v0
.end method

.method public getParallelizationParameter()I
    .locals 1

    .line 61
    iget v0, p0, Lorg/conscrypt/ScryptKeySpec;->parallelizationParameter:I

    return v0
.end method

.method public getPassword()[C
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/conscrypt/ScryptKeySpec;->password:[C

    return-object v0
.end method

.method public getSalt()[B
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/conscrypt/ScryptKeySpec;->salt:[B

    return-object v0
.end method
