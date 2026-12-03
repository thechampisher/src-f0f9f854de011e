.class public Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Highlight"
.end annotation


# instance fields
.field public final appearance:[Ljava/lang/String;

.field public final competitiveness:[Ljava/lang/String;

.field public final price:[Ljava/lang/String;

.field public final quality:[Ljava/lang/String;

.field public final shipping:[Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 4059
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 4060
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->quality:[Ljava/lang/String;

    .line 4061
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->price:[Ljava/lang/String;

    .line 4062
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->shipping:[Ljava/lang/String;

    .line 4063
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->appearance:[Ljava/lang/String;

    .line 4064
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->competitiveness:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 4050
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4051
    const-string v0, "quality"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->quality:[Ljava/lang/String;

    .line 4052
    const-string v0, "price"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->price:[Ljava/lang/String;

    .line 4053
    const-string v0, "shipping"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->shipping:[Ljava/lang/String;

    .line 4054
    const-string v0, "packaging/appearance"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->appearance:[Ljava/lang/String;

    .line 4055
    const-string v0, "competitiveness"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$ReviewAnalysis$Highlight;->competitiveness:[Ljava/lang/String;

    return-void
.end method
