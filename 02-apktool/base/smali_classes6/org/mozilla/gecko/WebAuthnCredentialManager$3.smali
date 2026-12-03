.class Lorg/mozilla/gecko/WebAuthnCredentialManager$3;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/WebAuthnCredentialManager;->getAssertion(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/GetCredentialResponse;",
        "Landroid/credentials/GetCredentialException;",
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

    .line 334
    iput-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/GetCredentialException;)V
    .locals 2

    .line 359
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialException;)Ljava/lang/String;

    move-result-object p1

    .line 363
    const-string v0, "android.credentials.GetCredentialException.TYPE_USER_CANCELED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 364
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "ABORT_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 367
    :cond_0
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "UNKNOWN_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 334
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/GetCredentialException;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->onError(Landroid/credentials/GetCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/GetCredentialResponse;)V
    .locals 3

    .line 337
    const-string v0, "WebAuthnCredMan"

    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialResponse;)Landroid/credentials/Credential;

    move-result-object p1

    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/Credential;)Landroid/os/Bundle;

    move-result-object p1

    .line 338
    const-string v1, "androidx.credentials.BUNDLE_KEY_AUTHENTICATION_RESPONSE_JSON"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 339
    const-string v1, "DATA_ERR"

    if-nez p1, :cond_0

    .line 340
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void

    .line 347
    :cond_0
    :try_start_0
    iget-object v2, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getGetAssertionResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    move-result-object p1

    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 352
    const-string v2, "Couldn\'t parse response JSON"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 353
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 349
    const-string v2, "Invalid response"

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 334
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/GetCredentialResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;->onResult(Landroid/credentials/GetCredentialResponse;)V

    return-void
.end method
