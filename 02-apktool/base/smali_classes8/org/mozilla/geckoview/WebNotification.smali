.class public Lorg/mozilla/geckoview/WebNotification;
.super Ljava/lang/Object;
.source "WebNotification.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/WebNotification;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMAGE_URL_LENGTH_MAX:I = 0x96

.field private static final VERSION:I = 0x1


# instance fields
.field public final imageUrl:Ljava/lang/String;

.field public final lang:Ljava/lang/String;

.field private final mCookie:Ljava/lang/String;

.field public final privateBrowsing:Z

.field public final requireInteraction:Z

.field public final silent:Z

.field public final source:Ljava/lang/String;

.field public final tag:Ljava/lang/String;

.field public final text:Ljava/lang/String;

.field public final textDirection:Ljava/lang/String;

.field public final title:Ljava/lang/String;

.field public final vibrate:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 216
    new-instance v0, Lorg/mozilla/geckoview/WebNotification$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebNotification$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/WebNotification;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 203
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 204
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 205
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 206
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 207
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 208
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 209
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 210
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 211
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 212
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_2

    move v1, v2

    :cond_2
    iput-boolean v1, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    .line 213
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lorg/mozilla/geckoview/WebNotification-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebNotification;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZZ[I)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    iput-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    .line 135
    iput-object p3, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    .line 136
    iput-object p1, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    .line 137
    iput-object p4, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    .line 138
    iput-object p5, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    .line 139
    iput-object p6, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    .line 140
    iput-object p7, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    .line 141
    iput-boolean p8, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    .line 142
    const-string p1, ""

    invoke-virtual {p1, p9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p9, 0x0

    :cond_0
    iput-object p9, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    .line 143
    iput-boolean p10, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    .line 144
    iput-object p12, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    .line 145
    iput-boolean p11, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    return-void
.end method


# virtual methods
.method public click()V
    .locals 2

    .line 155
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 156
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationClick(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public dismiss()V
    .locals 2

    .line 165
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 166
    iget-object v0, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->onNotificationClose(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    const/4 p2, 0x1

    .line 182
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 183
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 184
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->tag:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 185
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->mCookie:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 186
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->text:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 187
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0x96

    if-ge p2, v0, :cond_0

    .line 188
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->imageUrl:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    goto :goto_0

    .line 190
    :cond_0
    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 192
    :goto_0
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->textDirection:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 193
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->lang:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 194
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->requireInteraction:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 195
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->source:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 196
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->silent:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 197
    iget-boolean p2, p0, Lorg/mozilla/geckoview/WebNotification;->privateBrowsing:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 198
    iget-object p2, p0, Lorg/mozilla/geckoview/WebNotification;->vibrate:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    return-void
.end method
