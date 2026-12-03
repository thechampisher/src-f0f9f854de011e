.class public final synthetic Lcom/gunes/tv/MainActivityDrawerKt$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDrawerKt$$ExternalSyntheticLambda15;->f$0:Lcom/gunes/tv/MainActivity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityDrawerKt$$ExternalSyntheticLambda15;->f$0:Lcom/gunes/tv/MainActivity;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-static {v0, p1, p2}, Lcom/gunes/tv/MainActivityDrawerKt;->$r8$lambda$4CGxEN8FJS7MYe8XbYAiowAi7k8(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
