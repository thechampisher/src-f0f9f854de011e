.class public final Lcom/gunes/tv/AddChannelListFragment$Companion;
.super Ljava/lang/Object;
.source "AddChannelListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AddChannelListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001a\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/gunes/tv/AddChannelListFragment$Companion;",
        "",
        "<init>",
        "()V",
        "ARG_EDIT_INDEX",
        "",
        "ARG_RADIO_MODE",
        "newInstance",
        "Lcom/gunes/tv/AddChannelListFragment;",
        "editIndex",
        "",
        "isRadioMode",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1440
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelListFragment$Companion;-><init>()V

    return-void
.end method

.method public static synthetic newInstance$default(Lcom/gunes/tv/AddChannelListFragment$Companion;IZILjava/lang/Object;)Lcom/gunes/tv/AddChannelListFragment;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/4 p1, -0x1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 p2, 0x0

    .line 1444
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment$Companion;->newInstance(IZ)Lcom/gunes/tv/AddChannelListFragment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final newInstance(IZ)Lcom/gunes/tv/AddChannelListFragment;
    .locals 3

    .line 1444
    new-instance v0, Lcom/gunes/tv/AddChannelListFragment;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelListFragment;-><init>()V

    .line 1445
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1446
    const-string v2, "edit_index"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1447
    const-string p1, "is_radio_mode"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1445
    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddChannelListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method
