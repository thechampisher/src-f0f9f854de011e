.class public final synthetic Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/VodDetailFragment;

.field public final synthetic f$1:Lcom/gunes/tv/Episode;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/Episode;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;->f$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;->f$1:Lcom/gunes/tv/Episode;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$r8$lambda$LXr9N7z2yW9L-b0ZnUg0QQAjVPg(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V

    return-void
.end method
