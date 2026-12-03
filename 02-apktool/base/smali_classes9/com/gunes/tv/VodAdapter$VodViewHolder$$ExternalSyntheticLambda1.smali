.class public final synthetic Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/VodListSummary;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodAdapter;

    iput-object p2, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodListSummary;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodAdapter;

    iget-object v1, p0, Lcom/gunes/tv/VodAdapter$VodViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodListSummary;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodAdapter$VodViewHolder;->$r8$lambda$Jg6u4IQHBD5DKahaImdIaMSfYdM(Lcom/gunes/tv/VodAdapter;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
