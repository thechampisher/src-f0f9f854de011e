.class public Lorg/mozilla/geckoview/BasicSelectionActionDelegate;
.super Ljava/lang/Object;
.source "BasicSelectionActionDelegate.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;
.implements Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;,
        Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;
    }
.end annotation


# static fields
.field protected static final ACTION_PROCESS_TEXT:Ljava/lang/String; = "android.intent.action.PROCESS_TEXT"

.field private static final FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

.field private static final LOGTAG:Ljava/lang/String; = "BasicSelectionAction"

.field private static final MAX_INTENT_TEXT_LENGTH:I = 0x186a0


# instance fields
.field protected mActionMode:Landroid/view/ActionMode;

.field private mActionModeForClipboardPermission:Landroid/view/ActionMode;

.field protected final mActivity:Landroid/app/Activity;

.field private mExternalActionsEnabled:Z

.field protected mRepopulatedMenu:Z

.field protected mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

.field protected mSession:Lorg/mozilla/geckoview/GeckoSession;

.field protected final mUseFloatingToolbar:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 58
    const-string v4, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    const-string v5, "android.intent.action.PROCESS_TEXT"

    const-string v0, "org.mozilla.geckoview.CUT"

    const-string v1, "org.mozilla.geckoview.COPY"

    const-string v2, "org.mozilla.geckoview.PASTE"

    const-string v3, "org.mozilla.geckoview.SELECT_ALL"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    .line 67
    const-string v0, "org.mozilla.geckoview.COPY"

    const-string v1, "org.mozilla.geckoview.PASTE"

    const-string v2, "org.mozilla.geckoview.SELECT_ALL"

    const-string v3, "org.mozilla.geckoview.CUT"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x1

    .line 116
    invoke-direct {p0, p1, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;-><init>(Landroid/app/Activity;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Z)V
    .locals 0

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    .line 123
    iput-boolean p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    return-void
.end method

.method private addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z
    .locals 2

    .line 401
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 404
    :try_start_0
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {p1, p2, p2, p2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 405
    invoke-virtual {p3, v0}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    move-result-object p1

    .line 406
    invoke-direct {p0, p3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 409
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    instance-of p2, p2, Landroid/os/TransactionTooLargeException;

    if-eqz p2, :cond_0

    .line 411
    const-string p2, "BasicSelectionAction"

    const-string p3, "Cannot add intent option"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return p1

    .line 413
    :cond_0
    throw p1
.end method

.method private getProcessTextExportedActivities()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 190
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 193
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x10000

    .line 192
    invoke-virtual {v0, v1, v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivityOptions(Landroid/content/ComponentName;[Landroid/content/Intent;Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 194
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 195
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 196
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean v3, v3, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v3, :cond_0

    .line 197
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private getProcessTextIntent(Landroid/content/pm/ResolveInfo;)Landroid/content/Intent;
    .locals 3

    .line 323
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PROCESS_TEXT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 325
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 328
    :cond_0
    const-string p1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 329
    const-string p1, "text/plain"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x186a0

    .line 331
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getSelectedText(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.intent.extra.PROCESS_TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 333
    const-string p1, "android.intent.extra.PROCESS_TEXT_READONLY"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v0
.end method

.method private getSelectedText(I)Ljava/lang/String;
    .locals 2

    .line 311
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez v0, :cond_0

    .line 312
    const-string p1, ""

    return-object p1

    .line 315
    :cond_0
    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, p1, :cond_1

    goto :goto_0

    .line 319
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 316
    :cond_2
    :goto_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public areExternalActionsEnabled()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    return v0
.end method

.method public clearSelection()V
    .locals 1

    .line 297
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez v0, :cond_0

    return-void

    .line 301
    :cond_0
    const-string v0, "org.mozilla.geckoview.COLLAPSE_TO_END"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 302
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->collapseToEnd()V

    return-void

    .line 303
    :cond_1
    const-string v0, "org.mozilla.geckoview.UNSELECT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 304
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->unselect()V

    return-void

    .line 306
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->hide()V

    return-void
.end method

.method public enableExternalActions(Z)V
    .locals 0

    .line 133
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 134
    iput-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    .line 136
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidate()V

    :cond_0
    return-void
.end method

.method protected getAllActions()[Ljava/lang/String;
    .locals 1

    .line 157
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FLOATING_TOOLBAR_ACTIONS:[Ljava/lang/String;

    return-object v0

    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->FIXED_TOOLBAR_ACTIONS:[Ljava/lang/String;

    return-object v0
.end method

.method public getSelection()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;
    .locals 1

    .line 292
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    return-object v0
.end method

.method public isActionAvailable()Z
    .locals 2

    .line 211
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 215
    :cond_0
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->availableActions:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method protected isActionAvailable(Ljava/lang/String;)Z
    .locals 3

    .line 168
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 172
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_1

    const-string v0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 176
    :cond_1
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 177
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    .line 180
    :cond_2
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->isActionAvailable(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .locals 6

    .line 421
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 423
    iget-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 426
    invoke-virtual {p1}, Landroid/view/ActionMode;->getMenu()Landroid/view/Menu;

    move-result-object p1

    .line 427
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result v0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    .line 429
    invoke-interface {p1, v2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    if-eq v3, p2, :cond_1

    .line 431
    invoke-interface {v3}, Landroid/view/MenuItem;->getItemId()I

    move-result v4

    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 432
    invoke-interface {v3}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {p2}, Landroid/view/MenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    move-object p2, v3

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    move-object p2, p1

    :cond_3
    :goto_2
    if-nez p2, :cond_4

    return v1

    .line 444
    :cond_4
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object p1

    .line 445
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 3

    .line 339
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 340
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object p1

    .line 341
    array-length p2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_1

    aget-object v2, p1, v1

    .line 342
    invoke-virtual {p0, v2}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method onCreateActionModeForClipboardPermission(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 2

    .line 672
    const-string p1, ""

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p2, v0, v1, v1, p1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    const p2, 0x104000b

    .line 673
    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return v1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .locals 0

    .line 450
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 451
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-nez p1, :cond_0

    .line 452
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    :cond_0
    const/4 p1, 0x0

    .line 454
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 455
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 456
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    return-void
.end method

.method onDestroyActionModeForClipboardPermission(Landroid/view/ActionMode;)V
    .locals 0

    const/4 p1, 0x0

    .line 678
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    return-void
.end method

.method public onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 0

    .line 662
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 664
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz p1, :cond_0

    .line 665
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    const/4 p1, 0x0

    .line 666
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    :cond_0
    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 1

    .line 462
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 463
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    if-nez p1, :cond_0

    goto :goto_0

    .line 468
    :cond_0
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    .line 469
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession;->getScreenToWindowManagerOffsetMatrix(Landroid/graphics/Matrix;)V

    .line 470
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 471
    iget-object v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->screenRect:Landroid/graphics/RectF;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 472
    invoke-virtual {p2, p3}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V
    .locals 1

    .line 505
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 506
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_3

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    goto :goto_0

    .line 514
    :cond_1
    iget-boolean p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p2, :cond_2

    .line 516
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    :cond_2
    :goto_0
    return-void

    .line 521
    :cond_3
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .locals 6

    .line 355
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 356
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getAllActions()[Ljava/lang/String;

    move-result-object p1

    .line 360
    invoke-interface {p2}, Landroid/view/Menu;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mRepopulatedMenu:Z

    move v0, v2

    move v3, v0

    .line 364
    :cond_1
    :goto_1
    array-length v4, p1

    if-ge v0, v4, :cond_6

    .line 365
    aget-object v4, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 368
    const-string v5, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 369
    iget-boolean v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mExternalActionsEnabled:Z

    if-eqz v4, :cond_3

    iget-object v4, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-eqz v4, :cond_3

    iget-object v4, v4, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->text:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 370
    invoke-direct {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->getProcessTextExportedActivities()Ljava/util/List;

    move-result-object v4

    .line 371
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 372
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 373
    invoke-direct {p0, p2, v0, v5}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->addProcessTextMenuItem(Landroid/view/Menu;ILandroid/content/pm/ResolveInfo;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v3, v1

    goto :goto_2

    .line 379
    :cond_3
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 380
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeGroup(I)V

    goto :goto_3

    .line 386
    :cond_4
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 387
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    if-nez v5, :cond_1

    .line 388
    const-string v3, ""

    invoke-interface {p2, v2, v0, v0, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V

    goto :goto_3

    .line 391
    :cond_5
    invoke-interface {p2, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 392
    invoke-interface {p2, v0}, Landroid/view/Menu;->removeItem(I)V

    :goto_3
    move v3, v1

    goto :goto_1

    :cond_6
    return v3
.end method

.method public onShowActionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;)V
    .locals 1

    .line 478
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 479
    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 480
    iput-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    .line 482
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    if-eqz p1, :cond_1

    .line 483
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->isActionAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 484
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->invalidate()V

    return-void

    .line 486
    :cond_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    return-void

    .line 491
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz p1, :cond_2

    .line 492
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    return-void

    .line 496
    :cond_2
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p1, :cond_3

    .line 497
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance p2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$Callback2Wrapper;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/BasicSelectionActionDelegate-IA;)V

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    return-void

    .line 499
    :cond_3
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    return-void
.end method

.method public onShowClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession;",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 629
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 631
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 633
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 634
    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 635
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    .line 637
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    if-eqz v1, :cond_1

    .line 638
    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 639
    iput-object v2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    .line 642
    :cond_1
    iget-boolean v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz v1, :cond_2

    .line 643
    iget-object v1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance v2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$ClipboardPermission;->screenPoint:Landroid/graphics/Point;

    invoke-direct {v2, p0, p1, p2, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallbackM;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoSession;Landroid/graphics/Point;Lorg/mozilla/geckoview/GeckoResult;)V

    const/4 p1, 0x1

    .line 644
    invoke-virtual {v1, v2, p1}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    return-object v0

    .line 648
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    new-instance p2, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;

    invoke-direct {p2, p0, v0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate$ClipboardPermissionCallback;-><init>(Lorg/mozilla/geckoview/BasicSelectionActionDelegate;Lorg/mozilla/geckoview/GeckoResult;)V

    .line 649
    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionModeForClipboardPermission:Landroid/view/ActionMode;

    return-object v0
.end method

.method protected performAction(Ljava/lang/String;Landroid/view/MenuItem;)Z
    .locals 3

    .line 258
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 260
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActivity:Landroid/app/Activity;

    invoke-interface {p2}, Landroid/view/MenuItem;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    move-exception p1

    .line 262
    const-string p2, "BasicSelectionAction"

    const-string v0, "Cannot perform action"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v2

    .line 268
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mSelection:Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;

    if-nez p2, :cond_1

    return v2

    .line 271
    :cond_1
    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate$Selection;->execute(Ljava/lang/String;)V

    .line 274
    const-string p2, "org.mozilla.geckoview.COPY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 275
    iget-boolean p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mUseFloatingToolbar:Z

    if-eqz p1, :cond_2

    .line 276
    invoke-virtual {p0}, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->clearSelection()V

    goto :goto_0

    .line 278
    :cond_2
    iget-object p1, p0, Lorg/mozilla/geckoview/BasicSelectionActionDelegate;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    :cond_3
    :goto_0
    return v1
.end method

.method protected prepareAction(Ljava/lang/String;Landroid/view/MenuItem;)V
    .locals 2

    .line 226
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "org.mozilla.geckoview.SELECT_ALL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "org.mozilla.geckoview.PASTE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "android.intent.action.PROCESS_TEXT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "org.mozilla.geckoview.COPY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "org.mozilla.geckoview.CUT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-void

    :pswitch_0
    const p1, 0x104000d

    .line 243
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return-void

    :pswitch_1
    const p1, 0x104000b

    .line 234
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return-void

    .line 246
    :pswitch_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected action"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_3
    const p1, 0x1040001

    .line 231
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return-void

    :pswitch_4
    const p1, 0x1040003

    .line 228
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return-void

    .line 237
    :pswitch_5
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_6

    const p1, 0x1040019

    .line 240
    invoke-interface {p2, p1}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    return-void

    .line 238
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected version for action"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_data_0
    .sparse-switch
        -0x597a6065 -> :sswitch_5
        0x11f779ba -> :sswitch_4
        0x2cf7a6dd -> :sswitch_3
        0x6590ee62 -> :sswitch_2
        0x72ae140b -> :sswitch_1
        0x7c6e4926 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
