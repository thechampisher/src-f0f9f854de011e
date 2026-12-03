.class abstract Lorg/mozilla/gecko/EventDispatcher$CallbackResult;
.super Lorg/mozilla/geckoview/GeckoResult;
.source "EventDispatcher.java"

# interfaces
.implements Lorg/mozilla/gecko/util/EventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/EventDispatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "CallbackResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/mozilla/geckoview/GeckoResult<",
        "TT;>;",
        "Lorg/mozilla/gecko/util/EventCallback;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/gecko/EventDispatcher;


# direct methods
.method private constructor <init>(Lorg/mozilla/gecko/EventDispatcher;)V
    .locals 0

    .line 223
    iput-object p1, p0, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/gecko/EventDispatcher-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    return-void
.end method


# virtual methods
.method public sendError(Ljava/lang/Object;)V
    .locals 2

    .line 226
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher$QueryException;

    iget-object v1, p0, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->this$0:Lorg/mozilla/gecko/EventDispatcher;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher$QueryException;-><init>(Lorg/mozilla/gecko/EventDispatcher;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/EventDispatcher$CallbackResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method
