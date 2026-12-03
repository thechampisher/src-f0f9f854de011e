.class public final Lcom/gunes/tv/GhostGeckoExtractor$setupSessionDelegates$4;
.super Ljava/lang/Object;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lorg/mozilla/geckoview/MediaSession$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoExtractor;->setupSessionDelegates(Lorg/mozilla/geckoview/GeckoSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/GhostGeckoExtractor$setupSessionDelegates$4",
        "Lorg/mozilla/geckoview/MediaSession$Delegate;",
        "onActivated",
        "",
        "session",
        "Lorg/mozilla/geckoview/GeckoSession;",
        "mediaSession",
        "Lorg/mozilla/geckoview/MediaSession;",
        "onPlay",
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
.field final synthetic this$0:Lcom/gunes/tv/GhostGeckoExtractor;


# direct methods
.method constructor <init>(Lcom/gunes/tv/GhostGeckoExtractor;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$setupSessionDelegates$4;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    .line 785
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivated(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 787
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    iget-object p2, p0, Lcom/gunes/tv/GhostGeckoExtractor$setupSessionDelegates$4;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {p2}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getCurrentActiveUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, p2, v2, v0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->notifyMediaSessionActive$default(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method

.method public onPlay(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/MediaSession;)V
    .locals 3

    const-string/jumbo v0, "session"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "mediaSession"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 791
    sget-object p1, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    iget-object p2, p0, Lcom/gunes/tv/GhostGeckoExtractor$setupSessionDelegates$4;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {p2}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getCurrentActiveUrl$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, p2, v2, v0, v1}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->notifyMediaSessionActive$default(Lcom/gunes/tv/GhostGeckoRuntimeManager;Ljava/lang/String;IILjava/lang/Object;)V

    return-void
.end method
