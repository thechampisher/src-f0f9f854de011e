.class public final Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;
.super Landroid/widget/ArrayAdapter;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->createSpinnerAdapter(Ljava/util/List;)Landroid/widget/ArrayAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\"\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\"\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/gunes/tv/SubtitleManager$createSpinnerAdapter$1",
        "Landroid/widget/ArrayAdapter;",
        "",
        "getView",
        "Landroid/view/View;",
        "position",
        "",
        "convertView",
        "parent",
        "Landroid/view/ViewGroup;",
        "getDropDownView",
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
.field final synthetic $dropdownTextColor:I

.field final synthetic $fieldTextColor:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Ljava/util/List;ILcom/gunes/tv/SubtitleManager;ILandroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/gunes/tv/SubtitleManager;",
            "I",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    iput p2, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->$fieldTextColor:I

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput p4, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->$dropdownTextColor:I

    const p2, 0x1090008

    .line 1630
    invoke-direct {p0, p5, p2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1640
    instance-of v0, p3, Landroid/widget/ListView;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Landroid/widget/ListView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 1641
    invoke-static {v2}, Lcom/gunes/tv/SubtitleManager;->access$buildSpinnerDropdownItemBackground(Lcom/gunes/tv/SubtitleManager;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1642
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    .line 1644
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iget p2, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->$dropdownTextColor:I

    iget-object p3, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 1645
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1646
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/16 p2, 0x10

    .line 1647
    invoke-static {p3, p2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v0

    const/16 v2, 0xc

    invoke-static {p3, v2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v3

    invoke-static {p3, p2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result p2

    invoke-static {p3, v2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result p3

    invoke-virtual {p1, v0, v3, p2, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1648
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1649
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1644
    check-cast p1, Landroid/view/View;

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1632
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iget p2, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->$fieldTextColor:I

    iget-object p3, p0, Lcom/gunes/tv/SubtitleManager$createSpinnerAdapter$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    .line 1633
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x0

    .line 1634
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    const/4 p2, 0x4

    .line 1635
    invoke-static {p3, p2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v0

    const/16 v1, 0x8

    invoke-static {p3, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result v2

    invoke-static {p3, p2}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result p2

    invoke-static {p3, v1}, Lcom/gunes/tv/SubtitleManager;->access$dp(Lcom/gunes/tv/SubtitleManager;I)I

    move-result p3

    invoke-virtual {p1, v0, v2, p2, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1632
    check-cast p1, Landroid/view/View;

    return-object p1
.end method
