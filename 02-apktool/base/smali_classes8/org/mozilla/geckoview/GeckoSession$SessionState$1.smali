.class Lorg/mozilla/geckoview/GeckoSession$SessionState$1;
.super Ljava/lang/Object;
.source "GeckoSession.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$SessionState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 2972
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 2972
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 3

    .line 2975
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoSession"

    if-nez v0, :cond_0

    .line 2976
    const-string v0, "Can\'t create session state from Parcel"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x0

    .line 2981
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2983
    :catch_0
    const-string p1, "Could not convert parcel to session state."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v0

    .line 2987
    :goto_0
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v1, p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    return-object v1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 2972
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;->newArray(I)[Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 0

    .line 2992
    new-array p1, p1, [Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object p1
.end method
