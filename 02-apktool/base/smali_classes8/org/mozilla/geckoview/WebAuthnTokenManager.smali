.class Lorg/mozilla/geckoview/WebAuthnTokenManager;
.super Ljava/lang/Object;
.source "WebAuthnTokenManager.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnTokenManager"

.field private static final SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xb

    .line 54
    new-array v0, v0, [Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    const/4 v1, 0x0

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES256:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES384:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES512:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ED256:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ED512:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS256:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS384:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS512:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS256:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS384:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS512:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .line 396
    const-string v0, "isWebAuthn"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 398
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "NOT_SUPPORTED_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 401
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 404
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;

    move-result-object p0

    .line 406
    const-string p1, "origin"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 407
    new-instance p2, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    invoke-direct {p2}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;-><init>()V

    .line 409
    invoke-virtual {p2, p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->setPublicKeyCredentialRequestOptions(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 410
    invoke-virtual {p0, p1}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->setOrigin(Landroid/net/Uri;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 411
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions;

    move-result-object p0

    .line 418
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object p1

    .line 420
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getSignPendingIntent(Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 428
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda8;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 483
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t make credential"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 484
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static getRequestOptionsForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;
    .locals 7

    .line 365
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 367
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 368
    new-instance v4, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;

    sget-object v5, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 370
    invoke-virtual {v5}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    iget-byte v3, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    .line 372
    invoke-static {v3}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getTransportsForByte(B)Ljava/util/List;

    move-result-object v3

    invoke-direct {v4, v5, v6, v3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;-><init>(Ljava/lang/String;[BLjava/util/List;)V

    .line 368
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 375
    :cond_0
    new-instance p1, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    invoke-direct {p1}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;-><init>()V

    .line 376
    const-string v1, "fidoAppId"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 377
    new-instance v2, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {v2, p3}, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->setFido2Extension(Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    .line 379
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;

    move-result-object p1

    .line 381
    new-instance p3, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    invoke-direct {p3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;-><init>()V

    .line 382
    invoke-virtual {p3, p0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setChallenge([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 383
    invoke-virtual {p0, v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setAllowList(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    const-string p3, "timeout"

    .line 384
    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setTimeoutSeconds(Ljava/lang/Double;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    const-string p3, "rpId"

    .line 385
    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setRpId(Ljava/lang/String;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 386
    invoke-virtual {p0, p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setAuthenticationExtensions(Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 387
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;

    move-result-object p0

    return-object p0
.end method

.method private static getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    .line 75
    new-instance v4, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    invoke-direct {v4}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;-><init>()V

    .line 78
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 82
    sget-object v6, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    array-length v7, v6

    const/4 v8, 0x0

    .line 121
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    move v10, v8

    :goto_0
    if-ge v10, v7, :cond_0

    .line 82
    aget-object v11, v6, v10

    .line 83
    new-instance v12, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialParameters;

    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 85
    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v11}, Lcom/google/android/gms/fido/fido2/api/common/Algorithm;->getAlgoValue()I

    move-result v11

    invoke-direct {v12, v13, v11}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialParameters;-><init>(Ljava/lang/String;I)V

    .line 83
    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 88
    :cond_0
    const-string/jumbo v6, "user"

    invoke-virtual {v0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v6

    .line 89
    new-instance v7, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;

    .line 92
    const-string v10, "name"

    const-string v11, ""

    invoke-virtual {v6, v10, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "displayName"

    .line 94
    invoke-virtual {v6, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v13, p1

    invoke-direct {v7, v13, v12, v11, v6}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;-><init>([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->NONE:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 97
    const-string v12, "attestation"

    const-string v13, "NONE"

    invoke-virtual {v0, v12, v13}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 98
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->DIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->name()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 99
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->DIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    goto :goto_1

    .line 100
    :cond_1
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->INDIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 101
    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->name()Ljava/lang/String;

    move-result-object v13

    .line 100
    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 102
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->INDIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 105
    :cond_2
    :goto_1
    new-instance v12, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    invoke-direct {v12}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;-><init>()V

    .line 107
    const-string v13, "authenticatorAttachment"

    .line 108
    invoke-virtual {v2, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 109
    const-string v14, "platform"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 110
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/Attachment;->PLATFORM:Lcom/google/android/gms/fido/fido2/api/common/Attachment;

    invoke-virtual {v12, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setAttachment(Lcom/google/android/gms/fido/fido2/api/common/Attachment;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_2

    .line 111
    :cond_3
    const-string v14, "cross-platform"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 112
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/Attachment;->CROSS_PLATFORM:Lcom/google/android/gms/fido/fido2/api/common/Attachment;

    invoke-virtual {v12, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setAttachment(Lcom/google/android/gms/fido/fido2/api/common/Attachment;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    .line 114
    :cond_4
    :goto_2
    const-string v13, "residentKey"

    invoke-virtual {v2, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 115
    const-string v13, "required"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    const/4 v2, 0x1

    .line 117
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v12, v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_REQUIRED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 118
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_3

    .line 119
    :cond_5
    const-string v13, "preferred"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 121
    invoke-virtual {v12, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_PREFERRED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 122
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_3

    .line 123
    :cond_6
    const-string v13, "discouraged"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 125
    invoke-virtual {v12, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_DISCOURAGED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 126
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    .line 128
    :cond_7
    :goto_3
    invoke-virtual {v12}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria;

    move-result-object v2

    .line 130
    new-instance v9, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    invoke-direct {v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;-><init>()V

    .line 131
    const-string v12, "fidoAppId"

    invoke-virtual {v3, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 132
    new-instance v13, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;

    invoke-virtual {v3, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v3}, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->setFido2Extension(Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    .line 134
    :cond_8
    invoke-virtual {v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;

    move-result-object v3

    .line 138
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 140
    array-length v12, v1

    :goto_4
    if-ge v8, v12, :cond_9

    aget-object v13, v1, v8

    .line 141
    new-instance v14, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;

    sget-object v15, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 143
    invoke-virtual {v15}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v15

    iget-object v1, v13, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    iget-byte v13, v13, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    .line 145
    invoke-static {v13}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getTransportsForByte(B)Ljava/util/List;

    move-result-object v13

    invoke-direct {v14, v15, v1, v13}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;-><init>(Ljava/lang/String;[BLjava/util/List;)V

    .line 141
    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p3

    goto :goto_4

    .line 148
    :cond_9
    const-string v1, "rp"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 149
    new-instance v8, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;

    const-string v12, "id"

    .line 151
    invoke-virtual {v1, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 152
    invoke-virtual {v1, v10, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v12, v1, v11}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    invoke-virtual {v4, v7}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setUser(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 157
    invoke-virtual {v1, v6}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAttestationConveyancePreference(Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 158
    invoke-virtual {v1, v2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAuthenticatorSelection(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 159
    invoke-virtual {v1, v3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAuthenticationExtensions(Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    move-object/from16 v2, p2

    .line 160
    invoke-virtual {v1, v2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setChallenge([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 161
    invoke-virtual {v1, v8}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setRp(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 162
    invoke-virtual {v1, v5}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setParameters(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    const-string v2, "timeout"

    .line 163
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setTimeoutSeconds(Ljava/lang/Double;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v0

    .line 164
    invoke-virtual {v0, v9}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setExcludeList(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v0

    .line 165
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;

    move-result-object v0

    return-object v0
.end method

.method private static hasCredentialInGMS(Ljava/lang/String;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 585
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_0

    const/4 p0, 0x1

    .line 587
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 594
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 597
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object v1

    .line 598
    invoke-virtual {v1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getCredentialList(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 599
    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda9;-><init>([Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 617
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda10;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    .line 620
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getAssertion$10(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 2

    .line 430
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 431
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 432
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method static synthetic lambda$getAssertion$8(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 4

    .line 434
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "UNKNOWN_ERR"

    const-string v3, "WebAuthnTokenManager"

    if-nez v1, :cond_0

    .line 435
    const-string p1, "Failed to get credential data in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 441
    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    .line 443
    invoke-static {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->deserializeFromBytes([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;

    move-result-object p1

    .line 444
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getResponse()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;

    move-result-object v0

    .line 446
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 448
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 452
    :cond_1
    instance-of v1, v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;

    if-nez v1, :cond_2

    .line 453
    const-string p1, "Failed to get assertion response in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 458
    :cond_2
    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;

    .line 460
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;-><init>()V

    .line 462
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getClientDataJSON()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 463
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getRawId()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 464
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getAuthenticatorData()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 465
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getSignature()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 466
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getUserHandle()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 468
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getAuthenticatorAttachment()Ljava/lang/String;

    move-result-object p1

    .line 467
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object p1

    .line 469
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    move-result-object p1

    .line 470
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetAssertionResponse: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$getAssertion$9(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 474
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to get FIDO intent"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 475
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "UNKNOWN_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$hasCredentialInGMS$22([Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V
    .locals 5

    .line 601
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;

    .line 602
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;->getIsDiscoverable()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 607
    :cond_1
    array-length v2, p0

    :goto_1
    if-ge v1, v2, :cond_0

    aget-object v3, p0, v1

    .line 608
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;->getCredentialId()[B

    move-result-object v4

    iget-object v3, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    .line 610
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 615
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$hasCredentialInGMS$23(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    const/4 p1, 0x0

    .line 617
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$makeCredential$0(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 4

    .line 224
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "UNKNOWN_ERR"

    const-string v3, "WebAuthnTokenManager"

    if-nez v1, :cond_0

    .line 225
    const-string p1, "Failed to get credential data in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 230
    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    .line 232
    invoke-static {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->deserializeFromBytes([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;

    move-result-object p1

    .line 234
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getResponse()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;

    move-result-object v0

    .line 235
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 237
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 241
    :cond_1
    instance-of v1, v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;

    if-nez v1, :cond_2

    .line 242
    const-string p1, "Failed to get attestation response in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 247
    :cond_2
    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;

    .line 249
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;-><init>()V

    .line 251
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getRawId()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object v1

    .line 253
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getAuthenticatorAttachment()Ljava/lang/String;

    move-result-object p1

    .line 252
    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 254
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getClientDataJSON()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 255
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getAttestationObject()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 256
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getTransports()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 257
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p1

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MakeCredentialResponse: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$makeCredential$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 263
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to launch activity: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 264
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "ABORT_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$makeCredential$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 2

    .line 220
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 221
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda20;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 222
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method static synthetic lambda$makeCredential$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 270
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to get FIDO intent"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "ABORT_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$11(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 529
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$12(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 530
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$13(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 541
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$14(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 542
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$15(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 548
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$16(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 549
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$17(Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)V
    .locals 0

    if-eqz p5, :cond_0

    .line 539
    invoke-static {p5}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getAssertion(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda23;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda23;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 540
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 546
    :cond_0
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 547
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$18(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 551
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$19([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/Boolean;)V
    .locals 6

    .line 525
    invoke-virtual {p6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p6

    if-eqz p6, :cond_0

    .line 527
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda0;

    invoke-direct {p1, p4}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda11;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 528
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 534
    :cond_0
    invoke-static {p0, p1, p2, p3, p5}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->prepareGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p5

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda16;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v1, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    new-instance p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 536
    invoke-virtual {p5, v0, p0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$20(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V
    .locals 0

    .line 573
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$21(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 577
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "isUserVerifyingPlatformAuthenticatorAvailable is failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 578
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 326
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$5(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 341
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$6(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 342
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$7(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V
    .locals 2

    .line 328
    invoke-virtual {p7}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NOT_SUPPORTED_ERR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 329
    invoke-virtual {p0, p7}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 333
    :cond_0
    invoke-static/range {p1 .. p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda15;

    invoke-direct {p3, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 340
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void
.end method

.method public static makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B[B[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .line 175
    const-string v0, "isWebAuthn"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 177
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "NOT_SUPPORTED_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 180
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 183
    :try_start_0
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;

    move-result-object p1

    .line 186
    const-string p2, "origin"

    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 188
    new-instance p2, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    invoke-direct {p2}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;-><init>()V

    .line 190
    invoke-virtual {p2, p1}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->setPublicKeyCredentialCreationOptions(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    move-result-object p1

    .line 191
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->setOrigin(Landroid/net/Uri;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    move-result-object p0

    .line 192
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;

    move-result-object p0

    .line 202
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object p1

    .line 204
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getRegisterPendingIntent(Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 218
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda12;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 268
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda13;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 278
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t make credential"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 279
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;
    .locals 3

    .line 348
    instance-of v0, p0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 352
    :cond_0
    check-cast p0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;

    .line 354
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "errorCode.name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorCode()Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebAuthnTokenManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "errorMessage: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorCode()Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;->name()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static webAuthnGetAssertion(Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 499
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v2, v0, [B

    .line 500
    invoke-virtual {p5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v7, v0, [B

    .line 502
    :try_start_0
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 503
    invoke-virtual {p5, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 504
    invoke-static {p1, p2}, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->CombineBuffers([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 510
    array-length p1, p1

    new-array v3, p1, [Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    .line 512
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 521
    new-instance v6, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v6}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 522
    const-string p0, "rpId"

    invoke-virtual {p3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->hasCredentialInGMS(Ljava/lang/String;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda22;

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v7}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda22;-><init>([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[B)V

    .line 523
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-object v6

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 506
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t extract nio byte arrays!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 507
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static webAuthnIsUserVerifyingPlatformAuthenticatorAvailable()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 562
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object v0

    .line 563
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->isUserVerifyingPlatformAuthenticatorAvailable()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 570
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 571
    new-instance v2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda18;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 575
    new-instance v2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-object v1
.end method

.method private static webAuthnMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[ILjava/nio/ByteBuffer;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[I",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 297
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v3, v0, [B

    .line 298
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v2, v0, [B

    .line 299
    invoke-virtual/range {p8 .. p8}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v7, v0, [B

    .line 301
    :try_start_0
    invoke-virtual {p2, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 302
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-object/from16 p1, p8

    .line 303
    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 306
    invoke-static/range {p3 .. p4}, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->CombineBuffers([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 312
    array-length p2, p3

    new-array v5, p2, [Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    .line 314
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 316
    new-instance p1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    move-object v1, p0

    move-object v6, p5

    move-object/from16 v4, p7

    .line 317
    invoke-static/range {v1 .. v7}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda4;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda5;

    move-object v7, p5

    move-object v8, p6

    move-object v4, v2

    move-object v6, v5

    move-object v2, p1

    move-object v5, v3

    move-object v3, p0

    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 325
    invoke-virtual {p2, p3, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-object v2

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 308
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t extract nio byte arrays!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 309
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
