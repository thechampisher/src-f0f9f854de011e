.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$10:Landroid/widget/TextView;

.field public final synthetic f$11:Z

.field public final synthetic f$12:Ljava/lang/String;

.field public final synthetic f$13:Ljava/lang/Float;

.field public final synthetic f$14:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

.field public final synthetic f$2:Landroid/content/SharedPreferences;

.field public final synthetic f$3:Landroid/widget/Button;

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Landroid/widget/EditText;

.field public final synthetic f$6:Landroid/widget/EditText;

.field public final synthetic f$7:Landroid/widget/EditText;

.field public final synthetic f$8:Landroid/widget/ProgressBar;

.field public final synthetic f$9:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$2:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$3:Landroid/widget/Button;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$5:Landroid/widget/EditText;

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$6:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$7:Landroid/widget/EditText;

    iput-object p9, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$8:Landroid/widget/ProgressBar;

    iput-object p10, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$9:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p11, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$10:Landroid/widget/TextView;

    iput-boolean p12, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$11:Z

    iput-object p13, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$12:Ljava/lang/String;

    iput-object p14, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$13:Ljava/lang/Float;

    iput-object p15, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$14:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 17

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$1:Ljava/lang/String;

    iget-object v3, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$2:Landroid/content/SharedPreferences;

    iget-object v4, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$3:Landroid/widget/Button;

    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$4:Landroid/widget/EditText;

    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$5:Landroid/widget/EditText;

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$6:Landroid/widget/EditText;

    iget-object v8, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$7:Landroid/widget/EditText;

    iget-object v9, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$8:Landroid/widget/ProgressBar;

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$9:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$10:Landroid/widget/TextView;

    iget-boolean v12, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$11:Z

    iget-object v13, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$12:Ljava/lang/String;

    iget-object v14, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$13:Ljava/lang/Float;

    iget-object v15, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda26;->f$14:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    move-object/from16 v16, p1

    invoke-static/range {v1 .. v16}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$Br9MvfHt_v71ywvSiSrmTWvLXlQ(Lcom/gunes/tv/SubtitleManager;Ljava/lang/String;Landroid/content/SharedPreferences;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V

    return-void
.end method
