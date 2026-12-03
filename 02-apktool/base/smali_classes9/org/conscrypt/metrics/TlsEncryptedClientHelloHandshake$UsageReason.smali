.class final enum Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;
.super Ljava/lang/Enum;
.source "TlsEncryptedClientHelloHandshake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "UsageReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

.field public static final enum DEFAULT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

.field public static final enum NSC_APP_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

.field public static final enum NSC_DOMAIN_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

.field public static final enum SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;


# instance fields
.field private final metricsValue:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;
    .locals 5

    .line 52
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->DEFAULT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    sget-object v2, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    sget-object v3, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_APP_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    sget-object v4, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_DOMAIN_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 53
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    .line 55
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    const-string v1, "DEFAULT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->DEFAULT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    .line 57
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    const-string v1, "SDK_TARGET"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    .line 59
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    const-string v1, "NSC_APP_OPT_IN"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_APP_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    .line 61
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    const-string v1, "NSC_DOMAIN_OPT_IN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->NSC_DOMAIN_OPT_IN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    .line 52
    invoke-static {}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->$values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 71
    iput p3, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->metricsValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;
    .locals 1

    .line 52
    const-class v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;
    .locals 1

    .line 52
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;

    return-object v0
.end method


# virtual methods
.method public getMetricsValue()I
    .locals 1

    .line 67
    iget v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$UsageReason;->metricsValue:I

    return v0
.end method
