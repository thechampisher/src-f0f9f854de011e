.class public final Lcom/gunes/tv/AddChannelToUserListFragment$Companion;
.super Ljava/lang/Object;
.source "AddChannelToUserListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AddChannelToUserListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\"\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00052\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/AddChannelToUserListFragment$Companion;",
        "",
        "<init>",
        "()V",
        "ARG_CHANNEL",
        "",
        "ARG_CONTENT_TYPE",
        "ARG_SOURCE_PROVIDER_ID",
        "newInstance",
        "Lcom/gunes/tv/AddChannelToUserListFragment;",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "contentType",
        "sourceProviderId",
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

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/AddChannelToUserListFragment$Companion;-><init>()V

    return-void
.end method

.method public static synthetic newInstance$default(Lcom/gunes/tv/AddChannelToUserListFragment$Companion;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/AddChannelToUserListFragment;
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 463
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/AddChannelToUserListFragment$Companion;->newInstance(Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AddChannelToUserListFragment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final newInstance(Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/AddChannelToUserListFragment;
    .locals 3

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentType"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 467
    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-direct {v0}, Lcom/gunes/tv/AddChannelToUserListFragment;-><init>()V

    .line 468
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 469
    const-string v2, "arg_channel"

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 470
    const-string p1, "arg_content_type"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    const-string p1, "arg_source_provider_id"

    invoke-virtual {v1, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method
