.class public final synthetic Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/PlayerFragment;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda8;->f$0:Lcom/gunes/tv/PlayerFragment;

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragment;->$r8$lambda$owdaHFJyujpF9q65H12Z-iIiKEg(Lcom/gunes/tv/PlayerFragment;Landroid/net/Uri;)V

    return-void
.end method
