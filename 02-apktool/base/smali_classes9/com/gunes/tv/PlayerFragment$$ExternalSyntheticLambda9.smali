.class public final synthetic Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SeekThumbnailProvider;

.field public final synthetic f$1:Lcom/gunes/tv/PlayerFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Lcom/gunes/tv/PlayerFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda9;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda9;->f$1:Lcom/gunes/tv/PlayerFragment;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda9;->f$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragment$$ExternalSyntheticLambda9;->f$1:Lcom/gunes/tv/PlayerFragment;

    invoke-static {v0, v1}, Lcom/gunes/tv/PlayerFragment;->$r8$lambda$CJRwYiGbJnDuXGxATxN4vjGmJ9s(Lcom/gunes/tv/SeekThumbnailProvider;Lcom/gunes/tv/PlayerFragment;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method
