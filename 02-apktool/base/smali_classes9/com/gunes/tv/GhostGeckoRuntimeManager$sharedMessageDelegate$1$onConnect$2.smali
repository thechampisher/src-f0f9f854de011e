.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1$onConnect$2;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lorg/mozilla/geckoview/WebExtension$PortDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/GhostGeckoRuntimeManager$sharedMessageDelegate$1$onConnect$2",
        "Lorg/mozilla/geckoview/WebExtension$PortDelegate;",
        "onPortMessage",
        "",
        "message",
        "",
        "port",
        "Lorg/mozilla/geckoview/WebExtension$Port;",
        "onDisconnect",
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

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisconnect(Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 1

    const-string v0, "port"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    invoke-static {}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$getActivePort$p()Lorg/mozilla/geckoview/WebExtension$Port;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 231
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$setActivePort$p(Lorg/mozilla/geckoview/WebExtension$Port;)V

    :cond_0
    return-void
.end method

.method public onPortMessage(Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$Port;)V
    .locals 1

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "port"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    sget-object p2, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-static {p2, p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$dispatchExtensionMessage(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/Object;)V

    return-void
.end method
