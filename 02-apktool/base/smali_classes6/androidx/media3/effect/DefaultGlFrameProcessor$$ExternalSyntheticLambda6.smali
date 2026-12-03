.class public final synthetic Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/effect/DefaultGlFrameProcessor;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;->f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;

    iput-object p2, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;->f$0:Landroidx/media3/effect/DefaultGlFrameProcessor;

    iget-object v1, p0, Landroidx/media3/effect/DefaultGlFrameProcessor$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1}, Landroidx/media3/effect/DefaultGlFrameProcessor;->lambda$queue$2$androidx-media3-effect-DefaultGlFrameProcessor(Ljava/util/List;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
