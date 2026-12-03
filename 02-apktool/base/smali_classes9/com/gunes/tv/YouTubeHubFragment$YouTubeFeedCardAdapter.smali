.class final Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "YouTubeHubFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/YouTubeHubFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "YouTubeFeedCardAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeHubFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1047:1\n1#2:1048\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0082\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0015B)\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ \u0010\u000c\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J \u0010\u0011\u001a\u00020\t2\u000e\u0010\u0012\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0008\u0010\u0014\u001a\u00020\u0010H\u0016R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;",
        "Lcom/gunes/tv/YouTubeHubFragment;",
        "items",
        "",
        "Lcom/gunes/tv/YouTubeFeedVideo;",
        "onClick",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V",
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
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;"
        }
    .end annotation
.end field

.field private final onClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/gunes/tv/YouTubeHubFragment;


# direct methods
.method public static synthetic $r8$lambda$sgEnEswOEuZlZhZV1ACE5jm57E4(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onBindViewHolder$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$tYhu4qXlnh5AECNT79eIIyNHbgs(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onBindViewHolder$lambda$1(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xuviA9a3N_RPhPZlrYbNxFW0Zak(Landroid/content/Context;Lcom/gunes/tv/YouTubeFeedVideo;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onBindViewHolder$lambda$2$1(Landroid/content/Context;Lcom/gunes/tv/YouTubeFeedVideo;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 984
    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 985
    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->items:Ljava/util/List;

    .line 986
    iput-object p3, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)V
    .locals 0

    .line 1021
    iget-object p0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeFeedVideo;Landroid/view/View;)Z
    .locals 7

    .line 1023
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    const/4 v0, 0x1

    if-nez p2, :cond_0

    return v0

    .line 1024
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "UC"

    const/4 v5, 0x0

    invoke-static {v1, v4, v2, v3, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1025
    sget-object v1, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Lcom/gunes/tv/YouTubeLibraryManager;->isChannelSaved(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 1026
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1027
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v3, "YouTube Kanal\u0131"

    :cond_1
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v1, :cond_2

    .line 1029
    const-string v3, "Bu kanal aboneliklerinizden \u00e7\u0131kar\u0131ls\u0131n m\u0131?"

    goto :goto_0

    .line 1030
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\""

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" kanal\u0131na abone olmak ister misiniz?"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    check-cast v3, Ljava/lang/CharSequence;

    .line 1028
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v1, :cond_3

    .line 1032
    const-string v1, "Abonelikten \u00c7\u0131k"

    goto :goto_1

    :cond_3
    const-string/jumbo v1, "\uff0b Abone Ol"

    :goto_1
    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v3, p2, p1, p0}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/gunes/tv/YouTubeFeedVideo;Lcom/gunes/tv/YouTubeHubFragment;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1037
    sget p2, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p0, p2}, Lcom/gunes/tv/YouTubeHubFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p1, p0, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1038
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_4
    return v0
.end method

.method private static final onBindViewHolder$lambda$2$1(Landroid/content/Context;Lcom/gunes/tv/YouTubeFeedVideo;Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1033
    sget-object p3, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelId()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p0, p4, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->toggleChannelSubscription(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1034
    invoke-static {p2, p0}, Lcom/gunes/tv/YouTubeHubFragment;->access$renderChannelChipsAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V

    .line 1035
    invoke-static {p2, p0}, Lcom/gunes/tv/YouTubeHubFragment;->access$renderDiscoverSectionAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 1044
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 984
    check-cast p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onBindViewHolder(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;I)V
    .locals 3

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1003
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 1004
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1005
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getSubtitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "YouTube"

    :cond_0
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1006
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getProgress()Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1008
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getRelativeTimeLabel()Ljava/lang/String;

    move-result-object v0

    .line 1009
    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 1010
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1011
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1013
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getBadge()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1016
    :goto_0
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getThumb()Landroid/widget/ImageView;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 1017
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getThumbnailUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 1018
    invoke-virtual {v0}, Lcom/bumptech/glide/RequestBuilder;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 1019
    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->getThumb()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 1021
    iget-object v0, p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->itemView:Landroid/view/View;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Lcom/gunes/tv/YouTubeFeedVideo;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1022
    iget-object p1, p1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;->itemView:Landroid/view/View;

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Lcom/gunes/tv/YouTubeFeedVideo;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 984
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 998
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_youtube_video_card:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 999
    new-instance p2, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p0, p1}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter$VH;-><init>(Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;Landroid/view/View;)V

    return-object p2
.end method
