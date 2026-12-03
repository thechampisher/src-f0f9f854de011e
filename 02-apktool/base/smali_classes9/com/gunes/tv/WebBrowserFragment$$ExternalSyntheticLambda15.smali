.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebBrowserFragment;

.field public final synthetic f$1:Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda15;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda15;->f$1:Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda15;->f$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$$ExternalSyntheticLambda15;->f$1:Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/WebBrowserFragment;->$r8$lambda$AGUJEw5B1VLHCSf2VkO94byqoCI(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/BrowserShortcutsManager$ShortcutItem;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
