.class public final Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAuthData:[B

.field private mAuthenticatorAttachment:Ljava/lang/String;

.field private mClientDataJson:[B

.field private mKeyHandle:[B

.field private mSignature:[B

.field private mUserHandle:[B


# direct methods
.method static bridge synthetic -$$Nest$fgetmAuthData(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthData:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSignature(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mSignature:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mUserHandle:[B

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
    .locals 1

    .line 259
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V

    return-object v0
.end method

.method public setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 239
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthData:[B

    return-object p0
.end method

.method public setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 254
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method public setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 229
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method public setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 234
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method public setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 244
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mSignature:[B

    return-object p0
.end method

.method public setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    .locals 0

    .line 249
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->mUserHandle:[B

    return-object p0
.end method
