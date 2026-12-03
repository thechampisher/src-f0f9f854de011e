.class final Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;
.super Landroid/widget/ArrayAdapter;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SubtitleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SubtitleOptionAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0015\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\r\u001a\u00020\u000eH\u0016J\u0010\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0008H\u0016J\"\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u00082\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0014\u001a\u00020\u0015H\u0016R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;",
        "Landroid/widget/ArrayAdapter;",
        "Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;",
        "items",
        "",
        "<init>",
        "(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V",
        "selectedPosition",
        "",
        "getSelectedPosition",
        "()I",
        "setSelectedPosition",
        "(I)V",
        "areAllItemsEnabled",
        "",
        "isEnabled",
        "position",
        "getView",
        "Landroid/view/View;",
        "convertView",
        "parent",
        "Landroid/view/ViewGroup;",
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
            "Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;",
            ">;"
        }
    .end annotation
.end field

.field private selectedPosition:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/SubtitleManager;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2111
    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 2113
    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object p1

    const v0, 0x1090003

    .line 2111
    invoke-direct {p0, p1, v0, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 2112
    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->items:Ljava/util/List;

    const/4 p1, -0x1

    .line 2115
    iput p1, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->selectedPosition:I

    return-void
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final getSelectedPosition()I
    .locals 1

    .line 2115
    iget v0, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->selectedPosition:I

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "parent"

    move-object/from16 v3, p3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2122
    iget-object v2, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    .line 2123
    iget v3, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->selectedPosition:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v1, v3, :cond_0

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object v3

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    .line 2124
    :goto_0
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v6

    sget-object v7, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v8, 0xa

    const/4 v9, 0x0

    if-ne v6, v7, :cond_2

    .line 2125
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 2126
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getLabel()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 2127
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2128
    invoke-virtual {v3, v9, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2129
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v4

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v2

    invoke-static {v6, v4, v2}, Lcom/gunes/tv/SubtitleManager;->access$buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x3d4ccccd    # 0.05f

    .line 2130
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-nez v1, :cond_1

    const/4 v1, 0x4

    goto :goto_1

    :cond_1
    const/16 v1, 0x18

    .line 2131
    :goto_1
    invoke-static {v6, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v1

    invoke-static {v6, v8}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v2

    invoke-virtual {v3, v5, v1, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2132
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 2133
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setClickable(Z)V

    .line 2125
    check-cast v3, Landroid/view/View;

    return-object v3

    .line 2137
    :cond_2
    iget-object v1, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v6

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v7

    invoke-static {v1, v6, v7}, Lcom/gunes/tv/SubtitleManager;->access$buildOptionRowTextColor(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result v1

    .line 2138
    iget-object v6, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v7

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v10

    invoke-static {v6, v7, v10}, Lcom/gunes/tv/SubtitleManager;->access$buildOptionSupportingTextColor(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)I

    move-result v6

    .line 2139
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v7

    sget-object v10, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v7, v10, :cond_3

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2140
    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v7}, Lcom/gunes/tv/SubtitleManager;->access$getAccentColor(Lcom/gunes/tv/SubtitleManager;)I

    move-result v10

    invoke-static {v7, v10}, Lcom/gunes/tv/SubtitleManager;->access$readableTextColor(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v7

    goto :goto_2

    .line 2142
    :cond_3
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v7

    sget-object v10, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v7, v10, :cond_4

    iget-object v7, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v7}, Lcom/gunes/tv/SubtitleManager;->access$getAccentColor(Lcom/gunes/tv/SubtitleManager;)I

    move-result v7

    goto :goto_2

    :cond_4
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->getContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "getContext(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Lcom/gunes/tv/AppColors;->textMuted(Landroid/content/Context;)I

    move-result v7

    .line 2145
    :goto_2
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v11, v0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 2146
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v12

    sget-object v13, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v12, v13, :cond_5

    const/16 v12, 0x4a

    goto :goto_3

    :cond_5
    const/16 v12, 0x40

    :goto_3
    invoke-static {v11, v12}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v12

    .line 2147
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 2148
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2149
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v14

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v15

    invoke-static {v11, v14, v3, v15}, Lcom/gunes/tv/SubtitleManager;->access$buildOptionRowBackground(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;ZZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    check-cast v14, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2150
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 2152
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v12

    sget-object v14, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v16, 0x12

    if-ne v12, v14, :cond_6

    const/16 v12, 0x14

    goto :goto_4

    :cond_6
    move/from16 v12, v16

    :goto_4
    invoke-static {v11, v12}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v12

    .line 2153
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v14

    sget-object v13, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    const/16 v17, 0xe

    if-ne v14, v13, :cond_7

    const/16 v13, 0x10

    goto :goto_5

    :cond_7
    move/from16 v13, v17

    :goto_5
    invoke-static {v11, v13}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v13

    .line 2154
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v14

    sget-object v15, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v14, v15, :cond_8

    const/16 v15, 0x14

    goto :goto_6

    :cond_8
    move/from16 v15, v16

    :goto_6
    invoke-static {v11, v15}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v14

    .line 2155
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v15

    sget-object v8, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v15, v8, :cond_9

    const/16 v8, 0x10

    goto :goto_7

    :cond_9
    move/from16 v8, v17

    :goto_7
    invoke-static {v11, v8}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v8

    .line 2151
    invoke-virtual {v10, v12, v13, v14, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2157
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v8

    sget-object v12, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v8, v12, :cond_a

    invoke-static {v11, v4}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v8

    int-to-float v8, v8

    goto :goto_8

    :cond_a
    const/4 v8, 0x0

    :goto_8
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setTranslationZ(F)V

    const v8, 0x3f828f5c    # 1.02f

    const/high16 v12, 0x3f800000    # 1.0f

    if-eqz v3, :cond_b

    move v13, v8

    goto :goto_9

    :cond_b
    move v13, v12

    .line 2158
    :goto_9
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setScaleX(F)V

    if-eqz v3, :cond_c

    goto :goto_a

    :cond_c
    move v8, v12

    .line 2159
    :goto_a
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 2160
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2161
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2163
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2164
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2165
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v8, v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2168
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v8, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2169
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getLabel()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2170
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v12

    sget-object v13, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v12, v13, :cond_d

    const/high16 v12, 0x41800000    # 16.0f

    goto :goto_b

    :cond_d
    const/high16 v12, 0x41700000    # 15.0f

    :goto_b
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2171
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v12

    if-nez v12, :cond_f

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v12

    sget-object v13, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    if-ne v12, v13, :cond_e

    goto :goto_c

    :cond_e
    move v12, v5

    goto :goto_d

    :cond_f
    :goto_c
    move v12, v4

    :goto_d
    invoke-virtual {v8, v9, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2172
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2168
    check-cast v8, Landroid/view/View;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2175
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getSupportingText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 2176
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v8, v12}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2177
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41380000    # 11.5f

    .line 2178
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2179
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x5

    .line 2180
    invoke-static {v11, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v1

    invoke-virtual {v8, v5, v1, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2176
    check-cast v8, Landroid/view/View;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2184
    :cond_10
    check-cast v3, Landroid/view/View;

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2186
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getBadgeText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 2187
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2188
    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 2189
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2190
    invoke-virtual {v3, v9, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2191
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2192
    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getKind()Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v1

    invoke-virtual {v2}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->isSelected()Z

    move-result v2

    invoke-static {v11, v1, v2}, Lcom/gunes/tv/SubtitleManager;->access$buildOptionBadgeBackground(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;Z)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xa

    .line 2193
    invoke-static {v11, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v2

    const/4 v4, 0x6

    invoke-static {v11, v4}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v5

    invoke-static {v11, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v1

    invoke-static {v11, v4}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v4

    invoke-virtual {v3, v2, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2187
    check-cast v3, Landroid/view/View;

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2145
    :cond_11
    check-cast v10, Landroid/view/View;

    return-object v10
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 2119
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;

    invoke-virtual {p1}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionItem;->getOnClick()Lkotlin/jvm/functions/Function0;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final setSelectedPosition(I)V
    .locals 0

    .line 2115
    iput p1, p0, Lcom/gunes/tv/SubtitleManager$SubtitleOptionAdapter;->selectedPosition:I

    return-void
.end method
