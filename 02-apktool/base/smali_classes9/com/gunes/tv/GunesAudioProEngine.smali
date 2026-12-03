.class public final Lcom/gunes/tv/GunesAudioProEngine;
.super Ljava/lang/Object;
.source "GunesAudioProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;,
        Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;,
        Lcom/gunes/tv/GunesAudioProEngine$BiquadCoeffs;,
        Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;,
        Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;,
        Lcom/gunes/tv/GunesAudioProEngine$Preset;,
        Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;,
        Lcom/gunes/tv/GunesAudioProEngine$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesAudioProEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesAudioProEngine.kt\ncom/gunes/tv/GunesAudioProEngine\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,960:1\n295#2,2:961\n*S KotlinDebug\n*F\n+ 1 GunesAudioProEngine.kt\ncom/gunes/tv/GunesAudioProEngine\n*L\n219#1:961,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000x\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0007XYZ[\\]^B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u00104\u001a\u00020 J\u0006\u00105\u001a\u000206J\u001a\u00107\u001a\u0004\u0018\u00010\u00072\u0006\u00108\u001a\u0002092\u0008\u0010:\u001a\u0004\u0018\u00010\u0005J\"\u0010;\u001a\u00020<2\u0006\u00108\u001a\u0002092\u0008\u0010:\u001a\u0004\u0018\u00010\u00052\u0008\u0010=\u001a\u0004\u0018\u00010\u0007J1\u0010>\u001a\u00020\u00072\u0006\u0010?\u001a\u00020 2\u0006\u0010@\u001a\u00020 2\u0008\u0010A\u001a\u0004\u0018\u00010\u00052\u0008\u0010B\u001a\u0004\u0018\u00010\u0005H\u0000\u00a2\u0006\u0002\u0008CJG\u0010D\u001a\u00020\u00172\u0006\u0010=\u001a\u00020\u00072\u0008\u0008\u0002\u0010E\u001a\u00020%2\u0008\u0008\u0002\u0010F\u001a\u00020%2\u0008\u0008\u0002\u0010G\u001a\u00020%2\u0008\u0008\u0002\u0010H\u001a\u00020%2\u0008\u0008\u0002\u0010I\u001a\u00020%H\u0000\u00a2\u0006\u0002\u0008JJ\u001d\u0010K\u001a\u00020\u00172\u0006\u0010L\u001a\u00020\u00172\u0006\u0010M\u001a\u00020\rH\u0000\u00a2\u0006\u0002\u0008NJF\u0010O\u001a\u00020<2\u0006\u00108\u001a\u0002092\u0008\u0008\u0002\u0010?\u001a\u00020 2\u0008\u0008\u0002\u0010@\u001a\u00020 2\n\u0008\u0002\u0010:\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010A\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010B\u001a\u0004\u0018\u00010\u0005J\u001e\u0010P\u001a\u00020<2\u0006\u00108\u001a\u0002092\u0006\u0010Q\u001a\u00020R2\u0006\u0010@\u001a\u00020 J\u000e\u0010S\u001a\u00020T2\u0006\u00108\u001a\u000209J\u0015\u0010U\u001a\u00020+2\u0006\u0010V\u001a\u00020+H\u0000\u00a2\u0006\u0002\u0008WR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0008\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u001e\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u0006\u001a\u00020\u0007@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u001c\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0006\u001a\u00020\u0017@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u001e\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u0006\u001a\u00020\u001b@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u001a\u0010\u001f\u001a\u00020 X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u001e\u0010&\u001a\u00020%2\u0006\u0010\u0006\u001a\u00020%@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010(R\u001e\u0010)\u001a\u00020%2\u0006\u0010\u0006\u001a\u00020%@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010(R\u001e\u0010,\u001a\u00020+2\u0006\u0010\u0006\u001a\u00020+@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010.R\u000e\u0010/\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006_"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioProEngine;",
        "",
        "<init>",
        "()V",
        "PREFS_CHANNEL_AUDIO",
        "",
        "value",
        "Lcom/gunes/tv/GunesAudioProEngine$Preset;",
        "selectedPreset",
        "getSelectedPreset",
        "()Lcom/gunes/tv/GunesAudioProEngine$Preset;",
        "resolvedEffectivePreset",
        "getResolvedEffectivePreset",
        "Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;",
        "activeBoosters",
        "getActiveBoosters",
        "()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;",
        "livePcmTapListener",
        "Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;",
        "getLivePcmTapListener",
        "()Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;",
        "setLivePcmTapListener",
        "(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V",
        "Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;",
        "activeParams",
        "getActiveParams",
        "()Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;",
        "",
        "paramsGeneration",
        "getParamsGeneration",
        "()J",
        "compareRawBypassActive",
        "",
        "getCompareRawBypassActive",
        "()Z",
        "setCompareRawBypassActive",
        "(Z)V",
        "",
        "activeSampleRateHz",
        "getActiveSampleRateHz",
        "()I",
        "activeChannelCount",
        "getActiveChannelCount",
        "",
        "currentCompressionDb",
        "getCurrentCompressionDb",
        "()F",
        "lastIsLive",
        "lastIsRadio",
        "lastChannelId",
        "lastTitleHint",
        "lastCategoryHint",
        "isProcessingActive",
        "createRealtimeDspProcessor",
        "Landroidx/media3/common/audio/AudioProcessor;",
        "getChannelPinnedPreset",
        "ctx",
        "Landroid/content/Context;",
        "channelId",
        "setChannelPinnedPreset",
        "",
        "preset",
        "classifyAutoAudioPreset",
        "isLive",
        "isRadio",
        "title",
        "category",
        "classifyAutoAudioPreset$app_release",
        "paramsForPreset",
        "customBassPct",
        "customTreblePct",
        "customVocalPct",
        "customSurroundPct",
        "customNightPct",
        "paramsForPreset$app_release",
        "combineWithBoosters",
        "base",
        "boosters",
        "combineWithBoosters$app_release",
        "syncAndApply",
        "onChannelSwitchedZeroOverhead",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "snapshotTelemetry",
        "Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;",
        "softLimitSample",
        "x",
        "softLimitSample$app_release",
        "Preset",
        "AudioDspParams",
        "ExtraAudioBoosters",
        "AudioTelemetry",
        "LivePcmTapListener",
        "BiquadCoeffs",
        "RealtimeStudioAudioProcessor",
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

