.class public final synthetic Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;

.field public final synthetic f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;

.field public final synthetic f$2:Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;

    invoke-static {v0, v1, v2, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;->$r8$lambda$vnr7b4jrQxfIRDJsrZ4asMKDoeQ(Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserBookmarksAdapter;Lcom/gunes/tv/BrowserBookmarkManager$BookmarkItem;Landroid/view/View;)V

    return-void
.end method
