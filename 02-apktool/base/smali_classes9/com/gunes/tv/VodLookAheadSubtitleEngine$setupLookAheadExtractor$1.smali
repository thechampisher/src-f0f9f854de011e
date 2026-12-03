.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;->setupLookAheadExtractor(JLkotlinx/coroutines/channels/Channel;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodLookAheadSubtitleEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodLookAheadSubtitleEngine.kt\ncom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1172:1\n1#2:1173\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1",
        "Landroidx/media3/common/Player$Listener;",
        "onPlayerError",
        "",
        "error",
        "Landroidx/media3/common/PlaybackException;",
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
.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 720
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .locals 2

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 722
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u26a0\ufe0f \u00d6nden ses \u00e7\u0131kar\u0131c\u0131 ba\u011flant\u0131 uyar\u0131s\u0131 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "), canl\u0131 PCM yedek moduna ge\u00e7iliyor"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VodAiSubtitleEngine"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getUsingLiveTapFallback$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 724
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$releaseLookAheadPlayer(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    .line 725
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$getChunkChannel$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)Lkotlinx/coroutines/channels/Channel;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$setupLookAheadExtractor$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {v0, p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$activateLiveAudioTapFallback(Lcom/gunes/tv/VodLookAheadSubtitleEngine;Lkotlinx/coroutines/channels/Channel;)V

    :cond_0
    return-void
.end method
