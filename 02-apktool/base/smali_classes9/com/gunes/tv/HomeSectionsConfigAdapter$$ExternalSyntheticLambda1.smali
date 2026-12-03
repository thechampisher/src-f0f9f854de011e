.class public final synthetic Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/HomeSectionsConfigAdapter;Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    iput-object p2, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    iget-object v1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/HomeSectionsConfigAdapter;->$r8$lambda$eFOEKPb3B8sfH3M_3_zd1wF8eRU(Lcom/gunes/tv/HomeSectionsConfigAdapter;Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
