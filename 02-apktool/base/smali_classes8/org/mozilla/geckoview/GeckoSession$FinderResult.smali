.class public Lorg/mozilla/geckoview/GeckoSession$FinderResult;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FinderResult"
.end annotation


# instance fields
.field public final clientRect:Landroid/graphics/RectF;

.field public final current:I

.field public final flags:I

.field public final found:Z

.field public final linkUri:Ljava/lang/String;

.field public final searchString:Ljava/lang/String;

.field public final total:I

.field public final wrapped:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 2559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2560
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->found:Z

    .line 2561
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->wrapped:Z

    .line 2562
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->current:I

    .line 2563
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    .line 2564
    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->flags:I

    .line 2565
    const-string v0, ""

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->searchString:Ljava/lang/String;

    .line 2566
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->linkUri:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2567
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->clientRect:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 2547
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2548
    const-string v0, "found"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->found:Z

    .line 2549
    const-string/jumbo v0, "wrapped"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->wrapped:Z

    .line 2550
    const-string v0, "current"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->current:I

    .line 2551
    const-string v0, "total"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->total:I

    .line 2552
    const-string v0, "searchString"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->searchString:Ljava/lang/String;

    .line 2553
    const-string v0, "flags"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionFinder;->getFlagsFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->flags:I

    .line 2554
    const-string v0, "linkURL"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->linkUri:Ljava/lang/String;

    .line 2555
    const-string v0, "clientRect"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getRectF(Ljava/lang/String;)Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$FinderResult;->clientRect:Landroid/graphics/RectF;

    return-void
.end method
