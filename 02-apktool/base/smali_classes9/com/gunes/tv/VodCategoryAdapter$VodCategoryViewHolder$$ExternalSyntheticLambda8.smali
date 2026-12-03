.class public final synthetic Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function5;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    move-object v1, p1

    check-cast v1, Landroid/view/View;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object v5, p5

    check-cast v5, Landroid/view/KeyEvent;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->$r8$lambda$MBGOw3eb100WnObPmEgPZ3y_cJg(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Landroid/view/View;IIILandroid/view/KeyEvent;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
