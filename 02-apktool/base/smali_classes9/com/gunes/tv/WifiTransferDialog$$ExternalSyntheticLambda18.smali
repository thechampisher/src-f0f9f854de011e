.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/RadioGroup;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Lcom/gunes/tv/WifiTransferDialog;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$0:Landroid/widget/RadioGroup;

    iput-object p2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$2:Lcom/gunes/tv/WifiTransferDialog;

    iput-object p4, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$4:Ljava/io/File;

    iput-object p6, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$0:Landroid/widget/RadioGroup;

    iget-object v1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$2:Lcom/gunes/tv/WifiTransferDialog;

    iget-object v3, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$4:Ljava/io/File;

    iget-object v5, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda18;->f$5:Ljava/lang/String;

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$gVvPWbAffZ7rSBI3XtPfyPQ4hJY(Landroid/widget/RadioGroup;[Ljava/lang/String;Lcom/gunes/tv/WifiTransferDialog;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
