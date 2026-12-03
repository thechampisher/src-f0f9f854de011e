.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/SubtitleManager;

.field public final synthetic f$1:Lkotlin/enums/EnumEntries;

.field public final synthetic f$2:Landroid/widget/Spinner;

.field public final synthetic f$3:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$1:Lkotlin/enums/EnumEntries;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$2:Landroid/widget/Spinner;

    iput-object p4, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$3:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onApiKeyUpdated(Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$1:Lkotlin/enums/EnumEntries;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$2:Landroid/widget/Spinner;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda11;->f$3:Landroid/widget/EditText;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$6XbIaNWwOgNaECwC5SEoV_UKBvw(Lcom/gunes/tv/SubtitleManager;Lkotlin/enums/EnumEntries;Landroid/widget/Spinner;Landroid/widget/EditText;Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;)V

    return-void
.end method
