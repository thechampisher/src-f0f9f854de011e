.class public final enum Lorg/conscrypt/CertBlocklistEntry$Origin;
.super Ljava/lang/Enum;
.source "CertBlocklistEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/conscrypt/CertBlocklistEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Origin"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/CertBlocklistEntry$Origin;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA1_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA1_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA1_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA256_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA256_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

.field public static final enum SHA256_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/CertBlocklistEntry$Origin;
    .locals 6

    .line 26
    sget-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;

    sget-object v1, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

    sget-object v2, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

    sget-object v3, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;

    sget-object v4, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

    sget-object v5, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

    filled-new-array/range {v0 .. v5}, [Lorg/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 26
    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_TEST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_BUILT_IN"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA1_FILE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA1_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_TEST"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_TEST:Lorg/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_BUILT_IN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_BUILT_IN:Lorg/conscrypt/CertBlocklistEntry$Origin;

    new-instance v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    const-string v1, "SHA256_FILE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lorg/conscrypt/CertBlocklistEntry$Origin;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->SHA256_FILE:Lorg/conscrypt/CertBlocklistEntry$Origin;

    invoke-static {}, Lorg/conscrypt/CertBlocklistEntry$Origin;->$values()[Lorg/conscrypt/CertBlocklistEntry$Origin;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->$VALUES:[Lorg/conscrypt/CertBlocklistEntry$Origin;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/CertBlocklistEntry$Origin;
    .locals 1

    .line 26
    const-class v0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/CertBlocklistEntry$Origin;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/CertBlocklistEntry$Origin;
    .locals 1

    .line 26
    sget-object v0, Lorg/conscrypt/CertBlocklistEntry$Origin;->$VALUES:[Lorg/conscrypt/CertBlocklistEntry$Origin;

    invoke-virtual {v0}, [Lorg/conscrypt/CertBlocklistEntry$Origin;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/CertBlocklistEntry$Origin;

    return-object v0
.end method
