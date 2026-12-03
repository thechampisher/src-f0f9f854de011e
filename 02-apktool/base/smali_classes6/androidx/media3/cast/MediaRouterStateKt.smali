.class public final Landroidx/media3/cast/MediaRouterStateKt;
.super Ljava/lang/Object;
.source "MediaRouterState.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaRouterState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaRouterState.kt\nandroidx/media3/cast/MediaRouterStateKt\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,93:1\n1047#2,6:94\n1047#2,6:100\n*S KotlinDebug\n*F\n+ 1 MediaRouterState.kt\nandroidx/media3/cast/MediaRouterStateKt\n*L\n45#1:94,6\n46#1:100,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u001d\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0001\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "rememberMediaRouterState",
        "Landroidx/media3/cast/MediaRouterState;",
        "context",
        "Landroid/content/Context;",
        "selector",
        "Landroidx/mediarouter/media/MediaRouteSelector;",
        "(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouterState;",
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
.method public static final rememberMediaRouterState(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouterState;
    .locals 3

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "selector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "C(rememberMediaRouterState)N(context,selector)44@1715L67,45@1818L30,45@1785L63:MediaRouterState.kt#rixhmv"

    const v1, 0x5cfb0a4b

    .line 44
    invoke-static {p2, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const-string v2, "androidx.media3.cast.rememberMediaRouterState (MediaRouterState.kt:43)"

    invoke-static {v1, p3, v0, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const p3, 0xa61b68e

    .line 45
    const-string v0, "CC(remember):MediaRouterState.kt#9igjgp"

    invoke-static {p2, p3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, p0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p3

    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr p3, v1

    .line 94
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez p3, :cond_1

    .line 95
    sget-object p3, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p3}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p3

    if-ne v1, p3, :cond_2

    .line 45
    :cond_1
    new-instance v1, Landroidx/media3/cast/MediaRouterState;

    invoke-direct {v1, p0, p1}, Landroidx/media3/cast/MediaRouterState;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;)V

    .line 97
    invoke-interface {p2, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 45
    :cond_2
    check-cast v1, Landroidx/media3/cast/MediaRouterState;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const p0, 0xa61c349

    .line 46
    invoke-static {p2, p0, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p2, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p0

    .line 100
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p1

    if-nez p0, :cond_3

    .line 101
    sget-object p0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p0

    if-ne p1, p0, :cond_4

    .line 46
    :cond_3
    new-instance p0, Landroidx/media3/cast/MediaRouterStateKt$rememberMediaRouterState$1$1;

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1}, Landroidx/media3/cast/MediaRouterStateKt$rememberMediaRouterState$1$1;-><init>(Landroidx/media3/cast/MediaRouterState;Lkotlin/coroutines/Continuation;)V

    move-object p1, p0

    check-cast p1, Lkotlin/jvm/functions/Function2;

    .line 103
    invoke-interface {p2, p1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 46
    :cond_4
    check-cast p1, Lkotlin/jvm/functions/Function2;

    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 p0, 0x0

    invoke-static {v1, p1, p2, p0}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 44
    :cond_5
    invoke-static {p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    return-object v1
.end method
