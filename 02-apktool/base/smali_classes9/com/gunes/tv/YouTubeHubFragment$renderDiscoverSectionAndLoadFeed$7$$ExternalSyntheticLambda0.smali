.class public final synthetic Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/YouTubeHubFragment;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/YouTubeHubFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/YouTubeHubFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    check-cast p1, Lcom/gunes/tv/YouTubeFeedVideo;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7;->$r8$lambda$2Pbnro1enyaHLbaOaIS_Y_baHTI(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
