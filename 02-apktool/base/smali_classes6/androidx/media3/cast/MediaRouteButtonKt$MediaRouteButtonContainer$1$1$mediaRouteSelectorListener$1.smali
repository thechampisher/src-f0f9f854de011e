.class public final Landroidx/media3/cast/MediaRouteButtonKt$MediaRouteButtonContainer$1$1$mediaRouteSelectorListener$1;
.super Landroidx/media3/cast/Cast$MediaRouteSelectorListener;
.source "MediaRouteButton.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/cast/MediaRouteButtonKt$MediaRouteButtonContainer$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0014\u00a8\u0006\u0006"
    }
    d2 = {
        "androidx/media3/cast/MediaRouteButtonKt$MediaRouteButtonContainer$1$1$mediaRouteSelectorListener$1",
        "Landroidx/media3/cast/Cast$MediaRouteSelectorListener;",
        "onMediaRouteSelectorChanged",
        "",
        "mediaRouteSelector",
        "Landroidx/mediarouter/media/MediaRouteSelector;",
        "lib-cast"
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
.field final synthetic $selector$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/mediarouter/media/MediaRouteSelector;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/mediarouter/media/MediaRouteSelector;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Landroidx/media3/cast/MediaRouteButtonKt$MediaRouteButtonContainer$1$1$mediaRouteSelectorListener$1;->$selector$delegate:Landroidx/compose/runtime/MutableState;

    .line 181
    invoke-direct {p0}, Landroidx/media3/cast/Cast$MediaRouteSelectorListener;-><init>()V

    return-void
.end method


# virtual methods
.method protected onMediaRouteSelectorChanged(Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 1

    const-string v0, "mediaRouteSelector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonKt$MediaRouteButtonContainer$1$1$mediaRouteSelectorListener$1;->$selector$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, p1}, Landroidx/media3/cast/MediaRouteButtonKt;->access$MediaRouteButtonContainer$lambda$20(Landroidx/compose/runtime/MutableState;Landroidx/mediarouter/media/MediaRouteSelector;)V

    return-void
.end method
