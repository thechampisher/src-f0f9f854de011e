.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;
.super Landroidx/media3/exoplayer/ForwardingRenderer;
.source "DecoderRendererController.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000*\u0001\u000b\u0008\u0001\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0008\u0010\r\u001a\u00020\u000eH\u0016R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\tR\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000c\u00a8\u0006\u000f"
    }
    d2 = {
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;",
        "Landroidx/media3/exoplayer/ForwardingRenderer;",
        "delegate",
        "Landroidx/media3/exoplayer/Renderer;",
        "isEnabled",
        "Lkotlin/Function0;",
        "",
        "<init>",
        "(Landroidx/media3/exoplayer/Renderer;Lkotlin/jvm/functions/Function0;)V",
        "()Lkotlin/jvm/functions/Function0;",
        "modeAwareCapabilities",
        "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;",
        "getCapabilities",
        "Landroidx/media3/exoplayer/RendererCapabilities;",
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
.field private final isEnabled:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final modeAwareCapabilities:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/Renderer;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/Renderer;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "delegate"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isEnabled"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ForwardingRenderer;-><init>(Landroidx/media3/exoplayer/Renderer;)V

    .line 105
    iput-object p2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->isEnabled:Lkotlin/jvm/functions/Function0;

    .line 108
    new-instance p2, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;

    invoke-direct {p2, p1, p0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;-><init>(Landroidx/media3/exoplayer/Renderer;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;)V

    iput-object p2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->modeAwareCapabilities:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;

    return-void
.end method


# virtual methods
.method public getCapabilities()Landroidx/media3/exoplayer/RendererCapabilities;
    .locals 1

    .line 114
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->modeAwareCapabilities:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;

    check-cast v0, Landroidx/media3/exoplayer/RendererCapabilities;

    return-object v0
.end method

.method public final isEnabled()Lkotlin/jvm/functions/Function0;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->isEnabled:Lkotlin/jvm/functions/Function0;

    return-object v0
.end method
