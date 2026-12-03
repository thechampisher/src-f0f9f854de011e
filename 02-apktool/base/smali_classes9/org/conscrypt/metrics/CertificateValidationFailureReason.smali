.class public final enum Lorg/conscrypt/metrics/CertificateValidationFailureReason;
.super Ljava/lang/Enum;
.source "CertificateValidationFailureReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/CertificateValidationFailureReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/CertificateValidationFailureReason;

.field public static final enum NO_TRUST_ANCHOR:Lorg/conscrypt/metrics/CertificateValidationFailureReason;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/CertificateValidationFailureReason;


# instance fields
.field final id:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/CertificateValidationFailureReason;
    .locals 2

    .line 24
    sget-object v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->UNKNOWN:Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    sget-object v1, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->NO_TRUST_ANCHOR:Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    filled-new-array {v0, v1}, [Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/CertificateValidationFailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->UNKNOWN:Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    .line 27
    new-instance v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    const-string v1, "NO_TRUST_ANCHOR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/CertificateValidationFailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->NO_TRUST_ANCHOR:Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    .line 24
    invoke-static {}, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->$values()[Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->$VALUES:[Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    iput p3, p0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateValidationFailureReason;
    .locals 1

    .line 24
    const-class v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/CertificateValidationFailureReason;
    .locals 1

    .line 24
    sget-object v0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->$VALUES:[Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/CertificateValidationFailureReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/CertificateValidationFailureReason;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 33
    iget v0, p0, Lorg/conscrypt/metrics/CertificateValidationFailureReason;->id:I

    return v0
.end method
