.class public final Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;
.super Ljava/lang/Object;
.source "VodLookAheadSubtitleEngine.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodLookAheadSubtitleEngine;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J \u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1",
        "Landroidx/media3/common/Player$Listener;",
        "onTracksChanged",
        "",
        "tracks",
        "Landroidx/media3/common/Tracks;",
        "onPositionDiscontinuity",
        "oldPosition",
        "Landroidx/media3/common/Player$PositionInfo;",
        "newPosition",
        "reason",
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
.field final synthetic this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPositionDiscontinuity(Landroidx/media3/common/Player$PositionInfo;Landroidx/media3/common/Player$PositionInfo;I)V
    .locals 5

    const-string v0, "oldPosition"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newPosition"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    iget-wide v1, p2, Landroidx/media3/common/Player$PositionInfo;->positionMs:J

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$setCachedMainPlayerPosMs$p(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    .line 172
    iget-object v0, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    const/4 v0, 0x2

    if-eq p3, v0, :cond_1

    goto :goto_0

    .line 174
    :cond_1
    iget-wide p2, p2, Landroidx/media3/common/Player$PositionInfo;->positionMs:J

    invoke-static {p2, p3, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p2

    .line 175
    iget-wide v0, p1, Landroidx/media3/common/Player$PositionInfo;->positionMs:J

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x1194

    cmp-long p1, v0, v2

    if-ltz p1, :cond_2

    .line 176
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1, p2, p3}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$realignExtractorToPosition(Lcom/gunes/tv/VodLookAheadSubtitleEngine;J)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onTracksChanged(Landroidx/media3/common/Tracks;)V
    .locals 1

    const-string/jumbo v0, "tracks"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    iget-object p1, p0, Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;->this$0:Lcom/gunes/tv/VodLookAheadSubtitleEngine;

    invoke-static {p1}, Lcom/gunes/tv/VodLookAheadSubtitleEngine;->access$refreshMainThreadSnapshots(Lcom/gunes/tv/VodLookAheadSubtitleEngine;)V

    return-void
.end method
