.class public final synthetic Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iput p2, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$0:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/VodCategoryAdapter;->$r8$lambda$LV0vSCcY4CsztgFVo7PbmObNaAQ(Landroidx/recyclerview/widget/RecyclerView;ILjava/lang/String;)V

    return-void
.end method
