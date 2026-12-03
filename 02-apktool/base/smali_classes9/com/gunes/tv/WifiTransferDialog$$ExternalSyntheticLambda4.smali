.class public final synthetic Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WifiTransferDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WifiTransferDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WifiTransferDialog$$ExternalSyntheticLambda4;->f$0:Lcom/gunes/tv/WifiTransferDialog;

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, p1}, Lcom/gunes/tv/WifiTransferDialog;->$r8$lambda$7dmzKWKvKMHhCyqcgssbubaDPUg(Lcom/gunes/tv/WifiTransferDialog;Landroid/net/Uri;)V

    return-void
.end method
