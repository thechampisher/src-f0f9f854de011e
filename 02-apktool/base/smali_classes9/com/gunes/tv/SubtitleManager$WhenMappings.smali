.class public final synthetic Lcom/gunes/tv/SubtitleManager$WhenMappings;
.super Ljava/lang/Object;
.source "SubtitleManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SubtitleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I

.field public static final synthetic $EnumSwitchMapping$1:[I

.field public static final synthetic $EnumSwitchMapping$2:[I

.field public static final synthetic $EnumSwitchMapping$3:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    invoke-static {}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->values()[Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->OFF:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    invoke-virtual {v2}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v2, 0x2

    :try_start_1
    sget-object v3, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->EMBEDDED:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    invoke-virtual {v3}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->ordinal()I

    move-result v3

    aput v2, v0, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v3, 0x3

    :try_start_2
    sget-object v4, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->EXTERNAL:Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;

    invoke-virtual {v4}, Lcom/gunes/tv/MediaTrackMemoryManager$SubtitleType;->ordinal()I

    move-result v4

    aput v3, v0, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    sput-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->values()[Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_3
    sget-object v4, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->DUAL_ORIG_TOP:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v4, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->TRANSLATED_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ordinal()I

    move-result v4

    aput v2, v0, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v4, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ORIGINAL_ONLY:Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$DisplayMode;->ordinal()I

    move-result v4

    aput v3, v0, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    sput-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-static {}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->values()[Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_6
    sget-object v4, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->HEADER:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v4, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->TRACK:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v4

    aput v2, v0, v4
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v4, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ACTION:Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;

    invoke-virtual {v4}, Lcom/gunes/tv/SubtitleManager$SubtitleOptionKind;->ordinal()I

    move-result v4

    aput v3, v0, v4
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    sput-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$2:[I

    invoke-static {}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->values()[Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_9
    sget-object v4, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->FREE_OFFLINE_NO_KEY:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-virtual {v4}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GEMINI_API:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v1, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->GROQ_WHISPER:Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;

    invoke-virtual {v1}, Lcom/gunes/tv/AiSubtitleSettingsManager$Provider;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    sput-object v0, Lcom/gunes/tv/SubtitleManager$WhenMappings;->$EnumSwitchMapping$3:[I

    return-void
.end method
