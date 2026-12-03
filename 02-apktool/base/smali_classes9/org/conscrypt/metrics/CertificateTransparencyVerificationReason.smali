.class public final enum Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
.super Ljava/lang/Enum;
.source "CertificateTransparencyVerificationReason.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

.field public static final enum APP_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

.field public static final enum DOMAIN_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

.field public static final enum DRY_RUN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

.field public static final enum SDK_TARGET_DEFAULT_ENABLED:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

.field public static final enum UNKNOWN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;


# instance fields
.field final id:I


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .locals 5

    .line 30
    sget-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->UNKNOWN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    sget-object v1, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->APP_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    sget-object v2, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->DOMAIN_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    sget-object v3, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->SDK_TARGET_DEFAULT_ENABLED:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    sget-object v4, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->DRY_RUN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 32
    new-instance v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->UNKNOWN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 33
    new-instance v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    const-string v1, "APP_OPT_IN"

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->APP_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 34
    new-instance v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    const-string v1, "DOMAIN_OPT_IN"

    const/4 v2, 0x2

    const/4 v4, 0x4

    invoke-direct {v0, v1, v2, v4}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->DOMAIN_OPT_IN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 36
    new-instance v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    const-string v1, "SDK_TARGET_DEFAULT_ENABLED"

    invoke-direct {v0, v1, v3, v2}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->SDK_TARGET_DEFAULT_ENABLED:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 38
    new-instance v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    const-string v1, "DRY_RUN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v4, v2}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->DRY_RUN:Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    .line 30
    invoke-static {}, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->$values()[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->$VALUES:[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput p3, p0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .locals 1

    .line 30
    const-class v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .locals 1

    .line 30
    sget-object v0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->$VALUES:[Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    invoke-virtual {v0}, [Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    .line 43
    iget v0, p0, Lorg/conscrypt/metrics/CertificateTransparencyVerificationReason;->id:I

    return v0
.end method
