.class Lorg/mozilla/gecko/WebAuthnCredentialManager$2;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/WebAuthnCredentialManager;->prepareGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/PrepareGetCredentialResponse;",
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

    .line 275
    iput-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/GetCredentialException;)V
    .locals 2

    .line 306
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "UNKNOWN_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 275
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/GetCredentialException;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->onError(Landroid/credentials/GetCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/PrepareGetCredentialResponse;)V
    .locals 2

    .line 278
    const-string v0, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    .line 279
    invoke-static {p1, v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/PrepareGetCredentialResponse;Ljava/lang/String;)Z

    move-result v0

    .line 281
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/PrepareGetCredentialResponse;)Z

    move-result v1

    if-nez v0, :cond_0

    if-nez v1, :cond_0

    .line 293
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void

    .line 297
    :cond_0
    iget-object v0, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/PrepareGetCredentialResponse;)Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 275
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/PrepareGetCredentialResponse;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;->onResult(Landroid/credentials/PrepareGetCredentialResponse;)V

    return-void
.end method
