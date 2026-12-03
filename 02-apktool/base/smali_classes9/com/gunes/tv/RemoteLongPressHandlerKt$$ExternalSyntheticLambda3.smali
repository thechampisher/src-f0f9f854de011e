.class public final synthetic Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/TouchLongPressHandler;

.field public final synthetic f$1:Landroid/view/View$OnLongClickListener;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/TouchLongPressHandler;

    iput-object p2, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;->f$1:Landroid/view/View$OnLongClickListener;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;->f$0:Lcom/gunes/tv/TouchLongPressHandler;

    iget-object v1, p0, Lcom/gunes/tv/RemoteLongPressHandlerKt$$ExternalSyntheticLambda3;->f$1:Landroid/view/View$OnLongClickListener;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->$r8$lambda$rVZ1Djf4hS97YJBlPh-Zzuh1rSk(Lcom/gunes/tv/TouchLongPressHandler;Landroid/view/View$OnLongClickListener;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
