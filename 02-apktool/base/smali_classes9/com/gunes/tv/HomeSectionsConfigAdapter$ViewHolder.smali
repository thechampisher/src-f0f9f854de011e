.class public final Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HomeSectionsConfigAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HomeSectionsConfigAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0019\u001a\u00020\u001aJ\u0016\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\r\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0013\u001a\u00020\u0014\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/HomeSectionsConfigAdapter;Landroid/view/View;)V",
        "root",
        "getRoot",
        "()Landroid/view/View;",
        "ivDrag",
        "Landroid/widget/ImageView;",
        "getIvDrag",
        "()Landroid/widget/ImageView;",
        "ivIcon",
        "getIvIcon",
        "tvTitle",
        "Landroid/widget/TextView;",
        "getTvTitle",
        "()Landroid/widget/TextView;",
        "cbEnabled",
        "Lcom/google/android/material/checkbox/MaterialCheckBox;",
        "getCbEnabled",
        "()Lcom/google/android/material/checkbox/MaterialCheckBox;",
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
.field private final cbEnabled:Lcom/google/android/material/checkbox/MaterialCheckBox;

.field private final ivDrag:Landroid/widget/ImageView;

.field private final ivIcon:Landroid/widget/ImageView;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private final root:Landroid/view/View;

.field final synthetic this$0:Lcom/gunes/tv/HomeSectionsConfigAdapter;

.field private final tvTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/HomeSectionsConfigAdapter;Landroid/view/View;)V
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

    .line 45
    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->this$0:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 46
    sget p1, Lcom/gunes/tv/R$id;->sort_item_root:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->root:Landroid/view/View;

    .line 47
    sget p1, Lcom/gunes/tv/R$id;->iv_drag_handle:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->ivDrag:Landroid/widget/ImageView;

    .line 48
    sget p1, Lcom/gunes/tv/R$id;->iv_section_icon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->ivIcon:Landroid/widget/ImageView;

    .line 49
    sget p1, Lcom/gunes/tv/R$id;->tv_section_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    .line 50
    sget p1, Lcom/gunes/tv/R$id;->cb_section_enabled:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/android/material/checkbox/MaterialCheckBox;

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->cbEnabled:Lcom/google/android/material/checkbox/MaterialCheckBox;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 51
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method


# virtual methods
.method public final cancelRemoteLongPress()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    return-void
.end method

.method public final getCbEnabled()Lcom/google/android/material/checkbox/MaterialCheckBox;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->cbEnabled:Lcom/google/android/material/checkbox/MaterialCheckBox;

    return-object v0
.end method

.method public final getIvDrag()Landroid/widget/ImageView;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->ivDrag:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getIvIcon()Landroid/widget/ImageView;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->ivIcon:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getRoot()Landroid/view/View;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->root:Landroid/view/View;

    return-object v0
.end method

.method public final getTvTitle()Landroid/widget/TextView;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->tvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public final handleRemoteLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    const-string v0, "event"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0, p1, p2}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
