.class public final enum Lorg/conscrypt/CompositeMlDsaAlgorithm;
.super Ljava/lang/Enum;
.source "CompositeMlDsaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/conscrypt/CompositeMlDsaAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA44_ECDSA_P256_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA44_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA44_RSA2048_PKCS15_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA44_RSA2048_PSS_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_ECDSA_P256_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_RSA3072_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_RSA4096_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA65_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA87_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA87_ECDSA_P521_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA87_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

.field public static final enum MLDSA87_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;


# instance fields
.field private final classicAlgorithm:Ljava/lang/String;

.field private final classicRsaKeySize:Ljava/lang/Integer;

.field private final classicSignatureDigest:Ljava/lang/String;

.field private final ecCurve:Ljava/lang/String;

.field private final isRsaPss:Ljava/lang/Boolean;

.field private final label:Ljava/lang/String;

.field private final mlDsaAlgorithm:Lorg/conscrypt/MlDsaAlgorithm;

.field private final name:Ljava/lang/String;

.field private final oid:Ljava/lang/String;

.field private final oidBytes:[B

.field private final preHashAlgorithm:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 15

    .line 23
    sget-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_RSA2048_PSS_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v1, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_RSA2048_PKCS15_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v2, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v3, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_ECDSA_P256_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v4, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v5, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA3072_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v6, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v7, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA4096_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v8, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ECDSA_P256_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v9, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v10, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v11, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v12, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v13, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    sget-object v14, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_ECDSA_P521_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    filled-new-array/range {v0 .. v14}, [Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 65

    .line 25
    new-instance v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    const/16 v14, 0xa

    new-array v5, v14, [B

    fill-array-data v5, :array_0

    sget-object v8, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v1, 0x800

    .line 30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v38

    const/4 v13, 0x0

    const-string v1, "MLDSA44_RSA2048_PSS_SHA256"

    const/4 v2, 0x0

    const-string v3, "MLDSA44-RSA2048-PSS-SHA256"

    const-string v4, "1.3.6.1.5.5.7.6.37"

    const-string v6, "COMPSIG-MLDSA44-RSA2048-PSS-SHA256"

    const-string v7, "SHA-256"

    const-string v9, "RSA"

    const-string v11, "SHA-256"

    move-object/from16 v10, v25

    move-object/from16 v12, v38

    invoke-direct/range {v0 .. v13}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_RSA2048_PSS_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 31
    new-instance v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v0, v14, [B

    fill-array-data v0, :array_1

    sget-object v23, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    const/4 v1, 0x0

    .line 36
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v51

    const/16 v28, 0x0

    const-string v16, "MLDSA44_RSA2048_PKCS15_SHA256"

    const/16 v17, 0x1

    const-string v18, "MLDSA44-RSA2048-PKCS15-SHA256"

    const-string v19, "1.3.6.1.5.5.7.6.38"

    const-string v21, "COMPSIG-MLDSA44-RSA2048-PKCS15-SHA256"

    const-string v22, "SHA-256"

    const-string v24, "RSA"

    const-string v26, "SHA-256"

    move-object/from16 v20, v0

    move-object/from16 v27, v51

    invoke-direct/range {v15 .. v28}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_RSA2048_PKCS15_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 37
    new-instance v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v5, v14, [B

    fill-array-data v5, :array_2

    sget-object v8, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    const/4 v12, 0x0

    const-string v1, "MLDSA44_ED25519_SHA512"

    const/4 v2, 0x2

    const-string v3, "MLDSA44-Ed25519-SHA512"

    const-string v4, "1.3.6.1.5.5.7.6.39"

    const-string v6, "COMPSIG-MLDSA44-Ed25519-SHA512"

    const-string v7, "SHA-512"

    const-string v9, "Ed25519"

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v13}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 43
    new-instance v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v0, v14, [B

    fill-array-data v0, :array_3

    sget-object v23, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_44:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v1, 0x100

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    const/16 v27, 0x0

    const-string v28, "prime256v1"

    const-string v16, "MLDSA44_ECDSA_P256_SHA256"

    const/16 v17, 0x3

    const-string v18, "MLDSA44-ECDSA-P256-SHA256"

    const-string v19, "1.3.6.1.5.5.7.6.40"

    const-string v21, "COMPSIG-MLDSA44-ECDSA-P256-SHA256"

    const-string v22, "SHA-256"

    const-string v24, "EC"

    const-string v26, "SHA-256"

    move-object/from16 v20, v0

    move-object/from16 v25, v34

    invoke-direct/range {v15 .. v28}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA44_ECDSA_P256_SHA256:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 50
    new-instance v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v0, v14, [B

    fill-array-data v0, :array_4

    sget-object v34, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v1, 0xc00

    .line 55
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    const/16 v39, 0x0

    const-string v27, "MLDSA65_RSA3072_PSS_SHA512"

    const/16 v28, 0x4

    const-string v29, "MLDSA65-RSA3072-PSS-SHA512"

    const-string v30, "1.3.6.1.5.5.7.6.41"

    const-string v32, "COMPSIG-MLDSA65-RSA3072-PSS-SHA512"

    const-string v33, "SHA-512"

    const-string v35, "RSA"

    const-string v37, "SHA-256"

    move-object/from16 v31, v0

    invoke-direct/range {v26 .. v39}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 56
    new-instance v39, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v0, v14, [B

    fill-array-data v0, :array_5

    sget-object v47, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v52, 0x0

    .line 61
    const-string v40, "MLDSA65_RSA3072_PKCS15_SHA512"

    const/16 v41, 0x5

    const-string v42, "MLDSA65-RSA3072-PKCS15-SHA512"

    const-string v43, "1.3.6.1.5.5.7.6.42"

    const-string v45, "COMPSIG-MLDSA65-RSA3072-PKCS15-SHA512"

    const-string v46, "SHA-512"

    const-string v48, "RSA"

    const-string v50, "SHA-256"

    move-object/from16 v44, v0

    move-object/from16 v49, v36

    invoke-direct/range {v39 .. v52}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    move-object/from16 v0, v49

    sput-object v39, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA3072_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 62
    new-instance v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_6

    sget-object v34, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v2, 0x1000

    .line 67
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    const/16 v39, 0x0

    const-string v27, "MLDSA65_RSA4096_PSS_SHA512"

    const/16 v28, 0x6

    const-string v29, "MLDSA65-RSA4096-PSS-SHA512"

    const-string v30, "1.3.6.1.5.5.7.6.43"

    const-string v32, "COMPSIG-MLDSA65-RSA4096-PSS-SHA512"

    const-string v33, "SHA-512"

    const-string v35, "RSA"

    const-string v37, "SHA-384"

    move-object/from16 v31, v1

    invoke-direct/range {v26 .. v39}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 68
    new-instance v39, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_7

    sget-object v47, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    .line 73
    const-string v40, "MLDSA65_RSA4096_PKCS15_SHA512"

    const/16 v41, 0x7

    const-string v42, "MLDSA65-RSA4096-PKCS15-SHA512"

    const-string v43, "1.3.6.1.5.5.7.6.44"

    const-string v45, "COMPSIG-MLDSA65-RSA4096-PKCS15-SHA512"

    const-string v46, "SHA-512"

    const-string v48, "RSA"

    const-string v50, "SHA-384"

    move-object/from16 v44, v1

    move-object/from16 v49, v36

    invoke-direct/range {v39 .. v52}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v39, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_RSA4096_PKCS15_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 74
    new-instance v24, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_8

    sget-object v32, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v36, 0x0

    .line 79
    const-string v37, "prime256v1"

    move-object/from16 v34, v25

    const-string v25, "MLDSA65_ECDSA_P256_SHA512"

    const/16 v26, 0x8

    const-string v27, "MLDSA65-ECDSA-P256-SHA512"

    const-string v28, "1.3.6.1.5.5.7.6.45"

    const-string v30, "COMPSIG-MLDSA65-ECDSA-P256-SHA512"

    const-string v31, "SHA-512"

    const-string v33, "EC"

    const-string v35, "SHA-256"

    move-object/from16 v29, v1

    invoke-direct/range {v24 .. v37}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v24, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ECDSA_P256_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 80
    new-instance v50, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_9

    sget-object v58, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v2, 0x180

    .line 85
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v62, 0x0

    const-string/jumbo v63, "secp384r1"

    const-string v51, "MLDSA65_ECDSA_P384_SHA512"

    const/16 v52, 0x9

    const-string v53, "MLDSA65-ECDSA-P384-SHA512"

    const-string v54, "1.3.6.1.5.5.7.6.46"

    const-string v56, "COMPSIG-MLDSA65-ECDSA-P384-SHA512"

    const-string v57, "SHA-512"

    const-string v59, "EC"

    const-string v61, "SHA-384"

    move-object/from16 v55, v1

    move-object/from16 v60, v25

    invoke-direct/range {v50 .. v63}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v50, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 86
    new-instance v51, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_a

    sget-object v59, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v63, 0x0

    const/16 v64, 0x0

    const-string v52, "MLDSA65_ED25519_SHA512"

    const/16 v53, 0xa

    const-string v54, "MLDSA65-Ed25519-SHA512"

    const-string v55, "1.3.6.1.5.5.7.6.48"

    const-string v57, "COMPSIG-MLDSA65-Ed25519-SHA512"

    const-string v58, "SHA-512"

    const-string v60, "Ed25519"

    const/16 v61, 0x0

    move-object/from16 v56, v1

    invoke-direct/range {v51 .. v64}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v51, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA65_ED25519_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 93
    new-instance v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_b

    sget-object v23, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v27, 0x0

    .line 98
    const-string/jumbo v28, "secp384r1"

    const-string v16, "MLDSA87_ECDSA_P384_SHA512"

    const/16 v17, 0xb

    const-string v18, "MLDSA87-ECDSA-P384-SHA512"

    const-string v19, "1.3.6.1.5.5.7.6.49"

    const-string v21, "COMPSIG-MLDSA87-ECDSA-P384-SHA512"

    const-string v22, "SHA-512"

    const-string v24, "EC"

    const-string v26, "SHA-384"

    move-object/from16 v20, v1

    invoke-direct/range {v15 .. v28}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v15, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_ECDSA_P384_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 99
    new-instance v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v1, v14, [B

    fill-array-data v1, :array_c

    sget-object v34, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v39, 0x0

    .line 104
    const-string v27, "MLDSA87_RSA3072_PSS_SHA512"

    const/16 v28, 0xc

    const-string v29, "MLDSA87-RSA3072-PSS-SHA512"

    const-string v30, "1.3.6.1.5.5.7.6.52"

    const-string v32, "COMPSIG-MLDSA87-RSA3072-PSS-SHA512"

    const-string v33, "SHA-512"

    const-string v35, "RSA"

    const-string v37, "SHA-256"

    move-object/from16 v36, v0

    move-object/from16 v31, v1

    invoke-direct/range {v26 .. v39}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_RSA3072_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 105
    new-instance v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v0, v14, [B

    fill-array-data v0, :array_d

    sget-object v34, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    .line 110
    const-string v27, "MLDSA87_RSA4096_PSS_SHA512"

    const/16 v28, 0xd

    const-string v29, "MLDSA87-RSA4096-PSS-SHA512"

    const-string v30, "1.3.6.1.5.5.7.6.53"

    const-string v32, "COMPSIG-MLDSA87-RSA4096-PSS-SHA512"

    const-string v33, "SHA-512"

    const-string v35, "RSA"

    const-string v37, "SHA-384"

    move-object/from16 v31, v0

    move-object/from16 v36, v49

    invoke-direct/range {v26 .. v39}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v26, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_RSA4096_PSS_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 111
    new-instance v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    new-array v5, v14, [B

    fill-array-data v5, :array_e

    sget-object v8, Lorg/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lorg/conscrypt/MlDsaAlgorithm;

    const/16 v1, 0x209

    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string/jumbo v13, "secp521r1"

    const-string v1, "MLDSA87_ECDSA_P521_SHA512"

    const/16 v2, 0xe

    const-string v3, "MLDSA87-ECDSA-P521-SHA512"

    const-string v4, "1.3.6.1.5.5.7.6.54"

    const-string v6, "COMPSIG-MLDSA87-ECDSA-P521-SHA512"

    const-string v7, "SHA-512"

    const-string v9, "EC"

    const-string v11, "SHA-512"

    invoke-direct/range {v0 .. v13}, Lorg/conscrypt/CompositeMlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    sput-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->MLDSA87_ECDSA_P521_SHA512:Lorg/conscrypt/CompositeMlDsaAlgorithm;

    .line 23
    invoke-static {}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->$values()[Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->$VALUES:[Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-void

    :array_0
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x25t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x26t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x27t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x28t
    .end array-data

    nop

    :array_4
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x29t
    .end array-data

    nop

    :array_5
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x2at
    .end array-data

    nop

    :array_6
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x2bt
    .end array-data

    nop

    :array_7
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x2ct
    .end array-data

    nop

    :array_8
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x2dt
    .end array-data

    nop

    :array_9
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x2et
    .end array-data

    nop

    :array_a
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x30t
    .end array-data

    nop

    :array_b
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x31t
    .end array-data

    nop

    :array_c
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x34t
    .end array-data

    nop

    :array_d
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x35t
    .end array-data

    nop

    :array_e
    .array-data 1
        0x6t
        0x8t
        0x2bt
        0x6t
        0x1t
        0x5t
        0x5t
        0x7t
        0x6t
        0x36t
    .end array-data
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;Lorg/conscrypt/MlDsaAlgorithm;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/conscrypt/MlDsaAlgorithm;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 135
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 136
    iput-object p3, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->name:Ljava/lang/String;

    .line 137
    iput-object p4, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->oid:Ljava/lang/String;

    .line 138
    iput-object p5, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->oidBytes:[B

    .line 139
    iput-object p6, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->label:Ljava/lang/String;

    .line 140
    iput-object p7, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->preHashAlgorithm:Ljava/lang/String;

    .line 141
    iput-object p8, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->mlDsaAlgorithm:Lorg/conscrypt/MlDsaAlgorithm;

    .line 142
    iput-object p9, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicAlgorithm:Ljava/lang/String;

    .line 143
    iput-object p10, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicRsaKeySize:Ljava/lang/Integer;

    .line 144
    iput-object p11, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicSignatureDigest:Ljava/lang/String;

    .line 145
    iput-object p12, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->isRsaPss:Ljava/lang/Boolean;

    .line 146
    iput-object p13, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->ecCurve:Ljava/lang/String;

    return-void
.end method

.method public static fromName(Ljava/lang/String;)Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 5

    .line 199
    invoke-static {}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->values()[Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 200
    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 204
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported algorithm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static fromOid(Ljava/lang/String;)Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 5

    .line 208
    invoke-static {}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->values()[Lorg/conscrypt/CompositeMlDsaAlgorithm;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 209
    invoke-virtual {v3}, Lorg/conscrypt/CompositeMlDsaAlgorithm;->getOid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 213
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported algorithm OID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 1

    .line 23
    const-class v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-object p0
.end method

.method public static values()[Lorg/conscrypt/CompositeMlDsaAlgorithm;
    .locals 1

    .line 23
    sget-object v0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->$VALUES:[Lorg/conscrypt/CompositeMlDsaAlgorithm;

    invoke-virtual {v0}, [Lorg/conscrypt/CompositeMlDsaAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/conscrypt/CompositeMlDsaAlgorithm;

    return-object v0
.end method


# virtual methods
.method public getClassicAlgorithm()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getClassicKeySize()Ljava/lang/Integer;
    .locals 1

    .line 178
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicRsaKeySize:Ljava/lang/Integer;

    return-object v0
.end method

.method public getClassicSignatureDigest()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->classicSignatureDigest:Ljava/lang/String;

    return-object v0
.end method

.method public getEcCurve()Ljava/lang/String;
    .locals 1

    .line 190
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->ecCurve:Ljava/lang/String;

    return-object v0
.end method

.method public getLabel()Ljava/lang/String;
    .locals 1

    .line 162
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->label:Ljava/lang/String;

    return-object v0
.end method

.method public getMlDsaAlgorithm()Lorg/conscrypt/MlDsaAlgorithm;
    .locals 1

    .line 170
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->mlDsaAlgorithm:Lorg/conscrypt/MlDsaAlgorithm;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOid()Ljava/lang/String;
    .locals 1

    .line 154
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->oid:Ljava/lang/String;

    return-object v0
.end method

.method public getOidBytes()[B
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->oidBytes:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getPreHashAlgorithm()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->preHashAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public isPss()Z
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->isRsaPss:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 195
    iget-object v0, p0, Lorg/conscrypt/CompositeMlDsaAlgorithm;->name:Ljava/lang/String;

    return-object v0
.end method
