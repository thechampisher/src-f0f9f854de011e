.class public final synthetic Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

.field public final synthetic f$1:Lcom/gunes/tv/VodSearchFragment$KeyModel;

.field public final synthetic f$2:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodSearchFragment$KeyModel;

    iput-object p3, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/VodSearchFragment$KeyModel;

    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;

    check-cast p1, Landroid/view/View;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;->$r8$lambda$3_C9NjoXOrr3UJYBy4bhGKuXBvg(Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter;Lcom/gunes/tv/VodSearchFragment$KeyModel;Lcom/gunes/tv/VodSearchFragment$KeyboardAdapter$KeyViewHolder;Landroid/view/View;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
