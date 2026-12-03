.class public Lorg/mozilla/geckoview/WebExtension$DownloadInitData;
.super Ljava/lang/Object;
.source "WebExtension.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebExtension;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DownloadInitData"
.end annotation


# instance fields
.field public final download:Lorg/mozilla/geckoview/WebExtension$Download;

.field public final initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/WebExtension$Download;Lorg/mozilla/geckoview/WebExtension$Download$Info;)V
    .locals 0

    .line 2982
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2983
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    .line 2984
    iput-object p2, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    return-void
.end method
