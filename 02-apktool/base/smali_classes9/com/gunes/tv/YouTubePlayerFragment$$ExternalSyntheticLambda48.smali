.class public final synthetic Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/YouTubePlayerFragment;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:F

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;FZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$2:F

    iput-boolean p4, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$3:Z

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$0:Lcom/gunes/tv/YouTubePlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$2:F

    iget-boolean v3, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda48;->f$3:Z

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->$r8$lambda$lNr9sFiCdXgOhqZRDbrNBwYd9TE(Lcom/gunes/tv/YouTubePlayerFragment;Ljava/lang/String;FZLjava/lang/String;)V

    return-void
.end method
