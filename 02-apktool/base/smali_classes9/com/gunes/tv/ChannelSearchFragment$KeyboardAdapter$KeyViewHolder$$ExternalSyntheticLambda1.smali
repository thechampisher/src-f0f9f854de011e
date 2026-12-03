.class public final synthetic Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

.field public final synthetic f$2:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    iput-object p3, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;->$r8$lambda$9le5DMrBjTQuHp6qVLudcVmzR3A(Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter;Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
