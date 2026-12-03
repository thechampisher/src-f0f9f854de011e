.class public final synthetic Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

.field public final synthetic f$1:Lcom/gunes/tv/ChannelSearchFragment;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Lcom/gunes/tv/ChannelSearchFragment;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/ChannelSearchFragment;

    iput p3, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/ChannelSearchFragment;

    iget v2, p0, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$KeyboardAdapter$KeyViewHolder;->$r8$lambda$fBLWRMoV-3OjMXmkvBbYlq7XSBg(Lcom/gunes/tv/ChannelSearchFragment$KeyModel;Lcom/gunes/tv/ChannelSearchFragment;ILandroid/view/View;Z)V

    return-void
.end method
