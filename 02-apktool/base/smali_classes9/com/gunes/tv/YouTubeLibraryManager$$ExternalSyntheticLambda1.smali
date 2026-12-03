.class public final synthetic Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/YouTubeSavedChannel;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/YouTubeSavedChannel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/YouTubeSavedChannel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubeLibraryManager$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/YouTubeSavedChannel;

    check-cast p1, Lcom/gunes/tv/YouTubeSavedChannel;

    invoke-static {v0, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->$r8$lambda$Xg_ghxgNVH5qCXPpDHlq3NNicvg(Lcom/gunes/tv/YouTubeSavedChannel;Lcom/gunes/tv/YouTubeSavedChannel;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
