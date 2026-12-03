.class public final Lorg/mozilla/geckoview/SessionPdfFileSaver;
.super Ljava/lang/Object;
.source "SessionPdfFileSaver.java"


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "GeckoPdfFileSaver"


# instance fields
.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$4PNn1nhLXbEmIk35fa_hLd_v4_A(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    return-void
.end method

.method public static createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 72
    :try_start_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoWebExecutor;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 73
    new-instance p0, Lorg/mozilla/geckoview/WebRequest;

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebRequest;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-virtual {v0, p0}, Lorg/mozilla/geckoview/GeckoWebExecutor;->fetch(Lorg/mozilla/geckoview/WebRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;

    move-object v2, p1

    move-object v5, p2

    move-object v1, p3

    move v3, p4

    move v4, p5

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver$1;-><init>(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V

    .line 76
    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 95
    const-string p1, "GeckoPdfFileSaver"

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$save$0(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const-string/jumbo v1, "url"

    .line 43
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "filename"

    .line 44
    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "originalUrl"

    .line 45
    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 41
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 40
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public save()Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebResponse;",
            ">;"
        }
    .end annotation

    .line 34
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 35
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionPdfFileSaver;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 36
    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    const-string v2, "GeckoView:PDFSave"

    const/4 v3, 0x0

    .line 37
    invoke-virtual {v1, v2, v3}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lorg/mozilla/geckoview/SessionPdfFileSaver$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/SessionPdfFileSaver;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 38
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    return-object v0
.end method
