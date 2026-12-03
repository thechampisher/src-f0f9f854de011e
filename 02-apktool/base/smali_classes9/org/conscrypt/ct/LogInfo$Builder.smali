.class public Lorg/conscrypt/ct/LogInfo$Builder;
.super Ljava/lang/Object;
.source "LogInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/ct/LogInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private logId:[B

.field private operator:Ljava/lang/String;

.field private publicKey:Ljava/security/PublicKey;

.field private state:I

.field private stateTimestamp:J

.field private type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/conscrypt/ct/LogInfo$Builder;)[B
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->logId:[B

    return-object p0
.end method

.method static synthetic access$100(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/security/PublicKey;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->publicKey:Ljava/security/PublicKey;

    return-object p0
.end method

.method static synthetic access$200(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->operator:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lorg/conscrypt/ct/LogInfo$Builder;)I
    .locals 0

    .line 72
    iget p0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->state:I

    return p0
.end method

.method static synthetic access$400(Lorg/conscrypt/ct/LogInfo$Builder;)J
    .locals 2

    .line 72
    iget-wide v0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->stateTimestamp:J

    return-wide v0
.end method

.method static synthetic access$500(Lorg/conscrypt/ct/LogInfo$Builder;)I
    .locals 0

    .line 72
    iget p0, p0, Lorg/conscrypt/ct/LogInfo$Builder;->type:I

    return p0
.end method


# virtual methods
.method public build()Lorg/conscrypt/ct/LogInfo;
    .locals 2

    .line 116
    new-instance v0, Lorg/conscrypt/ct/LogInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/conscrypt/ct/LogInfo;-><init>(Lorg/conscrypt/ct/LogInfo$Builder;Lorg/conscrypt/ct/LogInfo$1;)V

    return-object v0
.end method

.method public setOperator(Ljava/lang/String;)Lorg/conscrypt/ct/LogInfo$Builder;
    .locals 0

    .line 102
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    iput-object p1, p0, Lorg/conscrypt/ct/LogInfo$Builder;->operator:Ljava/lang/String;

    return-object p0
.end method

.method public setPublicKey(Ljava/security/PublicKey;)Lorg/conscrypt/ct/LogInfo$Builder;
    .locals 1

    .line 81
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iput-object p1, p0, Lorg/conscrypt/ct/LogInfo$Builder;->publicKey:Ljava/security/PublicKey;

    .line 84
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-interface {p1}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    iput-object p1, p0, Lorg/conscrypt/ct/LogInfo$Builder;->logId:[B
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 87
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public setState(IJ)Lorg/conscrypt/ct/LogInfo$Builder;
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x6

    if-gt p1, v0, :cond_0

    .line 96
    iput p1, p0, Lorg/conscrypt/ct/LogInfo$Builder;->state:I

    .line 97
    iput-wide p2, p0, Lorg/conscrypt/ct/LogInfo$Builder;->stateTimestamp:J

    return-object p0

    .line 94
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "invalid state value"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setType(I)Lorg/conscrypt/ct/LogInfo$Builder;
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    .line 111
    iput p1, p0, Lorg/conscrypt/ct/LogInfo$Builder;->type:I

    return-object p0

    .line 109
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "invalid type value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
