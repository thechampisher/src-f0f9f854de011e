.class public final Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private mAttestationObject:[B

.field private mAuthenticatorAttachment:Ljava/lang/String;

.field private mClientDataJson:[B

.field private mKeyHandle:[B

.field private mTransports:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAttestationObject(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAttestationObject:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTransports(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mTransports:[Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
    .locals 1

    .line 171
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;-><init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V

    return-object v0
.end method

.method public setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 156
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAttestationObject:[B

    return-object p0
.end method

.method public setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 166
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mAuthenticatorAttachment:Ljava/lang/String;

    return-object p0
.end method

.method public setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 146
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mClientDataJson:[B

    return-object p0
.end method

.method public setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 151
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mKeyHandle:[B

    return-object p0
.end method

.method public setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    .locals 0

    .line 161
    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->mTransports:[Ljava/lang/String;

    return-object p0
.end method
