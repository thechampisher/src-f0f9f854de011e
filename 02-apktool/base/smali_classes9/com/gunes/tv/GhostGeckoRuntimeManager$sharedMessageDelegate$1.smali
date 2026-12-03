.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$MessageDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GhostGeckoRuntimeManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J(\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u000e"
    }
    d2 = {
        "com/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1",
        "Lorg/mozilla/geckoview/WebExtension$MessageDelegate;",
        "onMessage",
        "Lorg/mozilla/geckoview/GeckoResult;",
        "",
        "nativeApp",
        "",
        "message",
        "sender",
        "Lorg/mozilla/geckoview/WebExtension$MessageSender;",
        "onConnect",
        "",
        "port",
        "Lorg/mozilla/geckoview/WebExtension$Port;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 4

    const-string v0, "port"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-static {p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$setActivePort$p(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 217
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-virtual {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->pushRemoteConfigToExtension()V

    .line 218
    invoke-static {}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$getActiveExtractorCount$p()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_0

    .line 219
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 220
    const-string/jumbo v2, "type"

    const-string/jumbo v3, "set_extractor_mode"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 221
    const-string v2, "aggressive"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 219
    invoke-static {v0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$postToExtension(Lcom/gunes/tv/GhostGeckoRuntimeManager;Lorg/json/JSONObject;)V

    .line 224
    :cond_0
    new-instance v0, Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1$onConnect$2;

    invoke-direct {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1$onConnect$2;-><init>()V

    check-cast v0, Lorg/mozilla/geckoview/WebExtension$PortDelegate;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtension$Port;->setDelegate(Lorg/mozilla/geckoview/WebExtension$PortDelegate;)V

    return-void
.end method

.method public onMessage(Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$MessageSender;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lorg/mozilla/geckoview/WebExtension$MessageSender;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string v0, "nativeApp"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "message"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "sender"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-static {p1, p2}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$dispatchExtensionMessage(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/Object;)V

    .line 212
    const-string p1, "ok"

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
