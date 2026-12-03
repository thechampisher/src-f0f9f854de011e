.class final Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;
.super Ljava/lang/Object;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n216#2,2:6061\n774#3:6063\n865#3,2:6064\n774#3:6066\n865#3,2:6067\n528#3,7:6069\n528#3,7:6076\n1#4:6083\n*S KotlinDebug\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1\n*L\n4974#1:6061,2\n4983#1:6063\n4983#1:6064,2\n4984#1:6066\n4984#1:6067,2\n4985#1:6069,7\n4989#1:6076,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method public static synthetic $r8$lambda$8YNBkXMsREP8p-9cBOlOxiUDKhE(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$10(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Afxb5Faov7rJ9inXMbFOyRsc0VQ(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$12(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HLXTvi4yZkqJIMX5fPwKIxRBMRk(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$13(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Hl5BnL6sgsRDjVao4is1NS4TG7E(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$16(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$J1h-1LpUI4piupLm5aAksarijwc(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$15(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JtpQCccrZYBf0dr39mFSsGq73NU(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$18(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M1O2o45TtWt5rnlM66LaCUO3N9Y(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$17(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_gn3tpn_87nQgKzvv6fz0gKvfgU(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$10$0(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$aeOrRI4CCUGF5LxO4OnkoT4rZMA(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$9(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fJ93zfFi9n7L5QAiQhAF6Mrbcw4(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$8(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jTpKWqoOJNWtuWiuYc_53s_rrV8(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$11(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$oIWDI0bJDJ3Zuaj_t4RpyAUCgDk(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$19(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sJ9DCdCZKMe7tjkdwWxs9EuiZ3c(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit$lambda$14(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final emit$lambda$10(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/view/View;)V
    .locals 2

    .line 5025
    new-instance p3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5026
    sget v0, Lcom/gunes/tv/R$string;->ui_browser_cancel_download:I

    invoke-virtual {p3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p3

    .line 5027
    sget v0, Lcom/gunes/tv/R$string;->ui_browser_cancel_download_confirm_format:I

    invoke-virtual {p2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getTitle()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/WebBrowserFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p3, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 5028
    sget p3, Lcom/gunes/tv/R$string;->ui_browser_cancel_action:I

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;)V

    invoke-virtual {p1, p3, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 5032
    sget p1, Lcom/gunes/tv/R$string;->ui_browser_continue_action:I

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 5033
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private static final emit$lambda$10$0(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 5029
    sget-object p2, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lcom/gunes/tv/VideoDownloadManager;->cancelDownload(Landroid/content/Context;Ljava/lang/String;)V

    .line 5030
    sget p1, Lcom/gunes/tv/R$string;->ui_browser_download_cancelled:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final emit$lambda$11(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)V
    .locals 0

    .line 5053
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/MainActivityDrawerKt;->openDrawerToDownloads(Lcom/gunes/tv/MainActivity;)V

    :cond_1
    return-void
.end method

.method private static final emit$lambda$12(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;Landroid/view/View;)V
    .locals 0

    .line 5056
    sget-object p2, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    invoke-virtual {p1}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lcom/gunes/tv/VideoDownloadManager;->cancelDownload(Landroid/content/Context;Ljava/lang/String;)V

    .line 5057
    sget p1, Lcom/gunes/tv/R$string;->ui_browser_download_cancelled:I

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final emit$lambda$13(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;Landroid/view/View;)Lkotlin/Unit;
    .locals 2

    const-string v0, "it"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5076
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object p3

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "completed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5077
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "layoutBrowserDownloadStrip"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 5078
    invoke-virtual {p2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;->getFileUri()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment;->access$playCompletedDownloadFromBrowser(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Landroid/net/Uri;)V

    .line 5079
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final emit$lambda$14(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    .line 5080
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final emit$lambda$15(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    .line 5081
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final emit$lambda$16(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Landroid/view/View;)V
    .locals 3

    .line 5083
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownloadStripFocused(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result p2

    .line 5084
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "completed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5085
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "layoutBrowserDownloadStrip"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_1

    .line 5086
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$requestSafeInitialTabFocus(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    :cond_1
    return-void
.end method

.method private static final emit$lambda$17(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;)V
    .locals 3

    .line 5090
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "completed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5091
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 5092
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownloadStripFocused(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result p1

    .line 5093
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "layoutBrowserDownloadStrip"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 5094
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$requestSafeInitialTabFocus(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    :cond_1
    return-void
.end method

.method private static final emit$lambda$18(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V
    .locals 0

    .line 5115
    sget p3, Lcom/gunes/tv/R$string;->ui_browser_download_error_format:I

    invoke-virtual {p2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;->getError()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/gunes/tv/WebBrowserFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static final emit$lambda$19(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;Landroid/view/View;)V
    .locals 3

    .line 5118
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownloadStripFocused(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result p3

    .line 5119
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "failed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 5120
    sget-object p1, Lcom/gunes/tv/VideoDownloadManager;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager;

    invoke-virtual {p2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;->getTitle()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    check-cast v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    invoke-virtual {p1, p2, v0}, Lcom/gunes/tv/VideoDownloadManager;->updateStatus(Ljava/lang/String;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;)V

    .line 5121
    invoke-static {p0}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "layoutBrowserDownloadStrip"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    if-eqz p3, :cond_1

    .line 5122
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/gunes/tv/WebBrowserFragment;->access$requestSafeInitialTabFocus(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    :cond_1
    return-void
.end method

.method private static final emit$lambda$8(Lcom/gunes/tv/WebBrowserFragment;Landroid/view/View;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5021
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/gunes/tv/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/MainActivityDrawerKt;->openDrawerToDownloads(Lcom/gunes/tv/MainActivity;)V

    .line 5022
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final emit$lambda$9(Lkotlin/jvm/functions/Function1;Landroid/view/View;)V
    .locals 0

    .line 5023
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 4970
    check-cast p1, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final emit(Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 4971
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_4a

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_4a

    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_10

    .line 4974
    :cond_0
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6061
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "failed:"

    const-string v5, "completed:"

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 4975
    instance-of v7, v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-nez v7, :cond_2

    .line 4976
    instance-of v3, v3, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-eqz v3, :cond_1

    .line 4978
    :cond_2
    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 4979
    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 4983
    :cond_3
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 6063
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 6064
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Ljava/util/Map$Entry;

    .line 4983
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-eqz v6, :cond_4

    .line 6064
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 6065
    :cond_5
    check-cast v2, Ljava/util/List;

    .line 4984
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 6066
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 6067
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/util/Map$Entry;

    .line 4984
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-eqz v7, :cond_6

    .line 6067
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 6068
    :cond_7
    check-cast v3, Ljava/util/List;

    .line 4985
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v6, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6070
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v7, 0x0

    move-object v8, v7

    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 6071
    move-object v10, v9

    check-cast v10, Ljava/util/Map$Entry;

    .line 4986
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    if-eqz v11, :cond_8

    .line 4987
    invoke-static {v6}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    move-object v8, v9

    goto :goto_3

    .line 4985
    :cond_9
    check-cast v8, Ljava/util/Map$Entry;

    .line 4989
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 6077
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v6, v7

    :cond_a
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 6078
    move-object v10, v9

    check-cast v10, Ljava/util/Map$Entry;

    .line 4990
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    instance-of v11, v11, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;

    if-eqz v11, :cond_a

    .line 4991
    invoke-static {v5}, Lcom/gunes/tv/WebBrowserFragment;->access$getDismissedDownloadBannerKeys$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/util/Set;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    move-object v6, v9

    goto :goto_4

    .line 4989
    :cond_b
    check-cast v6, Ljava/util/Map$Entry;

    .line 4994
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getDownloadStripAutoHideRunnable$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/Runnable;

    move-result-object v1

    const-string v4, "layoutBrowserDownloadStrip"

    if-eqz v1, :cond_d

    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v5}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_c

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v7

    :cond_c
    invoke-virtual {v5, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 4995
    :cond_d
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, v7}, Lcom/gunes/tv/WebBrowserFragment;->access$setDownloadStripAutoHideRunnable$p(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/Runnable;)V

    .line 4997
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_e

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4998
    :cond_e
    sget-object v5, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v5, v1}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v5

    .line 5001
    move-object v9, v2

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    const/4 v10, 0x1

    const-string v11, "btnBrowserDownloadCancel"

    const-string v12, "layoutBrowserDownloadInfo"

    const-string/jumbo v13, "tvBrowserDownloadTitle"

    const-string v14, "btnBrowserDownloadAction"

    const/16 v15, 0x8

    const-string/jumbo v16, "tvBrowserDownloadStats"

    const-string v17, "ivBrowserDownloadIcon"

    const-string v18, "pbBrowserDownload"

    const/4 v7, 0x0

    if-nez v9, :cond_21

    .line 5002
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 5003
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    const-string v8, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Downloading"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    .line 5004
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v2, v10

    .line 5005
    const-string v3, ""

    if-lez v2, :cond_f

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " (+"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_f
    move-object v2, v3

    .line 5007
    :goto_5
    iget-object v8, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v8}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v8

    if-nez v8, :cond_10

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v8, 0x0

    :cond_10
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    .line 5008
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v4

    if-nez v4, :cond_11

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_11
    sget v8, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5009
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v4

    if-nez v4, :cond_12

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_12
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 5010
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadTitle$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v4

    if-nez v4, :cond_13

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_13
    invoke-virtual {v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getTitle()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5011
    invoke-virtual {v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getSpeedText()Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_14

    goto :goto_6

    :cond_14
    const/4 v2, 0x0

    :goto_6
    if-eqz v2, :cond_15

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_15
    const/4 v2, 0x0

    :goto_7
    if-nez v2, :cond_16

    goto :goto_8

    :cond_16
    move-object v3, v2

    .line 5012
    :goto_8
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_17

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_17
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v8, Lcom/gunes/tv/R$string;->ui_browser_download_percent_format:I

    invoke-virtual {v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getPercent()I

    move-result v9

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Lcom/gunes/tv/WebBrowserFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5013
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_18

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_18
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5014
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_19

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_19
    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5015
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    if-nez v2, :cond_1a

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1a
    invoke-virtual {v2, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 5016
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    if-nez v2, :cond_1b

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1b
    invoke-virtual {v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getPercent()I

    move-result v3

    if-gtz v3, :cond_1c

    goto :goto_9

    :cond_1c
    move v10, v7

    :goto_9
    invoke-virtual {v2, v10}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 5017
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    if-nez v2, :cond_1d

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1d
    invoke-virtual {v6}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getPercent()I

    move-result v3

    const/16 v4, 0x64

    invoke-static {v3, v7, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 5018
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    if-nez v2, :cond_1e

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1e
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 5020
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda4;

    invoke-direct {v3, v2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 5023
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadInfo$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1f

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1f
    new-instance v4, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda7;

    invoke-direct {v4, v3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda7;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5024
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadCancel$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object v2

    if-nez v2, :cond_20

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_a

    :cond_20
    move-object v7, v2

    :goto_a
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1, v2, v6}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_f

    .line 5037
    :cond_21
    move-object v2, v3

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2e

    .line 5038
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 5039
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Connecting"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    .line 5041
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_22

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_22
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 5042
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v3

    if-nez v3, :cond_23

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_23
    sget v4, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5043
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v3

    if-nez v3, :cond_24

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_24
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 5044
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadTitle$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_25

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_25
    invoke-virtual {v2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;->getTitle()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5045
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_26

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_26
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v6, Lcom/gunes/tv/R$string;->ui_browser_download_connecting:I

    invoke-virtual {v4, v6}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5046
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_27

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_27
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5047
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_28

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_28
    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5048
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v3

    if-nez v3, :cond_29

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_29
    invoke-virtual {v3, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 5049
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v3

    if-nez v3, :cond_2a

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_2a
    invoke-virtual {v3, v10}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 5050
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v3

    if-nez v3, :cond_2b

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_2b
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 5052
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadInfo$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2c

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_2c
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v5, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda9;

    invoke-direct {v5, v4}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda9;-><init>(Lcom/gunes/tv/WebBrowserFragment;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5055
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadCancel$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object v3

    if-nez v3, :cond_2d

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_b

    :cond_2d
    move-object v7, v3

    :goto_b
    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda10;

    invoke-direct {v3, v1, v2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_f

    :cond_2e
    if-eqz v8, :cond_3c

    .line 5062
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Completed"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    .line 5063
    const-string v2, "#4ADE80"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 5065
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2f

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_2f
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 5066
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v3

    if-nez v3, :cond_30

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_30
    sget v5, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5067
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v3

    if-nez v3, :cond_31

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_31
    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 5068
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadTitle$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_32

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_32
    invoke-virtual {v1}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;->getTitle()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\u2713 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5069
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_33

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_33
    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v6, Lcom/gunes/tv/R$string;->ui_browser_download_completed:I

    invoke-virtual {v5, v6}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5070
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_34

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_34
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5071
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_35

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_35
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v5, Lcom/gunes/tv/R$string;->ui_oynat:I

    invoke-virtual {v3, v5}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5072
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_36

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_36
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5073
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v2

    if-nez v2, :cond_37

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_37
    invoke-virtual {v2, v15}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 5075
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;

    invoke-direct {v3, v2, v8, v1}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda11;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;)V

    .line 5080
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadInfo$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_38

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_38
    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda12;

    invoke-direct {v2, v3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda12;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5081
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v1

    if-nez v1, :cond_39

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_39
    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v3}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5082
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadCancel$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object v1

    if-nez v1, :cond_3a

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_3a
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda2;

    invoke-direct {v3, v2, v8}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5089
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v2, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, v8}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;)V

    .line 5097
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$setDownloadStripAutoHideRunnable$p(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/Runnable;)V

    .line 5098
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_3b

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_c

    :cond_3b
    move-object v7, v1

    :goto_c
    const-wide/16 v3, 0x2710

    invoke-virtual {v7, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto/16 :goto_f

    :cond_3c
    if-eqz v6, :cond_47

    .line 5102
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.gunes.tv.VideoDownloadManager.DownloadStatus.Failed"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;

    .line 5103
    const-string v3, "#FF6B6B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 5105
    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v5}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v5

    if-nez v5, :cond_3d

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_3d
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    .line 5106
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v4

    if-nez v4, :cond_3e

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_3e
    sget v5, Lcom/gunes/tv/R$drawable;->ic_close:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5107
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getIvBrowserDownloadIcon$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageView;

    move-result-object v4

    if-nez v4, :cond_3f

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_3f
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 5108
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadTitle$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v4

    if-nez v4, :cond_40

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_40
    invoke-virtual {v2}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;->getTitle()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5109
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v4

    if-nez v4, :cond_41

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_41
    iget-object v5, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    sget v7, Lcom/gunes/tv/R$string;->ui_browser_download_failed:I

    invoke-virtual {v5, v7}, Lcom/gunes/tv/WebBrowserFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5110
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v4}, Lcom/gunes/tv/WebBrowserFragment;->access$getTvBrowserDownloadStats$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v4

    if-nez v4, :cond_42

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_42
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5111
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadAction$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/TextView;

    move-result-object v3

    if-nez v3, :cond_43

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_43
    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5112
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getPbBrowserDownload$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ProgressBar;

    move-result-object v3

    if-nez v3, :cond_44

    invoke-static/range {v18 .. v18}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_44
    invoke-virtual {v3, v15}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 5114
    iget-object v3, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v3}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadInfo$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_45

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_45
    iget-object v4, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v5, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda5;

    invoke-direct {v5, v1, v4, v2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda5;-><init>(Landroid/content/Context;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5117
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$getBtnBrowserDownloadCancel$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/widget/ImageButton;

    move-result-object v1

    if-nez v1, :cond_46

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_d

    :cond_46
    move-object v7, v1

    :goto_d
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda6;

    invoke-direct {v3, v1, v6, v2}, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1$$ExternalSyntheticLambda6;-><init>(Lcom/gunes/tv/WebBrowserFragment;Ljava/util/Map$Entry;Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;)V

    invoke-virtual {v7, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_f

    .line 5127
    :cond_47
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v1}, Lcom/gunes/tv/WebBrowserFragment;->access$isDownloadStripFocused(Lcom/gunes/tv/WebBrowserFragment;)Z

    move-result v1

    .line 5128
    iget-object v2, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {v2}, Lcom/gunes/tv/WebBrowserFragment;->access$getLayoutBrowserDownloadStrip$p(Lcom/gunes/tv/WebBrowserFragment;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_48

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    goto :goto_e

    :cond_48
    move-object v7, v2

    :goto_e
    invoke-virtual {v7, v15}, Landroid/view/View;->setVisibility(I)V

    if-eqz v1, :cond_49

    .line 5129
    iget-object v1, v0, Lcom/gunes/tv/WebBrowserFragment$observeBrowserDownloads$2$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/gunes/tv/WebBrowserFragment;->access$requestSafeInitialTabFocus(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    :cond_49
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 5132
    :goto_f
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4971
    :cond_4a
    :goto_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
