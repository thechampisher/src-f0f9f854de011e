.class public final Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;
.super Ljava/lang/Object;
.source "SubtitleManager.kt"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->showAiSubtitleStudioDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;Lkotlin/jvm/functions/Function0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000+\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J0\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0016\u0010\u000c\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1",
        "Landroid/widget/AdapterView$OnItemSelectedListener;",
        "onItemSelected",
        "",
        "parent",
        "Landroid/widget/AdapterView;",
        "view",
        "Landroid/view/View;",
        "position",
        "",
        "id",
        "",
        "onNothingSelected",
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
.field final synthetic $apiContainer:Landroid/widget/LinearLayout;

.field final synthetic $etApiKey:Landroid/widget/EditText;

.field final synthetic $lblApiKey:Landroid/widget/TextView;

.field final synthetic $lblGeminiModel:Landroid/widget/TextView;

.field final synthetic $providers:Lkotlin/enums/EnumEntries;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $spinnerGeminiModel:Landroid/widget/Spinner;

.field final synthetic $tvProviderHint:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lkotlin/enums/EnumEntries;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
            ">;",
            "Landroid/widget/TextView;",
            "Landroid/widget/LinearLayout;",
            "Landroid/widget/TextView;",
            "Landroid/widget/Spinner;",
            "Landroid/widget/TextView;",
            "Lcom/gunes/tv/SubtitleManager;",
            "Landroid/widget/EditText;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$providers:Lkotlin/enums/EnumEntries;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$tvProviderHint:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$apiContainer:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$lblGeminiModel:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$spinnerGeminiModel:Landroid/widget/Spinner;

    iput-object p6, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$lblApiKey:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$etApiKey:Landroid/widget/EditText;

    .line 4284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 4286
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$tvProviderHint:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$apiContainer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$lblGeminiModel:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$spinnerGeminiModel:Landroid/widget/Spinner;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$lblApiKey:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$etApiKey:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$showAiSubtitleStudioDialog$1;->$providers:Lkotlin/enums/EnumEntries;

    invoke-interface {p1, p3}, Lkotlin/enums/EnumEntries;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/SubtitleManager;->access$showAiSubtitleStudioDialog$syncProviderFields(Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/Spinner;Landroid/widget/TextView;Lcom/gunes/tv/SubtitleManager;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
