.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$10:Ljava/lang/Float;

.field public final synthetic f$11:Landroid/widget/EditText;

.field public final synthetic f$12:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/content/SharedPreferences;

.field public final synthetic f$5:Landroid/widget/ProgressBar;

.field public final synthetic f$6:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$7:Landroid/widget/TextView;

.field public final synthetic f$8:Z

.field public final synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$1:Lcom/gunes/tv/SubtitleManager;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$4:Landroid/content/SharedPreferences;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$5:Landroid/widget/ProgressBar;

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$6:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$7:Landroid/widget/TextView;

    iput-boolean p9, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$8:Z

    iput-object p10, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$9:Ljava/lang/String;

    iput-object p11, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$10:Ljava/lang/Float;

    iput-object p12, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$11:Landroid/widget/EditText;

    iput-object p13, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$12:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 17

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$0:Landroid/widget/EditText;

    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$1:Lcom/gunes/tv/SubtitleManager;

    iget-object v3, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$2:Landroid/widget/EditText;

    iget-object v4, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$3:Landroid/widget/EditText;

    iget-object v5, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$4:Landroid/content/SharedPreferences;

    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$5:Landroid/widget/ProgressBar;

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$6:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v8, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$7:Landroid/widget/TextView;

    iget-boolean v9, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$8:Z

    iget-object v10, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$9:Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$10:Ljava/lang/Float;

    iget-object v12, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$11:Landroid/widget/EditText;

    iget-object v13, v0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda24;->f$12:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    move-object/from16 v14, p1

    move/from16 v15, p2

    move-object/from16 v16, p3

    invoke-static/range {v1 .. v16}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$LcG2OqnBqyZRJUHTG4-I4oECJ9Q(Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/SharedPreferences;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;ZLjava/lang/String;Ljava/lang/Float;Landroid/widget/EditText;Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result v1

    return v1
.end method
