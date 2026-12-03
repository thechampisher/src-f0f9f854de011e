.class public final Lcom/gunes/tv/MainActivity$onCreate$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/MainActivity$onCreate$1",
        "Landroidx/activity/OnBackPressedCallback;",
        "handleOnBackPressed",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gunes/tv/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$AgHV1krk8gdDVCB7uZVA35nW-O4(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/MainActivity$onCreate$1;->handleOnBackPressed$lambda$0(Lcom/gunes/tv/MainActivity;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/MainActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x1

    .line 186
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method

.method private static final handleOnBackPressed$lambda$0(Lcom/gunes/tv/MainActivity;)V
    .locals 1

    const/4 v0, 0x0

    .line 223
    invoke-static {p0, v0}, Lcom/gunes/tv/MainActivity;->access$setDoubleBackToExitPressedOnce$p(Lcom/gunes/tv/MainActivity;Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 5

    .line 188
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getDrawerLayout$app_release()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getDrawerLayout$app_release()Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(I)V

    return-void

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getActiveMainFragment$app_release()Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 193
    instance-of v1, v0, Lcom/gunes/tv/PlayerFragment;

    if-nez v1, :cond_7

    .line 194
    instance-of v1, v0, Lcom/gunes/tv/YouTubePlayerFragment;

    if-nez v1, :cond_7

    .line 195
    instance-of v1, v0, Lcom/gunes/tv/YouTubeHubFragment;

    if-nez v1, :cond_7

    .line 196
    instance-of v1, v0, Lcom/gunes/tv/VodDetailFragment;

    if-nez v1, :cond_7

    .line 197
    instance-of v0, v0, Lcom/gunes/tv/SettingsFragment;

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 208
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-lez v0, :cond_2

    .line 209
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 210
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->ensureTvFocus()V

    return-void

    .line 212
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-static {v0}, Lcom/gunes/tv/MainActivity;->access$getDoubleBackToExitPressedOnce$p(Lcom/gunes/tv/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "doubleBackToast"

    if-eqz v0, :cond_5

    .line 213
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/gunes/tv/MainActivity;->access$setDoubleBackToExitPressedOnce$p(Lcom/gunes/tv/MainActivity;Z)V

    .line 214
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-static {v0}, Lcom/gunes/tv/MainActivity;->access$getDoubleBackToast$p(Lcom/gunes/tv/MainActivity;)Landroid/widget/Toast;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move-object v1, v0

    :goto_0
    invoke-virtual {v1}, Landroid/widget/Toast;->cancel()V

    .line 215
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    iget-object v1, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 216
    sget-object v0, Lcom/gunes/tv/GhostGeckoRuntimeManager;->INSTANCE:Lcom/gunes/tv/GhostGeckoRuntimeManager;

    invoke-virtual {v0}, Lcom/gunes/tv/GhostGeckoRuntimeManager;->shutdown()V

    .line 218
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->finishAffinity()V

    return-void

    .line 221
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lcom/gunes/tv/MainActivity;->access$setDoubleBackToExitPressedOnce$p(Lcom/gunes/tv/MainActivity;Z)V

    .line 222
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-static {v0}, Lcom/gunes/tv/MainActivity;->access$getDoubleBackToast$p(Lcom/gunes/tv/MainActivity;)Landroid/widget/Toast;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    move-object v1, v0

    :goto_1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 223
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v1, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    new-instance v2, Lcom/gunes/tv/MainActivity$onCreate$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/gunes/tv/MainActivity$onCreate$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/MainActivity;)V

    const-wide/16 v3, 0x7d0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 198
    :cond_7
    :goto_2
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-lez v0, :cond_8

    .line 199
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    goto :goto_3

    .line 202
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    new-instance v1, Lcom/gunes/tv/HomeFragment;

    invoke-direct {v1}, Lcom/gunes/tv/HomeFragment;-><init>()V

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, v1}, Lcom/gunes/tv/MainActivity;->replaceFragment$app_release(Landroidx/fragment/app/Fragment;)V

    .line 203
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->getBottomNavigation$app_release()Lcom/gunes/tv/CustomBottomNavBar;

    move-result-object v0

    sget v1, Lcom/gunes/tv/R$id;->nav_home:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/CustomBottomNavBar;->setSelectedItemId(I)V

    .line 205
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/MainActivity$onCreate$1;->this$0:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivity;->ensureTvFocus()V

    return-void
.end method
