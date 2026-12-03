.class public final synthetic Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda39;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda39;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda39;->f$0:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/gunes/tv/YouTubePlayerFragment$$ExternalSyntheticLambda39;->f$1:Z

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/YouTubePlayerFragment;->$r8$lambda$4p-ULkOqWlpO7j0bsP4u9tZWgrY(Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method
