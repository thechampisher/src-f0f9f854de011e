.class public final Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;
.super Ljava/lang/Object;
.source "AiSubtitleSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;",
        "",
        "<init>",
        "()V",
        "fromId",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;",
        "id",
        "",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromId(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;
    .locals 1

    .line 82
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->FLASH_LITE_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getModelId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "gemini-2.5-flash-lite"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->FLASH_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getModelId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->FLASH_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    return-object p1

    .line 84
    :cond_1
    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->PRO_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    invoke-virtual {v0}, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->getModelId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->PRO_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    return-object p1

    .line 85
    :cond_2
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->AUTO_FLASH:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    return-object p1

    .line 82
    :cond_3
    :goto_0
    sget-object p1, Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;->FLASH_LITE_LATEST:Lcom/gunes/tv/AiSubtitleSettingsManager$GeminiModel;

    return-object p1
.end method
