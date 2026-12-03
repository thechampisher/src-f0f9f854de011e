.class public Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;
.super Ljava/lang/Object;
.source "ContentBlockingController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/ContentBlockingController$LogEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlockingData"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData$LogEvent;
    }
.end annotation


# instance fields
.field public final blocked:Z

.field public final category:I

.field public final count:I


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    .line 170
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->category:I

    const/4 v0, 0x0

    .line 171
    iput-boolean v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->blocked:Z

    .line 172
    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->count:I

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    const-string v0, "category"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->category:I

    .line 165
    const-string v0, "blocked"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->blocked:Z

    .line 166
    const-string v0, "count"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/ContentBlockingController$LogEntry$BlockingData;->count:I

    return-void
.end method
