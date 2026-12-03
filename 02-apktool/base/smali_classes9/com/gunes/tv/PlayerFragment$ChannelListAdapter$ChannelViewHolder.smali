.class public final Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "PlayerFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ChannelViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bJ\u0016\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001a\u001a\u00020\u001bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\tR\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\tR\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\tR\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;Landroid/view/View;)V",
        "channelName",
        "Landroid/widget/TextView;",
        "getChannelName",
        "()Landroid/widget/TextView;",
        "channelLogo",
        "Landroid/widget/ImageView;",
        "getChannelLogo",
        "()Landroid/widget/ImageView;",
        "channelNumber",
        "getChannelNumber",
        "playingBadge",
        "getPlayingBadge",
        "programName",
        "getProgramName",
        "progressBar",
        "Landroid/widget/ProgressBar;",
        "getProgressBar",
        "()Landroid/widget/ProgressBar;",
        "bindPlayingState",
        "",
        "index",
        "",
        "bind",
        "channel",
        "Lcom/gunes/tv/Channel;",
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
.field private final channelLogo:Landroid/widget/ImageView;

.field private final channelName:Landroid/widget/TextView;

.field private final channelNumber:Landroid/widget/TextView;

.field private final playingBadge:Landroid/widget/TextView;

.field private final programName:Landroid/widget/TextView;

.field private final progressBar:Landroid/widget/ProgressBar;

.field final synthetic this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

.field private final view:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$2ymIib46eeNMT38q1kKyflE68qE(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->bind$lambda$1(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$QExszNMhzVk9i1jslSuhSRMbHcE(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->bind$lambda$3(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$tBcBX6pB591-_FdBWd6cAbRTdmM(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->bind$lambda$2(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;Landroid/view/View;)V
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

    .line 2107
    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->view:Landroid/view/View;

    .line 2109
    sget p1, Lcom/gunes/tv/R$id;->channel_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelName:Landroid/widget/TextView;

    .line 2111
    sget p1, Lcom/gunes/tv/R$id;->channel_logo:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelLogo:Landroid/widget/ImageView;

    .line 2113
    sget p1, Lcom/gunes/tv/R$id;->channel_number:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelNumber:Landroid/widget/TextView;

    .line 2115
    sget p1, Lcom/gunes/tv/R$id;->tv_playing_badge:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->playingBadge:Landroid/widget/TextView;

    .line 2117
    sget p1, Lcom/gunes/tv/R$id;->tv_program_name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->programName:Landroid/widget/TextView;

    .line 2119
    sget p1, Lcom/gunes/tv/R$id;->channel_progress_bar:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->progressBar:Landroid/widget/ProgressBar;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;Z)V
    .locals 0

    if-eqz p3, :cond_0

    .line 2195
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setChannelListFocusedIndex$app_release(I)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 p3, 0x0

    .line 2197
    invoke-static {p0, p3, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->keepChannelListVisibleAfterInteraction$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/PlayerFragment;ILandroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2207
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    const/4 p4, 0x0

    if-nez p2, :cond_0

    .line 2209
    invoke-static {p3}, Lcom/gunes/tv/PlayerFragmentUIKt;->isPlayerChannelListInteractionKey(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 2213
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setChannelListFocusedIndex$app_release(I)V

    const/4 p1, 0x1

    const/4 p2, 0x0

    .line 2215
    invoke-static {p0, p4, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->keepChannelListVisibleAfterInteraction$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    :cond_0
    return p4
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;Landroid/view/View;)V
    .locals 2

    .line 2225
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerFragment;->setChannelListFocusedIndex$app_release(I)V

    const/4 p4, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2227
    invoke-static {p0, v1, p4, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->keepChannelListVisibleAfterInteraction$default(Lcom/gunes/tv/PlayerFragment;ZILjava/lang/Object;)V

    .line 2229
    invoke-static {p2}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;->access$getOnChannelClick$p(Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p3, p1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/Channel;I)V
    .locals 4

    const-string v0, "channel"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2137
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2139
    invoke-virtual {p0, p2}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->bindPlayingState(I)V

    .line 2141
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelNumber:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    add-int/lit8 v1, p2, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2145
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getCurrentEpg()Ljava/lang/String;

    move-result-object v0

    .line 2147
    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_5

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 2149
    :cond_1
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->programName:Landroid/widget/TextView;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2151
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->programName:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2153
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2155
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_7

    const/16 v3, 0x3c

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    goto :goto_1

    .line 2159
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->programName:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2161
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_7

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2167
    :cond_7
    :goto_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelLogo:Landroid/widget/ImageView;

    if-eqz v0, :cond_a

    .line 2169
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_9

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_2

    .line 2171
    :cond_8
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2173
    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    .line 2175
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    .line 2177
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    .line 2179
    sget v2, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v1, v2}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    .line 2181
    invoke-virtual {v1, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v0

    .line 2175
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_3

    .line 2185
    :cond_9
    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2191
    :cond_a
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iget-object v1, v1, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;->this$0:Lcom/gunes/tv/PlayerFragment;

    new-instance v2, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p2}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PlayerFragment;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 2203
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iget-object v1, v1, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;->this$0:Lcom/gunes/tv/PlayerFragment;

    new-instance v2, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p2}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/PlayerFragment;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 2223
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iget-object v1, v1, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;->this$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    new-instance v3, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, p2, v2, p1}, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/PlayerFragment;ILcom/gunes/tv/PlayerFragment$ChannelListAdapter;Lcom/gunes/tv/Channel;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final bindPlayingState(I)V
    .locals 2

    .line 2125
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->this$0:Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;

    iget-object v0, v0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter;->this$0:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelIndex$app_release()I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    .line 2127
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->view:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    .line 2129
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->playingBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public final getChannelLogo()Landroid/widget/ImageView;
    .locals 1

    .line 2111
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelLogo:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getChannelName()Landroid/widget/TextView;
    .locals 1

    .line 2109
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelName:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getChannelNumber()Landroid/widget/TextView;
    .locals 1

    .line 2113
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->channelNumber:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getPlayingBadge()Landroid/widget/TextView;
    .locals 1

    .line 2115
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->playingBadge:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getProgramName()Landroid/widget/TextView;
    .locals 1

    .line 2117
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->programName:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getProgressBar()Landroid/widget/ProgressBar;
    .locals 1

    .line 2119
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$ChannelListAdapter$ChannelViewHolder;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method
