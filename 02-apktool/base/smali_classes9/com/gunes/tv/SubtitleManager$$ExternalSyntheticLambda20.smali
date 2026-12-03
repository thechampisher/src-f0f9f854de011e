.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$1:Lcom/gunes/tv/SubtitleManager;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$1:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    check-cast p1, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$R-4LBFTGQimaTC_X4zNa9jxJToc(Landroid/app/AlertDialog;Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
