.class public final synthetic Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$1:Landroidx/recyclerview/widget/RecyclerView;

    iput p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$1:Landroidx/recyclerview/widget/RecyclerView;

    iget v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$$ExternalSyntheticLambda4;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->$r8$lambda$rfaVXHppt7CBUAIWbcCxFU69CCM(Lcom/gunes/tv/PlayerFragment;Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method
