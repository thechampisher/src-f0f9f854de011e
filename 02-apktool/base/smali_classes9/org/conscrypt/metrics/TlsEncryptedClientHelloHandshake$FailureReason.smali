.class public final enum Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;
.super Ljava/lang/Enum;
.source "TlsEncryptedClientHelloHandshake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FailureReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field public static final enum INCONSISTENT_NEGOTIATION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field public static final enum INVALID_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field public static final enum NO_RETRY_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field public static final enum SERVER_REJECTION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;


# instance fields
.field private final metricsValue:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;
    .locals 5

    .line 102
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->SERVER_REJECTION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    sget-object v2, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->INVALID_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    sget-object v3, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->INCONSISTENT_NEGOTIATION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    sget-object v4, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->NO_RETRY_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 103
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 105
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    const-string v1, "SERVER_REJECTION"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->SERVER_REJECTION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 107
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    const-string v1, "INVALID_CONFIG"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->INVALID_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 109
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    const-string v1, "INCONSISTENT_NEGOTIATION"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->INCONSISTENT_NEGOTIATION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 111
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    const-string v1, "NO_RETRY_CONFIG"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->NO_RETRY_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    .line 102
    invoke-static {}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->$values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 120
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 121
    iput p3, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->metricsValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;
    .locals 1

    .line 102
    const-class v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;
    .locals 1

    .line 102
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;

    return-object v0
.end method


# virtual methods
.method public getMetricsValue()I
    .locals 1

    .line 117
    iget v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$FailureReason;->metricsValue:I

    return v0
.end method
