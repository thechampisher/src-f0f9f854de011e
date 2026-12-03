.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WifiTransferDialog;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$31FTuZqz48vSJktwrY055F07z3I(Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
