.class final Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;
.super Landroidx/media3/common/ForwardingSimpleBasePlayer;
.source "PlayerService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/PlayerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ChannelNavigationPlayer"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u0083\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0003J\u0008\u0010\t\u001a\u00020\nH\u0014J$\u0010\u000b\u001a\u0006\u0012\u0002\u0008\u00030\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000eH\u0014\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;",
        "Landroidx/media3/common/ForwardingSimpleBasePlayer;",
        "initialPlayer",
        "Landroidx/media3/common/Player;",
        "<init>",
        "(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player;)V",
        "replacePlayer",
        "",
        "newPlayer",
        "getState",
        "Landroidx/media3/common/SimpleBasePlayer$State;",
        "handleSeek",
        "Lcom/google/common/util/concurrent/ListenableFuture;",
        "mediaItemIndex",
        "",
        "positionMs",
        "",
        "seekCommand",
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
.field final synthetic this$0:Lcom/gunes/tv/PlayerService;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/Player;",
            ")V"
        }
    .end annotation

    const-string v0, "initialPlayer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    iput-object p1, p0, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->this$0:Lcom/gunes/tv/PlayerService;

    .line 246
    invoke-direct {p0, p2}, Landroidx/media3/common/ForwardingSimpleBasePlayer;-><init>(Landroidx/media3/common/Player;)V

    return-void
.end method


# virtual methods
.method protected getState()Landroidx/media3/common/SimpleBasePlayer$State;
    .locals 4

    .line 256
    invoke-super {p0}, Landroidx/media3/common/ForwardingSimpleBasePlayer;->getState()Landroidx/media3/common/SimpleBasePlayer$State;

    move-result-object v0

    const-string v1, "getState(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    invoke-virtual {v0}, Landroidx/media3/common/SimpleBasePlayer$State;->buildUpon()Landroidx/media3/common/SimpleBasePlayer$State$Builder;

    move-result-object v1

    .line 258
    iget-object v2, p0, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->this$0:Lcom/gunes/tv/PlayerService;

    iget-object v0, v0, Landroidx/media3/common/SimpleBasePlayer$State;->availableCommands:Landroidx/media3/common/Player$Commands;

    const-string v3, "availableCommands"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lcom/gunes/tv/PlayerService;->access$withChannelNavigationCommands(Lcom/gunes/tv/PlayerService;Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/Player$Commands;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/media3/common/SimpleBasePlayer$State$Builder;->setAvailableCommands(Landroidx/media3/common/Player$Commands;)Landroidx/media3/common/SimpleBasePlayer$State$Builder;

    move-result-object v0

    .line 259
    invoke-virtual {v0}, Landroidx/media3/common/SimpleBasePlayer$State$Builder;->build()Landroidx/media3/common/SimpleBasePlayer$State;

    move-result-object v0

    .line 258
    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method protected handleSeek(IJI)Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJI)",
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "*>;"
        }
    .end annotation

    packed-switch p4, :pswitch_data_0

    .line 278
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/media3/common/ForwardingSimpleBasePlayer;->handleSeek(IJI)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    const-string p2, "handleSeek(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 270
    :pswitch_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->this$0:Lcom/gunes/tv/PlayerService;

    const-string p2, "com.gunes.tv.ACTION_NEXT"

    invoke-static {p1, p2}, Lcom/gunes/tv/PlayerService;->access$sendChannelNavigationBroadcast(Lcom/gunes/tv/PlayerService;Ljava/lang/String;)V

    .line 271
    invoke-static {}, Lcom/google/common/util/concurrent/Futures;->immediateVoidFuture()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 269
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 275
    :pswitch_1
    iget-object p1, p0, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->this$0:Lcom/gunes/tv/PlayerService;

    const-string p2, "com.gunes.tv.ACTION_PREV"

    invoke-static {p1, p2}, Lcom/gunes/tv/PlayerService;->access$sendChannelNavigationBroadcast(Lcom/gunes/tv/PlayerService;Ljava/lang/String;)V

    .line 276
    invoke-static {}, Lcom/google/common/util/concurrent/Futures;->immediateVoidFuture()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p1

    .line 274
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final replacePlayer(Landroidx/media3/common/Player;)V
    .locals 1

    const-string v0, "newPlayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->setPlayer(Landroidx/media3/common/Player;)V

    .line 252
    invoke-virtual {p0}, Lcom/gunes/tv/PlayerService$ChannelNavigationPlayer;->invalidateState()V

    return-void
.end method
