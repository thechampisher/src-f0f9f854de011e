.class public final synthetic Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda97;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda97;->f$0:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda97;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda97;->f$0:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentUIKt$$ExternalSyntheticLambda97;->f$1:Landroid/view/View;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/PlayerFragmentUIKt;->$r8$lambda$wyQW_V56W2oBNJ3RFjngg7WjnDo(Lcom/gunes/tv/PlayerFragment;Landroid/view/View;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1
.end method
