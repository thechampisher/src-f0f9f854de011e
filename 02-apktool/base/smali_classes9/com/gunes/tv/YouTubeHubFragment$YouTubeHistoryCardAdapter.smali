.class final Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "YouTubeHubFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/YouTubeHubFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "YouTubeHistoryCardAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeHubFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1047:1\n1#2:1048\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0082\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0018BE\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n\u0012\u0012\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0004\u0008\r\u0010\u000eJ \u0010\u000f\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016J \u0010\u0014\u001a\u00020\u000b2\u000e\u0010\u0015\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0013H\u0016J\u0008\u0010\u0017\u001a\u00020\u0013H\u0016R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;",
        "Lcom/gunes/tv/YouTubeHubFragment;",
        "items",
        "",
        "Lcom/gunes/tv/YouTubeHistoryEntry;",
        "showProgress",
        "",
        "onClick",
        "Lkotlin/Function1;",
        "",
        "onLongClick",
        "<init>",
        "(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "getItemCount",
        "VH",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final onClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final showProgress:Z

.field final synthetic this$0:Lcom/gunes/tv/YouTubeHubFragment;


# direct methods
.method public static synthetic $r8$lambda$DlHJPpu5xjaUI31Veu0SVNmX40s(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onBindViewHolder$lambda$2(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$VUNlK1RfUqCmfkvNbhoK9wJVIAQ(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onBindViewHolder$lambda$1(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/YouTubeHistoryEntry;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClick"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLongClick"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 919
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 920
    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->items:Ljava/util/List;

    .line 921
    iput-boolean p3, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->showProgress:Z

    .line 922
    iput-object p4, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    .line 923
    iput-object p5, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)V
    .locals 0

    .line 974
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;Landroid/view/View;)Z
    .locals 0

    .line 976
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onLongClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 981
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 919
    check-cast p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onBindViewHolder(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;I)V
    .locals 6

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 940
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/YouTubeHistoryEntry;

    .line 941
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 942
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getSubtitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getChannelName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "YouTube"

    :cond_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 944
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getThumb()Landroid/widget/ImageView;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 945
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getThumbnailUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 946
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 947
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getThumb()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 949
    iget-boolean v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->showProgress:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getLastPositionSec()F

    move-result v0

    const/high16 v3, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    .line 950
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getProgress()Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 951
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getProgress()Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getProgressPercent()I

    move-result v3

    const/4 v4, 0x6

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 952
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 953
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result v2

    cmpl-float v1, v2, v1

    if-lez v1, :cond_1

    .line 954
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getLastPositionSec()F

    move-result v2

    invoke-static {v1, v2}, Lcom/gunes/tv/YouTubeHubFragment;->access$formatShortTime(Lcom/gunes/tv/YouTubeHubFragment;F)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result v3

    invoke-static {v2, v3}, Lcom/gunes/tv/YouTubeHubFragment;->access$formatShortTime(Lcom/gunes/tv/YouTubeHubFragment;F)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_0

    .line 956
    :cond_1
    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getLastPositionSec()F

    move-result v2

    invoke-static {v1, v2}, Lcom/gunes/tv/YouTubeHubFragment;->access$formatShortTime(Lcom/gunes/tv/YouTubeHubFragment;F)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 953
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 959
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getProgress()Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 960
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 961
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 962
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getDurationSec()F

    move-result v2

    invoke-static {v1, v2}, Lcom/gunes/tv/YouTubeHubFragment;->access$formatShortTime(Lcom/gunes/tv/YouTubeHubFragment;F)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 964
    :cond_3
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeHistoryEntry;->getUpdatedAt()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/gunes/tv/YouTubeLibraryManager;->formatRelativePublishTime(J)Ljava/lang/String;

    move-result-object v0

    .line 965
    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 966
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 967
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 969
    :cond_4
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 974
    :goto_1
    iget-object v0, p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->itemView:Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 975
    iget-object p1, p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Lcom/gunes/tv/YouTubeHistoryEntry;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 919
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 935
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_youtube_video_card:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 936
    new-instance p2, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter$VH;-><init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeHistoryCardAdapter;Landroid/view/View;)V

    return-object p2
.end method
