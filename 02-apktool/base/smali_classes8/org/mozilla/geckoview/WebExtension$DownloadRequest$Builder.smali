.class Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Builder"
.end annotation


# instance fields
.field private mAllowHttpErrors:Z

.field private mConflictActionFlag:I

.field private mDownloadFlags:I

.field private mFilename:Ljava/lang/String;

.field private final mRequest:Lorg/mozilla/geckoview/WebRequest;

.field private mSaveAs:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmAllowHttpErrors(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmConflictActionFlag(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDownloadFlags(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFilename(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequest(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Lorg/mozilla/geckoview/WebRequest;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSaveAs(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    return p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/WebRequest;)V
    .locals 2

    .line 2942
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2936
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    const/4 v1, 0x0

    .line 2937
    iput-object v1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    .line 2938
    iput v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    .line 2939
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    .line 2940
    iput-boolean v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    .line 2943
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mRequest:Lorg/mozilla/geckoview/WebRequest;

    return-void
.end method


# virtual methods
.method allowHttpErrors(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 2967
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mAllowHttpErrors:Z

    return-object p0
.end method

.method build()Lorg/mozilla/geckoview/WebExtension$DownloadRequest;
    .locals 1

    .line 2972
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;-><init>(Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;)V

    return-object v0
.end method

.method conflictAction(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 2957
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mConflictActionFlag:I

    return-object p0
.end method

.method downloadFlags(I)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 2947
    iput p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mDownloadFlags:I

    return-object p0
.end method

.method filename(Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 2952
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mFilename:Ljava/lang/String;

    return-object p0
.end method

.method saveAs(Z)Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;
    .locals 0

    .line 2962
    iput-boolean p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadRequest$Builder;->mSaveAs:Z

    return-object p0
.end method
