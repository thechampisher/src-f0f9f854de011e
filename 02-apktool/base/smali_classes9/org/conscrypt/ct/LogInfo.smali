.class public Lorg/conscrypt/ct/LogInfo;
.super Ljava/lang/Object;
.source "LogInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/conscrypt/ct/LogInfo$Builder;
    }
.end annotation


# static fields
.field public static final STATE_PENDING:I = 0x1

.field public static final STATE_QUALIFIED:I = 0x2

.field public static final STATE_READONLY:I = 0x4

.field public static final STATE_REJECTED:I = 0x6

.field public static final STATE_RETIRED:I = 0x5

.field public static final STATE_UNKNOWN:I = 0x0

.field public static final STATE_USABLE:I = 0x3

.field public static final TYPE_RFC6962:I = 0x1

.field public static final TYPE_STATIC_CT_API:I = 0x2

.field public static final TYPE_UNKNOWN:I


# instance fields
.field private final logId:[B

.field private final operator:Ljava/lang/String;

.field private final publicKey:Ljava/security/PublicKey;

.field private final state:I

.field private final stateTimestamp:J

.field private final type:I


# direct methods
.method private constructor <init>(Lorg/conscrypt/ct/LogInfo$Builder;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$000(Lorg/conscrypt/ct/LogInfo$Builder;)[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$100(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/security/PublicKey;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$200(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$000(Lorg/conscrypt/ct/LogInfo$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/conscrypt/ct/LogInfo;->logId:[B

    .line 65
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$100(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/security/PublicKey;

    move-result-object v0

    iput-object v0, p0, Lorg/conscrypt/ct/LogInfo;->publicKey:Ljava/security/PublicKey;

    .line 66
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$300(Lorg/conscrypt/ct/LogInfo$Builder;)I

    move-result v0

    iput v0, p0, Lorg/conscrypt/ct/LogInfo;->state:I

    .line 67
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$400(Lorg/conscrypt/ct/LogInfo$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    .line 68
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$200(Lorg/conscrypt/ct/LogInfo$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/conscrypt/ct/LogInfo;->operator:Ljava/lang/String;

    .line 69
    invoke-static {p1}, Lorg/conscrypt/ct/LogInfo$Builder;->access$500(Lorg/conscrypt/ct/LogInfo$Builder;)I

    move-result p1

    iput p1, p0, Lorg/conscrypt/ct/LogInfo;->type:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/conscrypt/ct/LogInfo$Builder;Lorg/conscrypt/ct/LogInfo$1;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lorg/conscrypt/ct/LogInfo;-><init>(Lorg/conscrypt/ct/LogInfo$Builder;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 159
    :cond_0
    instance-of v1, p1, Lorg/conscrypt/ct/LogInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 163
    :cond_1
    check-cast p1, Lorg/conscrypt/ct/LogInfo;

    .line 164
    iget v1, p0, Lorg/conscrypt/ct/LogInfo;->state:I

    iget v3, p1, Lorg/conscrypt/ct/LogInfo;->state:I

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lorg/conscrypt/ct/LogInfo;->operator:Ljava/lang/String;

    iget-object v3, p1, Lorg/conscrypt/ct/LogInfo;->operator:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-wide v3, p0, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    iget-wide v5, p1, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_2

    iget v1, p0, Lorg/conscrypt/ct/LogInfo;->type:I

    iget v3, p1, Lorg/conscrypt/ct/LogInfo;->type:I

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lorg/conscrypt/ct/LogInfo;->logId:[B

    iget-object p1, p1, Lorg/conscrypt/ct/LogInfo;->logId:[B

    .line 166
    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public getID()[B
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/conscrypt/ct/LogInfo;->logId:[B

    return-object v0
.end method

.method public getOperator()Ljava/lang/String;
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/conscrypt/ct/LogInfo;->operator:Ljava/lang/String;

    return-object v0
.end method

.method public getPublicKey()Ljava/security/PublicKey;
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/conscrypt/ct/LogInfo;->publicKey:Ljava/security/PublicKey;

    return-object v0
.end method

.method public getState()I
    .locals 1

    .line 132
    iget v0, p0, Lorg/conscrypt/ct/LogInfo;->state:I

    return v0
.end method

.method public getStateAt(J)I
    .locals 2

    .line 136
    iget-wide v0, p0, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    cmp-long p1, p1, v0

    if-ltz p1, :cond_0

    .line 137
    iget p1, p0, Lorg/conscrypt/ct/LogInfo;->state:I

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getStateTimestamp()J
    .locals 2

    .line 143
    iget-wide v0, p0, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    return-wide v0
.end method

.method public getType()I
    .locals 1

    .line 151
    iget v0, p0, Lorg/conscrypt/ct/LogInfo;->type:I

    return v0
.end method

.method public hashCode()I
    .locals 5

    .line 171
    iget-object v0, p0, Lorg/conscrypt/ct/LogInfo;->logId:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lorg/conscrypt/ct/LogInfo;->state:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, p0, Lorg/conscrypt/ct/LogInfo;->stateTimestamp:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v3, p0, Lorg/conscrypt/ct/LogInfo;->operator:Ljava/lang/String;

    iget v4, p0, Lorg/conscrypt/ct/LogInfo;->type:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public verifySingleSCT(Lorg/conscrypt/ct/SignedCertificateTimestamp;Lorg/conscrypt/ct/CertificateEntry;)Lorg/conscrypt/ct/VerifiedSCT$Status;
    .locals 2

    .line 182
    invoke-virtual {p1}, Lorg/conscrypt/ct/SignedCertificateTimestamp;->getLogID()[B

    move-result-object v0

    invoke-virtual {p0}, Lorg/conscrypt/ct/LogInfo;->getID()[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->UNKNOWN_LOG:Lorg/conscrypt/ct/VerifiedSCT$Status;

    return-object p1

    .line 188
    :cond_0
    :try_start_0
    invoke-virtual {p1, p2}, Lorg/conscrypt/ct/SignedCertificateTimestamp;->encodeTBS(Lorg/conscrypt/ct/CertificateEntry;)[B

    move-result-object p2
    :try_end_0
    .catch Lorg/conscrypt/ct/SerializationException; {:try_start_0 .. :try_end_0} :catch_3

    .line 195
    :try_start_1
    invoke-virtual {p1}, Lorg/conscrypt/ct/SignedCertificateTimestamp;->getSignature()Lorg/conscrypt/ct/DigitallySigned;

    move-result-object v0

    invoke-virtual {v0}, Lorg/conscrypt/ct/DigitallySigned;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0
    :try_end_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_2

    .line 202
    :try_start_2
    iget-object v1, p0, Lorg/conscrypt/ct/LogInfo;->publicKey:Ljava/security/PublicKey;

    invoke-virtual {v0, v1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V
    :try_end_2
    .catch Ljava/security/InvalidKeyException; {:try_start_2 .. :try_end_2} :catch_1

    .line 208
    :try_start_3
    invoke-virtual {v0, p2}, Ljava/security/Signature;->update([B)V

    .line 209
    invoke-virtual {p1}, Lorg/conscrypt/ct/SignedCertificateTimestamp;->getSignature()Lorg/conscrypt/ct/DigitallySigned;

    move-result-object p1

    invoke-virtual {p1}, Lorg/conscrypt/ct/DigitallySigned;->getSignature()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/Signature;->verify([B)Z

    move-result p1

    if-nez p1, :cond_1

    .line 210
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->INVALID_SIGNATURE:Lorg/conscrypt/ct/VerifiedSCT$Status;

    return-object p1

    .line 212
    :cond_1
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->VALID:Lorg/conscrypt/ct/VerifiedSCT$Status;
    :try_end_3
    .catch Ljava/security/SignatureException; {:try_start_3 .. :try_end_3} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 216
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 204
    :catch_1
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->INVALID_SCT:Lorg/conscrypt/ct/VerifiedSCT$Status;

    return-object p1

    .line 198
    :catch_2
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->INVALID_SCT:Lorg/conscrypt/ct/VerifiedSCT$Status;

    return-object p1

    .line 190
    :catch_3
    sget-object p1, Lorg/conscrypt/ct/VerifiedSCT$Status;->INVALID_SCT:Lorg/conscrypt/ct/VerifiedSCT$Status;

    return-object p1
.end method
