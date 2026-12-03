.class public final Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;
.super Ljava/lang/Object;
.source "GunesAudioProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/GunesAudioProEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AudioTelemetry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u001d\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\u000c\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\r\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0006H\u00c6\u0003J\t\u0010!\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0008H\u00c6\u0003J\t\u0010#\u001a\u00020\u000bH\u00c6\u0003J\t\u0010$\u001a\u00020\rH\u00c6\u0003J\t\u0010%\u001a\u00020\rH\u00c6\u0003JY\u0010&\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u00082\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\rH\u00c6\u0001J\u0013\u0010\'\u001a\u00020\r2\u0008\u0010(\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010)\u001a\u00020\u0008H\u00d6\u0001J\t\u0010*\u001a\u00020+H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0011\u0010\u000e\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001c\u00a8\u0006,"
    }
    d2 = {
        "Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;",
        "",
        "selectedPreset",
        "Lcom/gunes/tv/GunesAudioProEngine$Preset;",
        "resolvedPreset",
        "boosters",
        "Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;",
        "sampleRateHz",
        "",
        "channelCount",
        "liveGainReductionDb",
        "",
        "hasChannelPin",
        "",
        "abCompareRawHold",
        "<init>",
        "(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)V",
        "getSelectedPreset",
        "()Lcom/gunes/tv/GunesAudioProEngine$Preset;",
        "getResolvedPreset",
        "getBoosters",
        "()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;",
        "getSampleRateHz",
        "()I",
        "getChannelCount",
        "getLiveGainReductionDb",
        "()F",
        "getHasChannelPin",
        "()Z",
        "getAbCompareRawHold",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final abCompareRawHold:Z

.field private final boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

.field private final channelCount:I

.field private final hasChannelPin:Z

.field private final liveGainReductionDb:F

.field private final resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

.field private final sampleRateHz:I

.field private final selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)V
    .locals 1

    const-string/jumbo v0, "selectedPreset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolvedPreset"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "boosters"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput-object p1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 141
    iput-object p2, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    .line 142
    iput-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    .line 143
    iput p4, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    .line 144
    iput p5, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    .line 145
    iput p6, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    .line 146
    iput-boolean p7, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    .line 147
    iput-boolean p8, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZILjava/lang/Object;)Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;
    .locals 0

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    iget p4, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    iget p5, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    :cond_4
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_5

    iget p6, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    :cond_5
    and-int/lit8 p10, p9, 0x40

    if-eqz p10, :cond_6

    iget-boolean p7, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    :cond_6
    and-int/lit16 p9, p9, 0x80

    if-eqz p9, :cond_7

    iget-boolean p8, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    :cond_7
    move p9, p7

    move p10, p8

    move p7, p5

    move p8, p6

    move-object p5, p3

    move p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p10}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->copy(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public final component2()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public final component3()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    return v0
.end method

.method public final component6()F
    .locals 1

    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    return v0
.end method

.method public final component7()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    return v0
.end method

.method public final component8()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    return v0
.end method

.method public final copy(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;
    .locals 10

    const-string/jumbo v0, "selectedPreset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolvedPreset"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "boosters"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;-><init>(Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$Preset;Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;IIFZZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    iget-object v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    iget-object v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    iget-object v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    iget v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    iget v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    iget v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    iget-boolean v3, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    iget-boolean p1, p1, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    if-eq v1, p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getAbCompareRawHold()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    return v0
.end method

.method public final getBoosters()Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    return-object v0
.end method

.method public final getChannelCount()I
    .locals 1

    .line 144
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    return v0
.end method

.method public final getHasChannelPin()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    return v0
.end method

.method public final getLiveGainReductionDb()F
    .locals 1

    .line 145
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    return v0
.end method

.method public final getResolvedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public final getSampleRateHz()I
    .locals 1

    .line 143
    iget v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    return v0
.end method

.method public final getSelectedPreset()Lcom/gunes/tv/GunesAudioProEngine$Preset;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    invoke-virtual {v1}, Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    invoke-static {v1}, Ljava/lang/Float;->hashCode(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->selectedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    iget-object v1, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->resolvedPreset:Lcom/gunes/tv/GunesAudioProEngine$Preset;

    iget-object v2, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->boosters:Lcom/gunes/tv/GunesAudioProEngine$ExtraAudioBoosters;

    iget v3, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->sampleRateHz:I

    iget v4, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->channelCount:I

    iget v5, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->liveGainReductionDb:F

    iget-boolean v6, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->hasChannelPin:Z

    iget-boolean v7, p0, Lcom/gunes/tv/GunesAudioProEngine$AudioTelemetry;->abCompareRawHold:Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "AudioTelemetry(selectedPreset="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", resolvedPreset="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", boosters="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", sampleRateHz="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", channelCount="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", liveGainReductionDb="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", hasChannelPin="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", abCompareRawHold="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
