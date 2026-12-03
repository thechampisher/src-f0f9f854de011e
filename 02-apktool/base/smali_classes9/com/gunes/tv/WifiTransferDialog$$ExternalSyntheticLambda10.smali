.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WifiTransferDialog;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda10;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$IXZjXjAJflGmD_yI48MVIllCi8o(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method
