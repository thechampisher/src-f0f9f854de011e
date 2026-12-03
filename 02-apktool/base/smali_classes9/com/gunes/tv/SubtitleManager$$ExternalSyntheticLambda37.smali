.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;

.field public final synthetic f$2:Landroid/widget/ListView;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$0:Ljava/util/List;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$1:Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$2:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$0:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$1:Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda37;->f$2:Landroid/widget/ListView;

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$uKRfxmbhjdBYbphLLuXK7H0wlRM(Ljava/util/List;Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;Landroid/widget/ListView;)V

    return-void
.end method
