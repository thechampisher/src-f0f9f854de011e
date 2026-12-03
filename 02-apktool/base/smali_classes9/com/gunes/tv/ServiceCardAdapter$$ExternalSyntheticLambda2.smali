.class public final synthetic Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/ServiceCardAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/Service;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/ServiceCardAdapter;

    iput-object p2, p0, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/Service;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/ServiceCardAdapter;

    iget-object v1, p0, Lcom/gunes/tv/ServiceCardAdapter$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/Service;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/ServiceCardAdapter;->$r8$lambda$tY_DUHf_7ejNabxbUqUuoKNE0_Q(Lcom/gunes/tv/ServiceCardAdapter;Lcom/gunes/tv/Service;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
