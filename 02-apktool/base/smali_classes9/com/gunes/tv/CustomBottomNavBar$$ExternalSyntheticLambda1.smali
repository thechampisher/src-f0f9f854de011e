.class public final synthetic Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:Landroid/widget/ImageView;

.field public final synthetic f$2:Lcom/gunes/tv/CustomBottomNavBar;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Lcom/gunes/tv/CustomBottomNavBar$NavItem;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$0:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/CustomBottomNavBar;

    iput-object p4, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$4:Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$0:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$1:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/CustomBottomNavBar;

    iget-object v3, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/CustomBottomNavBar$$ExternalSyntheticLambda1;->f$4:Lcom/gunes/tv/CustomBottomNavBar$NavItem;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/CustomBottomNavBar;->$r8$lambda$drwM8Xtn2oozwvHVnUjeHoIFgug(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Lcom/gunes/tv/CustomBottomNavBar;Landroid/widget/TextView;Lcom/gunes/tv/CustomBottomNavBar$NavItem;Landroid/view/View;Z)V

    return-void
.end method
