.class public final synthetic Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodItemAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/VodItemWithProgress;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodItemAdapter;

    iput-object p2, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodItemWithProgress;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodItemAdapter;

    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodItemWithProgress;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->$r8$lambda$xlkQ8lIJSc8O0fzvM1lji69zOGM(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
