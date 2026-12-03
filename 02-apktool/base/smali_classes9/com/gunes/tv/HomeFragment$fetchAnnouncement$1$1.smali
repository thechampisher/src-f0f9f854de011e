.class final Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HomeFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.HomeFragment$fetchAnnouncement$1$1"
    f = "HomeFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $announcement:Ljava/lang/String;

.field final synthetic $announcementCard:Landroid/view/View;

.field final synthetic $announcementText:Landroid/widget/TextView;

.field final synthetic $btnDismiss:Landroid/view/View;

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $view:Landroid/view/View;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/HomeFragment;


# direct methods
.method public static synthetic $r8$lambda$3uz31EZVUods9YoOgh9eao2VlYM(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->invokeSuspend$lambda$1$0(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EAFQ3S5mSiW_eIIa-F6r0UxRWDE(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->invokeSuspend$lambda$1(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jzrsEQ22rfGdOYx6bRQrlcHZB2s(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "Landroid/widget/TextView;",
            "Landroid/view/View;",
            "Landroid/view/View;",
            "Lcom/gunes/tv/HomeFragment;",
            "Landroid/view/View;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcement:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementText:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    iput-object p5, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$btnDismiss:Landroid/view/View;

    iput-object p6, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iput-object p7, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$view:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1639
    invoke-static {p0, p1}, Lcom/gunes/tv/HomeFragment;->access$showAnnouncementDialog(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 1644
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p4, "dismissed_announcement_content"

    invoke-interface {p0, p4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1645
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/4 p1, 0x0

    .line 1646
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, -0x3e900000    # -15.0f

    .line 1647
    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xdc

    .line 1648
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1649
    new-instance p1, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda2;

    invoke-direct {p1, p2, p3}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1655
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static final invokeSuspend$lambda$1$0(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 1650
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1651
    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x0

    .line 1652
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 1653
    sget p0, Lcom/gunes/tv/R$id;->btn_hero_play:I

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcement:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementText:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    iget-object v5, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$btnDismiss:Landroid/view/View;

    iget-object v6, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v7, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$view:Landroid/view/View;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/widget/TextView;Landroid/view/View;Landroid/view/View;Lcom/gunes/tv/HomeFragment;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1627
    iget v0, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1628
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcement:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1629
    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$ctx:Landroid/content/Context;

    const-string v1, "GunesTvPrefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1630
    const-string v1, "dismissed_announcement_content"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1633
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1634
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementText:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1635
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1638
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->this$0:Lcom/gunes/tv/HomeFragment;

    new-instance v4, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, p1}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/HomeFragment;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1643
    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$btnDismiss:Landroid/view/View;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    iget-object v3, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$view:Landroid/view/View;

    new-instance v4, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0, p1, v2, v3}, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1$$ExternalSyntheticLambda1;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_0
    return-object v3

    .line 1658
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment$fetchAnnouncement$1$1;->$announcementCard:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1627
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
