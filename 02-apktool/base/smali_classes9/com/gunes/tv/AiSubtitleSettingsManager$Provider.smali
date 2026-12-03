.class public final enum Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;
.super Ljava/lang/Enum;
.source "AiSubtitleSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/AiSubtitleSettingsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Provider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u000e\u0008\u0086\u0081\u0002\u0018\u0000 \u00152\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0015B1\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011j\u0002\u0008\u0012j\u0002\u0008\u0013j\u0002\u0008\u0014\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
        "",
        "id",
        "",
        "title",
        "badge",
        "description",
        "requiresApiKey",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V",
        "getId",
        "()Ljava/lang/String;",
        "getTitle",
        "getBadge",
        "getDescription",
        "getRequiresApiKey",
        "()Z",
        "FREE_OFFLINE_NO_KEY",
        "GEMINI_API",
        "GROQ_WHISPER",
        "Companion",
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


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

.field public static final Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;

.field public static final enum FREE_OFFLINE_NO_KEY:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

.field public static final enum GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

.field public static final enum GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;


# instance fields
.field private final badge:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final requiresApiKey:Z

.field private final title:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;
    .locals 3

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->FREE_OFFLINE_NO_KEY:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    sget-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    filled-new-array {v0, v1, v2}, [Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 47
    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 51
    const-string v6, "Kay\u0131t ve API anahtar\u0131 istemez! Cihaz i\u00e7i ses tan\u0131ma + \u00fccretsiz \u00e7eviri kullan\u0131r."

    const/4 v7, 0x0

    .line 47
    const-string v1, "FREE_OFFLINE_NO_KEY"

    const/4 v2, 0x0

    const-string v3, "free_offline"

    const-string/jumbo v4, "\ud83c\udd93 \u00dccretsiz Yerle\u015fik AI (API Anahtars\u0131z)"

    const-string/jumbo v5, "\u00dcCRETS\u0130Z"

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->FREE_OFFLINE_NO_KEY:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 54
    new-instance v1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 58
    const-string v7, "Google AI Studio \u00fccretsiz API anahtar\u0131yla sinema kalitesinde ba\u011flamsal \u00e7eviri \u00fcretir."

    const/4 v8, 0x1

    .line 54
    const-string v2, "GEMINI_API"

    const/4 v3, 0x1

    const-string v4, "gemini_api"

    const-string/jumbo v5, "\u2728 Google Gemini AI (Y\u00fcksek Kalite)"

    const-string/jumbo v6, "\u00d6NER\u0130LEN"

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 61
    new-instance v2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    .line 65
    const-string/jumbo v8, "\u00dccretsiz Groq Cloud anahtar\u0131yla Whisper Large-v3-Turbo ses tan\u0131ma + AI \u00e7eviri."

    const/4 v9, 0x1

    .line 61
    const-string v3, "GROQ_WHISPER"

    const/4 v4, 0x2

    const-string v5, "groq_whisper"

    const-string/jumbo v6, "\u26a1 Groq Whisper Turbo (Ultra H\u0131zl\u0131)"

    const-string v7, "HIZLI"

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sput-object v2, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->$values()[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->$VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->Companion:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 41
    iput-object p3, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->id:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->title:Ljava/lang/String;

    .line 43
    iput-object p5, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->badge:Ljava/lang/String;

    .line 44
    iput-object p6, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->description:Ljava/lang/String;

    .line 45
    iput-boolean p7, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->requiresApiKey:Z

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;
    .locals 1

    const-class v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    return-object p0
.end method

.method public static values()[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;
    .locals 1

    sget-object v0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->$VALUES:[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    return-object v0
.end method


# virtual methods
.method public final getBadge()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->badge:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getRequiresApiKey()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->requiresApiKey:Z

    return v0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->title:Ljava/lang/String;

    return-object v0
.end method
