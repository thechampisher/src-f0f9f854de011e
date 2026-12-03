.class Lorg/mozilla/gecko/EventDispatcher$Message;
.super Ljava/lang/Object;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/EventDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Message"
.end annotation


# instance fields
.field final bundle:Lorg/mozilla/gecko/util/GeckoBundle;

.field final callback:Lorg/mozilla/gecko/util/EventCallback;

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$Message;->type:Ljava/lang/String;

    .line 51
    iput-object p2, p0, Lorg/mozilla/gecko/EventDispatcher$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 52
    iput-object p3, p0, Lorg/mozilla/gecko/EventDispatcher$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    return-void
.end method
