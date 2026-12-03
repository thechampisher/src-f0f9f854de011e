.class public final Lcom/gunes/tv/RemoteLongPressHandler;
.super Ljava/lang/Object;
.source "RemoteLongPressHandler.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/RemoteLongPressHandler$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0018J\u000e\u0010\u0019\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0006J\u0006\u0010\u001a\u001a\u00020\tJ\u0018\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0016\u001a\u00020\u0006H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0010\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "",
        "hostView",
        "Landroid/view/View;",
        "supportedKeys",
        "",
        "",
        "onLongPress",
        "Lkotlin/Function1;",
        "",
        "timeoutMs",
        "",
        "<init>",
        "(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;J)V",
        "stateMachine",
        "Lcom/gunes/tv/RemoteLongPressStateMachine;",
        "scheduledKeyCode",
        "Ljava/lang/Integer;",
        "timeoutRunnable",
        "Ljava/lang/Runnable;",
        "handle",
        "",
        "keyCode",
        "event",
        "Landroid/view/KeyEvent;",
        "forceLongPress",
        "cancel",
        "applyDecision",
        "decision",
        "Lcom/gunes/tv/RemoteLongPressDecision;",
        "Companion",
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


# static fields
.field public static final $stable:I

.field private static final CENTER_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/gunes/tv/RemoteLongPressHandler$Companion;

.field private static final DPAD_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final hostView:Landroid/view/View;

.field private final onLongPress:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private scheduledKeyCode:Ljava/lang/Integer;

.field private final stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

.field private final supportedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final timeoutRunnable:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$sbPuON_DfEPI947YAh5_SK2X6dU(Lcom/gunes/tv/RemoteLongPressHandler;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable$lambda$0(Lcom/gunes/tv/RemoteLongPressHandler;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/gunes/tv/RemoteLongPressHandler$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/RemoteLongPressHandler$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/RemoteLongPressHandler;->Companion:Lcom/gunes/tv/RemoteLongPressHandler$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/RemoteLongPressHandler;->$stable:I

    const/16 v0, 0x17

    .line 217
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v0, 0x42

    .line 218
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Integer;

    move-result-object v0

    .line 216
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteLongPressHandler;->CENTER_KEYS:Ljava/util/Set;

    const/16 v0, 0x15

    .line 222
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v0, 0x16

    .line 223
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v0, 0x13

    .line 224
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v0, 0x14

    .line 225
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 227
    filled-new-array/range {v1 .. v6}, [Ljava/lang/Integer;

    move-result-object v0

    .line 221
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/RemoteLongPressHandler;->DPAD_KEYS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;J)V"
        }
    .end annotation

    const-string v0, "hostView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "supportedKeys"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLongPress"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 147
    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->hostView:Landroid/view/View;

    .line 148
    iput-object p2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->supportedKeys:Ljava/util/Set;

    .line 149
    iput-object p3, p0, Lcom/gunes/tv/RemoteLongPressHandler;->onLongPress:Lkotlin/jvm/functions/Function1;

    .line 152
    new-instance p1, Lcom/gunes/tv/RemoteLongPressStateMachine;

    invoke-direct {p1, p4, p5}, Lcom/gunes/tv/RemoteLongPressStateMachine;-><init>(J)V

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    .line 154
    new-instance p1, Lcom/gunes/tv/RemoteLongPressHandler$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/gunes/tv/RemoteLongPressHandler$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/RemoteLongPressHandler;)V

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    .line 150
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result p4

    int-to-long p4, p4

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    .line 146
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/RemoteLongPressHandler;-><init>(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;J)V

    return-void
.end method

.method public static final synthetic access$getCENTER_KEYS$cp()Ljava/util/Set;
    .locals 1

    .line 146
    sget-object v0, Lcom/gunes/tv/RemoteLongPressHandler;->CENTER_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getDPAD_KEYS$cp()Ljava/util/Set;
    .locals 1

    .line 146
    sget-object v0, Lcom/gunes/tv/RemoteLongPressHandler;->DPAD_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method private final applyDecision(Lcom/gunes/tv/RemoteLongPressDecision;I)Z
    .locals 4

    .line 196
    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressDecision;->getCancelPending()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->hostView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 198
    iput-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    .line 200
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressDecision;->getScheduleDelayMs()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 201
    iget-object v2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    if-eqz v2, :cond_1

    .line 202
    iget-object v2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->hostView:Landroid/view/View;

    iget-object v3, p0, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 204
    :cond_1
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    .line 205
    iget-object v2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->hostView:Landroid/view/View;

    iget-object v3, p0, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 207
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressDecision;->getTriggerLongPress()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 208
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/ConsistentLongClickState;->claimForRemoteLongClick(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 209
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->onLongPress:Lkotlin/jvm/functions/Function1;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/RemoteLongPressDecision;->getConsume()Z

    move-result p1

    return p1
.end method

.method private static final timeoutRunnable$lambda$0(Lcom/gunes/tv/RemoteLongPressHandler;)V
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    .line 156
    iput-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    .line 157
    iget-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/RemoteLongPressStateMachine;->onTimeout(I)Lcom/gunes/tv/RemoteLongPressDecision;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/gunes/tv/RemoteLongPressHandler;->applyDecision(Lcom/gunes/tv/RemoteLongPressDecision;I)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 2

    .line 185
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 186
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->hostView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandler;->timeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v0, 0x0

    .line 187
    iput-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->scheduledKeyCode:Ljava/lang/Integer;

    .line 189
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressStateMachine;->cancel()V

    return-void
.end method

.method public final forceLongPress(I)Z
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->supportedKeys:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 180
    :cond_0
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    invoke-virtual {v0, p1, v1}, Lcom/gunes/tv/ConsistentLongClickState;->onRemoteKeyDown(II)V

    .line 181
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/RemoteLongPressStateMachine;->forceLongPress(I)Lcom/gunes/tv/RemoteLongPressDecision;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandler;->applyDecision(Lcom/gunes/tv/RemoteLongPressDecision;I)Z

    move-result p1

    return p1
.end method

.method public final handle(ILandroid/view/KeyEvent;)Z
    .locals 4

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->supportedKeys:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 162
    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 164
    :cond_1
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/ConsistentLongClickState;->onRemoteKeyUp(I)V

    goto :goto_0

    .line 163
    :cond_2
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v3

    invoke-virtual {v0, p1, v3}, Lcom/gunes/tv/ConsistentLongClickState;->onRemoteKeyDown(II)V

    .line 166
    :goto_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_3

    return v1

    .line 172
    :cond_3
    iget-object p2, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    invoke-virtual {p2, p1}, Lcom/gunes/tv/RemoteLongPressStateMachine;->onKeyUp(I)Lcom/gunes/tv/RemoteLongPressDecision;

    move-result-object p2

    goto :goto_1

    .line 167
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandler;->stateMachine:Lcom/gunes/tv/RemoteLongPressStateMachine;

    .line 169
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    .line 170
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    .line 167
    invoke-virtual {v0, p1, v1, p2}, Lcom/gunes/tv/RemoteLongPressStateMachine;->onKeyDown(IIZ)Lcom/gunes/tv/RemoteLongPressDecision;

    move-result-object p2

    .line 175
    :goto_1
    invoke-direct {p0, p2, p1}, Lcom/gunes/tv/RemoteLongPressHandler;->applyDecision(Lcom/gunes/tv/RemoteLongPressDecision;I)Z

    move-result p1

    return p1
.end method
