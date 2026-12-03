.class final Lorg/mozilla/gecko/process/ServiceUtils;
.super Ljava/lang/Object;
.source "ServiceUtils.java"


# static fields
.field private static final DEFAULT_ISOLATED_CONTENT_SERVICE_NAME_SUFFIX:Ljava/lang/String; = "0"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildIsolatedSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lorg/mozilla/gecko/process/GeckoProcessType;->CONTENT:Lorg/mozilla/gecko/process/GeckoProcessType;

    if-ne p0, v0, :cond_0

    .line 55
    const-string v0, "0"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/mozilla/gecko/process/ServiceUtils;->buildSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 59
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Lorg/mozilla/gecko/process/ServiceUtils;->buildSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs buildSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;[Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 35
    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceUtils;->startSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 37
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 38
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildSvcNamePrefix(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;
    .locals 0

    .line 69
    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceUtils;->startSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getServiceCount(Landroid/content/Context;Lorg/mozilla/gecko/process/GeckoProcessType;)I
    .locals 6

    .line 118
    invoke-static {p0}, Lorg/mozilla/gecko/process/ServiceUtils;->getServiceList(Landroid/content/Context;)[Landroid/content/pm/ServiceInfo;

    move-result-object p0

    .line 119
    invoke-static {p1}, Lorg/mozilla/gecko/process/ServiceUtils;->buildSvcNamePrefix(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;

    move-result-object p1

    .line 122
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v3, p0, v1

    .line 123
    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 128
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 129
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v4, v5, :cond_0

    .line 130
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(I)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-lez v2, :cond_3

    return v2

    .line 136
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not count "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " services in manifest"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getServiceFlags(Landroid/content/Context;Lorg/mozilla/gecko/process/GeckoProcessType;)I
    .locals 1

    .line 82
    new-instance v0, Landroid/content/ComponentName;

    invoke-static {p1}, Lorg/mozilla/gecko/process/ServiceUtils;->buildIsolatedSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 p1, 0x0

    .line 86
    :try_start_0
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object p0

    .line 88
    iget p0, p0, Landroid/content/pm/ServiceInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 90
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static getServiceList(Landroid/content/Context;)[Landroid/content/pm/ServiceInfo;
    .locals 2

    .line 100
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 101
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x4

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    return-object p0

    .line 103
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "Should not happen: Can\'t get package info of own package"

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method private static startSvcName(Lorg/mozilla/gecko/process/GeckoProcessType;)Ljava/lang/StringBuilder;
    .locals 2

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    const-class v1, Lorg/mozilla/gecko/process/GeckoChildProcessServices;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    const-string v1, "$"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-object v0
.end method
