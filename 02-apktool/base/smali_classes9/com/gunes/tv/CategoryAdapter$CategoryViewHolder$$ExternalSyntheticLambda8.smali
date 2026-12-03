.class public final synthetic Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/CategoryAdapter;

.field public final synthetic f$2:Lcom/gunes/tv/Category;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/Category;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$1:Lcom/gunes/tv/CategoryAdapter;

    iput-object p3, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$2:Lcom/gunes/tv/Category;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$1:Lcom/gunes/tv/CategoryAdapter;

    iget-object v2, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$$ExternalSyntheticLambda8;->f$2:Lcom/gunes/tv/Category;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->$r8$lambda$8vUAFkHHspFsLF6J5cLkaeQLmK8(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/Category;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
