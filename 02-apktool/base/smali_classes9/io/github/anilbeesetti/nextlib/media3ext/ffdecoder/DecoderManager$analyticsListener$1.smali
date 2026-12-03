.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;
.super Ljava/lang/Object;
.source "DecoderManager.kt"

# interfaces
.implements Landroidx/media3/exoplayer/analytics/AnalyticsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000;\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J(\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0016J(\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0016J\"\u0010\u000c\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\"\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\u0018\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0018\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u0014H\u0016\u00a8\u0006\u0016"
    }
    d2 = {
        "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1",
        "Landroidx/media3/exoplayer/analytics/AnalyticsListener;",
        "onVideoDecoderInitialized",
        "",
        "eventTime",
        "Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;",
        "decoderName",
        "",
        "initializedTimestampMs",
        "",
        "initializationDurationMs",
        "onAudioDecoderInitialized",
        "onVideoInputFormatChanged",
        "format",
        "Landroidx/media3/common/Format;",
        "decoderReuseEvaluation",
        "Landroidx/media3/exoplayer/DecoderReuseEvaluation;",
        "onAudioInputFormatChanged",
        "onVideoDisabled",
        "decoderCounters",
        "Landroidx/media3/exoplayer/DecoderCounters;",
        "onAudioDisabled",
        "media3ext"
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
.field final synthetic this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;


# direct methods
.method constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;)V
    .locals 0

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDecoderInitialized(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Ljava/lang/String;JJ)V
    .locals 0

    const-string p3, "eventTime"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "decoderName"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object p3

    invoke-virtual {p3, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->activeMode(Ljava/lang/String;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p2

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveAudioMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public onAudioDisabled(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Landroidx/media3/exoplayer/DecoderCounters;)V
    .locals 1

    const-string v0, "eventTime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "decoderCounters"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveAudioMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public onAudioInputFormatChanged(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Landroidx/media3/common/Format;Landroidx/media3/exoplayer/DecoderReuseEvaluation;)V
    .locals 1

    const-string v0, "eventTime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "format"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 81
    iget p1, p3, Landroidx/media3/exoplayer/DecoderReuseEvaluation;->result:I

    if-eqz p1, :cond_0

    .line 82
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object p2

    iget-object p3, p3, Landroidx/media3/exoplayer/DecoderReuseEvaluation;->decoderName:Ljava/lang/String;

    const-string v0, "decoderName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->activeMode(Ljava/lang/String;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p2

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveAudioMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    :cond_0
    return-void
.end method

.method public onVideoDecoderInitialized(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Ljava/lang/String;JJ)V
    .locals 0

    const-string p3, "eventTime"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "decoderName"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object p3

    invoke-virtual {p3, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->activeMode(Ljava/lang/String;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p2

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveVideoMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public onVideoDisabled(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Landroidx/media3/exoplayer/DecoderCounters;)V
    .locals 1

    const-string v0, "eventTime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "decoderCounters"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveVideoMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public onVideoInputFormatChanged(Landroidx/media3/exoplayer/analytics/AnalyticsListener$EventTime;Landroidx/media3/common/Format;Landroidx/media3/exoplayer/DecoderReuseEvaluation;)V
    .locals 1

    const-string v0, "eventTime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "format"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 71
    iget p1, p3, Landroidx/media3/exoplayer/DecoderReuseEvaluation;->result:I

    if-eqz p1, :cond_0

    .line 72
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    invoke-virtual {p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object p2

    iget-object p3, p3, Landroidx/media3/exoplayer/DecoderReuseEvaluation;->decoderName:Ljava/lang/String;

    const-string v0, "decoderName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->activeMode(Ljava/lang/String;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p2

    invoke-static {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->access$setActiveVideoMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    :cond_0
    return-void
.end method
