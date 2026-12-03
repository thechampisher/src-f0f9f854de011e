.class public final enum Lorg/conscrypt/DomainEncryptionMode;
.super Ljava/lang/Enum;
.source "DomainEncryptionMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/DomainEncryptionMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/DomainEncryptionMode;

.field public static final enum DISABLED:Lorg/conscrypt/DomainEncryptionMode;

.field public static final enum ENABLED:Lorg/conscrypt/DomainEncryptionMode;

.field public static final enum OPPORTUNISTIC:Lorg/conscrypt/DomainEncryptionMode;

.field public static final enum REQUIRED:Lorg/conscrypt/DomainEncryptionMode;

.field public static final enum UNKNOWN:Lorg/conscrypt/DomainEncryptionMode;


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/DomainEncryptionMode;
    .locals 5

    .line 19
    sget-object v0, Lorg/conscrypt/DomainEncryptionMode;->UNKNOWN:Lorg/conscrypt/DomainEncryptionMode;

    sget-object v1, Lorg/conscrypt/DomainEncryptionMode;->DISABLED:Lorg/conscrypt/DomainEncryptionMode;

    sget-object v2, Lorg/conscrypt/DomainEncryptionMode;->OPPORTUNISTIC:Lorg/conscrypt/DomainEncryptionMode;

    sget-object v3, Lorg/conscrypt/DomainEncryptionMode;->ENABLED:Lorg/conscrypt/DomainEncryptionMode;

    sget-object v4, Lorg/conscrypt/DomainEncryptionMode;->REQUIRED:Lorg/conscrypt/DomainEncryptionMode;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 19
    new-instance v0, Lorg/conscrypt/DomainEncryptionMode;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/DomainEncryptionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->UNKNOWN:Lorg/conscrypt/DomainEncryptionMode;

    new-instance v0, Lorg/conscrypt/DomainEncryptionMode;

    const-string v1, "DISABLED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/DomainEncryptionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->DISABLED:Lorg/conscrypt/DomainEncryptionMode;

    new-instance v0, Lorg/conscrypt/DomainEncryptionMode;

    const-string v1, "OPPORTUNISTIC"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/DomainEncryptionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->OPPORTUNISTIC:Lorg/conscrypt/DomainEncryptionMode;

    new-instance v0, Lorg/conscrypt/DomainEncryptionMode;

    const-string v1, "ENABLED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/DomainEncryptionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->ENABLED:Lorg/conscrypt/DomainEncryptionMode;

    new-instance v0, Lorg/conscrypt/DomainEncryptionMode;

    const-string v1, "REQUIRED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/DomainEncryptionMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->REQUIRED:Lorg/conscrypt/DomainEncryptionMode;

    invoke-static {}, Lorg/conscrypt/DomainEncryptionMode;->$values()[Lorg/conscrypt/DomainEncryptionMode;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/DomainEncryptionMode;->$VALUES:[Lorg/conscrypt/DomainEncryptionMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/DomainEncryptionMode;
    .locals 1

    .line 19
    const-class v0, Lorg/conscrypt/DomainEncryptionMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/DomainEncryptionMode;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/DomainEncryptionMode;
    .locals 1

    .line 19
    sget-object v0, Lorg/conscrypt/DomainEncryptionMode;->$VALUES:[Lorg/conscrypt/DomainEncryptionMode;

    invoke-virtual {v0}, [Lorg/conscrypt/DomainEncryptionMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/DomainEncryptionMode;

    return-object v0
.end method
