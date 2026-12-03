.class public final synthetic Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodDetailFragment;

.field public final synthetic f$1:Lcom/gunes/tv/Episode;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/Episode;

    iput-wide p3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/Episode;

    iget-wide v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;->f$2:J

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$r8$lambda$oa0M4pkk7V34lJ0aS7MoxRUwZEY(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;JLandroid/content/DialogInterface;I)V

    return-void
.end method
