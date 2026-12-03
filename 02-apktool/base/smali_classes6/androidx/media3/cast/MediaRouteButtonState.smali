.class public final Landroidx/media3/cast/MediaRouteButtonState;
.super Ljava/lang/Object;
.source "MediaRouteButtonState.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaRouteButtonState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaRouteButtonState.kt\nandroidx/media3/cast/MediaRouteButtonState\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,44:1\n85#2:45\n117#2,2:46\n*S KotlinDebug\n*F\n+ 1 MediaRouteButtonState.kt\nandroidx/media3/cast/MediaRouteButtonState\n*L\n34#1:45\n34#1:46,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R+\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0004\u001a\u00020\u00058F@@X\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u000c"
    }
    d2 = {
        "Landroidx/media3/cast/MediaRouteButtonState;",
        "",
        "<init>",
        "()V",
        "<set-?>",
        "",
        "isPickerVisible",
        "()Z",
        "setPickerVisible$lib_cast",
        "(Z)V",
        "isPickerVisible$delegate",
        "Landroidx/compose/runtime/MutableState;",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final isPickerVisible$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/MediaRouteButtonState;->isPickerVisible$delegate:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final isPickerVisible()Z
    .locals 1

    .line 34
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonState;->isPickerVisible$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .line 45
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final setPickerVisible$lib_cast(Z)V
    .locals 1

    .line 34
    iget-object v0, p0, Landroidx/media3/cast/MediaRouteButtonState;->isPickerVisible$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 46
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method
