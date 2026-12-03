.class public final Lcom/gunes/tv/ChannelAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ChannelAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ChannelAdapter$ChannelDiffCallback;,
        Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;,
        Lcom/gunes/tv/ChannelAdapter$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelAdapter.kt\ncom/gunes/tv/ChannelAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,344:1\n1878#2,3:345\n1878#2,3:348\n*S KotlinDebug\n*F\n+ 1 ChannelAdapter.kt\ncom/gunes/tv/ChannelAdapter\n*L\n261#1:345,3\n276#1:348,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u000b\u0008\u0007\u0018\u0000 =2\u000c\u0012\u0008\u0012\u00060\u0002R\u00020\u00000\u0001:\u0003=>?B\u00a1\u0001\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u001a\u0008\u0002\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00080\n\u0012\u0014\u0008\u0002\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000b\u0012\"\u0008\u0002\u0010\u000e\u001a\u001c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u000f\u0012\u0016\u0008\u0002\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\u001c\u0010%\u001a\u00060\u0002R\u00020\u00002\u0006\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\u0010H\u0016J\u0014\u0010)\u001a\u00020\u00082\n\u0010*\u001a\u00060\u0002R\u00020\u0000H\u0016J\u001c\u0010+\u001a\u00020\u00082\n\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010,\u001a\u00020\u0010H\u0016J*\u0010+\u001a\u00020\u00082\n\u0010*\u001a\u00060\u0002R\u00020\u00002\u0006\u0010,\u001a\u00020\u00102\u000c\u0010-\u001a\u0008\u0012\u0004\u0012\u00020.0\u0004H\u0016J\u0010\u0010/\u001a\u00020\u00102\u0006\u00100\u001a\u000201H\u0002J\u0008\u00102\u001a\u00020\u0010H\u0016J$\u00103\u001a\u00020\u00082\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u00020\u0005052\u000e\u0008\u0002\u00106\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aJ\u0014\u00107\u001a\u00020\u00082\u000c\u00108\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aJ\u0014\u00109\u001a\u00020\u00082\u000c\u00104\u001a\u0008\u0012\u0004\u0012\u00020\u000505J\u0016\u0010:\u001a\u00020\u00082\u0006\u0010;\u001a\u00020\u00102\u0006\u0010<\u001a\u00020\u0010R \u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00080\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\u000e\u001a\u001c\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u000b\u0018\u00010\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u001aX\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\"\u0004\u0008\u001e\u0010\u001fR\u001a\u0010 \u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$\u00a8\u0006@"
    }
    d2 = {
        "Lcom/gunes/tv/ChannelAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;",
        "channels",
        "",
        "Lcom/gunes/tv/Channel;",
        "onChannelClick",
        "Lkotlin/Function1;",
        "",
        "onFavoriteToggle",
        "Lkotlin/Function2;",
        "",
        "onChannelLongClick",
        "isFavoriteAdapter",
        "onKeyListener",
        "Lkotlin/Function3;",
        "",
        "Landroid/view/KeyEvent;",
        "onChannelFocus",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V",
        "getChannels$app_release",
        "()Ljava/util/List;",
        "setChannels$app_release",
        "(Ljava/util/List;)V",
        "favoriteChannelIds",
        "",
        "",
        "getFavoriteChannelIds$app_release",
        "()Ljava/util/Set;",
        "setFavoriteChannelIds$app_release",
        "(Ljava/util/Set;)V",
        "dragPosition",
        "getDragPosition",
        "()I",
        "setDragPosition",
        "(I)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onViewRecycled",
        "holder",
        "onBindViewHolder",
        "position",
        "payloads",
        "",
        "defaultEpgTextColor",
        "context",
        "Landroid/content/Context;",
        "getItemCount",
        "updateChannels",
        "newChannels",
        "",
        "favoriteIds",
        "updateFavoriteIds",
        "newFavoriteIds",
        "addChannels",
        "moveItem",
        "fromPosition",
        "toPosition",
        "Companion",
        "ChannelViewHolder",
        "ChannelDiffCallback",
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

.field public static final Companion:Lcom/gunes/tv/ChannelAdapter$Companion;

.field private static final PAYLOAD_EPG_UPDATE:Ljava/lang/String; = "PAYLOAD_EPG_UPDATE"

.field private static final PAYLOAD_FAVORITE_UPDATE:Ljava/lang/String; = "PAYLOAD_FAVORITE_UPDATE"


# instance fields
.field private channels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private dragPosition:I

.field private favoriteChannelIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isFavoriteAdapter:Z

.field private final onChannelClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onChannelFocus:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onChannelLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onFavoriteToggle:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/Channel;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onKeyListener:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/view/KeyEvent;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Cylil2LAktYESj_wEIaCa7KXnn0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/ChannelAdapter;->_init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SxoqtmqzvAzQsmWFdxtDI_g872w(Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelAdapter;->_init_$lambda$1(Lcom/gunes/tv/Channel;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ChannelAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ChannelAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ChannelAdapter;->Companion:Lcom/gunes/tv/ChannelAdapter$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/ChannelAdapter;->$stable:I

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;Z",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Landroid/view/KeyEvent;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChannelClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onFavoriteToggle"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChannelLongClick"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    .line 20
    iput-object p2, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    .line 21
    iput-object p3, p0, Lcom/gunes/tv/ChannelAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    .line 22
    iput-object p4, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelLongClick:Lkotlin/jvm/functions/Function1;

    .line 23
    iput-boolean p5, p0, Lcom/gunes/tv/ChannelAdapter;->isFavoriteAdapter:Z

    .line 25
    iput-object p6, p0, Lcom/gunes/tv/ChannelAdapter;->onKeyListener:Lkotlin/jvm/functions/Function3;

    .line 26
    iput-object p7, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelFocus:Lkotlin/jvm/functions/Function1;

    .line 34
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    const/4 p1, -0x1

    .line 37
    iput p1, p0, Lcom/gunes/tv/ChannelAdapter;->dragPosition:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 8

    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_0

    .line 21
    new-instance p3, Lcom/gunes/tv/ChannelAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/gunes/tv/ChannelAdapter$$ExternalSyntheticLambda0;-><init>()V

    :cond_0
    move-object v3, p3

    and-int/lit8 p3, p8, 0x8

    if-eqz p3, :cond_1

    .line 22
    new-instance p4, Lcom/gunes/tv/ChannelAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p4}, Lcom/gunes/tv/ChannelAdapter$$ExternalSyntheticLambda1;-><init>()V

    :cond_1
    move-object v4, p4

    and-int/lit8 p3, p8, 0x10

    if-eqz p3, :cond_2

    const/4 p5, 0x0

    :cond_2
    move v5, p5

    and-int/lit8 p3, p8, 0x20

    const/4 p4, 0x0

    if-eqz p3, :cond_3

    move-object v6, p4

    goto :goto_0

    :cond_3
    move-object v6, p6

    :goto_0
    and-int/lit8 p3, p8, 0x40

    if-eqz p3, :cond_4

    move-object v7, p4

    goto :goto_1

    :cond_4
    move-object v7, p7

    :goto_1
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 18
    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/ChannelAdapter;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/gunes/tv/Channel;Z)Lkotlin/Unit;
    .locals 0

    const-string p1, "<unused var>"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final _init_$lambda$1(Lcom/gunes/tv/Channel;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final synthetic access$defaultEpgTextColor(Lcom/gunes/tv/ChannelAdapter;Landroid/content/Context;)I
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/gunes/tv/ChannelAdapter;->defaultEpgTextColor(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getOnChannelClick$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelFocus$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelFocus:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnChannelLongClick$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter;->onChannelLongClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getOnFavoriteToggle$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function2;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter;->onFavoriteToggle:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getOnKeyListener$p(Lcom/gunes/tv/ChannelAdapter;)Lkotlin/jvm/functions/Function3;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/gunes/tv/ChannelAdapter;->onKeyListener:Lkotlin/jvm/functions/Function3;

    return-object p0
.end method

.method private final defaultEpgTextColor(Landroid/content/Context;)I
    .locals 4

    .line 236
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result p1

    .line 237
    invoke-static {p1}, Landroidx/core/graphics/ColorUtils;->calculateLuminance(I)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpl-double p1, v0, v2

    if-ltz p1, :cond_0

    const/high16 p1, -0x1000000

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public static synthetic updateChannels$default(Lcom/gunes/tv/ChannelAdapter;Ljava/util/List;Ljava/util/Set;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 243
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p2

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    return-void
.end method


# virtual methods
.method public final addChannels(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newChannels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 286
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 287
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 288
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    move-object v2, p1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 289
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/gunes/tv/ChannelAdapter;->notifyItemRangeInserted(II)V

    return-void
.end method

.method public final getChannels$app_release()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    return-object v0
.end method

.method public final getDragPosition()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/gunes/tv/ChannelAdapter;->dragPosition:I

    return v0
.end method

.method public final getFavoriteChannelIds$app_release()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final moveItem(II)V
    .locals 4

    if-ge p1, p2, :cond_0

    move v0, p1

    :goto_0
    if-ge v0, p2, :cond_1

    .line 295
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    add-int/lit8 v2, v0, 0x1

    invoke-static {v1, v0, v2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    move v0, v2

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p2, 0x1

    if-gt v0, p1, :cond_1

    move v1, p1

    .line 299
    :goto_1
    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    add-int/lit8 v3, v1, -0x1

    invoke-static {v2, v1, v3}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    if-eq v1, v0, :cond_1

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 302
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->notifyItemMoved(II)V

    .line 303
    iput p2, p0, Lcom/gunes/tv/ChannelAdapter;->dragPosition:I

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 18
    check-cast p1, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->onBindViewHolder(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;I)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    .locals 0

    .line 18
    check-cast p1, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/ChannelAdapter;->onBindViewHolder(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;ILjava/util/List;)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    invoke-virtual {p1, v0, p2}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->bind(Lcom/gunes/tv/Channel;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "payloads"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 224
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V

    return-void

    .line 226
    :cond_0
    const-string v0, "PAYLOAD_EPG_UPDATE"

    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 227
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->updateEpgText(Lcom/gunes/tv/Channel;)V

    .line 229
    :cond_1
    const-string v0, "PAYLOAD_FAVORITE_UPDATE"

    invoke-interface {p3, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 230
    iget-object p3, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/Channel;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->updateFavoriteIcon(Lcom/gunes/tv/Channel;)V

    :cond_2
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;
    .locals 1

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 208
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/gunes/tv/databinding/ItemChannelCardBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemChannelCardBinding;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    new-instance p2, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;-><init>(Lcom/gunes/tv/ChannelAdapter;Lcom/gunes/tv/databinding/ItemChannelCardBinding;)V

    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 18
    check-cast p1, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelAdapter;->onViewRecycled(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 213
    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter$ChannelViewHolder;->getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 214
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public final setChannels$app_release(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    return-void
.end method

.method public final setDragPosition(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/gunes/tv/ChannelAdapter;->dragPosition:I

    return-void
.end method

.method public final setFavoriteChannelIds$app_release(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    return-void
.end method

.method public final updateChannels(Ljava/util/List;Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/Channel;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newChannels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "favoriteIds"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 245
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 246
    new-instance v2, Ljava/util/ArrayList;

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 248
    iput-object p2, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 250
    new-instance p1, Lcom/gunes/tv/ChannelAdapter$ChannelDiffCallback;

    check-cast v1, Ljava/util/List;

    move-object v3, v2

    check-cast v3, Ljava/util/List;

    invoke-direct {p1, v1, v3}, Lcom/gunes/tv/ChannelAdapter$ChannelDiffCallback;-><init>(Ljava/util/List;Ljava/util/List;)V

    .line 251
    check-cast p1, Landroidx/recyclerview/widget/DiffUtil$Callback;

    invoke-static {p1}, Landroidx/recyclerview/widget/DiffUtil;->calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;

    move-result-object p1

    const-string v1, "calculateDiff(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 254
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 256
    move-object v1, p0

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 260
    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 261
    iget-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    .line 346
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    if-gez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v2, Lcom/gunes/tv/Channel;

    .line 262
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    .line 263
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eq v4, v2, :cond_1

    .line 265
    const-string v2, "PAYLOAD_FAVORITE_UPDATE"

    invoke-virtual {p0, v1, v2}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_1
    move v1, v3

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final updateFavoriteIds(Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newFavoriteIds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    iget-object v0, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 273
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 274
    :cond_0
    iput-object p1, p0, Lcom/gunes/tv/ChannelAdapter;->favoriteChannelIds:Ljava/util/Set;

    .line 276
    iget-object v1, p0, Lcom/gunes/tv/ChannelAdapter;->channels:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 349
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-gez v2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    check-cast v3, Lcom/gunes/tv/Channel;

    .line 277
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 278
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eq v5, v3, :cond_2

    .line 280
    const-string v3, "PAYLOAD_FAVORITE_UPDATE"

    invoke-virtual {p0, v2, v3}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_2
    move v2, v4

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method
