.class final Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "WebBrowserFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebBrowserFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BrowserHistoryAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWebBrowserFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebBrowserFragment.kt\ncom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,6060:1\n1#2:6061\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cBC\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0018\u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00080\n\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0018\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u000bH\u0016J\u0018\u0010\u0012\u001a\u00020\u00082\u0006\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u000bH\u0016J\u0008\u0010\u0015\u001a\u00020\u000bH\u0016J\u0018\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0002R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\t\u001a\u0014\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u00080\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;",
        "items",
        "",
        "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
        "onItemClick",
        "Lkotlin/Function1;",
        "",
        "onDeleteClick",
        "Lkotlin/Function2;",
        "",
        "<init>",
        "(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "onBindViewHolder",
        "holder",
        "position",
        "getItemCount",
        "formatHistoryTimestamp",
        "",
        "context",
        "Landroid/content/Context;",
        "timestamp",
        "",
        "ViewHolder",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            ">;"
        }
    .end annotation
.end field

.field private final onDeleteClick:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final onItemClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$ADTvmEvad9--RdRBwK_2FZg96GQ(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onBindViewHolder$lambda$1(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ERCMn3sQLRZTesZzs75EHoNSP8E(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onBindViewHolder$lambda$0(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDeleteClick"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5799
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 5800
    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->items:Ljava/util/List;

    .line 5801
    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    .line 5802
    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onDeleteClick:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method private final formatHistoryTimestamp(Landroid/content/Context;J)Ljava/lang/String;
    .locals 7

    .line 5833
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p2

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 5835
    sget p2, Lcom/gunes/tv/R$string;->ui_browser_history_just_now:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "getString(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 5836
    :cond_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 5837
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 5838
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 5839
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, p2, p3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 5841
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    const/4 v6, 0x6

    if-ne v4, v5, :cond_1

    .line 5842
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v4, v5, :cond_1

    .line 5844
    sget p2, Lcom/gunes/tv/R$string;->ui_browser_history_today_format:I

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 5843
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 5845
    :cond_1
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v4, v5, :cond_2

    .line 5846
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v1

    sub-int/2addr v0, v1

    if-ne v0, v3, :cond_2

    .line 5848
    sget p2, Lcom/gunes/tv/R$string;->ui_browser_history_yesterday_format:I

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 5847
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 5850
    :cond_2
    new-instance p1, Ljava/text/SimpleDateFormat;

    const-string v0, "dd.MM.yyyy HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 5851
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p2, p3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 5849
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V
    .locals 0

    .line 5823
    iget-object p0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onItemClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;Landroid/view/View;)V
    .locals 0

    .line 5825
    invoke-virtual {p0}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getBindingAdapterPosition()I

    move-result p0

    const/4 p3, -0x1

    if-eq p0, p3, :cond_0

    .line 5826
    iget-object p1, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onDeleteClick:Lkotlin/jvm/functions/Function2;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 5830
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 5799
    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onBindViewHolder(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;I)V
    .locals 4

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5819
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;

    .line 5820
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getTvTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5821
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getTvUrl()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2}, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;->getUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5822
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getTvTime()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p1, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;->getTimestamp()J

    move-result-wide v2

    invoke-direct {p0, v1, v2, v3}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->formatHistoryTimestamp(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5823
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getContentContainer()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5824
    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;->getBtnDelete()Landroid/widget/ImageButton;

    move-result-object v0

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p0, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;Lcom/gunes/tv/BrowserHistoryManager$BrowserHistoryItem;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 5799
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;
    .locals 2

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5814
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/gunes/tv/R$layout;->item_browser_history:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 5815
    new-instance p2, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p2, p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserHistoryAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
