.class public final synthetic Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;Lcom/gunes/tv/HomeSectionsConfigAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda4;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/HomeSectionsConfigAdapter$$ExternalSyntheticLambda4;->f$1:Lcom/gunes/tv/HomeSectionsConfigAdapter;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/gunes/tv/HomeSectionsConfigAdapter;->$r8$lambda$7Pf3Be6NoVu0EyvXZhlH2Z2ZtBA(Lcom/gunes/tv/HomeSectionsConfigAdapter$ViewHolder;Lcom/gunes/tv/HomeSectionsConfigAdapter;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
