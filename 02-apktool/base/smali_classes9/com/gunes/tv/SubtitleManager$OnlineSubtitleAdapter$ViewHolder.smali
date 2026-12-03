.class public final Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V",
        "txtName",
        "Landroid/widget/TextView;",
        "getTxtName",
        "()Landroid/widget/TextView;",
        "txtInfo",
        "getTxtInfo",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;",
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
.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

.field private final txtInfo:Landroid/widget/TextView;

.field private final txtName:Landroid/widget/TextView;

.field private final view:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$5eB6WaT0Bb9tpKMbM2iI2B1m9Hw(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->bind$lambda$1(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Ftj0b-AOHTUhLlohsQKqGDEN8HQ(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->bind$lambda$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4011
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-virtual {p2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->view:Landroid/view/View;

    const p1, 0x1020014

    .line 4012
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    const p1, 0x1020015

    .line 4013
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtInfo:Landroid/widget/TextView;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/SubtitleManager;Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 4054
    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager;->access$getFocusColor(Lcom/gunes/tv/SubtitleManager;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;Landroid/view/View;)V
    .locals 0

    .line 4056
    invoke-static {p0}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getOnClick$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)V
    .locals 8

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4016
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4017
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    iget-object v2, v2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v2}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4018
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4021
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getHashMatch()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3c23d70a    # 0.01f

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\ud83c\udfaf HASH MATCH"

    goto/16 :goto_0

    .line 4022
    :cond_0
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 4023
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v4}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v4, v0, v2

    if-gez v4, :cond_1

    .line 4025
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u2705 FPS: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " (Tam Uyumlu)"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_1
    cmpg-float v4, v0, v1

    .line 4026
    const-string v5, " fark)"

    const-string v6, "format(...)"

    const-string v7, "%.2f"

    if-gez v4, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v7, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u26a0\ufe0f FPS: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " (Yak\u0131n: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 4027
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v7, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u274c FPS: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " (Uyumsuz: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 4030
    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "FPS: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 4031
    :cond_4
    const-string v0, "FPS: Bilinmiyor"

    .line 4034
    :goto_0
    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtInfo:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getSource()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " | "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4035
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtInfo:Landroid/widget/TextView;

    .line 4037
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getHashMatch()Z

    move-result v4

    const v5, -0xff0100

    if-eqz v4, :cond_5

    goto :goto_1

    .line 4038
    :cond_5
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v4

    if-eqz v4, :cond_6

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v4}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v6}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    sub-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v2, v4, v2

    if-gez v2, :cond_6

    goto :goto_1

    .line 4039
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v2}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;->getFps()Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    invoke-static {v4}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->access$getVideoFps$p(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    sub-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v1, v2, v1

    if-gez v1, :cond_7

    const/16 v5, -0x100

    goto :goto_1

    :cond_7
    const v5, -0x333334

    .line 4035
    :goto_1
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 4043
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtInfo:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 4045
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 4046
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 4047
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 4052
    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 4053
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    iget-object v1, v1, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SubtitleManager;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 4056
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->this$0:Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;

    new-instance v2, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter;Lcom/gunes/tv/SubtitleManager$OnlineSubtitle;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final getTxtInfo()Landroid/widget/TextView;
    .locals 1

    .line 4013
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtInfo:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTxtName()Landroid/widget/TextView;
    .locals 1

    .line 4012
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$OnlineSubtitleAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    return-object v0
.end method
