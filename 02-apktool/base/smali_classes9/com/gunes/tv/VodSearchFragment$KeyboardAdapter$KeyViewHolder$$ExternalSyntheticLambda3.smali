.class public final synthetic Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/VodSearchFragment;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->$r8$lambda$tnJXN5rRkoBApzqCYxVOPoF8eRk(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Lcom/gunes/tv/VodSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
