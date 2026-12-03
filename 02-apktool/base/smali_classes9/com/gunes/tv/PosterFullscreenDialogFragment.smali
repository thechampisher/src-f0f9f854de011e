.class public final Lcom/gunes/tv/PosterFullscreenDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "PosterFullscreenDialogFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J$\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u00152\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0008\u0010\u0016\u001a\u00020\rH\u0016J\u001a\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\u00112\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0008\u0010\u0019\u001a\u00020\rH\u0002J\u0008\u0010\u001a\u001a\u00020\rH\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00058BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0007\u0010\u0008R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/gunes/tv/PosterFullscreenDialogFragment;",
        "Landroidx/fragment/app/DialogFragment;",
        "<init>",
        "()V",
        "_binding",
        "Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;",
        "binding",
        "getBinding",
        "()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;",
        "posterUrl",
        "",
        "title",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onStart",
        "onViewCreated",
        "view",
        "loadPosterImage",
        "onDestroyView",
        "Companion",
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


# static fields
.field public static final $stable:I

.field private static final ARG_POSTER_URL:Ljava/lang/String; = "arg_poster_url"

.field private static final ARG_TITLE:Ljava/lang/String; = "arg_title"

.field public static final Companion:Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;

.field public static final TAG:Ljava/lang/String; = "PosterFullscreenDialog"


# instance fields
.field private _binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

.field private posterUrl:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$5CYDb3r9511kk2W3W-3y9_72Zo4(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$0(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RpVvFfuQt0427eCYbgRVegRJrAs(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$5(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Tj5BrPQrs4pUNbiVQ-AC2yF-2mw(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$1(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UQh-JCsuk2BP-cTqV7hubp7A6_I(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$4(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$iCyYzxajkIMkdORmk7ixUpNeyo0(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$3(Landroid/view/View;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$mULHQ3ItLw20FZxsnAR7LcZ6fRs(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->onViewCreated$lambda$2(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->Companion:Lcom/gunes/tv/PosterFullscreenDialogFragment$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static final synthetic access$getBinding(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get_binding$p(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    return-object p0
.end method

.method private final getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method private final loadPosterImage()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->posterUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->loadingIndicator:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 111
    move-object v0, p0

    check-cast v0, Landroidx/fragment/app/Fragment;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->posterUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    const/16 v1, 0xfa

    .line 113
    invoke-static {v1}, Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;->withCrossFade(I)Lcom/bumptech/glide/load/resource/drawable/DrawableTransitionOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/TransitionOptions;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->transition(Lcom/bumptech/glide/TransitionOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 114
    new-instance v1, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$loadPosterImage$1;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    check-cast v1, Lcom/bumptech/glide/request/RequestListener;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->listener(Lcom/bumptech/glide/request/RequestListener;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 144
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v0

    .line 109
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-void

    .line 146
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->loadingIndicator:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 147
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/ZoomableImageView;->setImageResource(I)V

    return-void
.end method

.method private static final onViewCreated$lambda$0(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V
    .locals 0

    .line 59
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->dismissAllowingStateLoss()V

    return-void
.end method

.method private static final onViewCreated$lambda$1(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->dismissAllowingStateLoss()V

    return-void
.end method

.method private static final onViewCreated$lambda$2(Lcom/gunes/tv/PosterFullscreenDialogFragment;)Lkotlin/Unit;
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 70
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    invoke-virtual {v0}, Lcom/gunes/tv/ZoomableImageView;->getCurrentScale()F

    move-result v0

    const v1, 0x3f866666    # 1.05f

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    .line 71
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->dismissAllowingStateLoss()V

    .line 74
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onViewCreated$lambda$3(Landroid/view/View;Z)V
    .locals 2

    if-eqz p1, :cond_0

    const p1, 0x3f933333    # 1.15f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    .line 79
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x96

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final onViewCreated$lambda$4(Lcom/gunes/tv/PosterFullscreenDialogFragment;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 84
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_1

    const/4 p1, 0x4

    if-eq p2, p1, :cond_0

    const/16 p1, 0x6f

    if-eq p2, p1, :cond_0

    return p3

    .line 87
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->dismissAllowingStateLoss()V

    const/4 p0, 0x1

    return p0

    :cond_1
    return p3
.end method

.method private static final onViewCreated$lambda$5(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->btnClose:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Landroid/widget/ImageButton;->requestFocus()Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 29
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 30
    sget v0, Lcom/gunes/tv/R$style;->FullScreenDialogTheme:I

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->setStyle(II)V

    .line 31
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 32
    const-string v0, "arg_poster_url"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->posterUrl:Ljava/lang/String;

    .line 33
    const-string v0, "arg_title"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->title:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x0

    .line 42
    invoke-static {p1, p2, p3}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    .line 43
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object p1

    const-string p2, "getRoot(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 152
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 153
    iput-object v0, p0, Lcom/gunes/tv/PosterFullscreenDialogFragment;->_binding:Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    return-void
.end method

.method public onStart()V
    .locals 3

    .line 47
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 48
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    .line 49
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 50
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/DialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 58
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->btnClose:Landroid/widget/ImageButton;

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->rootLayout:Landroid/widget/FrameLayout;

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ZoomableImageView;->setOnSingleTapListener(Lkotlin/jvm/functions/Function0;)V

    .line 77
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->btnClose:Landroid/widget/ImageButton;

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 83
    invoke-virtual {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 98
    :cond_0
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->getBinding()Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->btnClose:Landroid/widget/ImageButton;

    new-instance p2, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/PosterFullscreenDialogFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->post(Ljava/lang/Runnable;)Z

    .line 105
    invoke-direct {p0}, Lcom/gunes/tv/PosterFullscreenDialogFragment;->loadPosterImage()V

    return-void
.end method
