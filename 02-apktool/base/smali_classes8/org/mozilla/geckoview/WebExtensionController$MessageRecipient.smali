.class Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtensionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MessageRecipient"
.end annotation


# instance fields
.field public final nativeApp:Ljava/lang/String;

.field public final session:Lorg/mozilla/geckoview/GeckoSession;

.field public final webExtensionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 1688
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1689
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    .line 1690
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 1691
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method

.method private static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 1695
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 1700
    instance-of v0, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1704
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    .line 1705
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    invoke-static {v0, v2}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    .line 1706
    invoke-static {v0, v2}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1707
    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    .line 1712
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->webExtensionId:Ljava/lang/String;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->nativeApp:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;->session:Lorg/mozilla/geckoview/GeckoSession;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
