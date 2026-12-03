.class Lorg/mozilla/gecko/GeckoJavaSampler$Frame;
.super Ljava/lang/Object;
.source "GeckoJavaSampler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/GeckoJavaSampler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Frame"
.end annotation


# instance fields
.field public final className:Ljava/lang/String;

.field public final methodName:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput-object p1, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->methodName:Ljava/lang/String;

    .line 147
    iput-object p2, p0, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;->className:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoJavaSampler-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/gecko/GeckoJavaSampler$Frame;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
