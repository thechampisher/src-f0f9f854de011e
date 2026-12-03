.class final enum Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;
.super Ljava/lang/Enum;
.source "TlsEncryptedClientHelloHandshake.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "SkipReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum NO_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum NSC_APP_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum NSC_DOMAIN_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum SERVER_SNI_MISMATCH:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

.field public static final enum UNSUPPORTED_TLS_VERSION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;


# instance fields
.field private final metricsValue:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;
    .locals 7

    .line 75
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v1, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v2, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_APP_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v3, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_DOMAIN_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v4, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NO_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v5, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->SERVER_SNI_MISMATCH:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    sget-object v6, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNSUPPORTED_TLS_VERSION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    filled-new-array/range {v0 .. v6}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 76
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNKNOWN:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 78
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "SDK_TARGET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->SDK_TARGET:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 80
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "NSC_APP_OPT_OUT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_APP_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 82
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "NSC_DOMAIN_OPT_OUT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NSC_DOMAIN_OPT_OUT:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 84
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "NO_CONFIG"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->NO_CONFIG:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 86
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "SERVER_SNI_MISMATCH"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->SERVER_SNI_MISMATCH:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 88
    new-instance v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    const-string v1, "UNSUPPORTED_TLS_VERSION"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->UNSUPPORTED_TLS_VERSION:Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    .line 75
    invoke-static {}, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->$values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 97
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 98
    iput p3, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->metricsValue:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;
    .locals 1

    .line 75
    const-class v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;
    .locals 1

    .line 75
    sget-object v0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->$VALUES:[Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;

    return-object v0
.end method


# virtual methods
.method public getMetricsValue()I
    .locals 1

    .line 94
    iget v0, p0, Lorg/conscrypt/metrics/TlsEncryptedClientHelloHandshake$SkipReason;->metricsValue:I

    return v0
.end method
