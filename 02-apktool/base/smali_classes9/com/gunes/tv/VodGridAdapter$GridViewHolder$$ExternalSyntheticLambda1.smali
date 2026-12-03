.class public final synthetic Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Lcom/gunes/tv/VodListSummary;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodListSummary;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodListSummary;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->$r8$lambda$88I_saxDIrRoG2UsI4uJXrcoSGQ(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
