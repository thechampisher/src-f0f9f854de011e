.class public final synthetic Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;IIII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$0:Landroid/view/View;

    iput p2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$1:I

    iput p3, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$2:I

    iput p4, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$3:I

    iput p5, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$4:I

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$0:Landroid/view/View;

    iget v1, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$1:I

    iget v2, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$2:I

    iget v3, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$3:I

    iget v4, p0, Lcom/gunes/tv/HomeFragment$$ExternalSyntheticLambda26;->f$4:I

    move-object v5, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/HomeFragment;->$r8$lambda$_M_kTqCPoSWl5W12EZZiJG9jv0U(Landroid/view/View;IIIILandroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1
.end method
