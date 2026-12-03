.class public final Lcom/gunes/tv/CategorySortAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "CategorySortAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/CategorySortAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0010\u001a\u00020\u0011J\u0016\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/CategorySortAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)V",
        "tvName",
        "Landroid/widget/TextView;",
        "getTvName",
        "()Landroid/widget/TextView;",
        "ivDrag",
        "Landroid/widget/ImageView;",
        "getIvDrag",
        "()Landroid/widget/ImageView;",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "cancelRemoteLongPress",
        "",
        "handleRemoteLongPress",
        "",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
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
.field private final ivDrag:Landroid/widget/ImageView;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/CategorySortAdapter;

.field private final tvName:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/CategorySortAdapter;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->this$0:Lcom/gunes/tv/CategorySortAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 34
    sget p1, Lcom/gunes/tv/R$id;->tv_category_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->tvName:Landroid/widget/TextView;

    .line 35
    sget p1, Lcom/gunes/tv/R$id;->iv_drag_handle:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->ivDrag:Landroid/widget/ImageView;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 36
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method


# virtual methods
.method public final cancelRemoteLongPress()V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    return-void
.end method

.method public final getIvDrag()Landroid/widget/ImageView;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->ivDrag:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getTvName()Landroid/widget/TextView;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->tvName:Landroid/widget/TextView;

    return-object v0
.end method

.method public final handleRemoteLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lcom/gunes/tv/CategorySortAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
