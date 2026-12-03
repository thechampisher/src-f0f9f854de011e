.class public final synthetic Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/gunes/tv/VodCategoryAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iput-boolean p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$1:Z

    iput-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$2:Lcom/gunes/tv/VodCategoryAdapter;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iget-boolean v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$1:Z

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda6;->f$2:Lcom/gunes/tv/VodCategoryAdapter;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->$r8$lambda$G-Y2S2MxkKYVn_YkdEeCwoBXSwg(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;ZLcom/gunes/tv/VodCategoryAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
