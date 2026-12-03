.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;
.super Ljava/lang/Object;
.source "DecoderRendererController.kt"

# interfaces
.implements Landroidx/media3/exoplayer/RendererCapabilities;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;-><init>(Landroidx/media3/exoplayer/Renderer;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u000e\u0010\u0006\u001a\u00070\u0007\u00a2\u0006\u0002\u0008\u0008H\u0096\u0001J\t\u0010\t\u001a\u00020\u0003H\u0096\u0001J\t\u0010\n\u001a\u00020\u0003H\u0096\u0001\u00a8\u0006\u000b"
    }
    d2 = {
        "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1",
        "Landroidx/media3/exoplayer/RendererCapabilities;",
        "supportsFormat",
        "",
        "format",
        "Landroidx/media3/common/Format;",
        "getName",
        "",
        "Lkotlin/jvm/internal/EnhancedNullability;",
        "getTrackType",
        "supportsMixedMimeTypeAdaptation",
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
.field private final synthetic $$delegate_0:Landroidx/media3/exoplayer/RendererCapabilities;

.field final synthetic $delegate:Landroidx/media3/exoplayer/Renderer;

.field final synthetic this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;


# direct methods
.method constructor <init>(Landroidx/media3/exoplayer/Renderer;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;)V
    .locals 0

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$delegate:Landroidx/media3/exoplayer/Renderer;

    iput-object p2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Landroidx/media3/exoplayer/Renderer;->getCapabilities()Landroidx/media3/exoplayer/RendererCapabilities;

    move-result-object p1

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$$delegate_0:Landroidx/media3/exoplayer/RendererCapabilities;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$$delegate_0:Landroidx/media3/exoplayer/RendererCapabilities;

    invoke-interface {v0}, Landroidx/media3/exoplayer/RendererCapabilities;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getName(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public getTrackType()I
    .locals 1

    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$$delegate_0:Landroidx/media3/exoplayer/RendererCapabilities;

    invoke-interface {v0}, Landroidx/media3/exoplayer/RendererCapabilities;->getTrackType()I

    move-result v0

    return v0
.end method

.method public supportsFormat(Landroidx/media3/common/Format;)I
    .locals 1

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->this$0:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;

    invoke-virtual {v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->isEnabled()Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$delegate:Landroidx/media3/exoplayer/Renderer;

    invoke-interface {v0}, Landroidx/media3/exoplayer/Renderer;->getCapabilities()Landroidx/media3/exoplayer/RendererCapabilities;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/RendererCapabilities;->supportsFormat(Landroidx/media3/common/Format;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    .line 111
    invoke-static {p1}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method

.method public supportsMixedMimeTypeAdaptation()I
    .locals 1

    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;->$$delegate_0:Landroidx/media3/exoplayer/RendererCapabilities;

    invoke-interface {v0}, Landroidx/media3/exoplayer/RendererCapabilities;->supportsMixedMimeTypeAdaptation()I

    move-result v0

    return v0
.end method
