.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoRuntimeManager;->warmUpHomeSession(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2",
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        "onCrash",
        "",
        "s",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "onKill",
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


# instance fields
.field final synthetic $entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

.field final synthetic $this_runCatching:Lcom/gunes/tv/GhostGeckoRuntimeManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;Lcom/gunes/tv/GhostGeckoRuntimeManager;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    iput-object p2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;->$this_runCatching:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    .line 385
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCrash(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    const-string/jumbo v0, "s"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 387
    invoke-static {}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$getPrewarmedHomeSession$p()Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$setPrewarmedHomeSession$p(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;)V

    :cond_0
    return-void
.end method

.method public onKill(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    const-string/jumbo v0, "s"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 390
    invoke-static {}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$getPrewarmedHomeSession$p()Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$2;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$setPrewarmedHomeSession$p(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;)V

    :cond_0
    return-void
.end method
