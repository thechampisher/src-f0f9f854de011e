.class public final Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;
.super Ljava/lang/Object;
.source "TextView.kt"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelSearchFragment;->setupSearchInput()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$textWatcher$1\n+ 2 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment\n+ 3 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$1\n+ 4 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$2\n*L\n1#1,82:1\n233#2,8:83\n59#3:91\n62#4:92\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J*\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\nH\u0016J*\u0010\r\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\nH\u0016\u00a8\u0006\u000f\u00b8\u0006\u0010"
    }
    d2 = {
        "androidx/core/widget/TextViewKt$addTextChangedListener$textWatcher$1",
        "Landroid/text/TextWatcher;",
        "afterTextChanged",
        "",
        "s",
        "Landroid/text/Editable;",
        "beforeTextChanged",
        "text",
        "",
        "start",
        "",
        "count",
        "after",
        "onTextChanged",
        "before",
        "core-ktx_release",
        "androidx/core/widget/TextViewKt$doAfterTextChanged$$inlined$addTextChangedListener$default$1"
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
.field final synthetic this$0:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 83
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    const-string p1, ""

    .line 84
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 85
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getCurrentQuery$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 86
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getCurrentQuery$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v0}, Lkotlin/text/StringsKt;->clear(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 87
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getCurrentQuery$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupSearchInput$$inlined$doAfterTextChanged$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0, p1, v2}, Lcom/gunes/tv/ChannelSearchFragment;->access$performSearch(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Z)V

    :cond_3
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
