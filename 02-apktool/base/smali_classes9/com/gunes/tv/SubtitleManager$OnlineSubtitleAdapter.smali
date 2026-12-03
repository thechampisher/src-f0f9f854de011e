.class public final Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SubtitleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "OnlineSubtitleAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\u0008\u0086\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u001aB3\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0004\u0008\u000c\u0010\rJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\u000b2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\u0008\u0010\u0017\u001a\u00020\u0013H\u0016J\u0014\u0010\u0018\u001a\u00020\u000b2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000eR\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;",
        "Lcom/gunes/tv/SubtitleManager;",
        "subtitles",
        "",
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
        "videoFps",
        "",
        "onClick",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;)V",
        "Ljava/lang/Float;",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "getItemCount",
        "updateList",
        "newList",
        "ViewHolder",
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
.field private final onClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;

.field private final videoFps:Ljava/lang/Float;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;Ljava/lang/Float;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;",
            "Ljava/lang/Float;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "subtitles"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClick"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4005
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 4006
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->subtitles:Ljava/util/List;

    .line 4007
    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->videoFps:Ljava/lang/Float;

    .line 4008
    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public static final synthetic access$getOnClick$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Lkotlin/jvm/functions/Function1;
    .locals 0

    .line 4005
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    return-object p0
.end method

.method public static final synthetic access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;
    .locals 0

    .line 4005
    iget-object p0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->videoFps:Ljava/lang/Float;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 4069
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->subtitles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 4005
    check-cast p1, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->onBindViewHolder(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;I)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4067
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->subtitles:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->bind(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 4005
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4061
    new-instance p2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;

    .line 4062
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x1090004

    const/4 v2, 0x0

    .line 4063
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflate(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4061
    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;-><init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public final updateList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
            ">;)V"
        }
    .end annotation

    const-string v0, "newList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4072
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->subtitles:Ljava/util/List;

    .line 4073
    invoke-virtual {p0}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->notifyDataSetChanged()V

    return-void
.end method
