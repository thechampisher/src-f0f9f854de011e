.class Lorg/mozilla/gecko/WebAuthnCredentialManager$1;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/WebAuthnCredentialManager;->makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/CreateCredentialResponse;",
        "Landroid/credentials/CreateCredentialException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$result:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/CreateCredentialException;)V
    .locals 2

    .line 207
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CreateCredentialException;)Ljava/lang/String;

    move-result-object p1

    .line 211
    const-string v0, "android.credentials.CreateCredentialException.TYPE_USER_CANCELED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 212
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "ABORT_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 215
    :cond_0
    const-string v0, "android.credentials.CreateCredentialException.TYPE_NO_CREATE_OPTIONS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 216
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "NOT_SUPPORTED_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 219
    :cond_1
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "UNKNOWN_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 182
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/CreateCredentialException;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->onError(Landroid/credentials/CreateCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/CreateCredentialResponse;)V
    .locals 3

    .line 185
    const-string v0, "WebAuthnCredMan"

    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CreateCredentialResponse;)Landroid/os/Bundle;

    move-result-object p1

    .line 186
    const-string v1, "androidx.credentials.BUNDLE_KEY_REGISTRATION_RESPONSE_JSON"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 187
    const-string v1, "DATA_ERR"

    if-nez p1, :cond_0

    .line 188
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 195
    :cond_0
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getMakeCredentialResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 200
    const-string v2, "Couldn\'t parse response JSON"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 201
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 197
    const-string v2, "Invalid response"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 182
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/CreateCredentialResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->onResult(Landroid/credentials/CreateCredentialResponse;)V

    return-void
.end method
