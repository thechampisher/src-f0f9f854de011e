.class public final Lcom/gunes/tv/ChannelSearchFragment$Companion;
.super Ljava/lang/Object;
.source "ChannelSearchFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ChannelSearchFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelSearchFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1656:1\n1#2:1657\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelSearchFragment$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "ARG_CONTENT_TYPE",
        "ARG_SELECTED_CATEGORY",
        "ARG_IS_GENERAL_SEARCH",
        "newInstance",
        "Lcom/gunes/tv/ChannelSearchFragment;",
        "contentType",
        "selectedCategory",
        "isGeneralSearch",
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

    .line 1635
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/ChannelSearchFragment$Companion;-><init>()V

    return-void
.end method

.method public static synthetic newInstance$default(Lcom/gunes/tv/ChannelSearchFragment$Companion;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lcom/gunes/tv/ChannelSearchFragment;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 1642
    const-string p1, "live"

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    const/4 p2, 0x0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    const/4 p3, 0x0

    .line 1641
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelSearchFragment$Companion;->newInstance(Ljava/lang/String;Ljava/lang/String;Z)Lcom/gunes/tv/ChannelSearchFragment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final newInstance(Ljava/lang/String;Ljava/lang/String;Z)Lcom/gunes/tv/ChannelSearchFragment;
    .locals 3

    const-string v0, "contentType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1646
    new-instance v0, Lcom/gunes/tv/ChannelSearchFragment;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelSearchFragment;-><init>()V

    .line 1647
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1648
    const-string v2, "content_type"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1649
    const-string/jumbo p1, "selected_category"

    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1650
    :cond_0
    const-string p1, "is_general_search"

    invoke-virtual {v1, p1, p3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1647
    invoke-virtual {v0, v1}, Lcom/gunes/tv/ChannelSearchFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method
