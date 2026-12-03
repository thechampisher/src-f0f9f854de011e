.class public Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;
.super Ljava/lang/Object;
.source "WebAuthnUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/util/WebAuthnUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GetAssertionResponse"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;
    }
.end annotation

.annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
.end annotation


# instance fields
.field public final authData:[B

.field public final authenticatorAttachment:Ljava/lang/String;

.field public final clientDataJson:[B

.field public final keyHandle:[B

.field public final signature:[B

.field public final userHandle:[B


# direct methods
.method protected constructor <init>(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmClientDataJson(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    .line 266
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmKeyHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 267
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmAuthData(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 268
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmSignature(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 269
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 270
    new-array v0, v0, [B

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    goto :goto_0

    .line 272
    :cond_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmUserHandle(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    .line 274
    :goto_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->-$$Nest$fgetmAuthenticatorAttachment(Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        skip = true
    .end annotation

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{clientDataJson="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 281
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->clientDataJson:[B

    const/16 v2, 0xb

    .line 283
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 282
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", keyHandle="

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->keyHandle:[B

    .line 287
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 286
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", authData="

    .line 289
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authData:[B

    .line 291
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 290
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", signature="

    .line 293
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->signature:[B

    .line 295
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 294
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", userHandle="

    .line 297
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->userHandle:[B

    array-length v3, v1

    if-lez v3, :cond_0

    .line 300
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 302
    :cond_0
    const-string v1, "(empty)"

    .line 298
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", authenticatorAttachment="

    .line 303
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->authenticatorAttachment:Ljava/lang/String;

    .line 304
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "}"

    .line 305
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
