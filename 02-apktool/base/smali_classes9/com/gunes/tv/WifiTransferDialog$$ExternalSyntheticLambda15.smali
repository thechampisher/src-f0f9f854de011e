.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$IntRef;

.field public final synthetic f$1:Lcom/gunes/tv/WifiTransferDialog;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Lcom/gunes/tv/BackupPreviewResult;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$0:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$1:Lcom/gunes/tv/WifiTransferDialog;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$3:Lcom/gunes/tv/BackupPreviewResult;

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$0:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$1:Lcom/gunes/tv/WifiTransferDialog;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$3:Lcom/gunes/tv/BackupPreviewResult;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda15;->f$4:Ljava/lang/String;

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$LCbSO2y3O4EJm7X2WOmwrIGBLuA(Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/WifiTransferDialog;Ljava/io/File;Lcom/gunes/tv/BackupPreviewResult;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
