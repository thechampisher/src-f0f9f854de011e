.class public Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadRequest"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;,
        Lorg/mozilla/geckoview/WebExtension$DownloadRequest$ConflictActionFlags;
    }
.end annotation


# static fields
.field public static final CONFLICT_ACTION_OVERWRITE:I = 0x1

.field public static final CONFLICT_ACTION_PROMPT:I = 0x2

.field public static final CONFLICT_ACTION_UNIQUIFY:I


# instance fields
.field public final allowHttpErrors:Z

.field public final conflictActionFlag:I

.field public final downloadFlags:I

.field public final filename:Ljava/lang/String;

.field public final request:Lorg/mozilla/geckoview/WebRequest;

.field public final saveAs:Z


# direct methods
.method protected constructor <init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V
    .locals 1

    .line 2858
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2859
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmRequest(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->request:Lorg/mozilla/geckoview/WebRequest;

    .line 2860
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmDownloadFlags(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->downloadFlags:I

    .line 2861
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmFilename(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->filename:Ljava/lang/String;

    .line 2862
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmConflictActionFlag(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->conflictActionFlag:I

    .line 2863
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmSaveAs(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->saveAs:Z

    .line 2864
    invoke-static {p1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->-$$Nest$fgetmAllowHttpErrors(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->allowHttpErrors:Z

    return-void
.end method

.method static fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 8

    .line 2875
    const-string/jumbo v0, "url"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2877
    new-instance v1, Lorg/mozilla/geckoview/WebRequest$Builder;

    invoke-direct {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 2879
    const-string v0, "method"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2881
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->method(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 2883
    const-string v2, "POST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2884
    const-string v0, "body"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2885
    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/WebRequest$Builder;->body(Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    .line 2889
    :cond_0
    const-string v0, "headers"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 2891
    array-length v3, v0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    .line 2892
    const-string/jumbo v6, "value"

    invoke-virtual {v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1

    .line 2894
    const-string v6, "binaryValue"

    invoke-virtual {v5, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2896
    :cond_1
    const-string v7, "name"

    invoke-virtual {v5, v7}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v6}, Lorg/mozilla/geckoview/WebRequest$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/WebRequest$Builder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2900
    :cond_2
    invoke-virtual {v1}, Lorg/mozilla/geckoview/WebRequest$Builder;->build()Lorg/mozilla/geckoview/WebRequest;

    move-result-object v0

    .line 2903
    const-string v1, "incognito"

    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x8

    goto :goto_1

    :cond_3
    move v1, v2

    .line 2908
    :goto_1
    const-string v3, "allowHttpErrors"

    invoke-virtual {p0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 2911
    const-string v4, "conflictAction"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 2913
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    const-string v5, "prompt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "overwrite"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x2

    .line 2923
    :cond_6
    :goto_2
    const-string v4, "saveAs"

    invoke-virtual {p0, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 2925
    new-instance v5, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    invoke-direct {v5, v0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;-><init>(Lorg/mozilla/geckoview/WebRequest;)V

    const-string v0, "filename"

    .line 2926
    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 2927
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 2928
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 2929
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 2930
    invoke-virtual {p0, v3}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;

    move-result-object p0

    .line 2931
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    move-result-object p0

    return-object p0
.end method
