.class public final synthetic Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;Lcom/gunes/tv/HomeSectionsConfigAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda3;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/HomeSectionsConfigAdapter;->$r8$lambda$OHa5VXtOwHHNI2Wpf_OKTfCHgNA(Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;Lcom/gunes/tv/HomeSectionsConfigAdapter;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
