.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda65;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda65;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda65;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda65;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda65;->f$1:Lcom/gunes/tv/WebBrowserFragment;

    check-cast p1, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$sWJaSvK2wIu1kQKuf4Su-ihEbaU(Landroidx/appcompat/app/AlertDialog;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
