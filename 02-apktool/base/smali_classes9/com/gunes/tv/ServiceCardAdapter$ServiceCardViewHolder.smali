.class public final Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "LiveTvFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/ServiceCardAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ServiceCardViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000bR\u0011\u0010\u0012\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000b\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemProviderBinding;",
        "<init>",
        "(Lcom/gunes/tv/databinding/ItemProviderBinding;)V",
        "getBinding",
        "()Lcom/gunes/tv/databinding/ItemProviderBinding;",
        "nameTextView",
        "Landroid/widget/TextView;",
        "getNameTextView",
        "()Landroid/widget/TextView;",
        "removeButton",
        "Landroid/widget/ImageView;",
        "getRemoveButton",
        "()Landroid/widget/ImageView;",
        "metaTextView",
        "getMetaTextView",
        "badgeTextView",
        "getBadgeTextView",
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
.field private final badgeTextView:Landroid/widget/TextView;

.field private final binding:Lcom/gunes/tv/databinding/ItemProviderBinding;

.field private final metaTextView:Landroid/widget/TextView;

.field private final nameTextView:Landroid/widget/TextView;

.field private final removeButton:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/databinding/ItemProviderBinding;)V
    .locals 2

    const-string v0, "binding"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 502
    invoke-virtual {p1}, Lcom/gunes/tv/databinding/ItemProviderBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->binding:Lcom/gunes/tv/databinding/ItemProviderBinding;

    .line 503
    iget-object v0, p1, Lcom/gunes/tv/databinding/ItemProviderBinding;->tvProviderName:Landroid/widget/TextView;

    const-string/jumbo v1, "tvProviderName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->nameTextView:Landroid/widget/TextView;

    .line 504
    iget-object v0, p1, Lcom/gunes/tv/databinding/ItemProviderBinding;->ivRemoveProvider:Landroid/widget/ImageView;

    const-string v1, "ivRemoveProvider"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->removeButton:Landroid/widget/ImageView;

    .line 505
    iget-object v0, p1, Lcom/gunes/tv/databinding/ItemProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    const-string/jumbo v1, "tvProviderMeta"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->metaTextView:Landroid/widget/TextView;

    .line 506
    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemProviderBinding;->tvProviderBadge:Landroid/widget/TextView;

    const-string/jumbo v0, "tvProviderBadge"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->badgeTextView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final getBadgeTextView()Landroid/widget/TextView;
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->badgeTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getBinding()Lcom/gunes/tv/databinding/ItemProviderBinding;
    .locals 1

    .line 502
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->binding:Lcom/gunes/tv/databinding/ItemProviderBinding;

    return-object v0
.end method

.method public final getMetaTextView()Landroid/widget/TextView;
    .locals 1

    .line 505
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->metaTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getNameTextView()Landroid/widget/TextView;
    .locals 1

    .line 503
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->nameTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getRemoveButton()Landroid/widget/ImageView;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$ServiceCardViewHolder;->removeButton:Landroid/widget/ImageView;

    return-object v0
.end method
