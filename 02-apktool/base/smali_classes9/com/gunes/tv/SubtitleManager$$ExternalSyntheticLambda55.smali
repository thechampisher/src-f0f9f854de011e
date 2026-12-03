.class public final synthetic Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;->f$0:Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;->f$0:Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$$ExternalSyntheticLambda55;->f$1:Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-static {v0, v1, p1}, Lcom/gunes/tv/SubtitleManager;->$r8$lambda$Y30eiOLnDNnQpS4z78yUj5-QO-Y(Lcom/gunes/tv/AiSubtitleSettingsManager$ApiKeyUpdatedListener;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/content/DialogInterface;)V

    return-void
.end method
