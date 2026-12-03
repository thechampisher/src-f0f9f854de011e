.class public final synthetic Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/DlnaDevice;

.field public final synthetic f$1:Lcom/gunes/tv/PlayerFragment;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/DlnaDevice;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$0:Lcom/gunes/tv/DlnaDevice;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$1:Lcom/gunes/tv/PlayerFragment;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$r8$lambda$CUR6EIifjFi-Rtae8gos7zsFaJs(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
