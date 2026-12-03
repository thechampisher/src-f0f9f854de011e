.class public final synthetic Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroid/view/View$OnLongClickListener;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View$OnLongClickListener;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;->f$0:Landroid/view/View$OnLongClickListener;

    iput-object p2, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;->f$0:Landroid/view/View$OnLongClickListener;

    iget-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->$r8$lambda$nK5rYTQO4hPQorvK32JpNplRxMM(Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
