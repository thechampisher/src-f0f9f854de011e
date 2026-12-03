.class Lorg/mozilla/geckoview/CrashHandler$1;
.super Lorg/mozilla/geckoview/CrashHandler;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/geckoview/CrashHandler;->createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0

    .line 563
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 1

    .line 566
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    move-result-object p1

    .line 568
    const-string p2, "ProductName"

    const-string v0, "Fennec"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    const-string p2, "ProductID"

    const-string/jumbo v0, "{aa3c5121-dab2-40e2-81ca-7ea25febc110}"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 570
    const-string p2, "Version"

    const-string v0, "136.0.2"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 571
    const-string p2, "BuildID"

    const-string v0, "20250317200840"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    const-string p2, "Vendor"

    const-string v0, "Mozilla"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    const-string p2, "ReleaseChannel"

    const-string v0, "release"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 0

    .line 581
    invoke-super {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method
