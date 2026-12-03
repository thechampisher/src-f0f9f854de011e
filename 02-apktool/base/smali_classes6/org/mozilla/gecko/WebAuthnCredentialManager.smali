.class public Lorg/mozilla/gecko/WebAuthnCredentialManager;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"


# static fields
.field private static final BUNDLE_KEY_AUTHENTICATION_RESPONSE_JSON:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_AUTHENTICATION_RESPONSE_JSON"

.field private static final BUNDLE_KEY_CLIENT_DATA_HASH:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_CLIENT_DATA_HASH"

.field private static final BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED"

.field private static final BUNDLE_KEY_PREFER_IMMEDIATELY_AVAILABLE_CREDENTIALS:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_PREFER_IMMEDIATELY_AVAILABLE_CREDENTIALS"

.field private static final BUNDLE_KEY_REGISTRATION_RESPONSE_JSON:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_REGISTRATION_RESPONSE_JSON"

.field private static final BUNDLE_KEY_REQUEST_DISPLAY_INFO:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_REQUEST_DISPLAY_INFO"

.field private static final BUNDLE_KEY_REQUEST_JSON:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_REQUEST_JSON"

.field private static final BUNDLE_KEY_SUBTYPE:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_SUBTYPE"

.field private static final BUNDLE_KEY_USER_DISPLAY_NAME:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_USER_DISPLAY_NAME"

.field private static final BUNDLE_KEY_USER_ID:Ljava/lang/String; = "androidx.credentials.BUNDLE_KEY_USER_ID"

.field private static final BUNDLE_VALUE_SUBTYPE_CREATE_PUBLIC_KEY_CREDENTIAL_REQUEST:Ljava/lang/String; = "androidx.credentials.BUNDLE_VALUE_SUBTYPE_CREATE_PUBLIC_KEY_CREDENTIAL_REQUEST"

.field private static final BUNDLE_VALUE_SUBTYPE_GET_PUBLIC_KEY_CREDENTIAL_OPTION:Ljava/lang/String; = "androidx.credentials.BUNDLE_VALUE_SUBTYPE_GET_PUBLIC_KEY_CREDENTIAL_OPTION"

.field private static final CM_PREFIX:Ljava/lang/String; = "androidx.credentials."

.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnCredMan"

