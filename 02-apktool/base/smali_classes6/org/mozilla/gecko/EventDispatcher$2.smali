.class Lorg/mozilla/gecko/EventDispatcher$2;
.super Lorg/mozilla/gecko/EventDispatcher$CallbackResult;
.source "EventDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/EventDispatcher;->query(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/gecko/EventDispatcher$CallbackResult<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/EventDispatcher;


# direct methods
.method constructor <init>(Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 1

    .line 334
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$2;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;-><init>(Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/gecko/EventDispatcher-IA;)V

    return-void
.end method


# virtual methods
.method public sendSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 338
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/EventDispatcher$2;->complete(Ljava/lang/Object;)V

    return-void
.end method
