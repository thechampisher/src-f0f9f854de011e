.class final enum Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;
.super Ljava/lang/Enum;
.source "TlsEncryptedClientHelloHandshake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Result"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field public static final enum FAILURE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field public static final enum SKIPPED:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field public static final enum SUCCESS:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field public static final enum SUCCESS_WITH_GREASE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;


# instance fields
.field private final metricsValue:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;
    .locals 5

    .line 29
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    sget-object v2, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS_WITH_GREASE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    sget-object v3, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->FAILURE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    sget-object v4, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SKIPPED:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 30
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 32
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    const-string v1, "SUCCESS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 34
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    const-string v1, "SUCCESS_WITH_GREASE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SUCCESS_WITH_GREASE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 36
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    const-string v1, "FAILURE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->FAILURE:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 38
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    const-string v1, "SKIPPED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->SKIPPED:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    .line 29
    invoke-static {}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->$values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 48
    iput p3, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->metricsValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;
    .locals 1

    .line 29
    const-class v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;
    .locals 1

    .line 29
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;

    return-object v0
.end method


# virtual methods
.method public getMetricsValue()I
    .locals 1

    .line 44
    iget v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$Result;->metricsValue:I

    return v0
.end method
