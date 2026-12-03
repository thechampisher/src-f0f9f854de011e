.class public Lorg/mozilla/geckoview/GeckoSession$SessionState;
.super Ljava/util/AbstractSequentialList;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSequentialList<",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
        ">;",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mState:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method static bridge synthetic -$$Nest$fgetmState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetHistoryEntries(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 2971
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 2806
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2807
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 2810
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2811
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    .line 2815
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2816
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>()V

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 2

    const/4 v0, 0x0

    .line 2915
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_0

    return-object v0

    .line 2925
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0

    .line 2917
    :catch_0
    const-string p0, "GeckoSession"

    const-string v1, "String does not represent valid session state."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private getHistory()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 3044
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 3048
    :cond_0
    const-string v1, "history"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    return-object v0
.end method

.method private getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 3052
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 3058
    :cond_0
    const-string v1, "entries"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    return-object v0
.end method

.method private getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 6

    .line 2855
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2856
    const-string v1, "entries"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 2857
    const-string v3, "fromIdx"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    .line 2861
    new-array v5, v5, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {p1, v1, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2864
    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->remove(Ljava/lang/String;)V

    .line 2866
    const-string v3, "history"

    invoke-virtual {v0, v3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    const p1, 0x7ffffffe

    if-eq v4, p1, :cond_0

    add-int/lit8 v4, v4, 0x1

    .line 2871
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 2872
    invoke-direct {p0, v4, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V

    :cond_0
    return-object v0
.end method

.method private spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 2878
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2882
    array-length v2, p2

    add-int/2addr v2, p1

    new-array v2, v2, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2883
    invoke-static {v0, v1, v2, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2884
    array-length v0, p2

    invoke-static {p2, v1, v2, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2

    .line 2887
    :cond_0
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 2897
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 2901
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 2903
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 2707
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;
    .locals 2

    .line 2998
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    .line 3000
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 3004
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    return-object v1

    .line 3001
    :cond_0
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1
.end method

.method public getCurrentIndex()I
    .locals 2

    .line 3031
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3039
    const-string v1, "index"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0

    .line 3034
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No history state exists."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 1

    .line 2892
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->hashCode()I

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 3009
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 3014
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;ILorg/mozilla/geckoview/GeckoSession-IA;)V

    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 2959
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoSession"

    if-nez v0, :cond_0

    .line 2960
    const-string v0, "Can\'t reproduce session state from Parcel"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2964
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2966
    :catch_0
    const-string p1, "Could not convert string to session state."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 2967
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method

.method public size()I
    .locals 2

    .line 3019
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3022
    const-string v0, "GeckoSession"

    const-string v1, "No history entries found."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 3026
    :cond_0
    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 2930
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    const-string v2, "GeckoSession"

    if-nez v0, :cond_0

    .line 2931
    const-string v0, "Can\'t convert SessionState with null state to string"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 2937
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 2939
    :catch_0
    const-string v0, "Could not convert session state to string."

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    if-nez p1, :cond_0

    .line 2821
    const-string p1, "GeckoSession"

    const-string v0, "Session state update has no data field."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2825
    :cond_0
    const-string v0, "historychange"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 2826
    const-string v1, "scroll"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 2827
    const-string v2, "formdata"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    if-eqz v0, :cond_2

    .line 2833
    const-string v3, "fromIdx"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, -0x1

    const-string v5, "history"

    if-ne v3, v4, :cond_1

    .line 2834
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v3, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 2836
    :cond_1
    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2837
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 2836
    invoke-virtual {v3, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 2842
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "scrolldata"

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    :cond_3
    if-eqz p1, :cond_4

    .line 2846
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    :cond_4
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 2953
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
