.class public Lorg/mozilla/geckoview/WebExtension$InstallException;
.super Ljava/lang/Exception;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InstallException"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$InstallException$StateCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$ErrorCodes;,
        Lorg/mozilla/geckoview/WebExtension$InstallException$Codes;
    }
.end annotation


# instance fields
.field public final code:I

.field public final extensionId:Ljava/lang/String;

.field public final extensionName:Ljava/lang/String;

.field public final extensionVersion:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 1655
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const/4 v0, -0x1

    .line 1656
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    const/4 v0, 0x0

    .line 1657
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1658
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1659
    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    .line 1695
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1696
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    const/4 p1, 0x0

    .line 1697
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1698
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1699
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 1688
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1689
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    const/4 p1, 0x0

    .line 1690
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1691
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1692
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1681
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1682
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1683
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1684
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    const/4 p1, 0x0

    .line 1685
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1671
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 1672
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    .line 1673
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionId:Ljava/lang/String;

    .line 1674
    iput-object p3, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionName:Ljava/lang/String;

    .line 1675
    iput-object p4, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->extensionVersion:Ljava/lang/String;

    return-void
.end method

.method static fromQueryException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 3

    .line 1600
    check-cast p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    .line 1602
    iget-object p0, p0, Lorg/mozilla/gecko/EventDispatcher$QueryException;->data:Ljava/lang/Object;

    .line 1603
    instance-of v0, p0, Lorg/mozilla/gecko/util/GeckoBundle;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "installError"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1605
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 1606
    const-string v1, "state"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    if-nez p0, :cond_0

    const/16 v2, 0xc

    if-ne v1, v2, :cond_0

    .line 1607
    const-string v2, "cancelledByUser"

    .line 1609
    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, -0x64

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    const/4 v0, 0x7

    if-ne v1, v0, :cond_1

    const/16 p0, -0x65

    .line 1614
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(I)V

    return-object v0

    .line 1616
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 1664
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "InstallException: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lorg/mozilla/geckoview/WebExtension$InstallException;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
