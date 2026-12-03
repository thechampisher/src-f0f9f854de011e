.class public final synthetic Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iput p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->$r8$lambda$vsR0IPk2Z0w7JTRTlrKg5O5npPE(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method
