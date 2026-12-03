.class public final synthetic Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Lcom/gunes/tv/HomeFragment;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$0:Landroid/view/View;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$1:Lcom/gunes/tv/HomeFragment;

    iput-object p3, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$0:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$1:Lcom/gunes/tv/HomeFragment;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda53;->f$2:Landroid/view/View;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/HomeFragment;->$r8$lambda$eDuZpunWNry5NaIv4bdSLFBY2lY(Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
