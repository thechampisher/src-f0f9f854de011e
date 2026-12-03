.class public final Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoRuntimeManager;->warmUpHomeSession(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGhostGeckoExtractor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GhostGeckoExtractor.kt\ncom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1211:1\n1#2:1212\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1",
        "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
        "onPageStop",
        "",
        "s",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "success",
        "",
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


# direct methods
.method constructor <init>(Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    .line 375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 1

    const-string/jumbo v0, "s"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 378
    iget-object p2, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;->setLoaded(Z)V

    .line 380
    :cond_0
    invoke-static {}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->access$getPrewarmedHomeSession$p()Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    move-result-object p2

    iget-object v0, p0, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;->$entry:Lcom/gunes/tv/GhostGeckoRuntimeManager$PrewarmedHomeSession;

    if-ne p2, v0, :cond_1

    .line 381
    :try_start_0
    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object p2, p0

    check-cast p2, Lcom/gunes/tv/GhostGeckoRuntimeManager$warmUpHomeSession$task$1$1$1;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->setActive(Z)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method