.field private static final TYPE_PUBLIC_KEY_CREDENTIAL:Ljava/lang/String; = "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAssertion(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .line 321
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 322
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 323
    const-string v1, "credential"

    .line 324
    invoke-virtual {v2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/CredentialManager;

    move-result-object v1

    .line 325
    const-string v7, "UNKNOWN_ERR"

    if-nez v1, :cond_0

    .line 326
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, v7}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 333
    :cond_0
    :try_start_0
    invoke-static {v2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v5

    new-instance v6, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;

    invoke-direct {v6, v0}, Lorg/mozilla/gecko/WebAuthnCredentialManager$3;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    const/4 v4, 0x0

    move-object v3, p0

    .line 329
    invoke-static/range {v1 .. v6}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CredentialManager;Landroid/content/Context;Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 374
    const-string v0, "WebAuthnCredMan"

    const-string v1, "Couldn\'t get assertion"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 375
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, v7}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 372
    :catch_1
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "NOT_SUPPORTED_ERR"

    invoke-direct {p0, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static getRequestBundle(Ljava/lang/String;[B)Landroid/os/Bundle;
    .locals 2

    .line 65
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 66
    const-string v1, "androidx.credentials.BUNDLE_KEY_REQUEST_JSON"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string p0, "androidx.credentials.BUNDLE_KEY_CLIENT_DATA_HASH"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    return-object v0
.end method

.method private static getRequestBundleForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[B)Landroid/os/Bundle;
    .locals 1

    const/4 v0, 0x0

    .line 115
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getJSONObjectForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/json/JSONObject;

    move-result-object p0

    .line 117
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p4}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getRequestBundle(Ljava/lang/String;[B)Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 121
    :cond_0
    const-string p1, "androidx.credentials.BUNDLE_KEY_SUBTYPE"

    const-string p2, "androidx.credentials.BUNDLE_VALUE_SUBTYPE_GET_PUBLIC_KEY_CREDENTIAL_OPTION"

    invoke-virtual {p0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 124
    const-string p1, "WebAuthnCredMan"

    const-string p2, "Couldn\'t generate JSON object for request"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private static getRequestBundleForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;[B)Landroid/os/Bundle;
    .locals 2

    const/4 v1, 0x0

    .line 82
    :try_start_0
    invoke-static/range {p0 .. p5}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getJSONObjectForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/json/JSONObject;

    move-result-object p2

    .line 84
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p6}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getRequestBundle(Ljava/lang/String;[B)Landroid/os/Bundle;

    move-result-object p2

    if-nez p2, :cond_0

    return-object v1

    .line 89
    :cond_0
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 90
    const-string p4, "androidx.credentials.BUNDLE_KEY_USER_ID"

    const/16 p5, 0xb

    .line 92
    invoke-static {p1, p5}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-virtual {p3, p4, p1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 93
    const-string/jumbo p1, "user"

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    .line 94
    const-string p1, "androidx.credentials.BUNDLE_KEY_USER_DISPLAY_NAME"

    const-string p4, "displayName"

    const-string p5, ""

    .line 95
    invoke-virtual {p0, p4, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 94
    invoke-virtual {p3, p1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    const-string p0, "androidx.credentials.BUNDLE_KEY_REQUEST_DISPLAY_INFO"

    invoke-virtual {p2, p0, p3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 98
    const-string p0, "androidx.credentials.BUNDLE_KEY_SUBTYPE"

    const-string p1, "androidx.credentials.BUNDLE_VALUE_SUBTYPE_CREATE_PUBLIC_KEY_CREDENTIAL_REQUEST"

    invoke-virtual {p2, p0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 102
    const-string p1, "WebAuthnCredMan"

    const-string p2, "Couldn\'t generate JSON object for request"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public static makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B[B[I[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .line 139
    const-string v0, "residentKey"

    const-string v1, ""

    invoke-virtual {p5, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "required"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "NOT_SUPPORTED_ERR"

    if-nez v0, :cond_0

    .line 140
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 142
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-ge v0, v2, :cond_1

    .line 143
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    :cond_1
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    .line 147
    invoke-static/range {v2 .. v8}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getRequestBundleForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[I[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;[B)Landroid/os/Bundle;

    move-result-object p0

    .line 155
    const-string p1, "UNKNOWN_ERR"

    if-nez p0, :cond_2

    .line 156
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 159
    :cond_2
    const-string p2, "androidx.credentials.BUNDLE_KEY_PREFER_IMMEDIATELY_AVAILABLE_CREDENTIALS"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 160
    const-string p2, "androidx.credentials.BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED"

    invoke-virtual {p0, p2, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 162
    const-string p2, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    invoke-static {p2, p0, p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)Landroid/credentials/CreateCredentialRequest$Builder;

    move-result-object p0

    const/4 p2, 0x1

    .line 165
    invoke-static {p0, p2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CreateCredentialRequest$Builder;Z)Landroid/credentials/CreateCredentialRequest$Builder;

    move-result-object p0

    const-string p2, "origin"

    .line 166
    invoke-virtual {v2, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CreateCredentialRequest$Builder;Ljava/lang/String;)Landroid/credentials/CreateCredentialRequest$Builder;

    move-result-object p0

    .line 167
    invoke-static {p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CreateCredentialRequest$Builder;)Landroid/credentials/CreateCredentialRequest;

    move-result-object v4

    .line 169
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 170
    const-string p0, "credential"

    .line 171
    invoke-virtual {v3, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/CredentialManager;

    move-result-object v2

    if-nez v2, :cond_3

    .line 173
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 175
    :cond_3
    new-instance p0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 181
    :try_start_0
    invoke-static {v3}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v6

    new-instance v7, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;

    invoke-direct {v7, p0}, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    const/4 v5, 0x0

    .line 177
    invoke-static/range {v2 .. v7}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CredentialManager;Landroid/content/Context;Landroid/credentials/CreateCredentialRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 226
    const-string p2, "WebAuthnCredMan"

    const-string p3, "Couldn\'t make credential"

    invoke-static {p2, p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 224
    :catch_1
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public static prepareGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[B)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;",
            ">;"
        }
    .end annotation

    .line 241
    invoke-static {p0, p1, p2, p3, p4}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getRequestBundleForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[B)Landroid/os/Bundle;

    move-result-object p0

    const/4 p3, 0x0

    if-nez p0, :cond_0

    .line 244
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 247
    :cond_0
    array-length p1, p1

    const/4 p4, 0x1

    if-lez p1, :cond_1

    move p1, p4

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const-string v0, "androidx.credentials.BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED"

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 249
    const-string p1, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    invoke-static {p1, p0, p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)Landroid/credentials/CredentialOption$Builder;

    move-result-object p1

    .line 251
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CredentialOption$Builder;)Landroid/credentials/CredentialOption;

    move-result-object p1

    .line 252
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 253
    invoke-static {p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/Bundle;)Landroid/credentials/GetCredentialRequest$Builder;

    move-result-object p0

    .line 255
    invoke-static {p0, p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialRequest$Builder;Landroid/credentials/CredentialOption;)Landroid/credentials/GetCredentialRequest$Builder;

    move-result-object p0

    .line 256
    invoke-static {p0, p4}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialRequest$Builder;Z)Landroid/credentials/GetCredentialRequest$Builder;

    move-result-object p0

    const-string p1, "origin"

    .line 257
    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialRequest$Builder;Ljava/lang/String;)Landroid/credentials/GetCredentialRequest$Builder;

    move-result-object p0

    .line 258
    invoke-static {p0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/GetCredentialRequest$Builder;)Landroid/credentials/GetCredentialRequest;

    move-result-object p0

    .line 260
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 261
    const-string p2, "credential"

    .line 262
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/credentials/CredentialManager;

    move-result-object p2

    if-nez p2, :cond_2

    .line 265
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 268
    :cond_2
    new-instance p4, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p4}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 274
    :try_start_0
    invoke-static {p1}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance v0, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;

    invoke-direct {v0, p4}, Lorg/mozilla/gecko/WebAuthnCredentialManager$2;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 271
    invoke-static {p2, p0, p3, p1, v0}, Lorg/jsoup/Jsoup$$ExternalSyntheticApiModelOutline0;->m(Landroid/credentials/CredentialManager;Landroid/credentials/GetCredentialRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p4

    :catch_0
    move-exception p0

    .line 313
    const-string p1, "WebAuthnCredMan"

    const-string p2, "prepareGetCredential throws an error"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 314
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 311
    :catch_1
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
