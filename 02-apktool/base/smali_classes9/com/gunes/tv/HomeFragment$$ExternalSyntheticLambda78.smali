.class public final synthetic Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$1:Lcom/gunes/tv/HomeFragment;

.field public final synthetic f$2:Landroid/view/View;

.field public final synthetic f$3:Landroid/view/View;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$1:Lcom/gunes/tv/HomeFragment;

    iput-object p3, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$2:Landroid/view/View;

    iput-object p4, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$3:Landroid/view/View;

    iput-object p5, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$1:Lcom/gunes/tv/HomeFragment;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$2:Landroid/view/View;

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$3:Landroid/view/View;

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda78;->f$4:Landroid/widget/TextView;

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/HomeFragment;->$r8$lambda$51ZH9si57Dge3748240Z7HLcmnw(Landroidx/recyclerview/widget/RecyclerView;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
