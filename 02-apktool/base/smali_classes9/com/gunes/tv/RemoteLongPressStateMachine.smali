.class public final Lcom/gunes/tv/RemoteLongPressStateMachine;
.super Ljava/lang/Object;
.source "RemoteLongPressHandler.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\nJ\u000e\u0010\u0010\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0007J\u000e\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0007J\u000e\u0010\u0012\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0007J\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/RemoteLongPressStateMachine;",
        "",
        "timeoutMs",
        "",
        "<init>",
        "(J)V",
        "activeKeyCode",
        "",
        "Ljava/lang/Integer;",
        "longPressTriggered",
        "",
        "onKeyDown",
        "Lcom/gunes/tv/RemoteLongPressDecision;",
        "keyCode",
        "repeatCount",
        "isLongPress",
        "onKeyUp",
        "onTimeout",
        "forceLongPress",
        "cancel",
        "",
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
.field public static final $stable:I = 0x8


# instance fields
.field private activeKeyCode:Ljava/lang/Integer;

.field private longPressTriggered:Z

.field private final timeoutMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/gunes/tv/RemoteLongPressStateMachine;-><init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(J)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-wide p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->timeoutMs:J

    return-void
.end method

.method public synthetic constructor <init>(JILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const-wide/16 p1, 0x1f4

    .line 63
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/RemoteLongPressStateMachine;-><init>(J)V

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    return-void
.end method

.method public final forceLongPress(I)Lcom/gunes/tv/RemoteLongPressDecision;
    .locals 7

    .line 126
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_1

    .line 127
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    .line 129
    :cond_1
    iget-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    if-eqz p1, :cond_2

    .line 130
    new-instance v0, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    :cond_2
    const/4 p1, 0x1

    .line 132
    iput-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 133
    new-instance v0, Lcom/gunes/tv/RemoteLongPressDecision;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public final onKeyDown(IIZ)Lcom/gunes/tv/RemoteLongPressDecision;
    .locals 11

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_1

    :goto_0
    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    if-eqz v5, :cond_2

    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    .line 77
    iput-boolean v2, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 80
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_4

    .line 81
    :goto_2
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    .line 82
    iput-boolean v2, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 83
    new-instance v3, Lcom/gunes/tv/RemoteLongPressDecision;

    .line 85
    iget-wide p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->timeoutMs:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/16 v8, 0x9

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    .line 83
    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 89
    :cond_4
    iget-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    if-nez p1, :cond_6

    if-nez p3, :cond_5

    if-lez p2, :cond_6

    .line 90
    :cond_5
    iput-boolean v1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 91
    new-instance v2, Lcom/gunes/tv/RemoteLongPressDecision;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    :cond_6
    if-nez p1, :cond_8

    if-lez p2, :cond_7

    goto :goto_3

    .line 101
    :cond_7
    new-instance v3, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v8, 0xf

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 99
    :cond_8
    :goto_3
    new-instance v4, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v9, 0xe

    const/4 v10, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v4
.end method

.method public final onKeyUp(I)Lcom/gunes/tv/RemoteLongPressDecision;
    .locals 9

    .line 106
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, p1, :cond_1

    :goto_0
    new-instance v1, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    .line 107
    :cond_1
    iget-boolean v3, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    const/4 p1, 0x0

    .line 108
    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    const/4 p1, 0x0

    .line 109
    iput-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 110
    new-instance v2, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2
.end method

.method public final onTimeout(I)Lcom/gunes/tv/RemoteLongPressDecision;
    .locals 8

    .line 117
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->activeKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_2

    iget-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    .line 118
    iput-boolean p1, p0, Lcom/gunes/tv/RemoteLongPressStateMachine;->longPressTriggered:Z

    .line 119
    new-instance v0, Lcom/gunes/tv/RemoteLongPressDecision;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 117
    :cond_2
    :goto_0
    new-instance v1, Lcom/gunes/tv/RemoteLongPressDecision;

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/gunes/tv/RemoteLongPressDecision;-><init>(ZZLjava/lang/Long;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method
