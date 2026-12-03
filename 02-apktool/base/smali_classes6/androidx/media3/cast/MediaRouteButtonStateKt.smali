.class public final Landroidx/media3/cast/MediaRouteButtonStateKt;
.super Ljava/lang/Object;
.source "MediaRouteButtonState.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaRouteButtonState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaRouteButtonState.kt\nandroidx/media3/cast/MediaRouteButtonStateKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,44:1\n1047#2,6:45\n*S KotlinDebug\n*F\n+ 1 MediaRouteButtonState.kt\nandroidx/media3/cast/MediaRouteButtonStateKt\n*L\n42#1:45,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0007\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "rememberMediaRouteButtonState",
        "Landroidx/media3/cast/MediaRouteButtonState;",
        "(Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouteButtonState;",
        "lib-cast"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final rememberMediaRouteButtonState(Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouteButtonState;
    .locals 3

    const-string v0, "C(rememberMediaRouteButtonState)41@1447L36:MediaRouteButtonState.kt#rixhmv"

    const v1, -0x7d949412

    .line 41
    invoke-static {p0, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.media3.cast.rememberMediaRouteButtonState (MediaRouteButtonState.kt:40)"

    invoke-static {v1, p1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const p1, -0x6abfcb8e

    const-string v0, "CC(remember):MediaRouteButtonState.kt#9igjgp"

    .line 42
    invoke-static {p0, p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 45
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p1

    .line 46
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 42
    new-instance p1, Landroidx/media3/cast/MediaRouteButtonState;

    invoke-direct {p1}, Landroidx/media3/cast/MediaRouteButtonState;-><init>()V

    .line 48
    invoke-interface {p0, p1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 42
    :cond_1
    check-cast p1, Landroidx/media3/cast/MediaRouteButtonState;

    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 41
    :cond_2
    invoke-static {p0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object p1
.end method
