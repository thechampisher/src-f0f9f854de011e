.class Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;
.super Ljava/lang/Object;
.source "MediaLibraryServiceLegacyStub.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/session/MediaLibraryServiceLegacyStub;->getRootOnHandler(Landroidx/media3/session/legacy/MediaSessionManager$RemoteUserInfo;Landroid/os/Bundle;Ljava/util/concurrent/atomic/AtomicReference;Landroidx/media3/common/util/ConditionVariable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Landroidx/media3/session/LibraryResult<",
        "Landroidx/media3/common/MediaItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/session/MediaLibraryServiceLegacyStub;

.field final synthetic val$finalBrowserActionBundles:Ljava/util/ArrayList;

.field final synthetic val$haveRoot:Landroidx/media3/common/util/ConditionVariable;

.field final synthetic val$isSearchSessionCommandAvailable:Z

.field final synthetic val$rootReference:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method constructor <init>(Landroidx/media3/session/MediaLibraryServiceLegacyStub;ZLjava/util/ArrayList;Ljava/util/concurrent/atomic/AtomicReference;Landroidx/media3/common/util/ConditionVariable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->this$0:Landroidx/media3/session/MediaLibraryServiceLegacyStub;

    iput-boolean p2, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$isSearchSessionCommandAvailable:Z

    iput-object p3, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$finalBrowserActionBundles:Ljava/util/ArrayList;

    iput-object p4, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$rootReference:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p5, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$haveRoot:Landroidx/media3/common/util/ConditionVariable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 2

    .line 179
    const-string v0, "MLSLegacyStub"

    const-string v1, "Couldn\'t get a result from onGetLibraryRoot"

    invoke-static {v0, v1, p1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 180
    iget-object p1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$rootReference:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v0, Landroidx/media3/session/MediaUtils;->defaultBrowserRoot:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$BrowserRoot;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 181
    iget-object p1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$haveRoot:Landroidx/media3/common/util/ConditionVariable;

    invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z

    return-void
.end method

.method public onSuccess(Landroidx/media3/session/LibraryResult;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/session/LibraryResult<",
            "Landroidx/media3/common/MediaItem;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 152
    iget v0, p1, Landroidx/media3/session/LibraryResult;->resultCode:I

    if-nez v0, :cond_2

    iget-object v0, p1, Landroidx/media3/session/LibraryResult;->value:Ljava/lang/Object;

    if-eqz v0, :cond_2

    .line 155
    iget-object v0, p1, Landroidx/media3/session/LibraryResult;->params:Landroidx/media3/session/MediaLibraryService$LibraryParams;

    if-eqz v0, :cond_0

    .line 156
    iget-object v0, p1, Landroidx/media3/session/LibraryResult;->params:Landroidx/media3/session/MediaLibraryService$LibraryParams;

    invoke-static {v0}, Landroidx/media3/session/LegacyConversions;->convertToRootHints(Landroidx/media3/session/MediaLibraryService$LibraryParams;)Landroid/os/Bundle;

    move-result-object v0

    goto :goto_0

    .line 157
    :cond_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 158
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    const-string v2, "android.media.browse.SEARCH_SUPPORTED"

    iget-boolean v3, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$isSearchSessionCommandAvailable:Z

    .line 159
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 161
    iget-object v1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$finalBrowserActionBundles:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 162
    const-string v1, "androidx.media.utils.extras.CUSTOM_BROWSER_ACTION_ROOT_LIST"

    iget-object v2, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$finalBrowserActionBundles:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 166
    :cond_1
    iget-object v1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$rootReference:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v2, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$BrowserRoot;

    iget-object p1, p1, Landroidx/media3/session/LibraryResult;->value:Ljava/lang/Object;

    check-cast p1, Landroidx/media3/common/MediaItem;

    iget-object p1, p1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    invoke-direct {v2, p1, v0}, Landroidx/media3/session/legacy/MediaBrowserServiceCompat$BrowserRoot;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_2

    .line 168
    :cond_2
    iget-object v0, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$rootReference:Ljava/util/concurrent/atomic/AtomicReference;

    if-eqz p1, :cond_3

    .line 169
    iget p1, p1, Landroidx/media3/session/LibraryResult;->resultCode:I

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    .line 171
    :cond_3
    sget-object p1, Landroidx/media3/session/MediaUtils;->defaultBrowserRoot:Landroidx/media3/session/legacy/MediaBrowserServiceCompat$BrowserRoot;

    .line 168
    :goto_1
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 173
    :goto_2
    iget-object p1, p0, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->val$haveRoot:Landroidx/media3/common/util/ConditionVariable;

    invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 148
    check-cast p1, Landroidx/media3/session/LibraryResult;

    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaLibraryServiceLegacyStub$1;->onSuccess(Landroidx/media3/session/LibraryResult;)V

    return-void
.end method
