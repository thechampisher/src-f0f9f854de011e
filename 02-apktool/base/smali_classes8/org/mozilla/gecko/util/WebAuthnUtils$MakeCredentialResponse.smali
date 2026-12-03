.class public Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MakeCredentialResponse"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final attestationObject:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final keyHandle:[B

.field public final transports:[Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

    .line 178
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

    .line 179
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmAttestationObject(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

    .line 180
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmTransports(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 181
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->-$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{clientDataJson="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 188
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->clientDataJson:[B

    const/16 v2, 0xb

    .line 190
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 189
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", keyHandle="

    .line 192
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->keyHandle:[B

    .line 194
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", attestationObject="

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->attestationObject:[B

    .line 198
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 197
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", transports="

    .line 200
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    iget-object v2, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->transports:[Ljava/lang/String;

    .line 201
    invoke-static {v1, v2}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", authenticatorAttachment="

    .line 202
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
