.class final Lcom/gunes/tv/ConsistentLongClickState;
.super Ljava/lang/Object;
.source "RemoteLongPressHandler.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0008\u0008\u00c2\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\u0005J\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u0005J\u0006\u0010\u000f\u001a\u00020\u0008J\u0006\u0010\u0010\u001a\u00020\nJ\u0008\u0010\u0011\u001a\u00020\u0008H\u0002R\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/gunes/tv/ConsistentLongClickState;",
        "",
        "<init>",
        "()V",
        "activeRemoteKeyCode",
        "",
        "Ljava/lang/Integer;",
        "longClickHandledForActiveRemoteKey",
        "",
        "onRemoteKeyDown",
        "",
        "keyCode",
        "repeatCount",
        "onRemoteKeyUp",
        "claimForRemoteLongClick",
        "claimForFrameworkLongClick",
        "reset",
        "claimForActiveRemoteKey",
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
.field public static final INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

.field private static activeRemoteKeyCode:Ljava/lang/Integer;

.field private static longClickHandledForActiveRemoteKey:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/ConsistentLongClickState;

    invoke-direct {v0}, Lcom/gunes/tv/ConsistentLongClickState;-><init>()V

    sput-object v0, Lcom/gunes/tv/ConsistentLongClickState;->INSTANCE:Lcom/gunes/tv/ConsistentLongClickState;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final claimForActiveRemoteKey()Z
    .locals 1

    .line 57
    sget-boolean v0, Lcom/gunes/tv/ConsistentLongClickState;->longClickHandledForActiveRemoteKey:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    .line 58
    sput-boolean v0, Lcom/gunes/tv/ConsistentLongClickState;->longClickHandledForActiveRemoteKey:Z

    return v0
.end method


# virtual methods
.method public final claimForFrameworkLongClick()Z
    .locals 1

    .line 44
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 45
    invoke-direct {p0}, Lcom/gunes/tv/ConsistentLongClickState;->claimForActiveRemoteKey()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public final claimForRemoteLongClick(I)Z
    .locals 1

    .line 36
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    .line 37
    invoke-direct {p0}, Lcom/gunes/tv/ConsistentLongClickState;->claimForActiveRemoteKey()Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final onRemoteKeyDown(II)V
    .locals 1

    .line 23
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 24
    :cond_2
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sput-object p1, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    const/4 p1, 0x0

    .line 25
    sput-boolean p1, Lcom/gunes/tv/ConsistentLongClickState;->longClickHandledForActiveRemoteKey:Z

    return-void
.end method

.method public final onRemoteKeyUp(I)V
    .locals 1

    .line 30
    sget-object v0, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    .line 31
    invoke-virtual {p0}, Lcom/gunes/tv/ConsistentLongClickState;->reset()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final reset()V
    .locals 1

    const/4 v0, 0x0

    .line 52
    sput-object v0, Lcom/gunes/tv/ConsistentLongClickState;->activeRemoteKeyCode:Ljava/lang/Integer;

    const/4 v0, 0x0

    .line 53
    sput-boolean v0, Lcom/gunes/tv/ConsistentLongClickState;->longClickHandledForActiveRemoteKey:Z

    return-void
.end method
