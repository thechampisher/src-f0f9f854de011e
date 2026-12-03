.class public final synthetic Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/VodAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodAdapter;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodAdapter;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;->$r8$lambda$PVk2FSYyVf0Qg8Nq2nF1P59x6Bg(Lcom/gunes/tv/VodAdapter$SeeAllViewHolder;Lcom/gunes/tv/VodAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