.field private static final PREFS_CHANNEL_AUDIO:Ljava/lang/String; = "gunes_audio_channel_memory"

.field private static volatile activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

.field private static volatile activeChannelCount:I

.field private static volatile activeParams:Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

.field private static volatile activeSampleRateHz:I

.field private static volatile compareRawBypassActive:Z

.field private static volatile currentCompressionDb:F

.field private static volatile lastCategoryHint:Ljava/lang/String;

.field private static volatile lastChannelId:Ljava/lang/String;

.field private static volatile lastIsLive:Z

.field private static volatile lastIsRadio:Z

.field private static volatile lastTitleHint:Ljava/lang/String;

.field private static volatile livePcmTapListener:Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

.field private static volatile paramsGeneration:J

.field private static volatile resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

.field private static volatile selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine;-><init>()V

    sput-object v0, Lcom/gunes/tv/GunesAudioProEngine;->INSTANCE:Lcom/gunes/tv/GunesAudioProEngine;

    .line 151
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    sput-object v1, Lcom/gunes/tv/GunesAudioProEngine;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 155
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    sput-object v1, Lcom/gunes/tv/GunesAudioProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 159
    new-instance v2, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    const/16 v7, 0xf

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;-><init>(ZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Lcom/gunes/tv/GunesAudioProEngine;->activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    .line 170
    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    const/16 v7, 0x3e

    const/4 v2, 0x0

    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/GunesAudioProEngine;->paramsForPreset$app_release$default(Lcom/gunes/tv/GunesAudioProEngine;Lcom/gunes/tv/GunesAudioProEngine$Preset;IIIIIILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesAudioProEngine;->activeParams:Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const-wide/16 v0, 0x1

    .line 174
    sput-wide v0, Lcom/gunes/tv/GunesAudioProEngine;->paramsGeneration:J

    const/4 v0, 0x1

    .line 196
    sput-boolean v0, Lcom/gunes/tv/GunesAudioProEngine;->lastIsLive:Z

    .line 205
    const-string v0, ""

    sput-object v0, Lcom/gunes/tv/GunesAudioProEngine;->lastTitleHint:Ljava/lang/String;

    .line 208
    sput-object v0, Lcom/gunes/tv/GunesAudioProEngine;->lastCategoryHint:Ljava/lang/String;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/GunesAudioProEngine;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$setActiveChannelCount$p(I)V
    .locals 0

    .line 43
    sput p0, Lcom/gunes/tv/GunesAudioProEngine;->activeChannelCount:I

    return-void
.end method

.method public static final synthetic access$setActiveSampleRateHz$p(I)V
    .locals 0

    .line 43
    sput p0, Lcom/gunes/tv/GunesAudioProEngine;->activeSampleRateHz:I

    return-void
.end method

.method public static final synthetic access$setCurrentCompressionDb$p(F)V
    .locals 0

    .line 43
    sput p0, Lcom/gunes/tv/GunesAudioProEngine;->currentCompressionDb:F

    return-void
.end method

.method public static synthetic paramsForPreset$app_release$default(Lcom/gunes/tv/GunesAudioProEngine;Lcom/gunes/tv/GunesAudioProEngine$Preset;IIIIIILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;
    .locals 1

    and-int/lit8 p8, p7, 0x2

    const/16 v0, 0x37

    if-eqz p8, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_1

    move p3, v0

    :cond_1
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_2

    const/16 p4, 0x3c

    :cond_2
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_3

    const/16 p5, 0x32

    :cond_3
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_4

    const/4 p6, 0x0

    .line 274
    :cond_4
    invoke-virtual/range {p0 .. p6}, Lcom/gunes/tv/GunesAudioProEngine;->paramsForPreset$app_release(Lcom/gunes/tv/GunesAudioProEngine$Preset;IIIII)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic syncAndApply$default(Lcom/gunes/tv/GunesAudioProEngine;Landroid/content/Context;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    .line 437
    sget-boolean p2, Lcom/gunes/tv/GunesAudioProEngine;->lastIsLive:Z

    :cond_0
    move v2, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_1

    .line 438
    sget-boolean p3, Lcom/gunes/tv/GunesAudioProEngine;->lastIsRadio:Z

    :cond_1
    move v3, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    .line 439
    sget-object p4, Lcom/gunes/tv/GunesAudioProEngine;->lastChannelId:Ljava/lang/String;

    :cond_2
    move-object v4, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_3

    .line 440
    sget-object p5, Lcom/gunes/tv/GunesAudioProEngine;->lastTitleHint:Ljava/lang/String;

    :cond_3
    move-object v5, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    .line 441
    sget-object p6, Lcom/gunes/tv/GunesAudioProEngine;->lastCategoryHint:Ljava/lang/String;

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move-object v6, p6

    .line 435
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioProEngine;->syncAndApply(Landroid/content/Context;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final classifyAutoAudioPreset$app_release(ZZLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 2

    .line 239
    const-string v0, ""

    if-nez p3, :cond_0

    move-object p3, v0

    :cond_0
    if-nez p4, :cond_1

    move-object p4, v0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string/jumbo p4, "tr"

    invoke-static {p4}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p4

    const-string v0, "forLanguageTag(...)"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string/jumbo p4, "toLowerCase(...)"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_9

    .line 241
    check-cast p3, Ljava/lang/CharSequence;

    const-string p2, "m\u00fczik"

    check-cast p2, Ljava/lang/CharSequence;

    const/4 p4, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "muzik"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 242
    const-string p2, "music"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "kral"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "power"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 243
    const-string p2, "nr1"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "dream t\u00fcrk"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string/jumbo p2, "radyo"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 244
    const-string p2, "konser"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "concert"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "mtv"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto/16 :goto_3

    .line 249
    :cond_2
    const-string/jumbo p2, "spor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string/jumbo p2, "sport"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "bein"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    .line 250
    const-string/jumbo p2, "s sport"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string/jumbo p2, "ssport"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string/jumbo p2, "tivibu spor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    .line 251
    const-string p2, "futbol"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "ma\u00e7"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "eurosport"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    .line 252
    const-string p2, "ht spor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string p2, "a spor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8

    const-string/jumbo p2, "tabii spor"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto/16 :goto_2

    .line 257
    :cond_3
    const-string p2, "haber"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "cnn"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "ntv"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 258
    const-string/jumbo p2, "s\u00f6zc\u00fc"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string/jumbo p2, "sozcu"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "halk tv"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 259
    const-string p2, "habert\u00fcrk"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "haberturk"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string/jumbo p2, "tv100"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 260
    const-string p2, "bloomberg"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string p2, "belgesel"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    const-string/jumbo p2, "tart\u0131\u015fma"

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p3, p2, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_1

    :cond_4
    if-eqz p1, :cond_6

    .line 265
    const-string/jumbo p1, "sinema"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p3, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "film"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p3, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 266
    const-string p1, "movie"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p3, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "dizi"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p3, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "aksiyon"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p3, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    .line 271
    :cond_5
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->DIALOGUE_CRYSTAL:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object p1

    .line 268
    :cond_6
    :goto_0
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->CINEMA_3D_FX:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object p1

    .line 262
    :cond_7
    :goto_1
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->DIALOGUE_CRYSTAL:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object p1

    .line 254
    :cond_8
    :goto_2
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->STADIUM_ARENA:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object p1

    .line 246
    :cond_9
    :goto_3
    sget-object p1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->MUSIC_INSTRUMENT_HIFI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object p1
.end method

.method public final combineWithBoosters$app_release(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;
    .locals 28

    move-object/from16 v0, p1

    const-string v1, "base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "boosters"

    move-object/from16 v13, p2

    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 400
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getActiveCount()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 402
    :cond_0
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getDialoguePlus()Z

    move-result v1

    const v14, 0x3ee66666    # 0.45f

    if-eqz v1, :cond_1

    .line 404
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getVocalPresenceDb()F

    move-result v1

    const v2, 0x40866666    # 4.2f

    add-float/2addr v1, v2

    const v2, 0x40733333    # 3.8f

    const/high16 v3, 0x41080000    # 8.5f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 405
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getAntiMudCutDb()F

    move-result v1

    const v2, -0x3fd9999a    # -2.6f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 406
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getCenterVocalFocus()F

    move-result v1

    add-float/2addr v1, v14

    const v4, 0x3f59999a    # 0.85f

    invoke-static {v1, v14, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    .line 407
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getMakeupGain()F

    move-result v1

    const v4, 0x3f87ae14    # 1.06f

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const/16 v11, 0x1d9

    const/4 v12, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 403
    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->copy$default(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;FFFFFFFFFFILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object/from16 v0, p1

    .line 410
    :goto_0
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getNightExplosionGuard()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 412
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getNightLeveler()F

    move-result v1

    const v2, 0x3f51eb85    # 0.82f

    add-float/2addr v1, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v9

    .line 413
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSubRumbleCut()F

    move-result v1

    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 414
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getBassDb()F

    move-result v1

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 415
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getVocalPresenceDb()F

    move-result v2

    const v3, 0x404ccccd    # 3.2f

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 416
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getMakeupGain()F

    move-result v2

    const v4, 0x3f933333    # 1.15f

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v10

    const/16 v11, 0xea

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 411
    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->copy$default(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;FFFFFFFFFFILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v0

    :cond_2
    move-object v15, v0

    .line 419
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getSurround3dPlus()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 421
    invoke-virtual {v15}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getSurroundWidth()F

    move-result v0

    const v1, 0x3f147ae1    # 0.58f

    add-float/2addr v0, v1

    const v2, 0x3f733333    # 0.95f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v22

    .line 422
    invoke-virtual {v15}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getRoomAmbience()F

    move-result v0

    const v1, 0x3ee147ae    # 0.44f

    add-float/2addr v0, v1

    const v1, 0x3ed70a3d    # 0.42f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v23

    .line 423
    invoke-virtual {v15}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getTrebleAirDb()F

    move-result v0

    const v1, 0x3fe66666    # 1.8f

    add-float/2addr v0, v1

    const/high16 v1, 0x40f00000    # 7.5f

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v19

    const/16 v26, 0x337

    const/16 v27, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 420
    invoke-static/range {v15 .. v27}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->copy$default(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;FFFFFFFFFFILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v15

    :cond_3
    move-object v0, v15

    .line 426
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getDeepBassPlus()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 428
    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->getBassDb()F

    move-result v1

    const v2, 0x4099999a    # 4.8f

    add-float/2addr v1, v2

    const/high16 v2, 0x40900000    # 4.5f

    const v3, 0x410ccccd    # 8.8f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 429
    invoke-virtual {v13}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getNightExplosionGuard()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v14, 0x0

    :goto_1
    move v5, v14

    const/16 v11, 0x3ee

    const/4 v12, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 427
    invoke-static/range {v0 .. v12}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;->copy$default(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;FFFFFFFFFFILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object v0

    :cond_5
    return-object v0
.end method

.method public final createRealtimeDspProcessor()Landroidx/media3/common/audio/AudioProcessor;
    .locals 1

    .line 213
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;

    invoke-direct {v0}, Lcom/gunes/tv/GunesAudioProEngine$RealtimeStudioAudioProcessor;-><init>()V

    check-cast v0, Landroidx/media3/common/audio/AudioProcessor;

    return-object v0
.end method

.method public final getActiveBoosters()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
    .locals 1

    .line 159
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    return-object v0
.end method

.method public final getActiveChannelCount()I
    .locals 1

    .line 188
    sget v0, Lcom/gunes/tv/GunesAudioProEngine;->activeChannelCount:I

    return v0
.end method

.method public final getActiveParams()Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;
    .locals 1

    .line 170
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->activeParams:Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    return-object v0
.end method

.method public final getActiveSampleRateHz()I
    .locals 1

    .line 184
    sget v0, Lcom/gunes/tv/GunesAudioProEngine;->activeSampleRateHz:I

    return v0
.end method

.method public final getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 217
    :cond_0
    const-string v0, "gunes_audio_channel_memory"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "aud_ch_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 219
    :cond_1
    invoke-static {}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 961
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 219
    invoke-virtual {v2}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v1, v0

    .line 962
    :cond_3
    check-cast v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;

    :cond_4
    :goto_0
    return-object v1
.end method

.method public final getCompareRawBypassActive()Z
    .locals 1

    .line 181
    sget-boolean v0, Lcom/gunes/tv/GunesAudioProEngine;->compareRawBypassActive:Z

    return v0
.end method

.method public final getCurrentCompressionDb()F
    .locals 1

    .line 192
    sget v0, Lcom/gunes/tv/GunesAudioProEngine;->currentCompressionDb:F

    return v0
.end method

.method public final getLivePcmTapListener()Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;
    .locals 1

    .line 167
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->livePcmTapListener:Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

    return-object v0
.end method

.method public final getParamsGeneration()J
    .locals 2

    .line 174
    sget-wide v0, Lcom/gunes/tv/GunesAudioProEngine;->paramsGeneration:J

    return-wide v0
.end method

.method public final getResolvedEffectivePreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    .line 155
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public final getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    .line 151
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public final isProcessingActive()Z
    .locals 2

    .line 211
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    sget-object v1, Lcom/gunes/tv/GunesAudioProEngine$Preset;->OFF:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->getActiveCount()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final onChannelSwitchedZeroOverhead(Landroid/content/Context;Lcom/gunes/tv/Channel;Z)V
    .locals 8

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 495
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    .line 496
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v6

    .line 497
    invoke-virtual {p2}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v7

    const/4 v3, 0x1

    move-object v1, p0

    move-object v2, p1

    move v4, p3

    .line 491
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/GunesAudioProEngine;->syncAndApply(Landroid/content/Context;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final paramsForPreset$app_release(Lcom/gunes/tv/GunesAudioProEngine$Preset;IIIII)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;
    .locals 22

    const-string v0, "preset"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :pswitch_0
    add-int/lit8 v0, p2, -0x32

    int-to-float v0, v0

    const/high16 v1, 0x42480000    # 50.0f

    div-float/2addr v0, v1

    add-int/lit8 v2, p3, -0x32

    int-to-float v2, v2

    div-float/2addr v2, v1

    add-int/lit8 v3, p4, -0x32

    int-to-float v3, v3

    div-float/2addr v3, v1

    move/from16 v1, p5

    int-to-float v1, v1

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v1, v4

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    .line 378
    invoke-static {v1, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    move/from16 v7, p6

    int-to-float v7, v7

    div-float/2addr v7, v4

    .line 379
    invoke-static {v7, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v17

    .line 380
    new-instance v8, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const/high16 v4, 0x40f00000    # 7.5f

    mul-float/2addr v0, v4

    const/high16 v7, -0x3f400000    # -6.0f

    const/high16 v9, 0x41080000    # 8.5f

    .line 381
    invoke-static {v0, v7, v9}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v9

    const v0, -0x3fd9999a    # -2.6f

    .line 382
    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v7, v0

    const v0, 0x3f99999a    # 1.2f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v10

    mul-float/2addr v10, v0

    sub-float/2addr v7, v10

    const v0, -0x3f8ccccd    # -3.8f

    invoke-static {v7, v0, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    const/high16 v0, 0x40e00000    # 7.0f

    mul-float/2addr v0, v3

    const/high16 v7, -0x3fc00000    # -3.0f

    .line 383
    invoke-static {v0, v7, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v11

    const v0, 0x40d9999a    # 6.8f

    mul-float/2addr v2, v0

    const/high16 v0, -0x3f800000    # -4.0f

    const v4, 0x40e66666    # 7.2f

    .line 384
    invoke-static {v2, v0, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    const v0, 0x3ee66666    # 0.45f

    cmpl-float v0, v17, v0

    if-lez v0, :cond_0

    move/from16 v13, v17

    goto :goto_0

    :cond_0
    move v13, v5

    :goto_0
    const v0, 0x3f333333    # 0.7f

    mul-float v2, v3, v0

    .line 386
    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v14

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v1

    const v4, 0x3f666666    # 0.9f

    .line 387
    invoke-static {v2, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v15

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v2

    .line 388
    invoke-static {v1, v5, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v16

    const v0, 0x3e0f5c29    # 0.14f

    mul-float v0, v0, v17

    add-float/2addr v0, v6

    .line 390
    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x3d75c28f    # 0.06f

    mul-float/2addr v1, v2

    add-float v18, v0, v1

    .line 380
    invoke-direct/range {v8 .. v18}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v8

    .line 361
    :pswitch_1
    new-instance v9, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const v18, 0x3e3851ec    # 0.18f

    const v19, 0x3f87ae14    # 1.06f

    const v10, 0x404ccccd    # 3.2f

    const v11, -0x3ff33333    # -2.2f

    const v12, 0x40866666    # 4.2f

    const v13, 0x40666666    # 3.6f

    const/high16 v14, 0x3e800000    # 0.25f

    const v15, 0x3ec28f5c    # 0.38f

    const v16, 0x3f51eb85    # 0.82f

    const v17, 0x3f266666    # 0.65f

    invoke-direct/range {v9 .. v19}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v9

    .line 348
    :pswitch_2
    new-instance v10, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const v19, 0x3e19999a    # 0.15f

    const v20, 0x3f8a3d71    # 1.08f

    const v11, 0x400ccccd    # 2.2f

    const v12, -0x3fb33333    # -3.2f

    const v13, 0x40b9999a    # 5.8f

    const v14, 0x40733333    # 3.8f

    const v15, 0x3eb33333    # 0.35f

    const v16, 0x3f0a3d71    # 0.54f

    const v17, 0x3ea3d70a    # 0.32f

    const v18, 0x3ed70a3d    # 0.42f

    invoke-direct/range {v10 .. v20}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v10

    .line 335
    :pswitch_3
    new-instance v11, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const/16 v20, 0x0

    const v21, 0x3f828f5c    # 1.02f

    const v12, 0x4099999a    # 4.8f

    const v13, -0x3fcccccd    # -2.8f

    const v14, 0x400ccccd    # 2.2f

    const v15, 0x40accccd    # 5.4f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const v18, 0x3eeb851f    # 0.46f

    const v19, 0x3eae147b    # 0.34f

    invoke-direct/range {v11 .. v21}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v11

    .line 322
    :pswitch_4
    new-instance v0, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const/4 v9, 0x0

    const v10, 0x3f851eb8    # 1.04f

    const v1, 0x40a66666    # 5.2f

    const v2, -0x3fe66666    # -2.4f

    const v3, 0x40333333    # 2.8f

    const v4, 0x40933333    # 4.6f

    const/4 v5, 0x0

    const v6, 0x3e6147ae    # 0.22f

    const v7, 0x3f47ae14    # 0.78f

    const v8, 0x3f147ae1    # 0.58f

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v0

    .line 309
    :pswitch_5
    new-instance v1, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const v10, 0x3f6b851f    # 0.92f

    const v11, 0x3f970a3d    # 1.18f

    const v2, -0x3fb33333    # -3.2f

    const/high16 v3, -0x3fc00000    # -3.0f

    const v4, 0x40accccd    # 5.4f

    const v5, 0x3fe66666    # 1.8f

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f266666    # 0.65f

    const v8, 0x3df5c28f    # 0.12f

    const v9, 0x3d75c28f    # 0.06f

    invoke-direct/range {v1 .. v11}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v1

    .line 296
    :pswitch_6
    new-instance v2, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const v11, 0x3e8f5c29    # 0.28f

    const v12, 0x3f8f5c29    # 1.12f

    const v3, -0x4019999a    # -1.8f

    const v4, -0x3fa66666    # -3.4f

    const v5, 0x40c66666    # 6.2f

    const v6, 0x40266666    # 2.6f

    const v7, 0x3f59999a    # 0.85f

    const v8, 0x3f3851ec    # 0.72f

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v2

    .line 283
    :pswitch_7
    new-instance v3, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v3 .. v13}, Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;-><init>(FFFFFFFFFF)V

    return-object v3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesAudioProEngine$Preset;)V
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 224
    :cond_0
    const-string v0, "gunes_audio_channel_memory"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 225
    const-string v0, "aud_ch_"

    if-nez p3, :cond_1

    .line 226
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 228
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 230
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    :goto_1
    return-void
.end method

.method public final setCompareRawBypassActive(Z)V
    .locals 0

    .line 181
    sput-boolean p1, Lcom/gunes/tv/GunesAudioProEngine;->compareRawBypassActive:Z

    return-void
.end method

.method public final setLivePcmTapListener(Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;)V
    .locals 0

    .line 167
    sput-object p1, Lcom/gunes/tv/GunesAudioProEngine;->livePcmTapListener:Lcom/gunes/tv/GunesAudioProEngine$LivePcmTapListener;

    return-void
.end method

.method public final snapshotTelemetry(Landroid/content/Context;)Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;
    .locals 10

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 502
    new-instance v1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    .line 503
    sget-object v2, Lcom/gunes/tv/GunesAudioProEngine;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 504
    sget-object v3, Lcom/gunes/tv/GunesAudioProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 505
    sget-object v4, Lcom/gunes/tv/GunesAudioProEngine;->activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    .line 506
    sget v5, Lcom/gunes/tv/GunesAudioProEngine;->activeSampleRateHz:I

    .line 507
    sget v6, Lcom/gunes/tv/GunesAudioProEngine;->activeChannelCount:I

    .line 508
    sget v7, Lcom/gunes/tv/GunesAudioProEngine;->currentCompressionDb:F

    .line 509
    sget-boolean v0, Lcom/gunes/tv/GunesAudioProEngine;->lastIsLive:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine;->lastChannelId:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move v8, p1

    .line 510
    sget-boolean v9, Lcom/gunes/tv/GunesAudioProEngine;->compareRawBypassActive:Z

    .line 502
    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;-><init>(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)V

    return-object v1
.end method

.method public final softLimitSample$app_release(F)F
    .locals 4

    .line 520
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f51eb85    # 0.82f

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_0

    return p1

    :cond_0
    sub-float/2addr v0, v1

    const v2, 0x3e2c0831    # 0.168f

    mul-float v3, v0, v2

    add-float/2addr v0, v2

    div-float/2addr v3, v0

    add-float/2addr v3, v1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_1

    return v3

    :cond_1
    neg-float p1, v3

    return p1
.end method

.method public final syncAndApply(Landroid/content/Context;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 443
    sput-boolean p2, Lcom/gunes/tv/GunesAudioProEngine;->lastIsLive:Z

    .line 444
    sput-boolean p3, Lcom/gunes/tv/GunesAudioProEngine;->lastIsRadio:Z

    .line 445
    sput-object p4, Lcom/gunes/tv/GunesAudioProEngine;->lastChannelId:Ljava/lang/String;

    if-eqz p5, :cond_0

    .line 446
    sput-object p5, Lcom/gunes/tv/GunesAudioProEngine;->lastTitleHint:Ljava/lang/String;

    :cond_0
    if-eqz p6, :cond_1

    .line 447
    sput-object p6, Lcom/gunes/tv/GunesAudioProEngine;->lastCategoryHint:Ljava/lang/String;

    :cond_1
    if-eqz p2, :cond_2

    .line 449
    invoke-virtual {p0, p1, p4}, Lcom/gunes/tv/GunesAudioProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p4

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    .line 450
    :goto_0
    sget-object p5, Lcom/gunes/tv/GunesAudioProEngine$Preset;->Companion:Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;

    sget-object p6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p6, p1}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioProMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p5, p6}, Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p5

    if-nez p4, :cond_3

    move-object p4, p5

    .line 452
    :cond_3
    sput-object p4, Lcom/gunes/tv/GunesAudioProEngine;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 454
    sget-object p5, Lcom/gunes/tv/GunesAudioProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-ne p4, p5, :cond_4

    .line 458
    sget-object p4, Lcom/gunes/tv/GunesAudioProEngine;->lastTitleHint:Ljava/lang/String;

    .line 459
    sget-object p5, Lcom/gunes/tv/GunesAudioProEngine;->lastCategoryHint:Ljava/lang/String;

    .line 455
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/gunes/tv/GunesAudioProEngine;->classifyAutoAudioPreset$app_release(ZZLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p4

    :cond_4
    move-object v1, p4

    .line 464
    sput-object v1, Lcom/gunes/tv/GunesAudioProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 466
    new-instance p2, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    .line 467
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_boost_dialogue"

    invoke-virtual {p3, p1, p4}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p3

    .line 468
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p5, "audio_boost_night_guard"

    invoke-virtual {p4, p1, p5}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p4

    .line 469
    sget-object p5, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p6, "audio_boost_surround_3d"

    invoke-virtual {p5, p1, p6}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p5

    .line 470
    sget-object p6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string v0, "audio_boost_deep_bass"

    invoke-virtual {p6, p1, v0}, Lcom/gunes/tv/PlayerSettingsManager;->isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p6

    .line 466
    invoke-direct {p2, p3, p4, p5, p6}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;-><init>(ZZZZ)V

    .line 472
    sput-object p2, Lcom/gunes/tv/GunesAudioProEngine;->activeBoosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    .line 476
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_custom_bass"

    const/16 p5, 0x37

    invoke-virtual {p3, p1, p4, p5}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    .line 477
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_custom_treble"

    invoke-virtual {p3, p1, p4, p5}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    .line 478
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_custom_vocal"

    const/16 p5, 0x3c

    invoke-virtual {p3, p1, p4, p5}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 479
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_custom_surround"

    const/16 p5, 0x32

    invoke-virtual {p3, p1, p4, p5}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 480
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string p4, "audio_custom_night"

    const/4 p5, 0x0

    invoke-virtual {p3, p1, p4, p5}, Lcom/gunes/tv/PlayerSettingsManager;->getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    move-object v0, p0

    .line 474
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/GunesAudioProEngine;->paramsForPreset$app_release(Lcom/gunes/tv/GunesAudioProEngine$Preset;IIIII)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object p1

    .line 482
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GunesAudioProEngine;->combineWithBoosters$app_release(Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;)Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    move-result-object p1

    sput-object p1, Lcom/gunes/tv/GunesAudioProEngine;->activeParams:Lcom/gunes/tv/GunesAudioProEngine$AudioDspParams;

    .line 483
    invoke-virtual {p0}, Lcom/gunes/tv/GunesAudioProEngine;->isProcessingActive()Z

    move-result p1

    if-nez p1, :cond_5

    .line 484
    sput-boolean p5, Lcom/gunes/tv/GunesAudioProEngine;->compareRawBypassActive:Z

    const/4 p1, 0x0

    .line 485
    sput p1, Lcom/gunes/tv/GunesAudioProEngine;->currentCompressionDb:F

    .line 487
    :cond_5
    sget-wide p1, Lcom/gunes/tv/GunesAudioProEngine;->paramsGeneration:J

    const-wide/16 p3, 0x1

    add-long/2addr p1, p3

    sput-wide p1, Lcom/gunes/tv/GunesAudioProEngine;->paramsGeneration:J

    return-void
.end method
