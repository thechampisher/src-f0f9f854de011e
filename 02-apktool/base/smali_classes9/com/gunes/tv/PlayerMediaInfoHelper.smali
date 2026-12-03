.class public final Lcom/gunes/tv/PlayerMediaInfoHelper;
.super Ljava/lang/Object;
.source "PlayerMediaInfoHelper.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerMediaInfoHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerMediaInfoHelper.kt\ncom/gunes/tv/PlayerMediaInfoHelper\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,293:1\n1#2:294\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0012\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0017\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u000cJ\"\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0012\u001a\u00020\u000bJ\u0018\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0015H\u0002J\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0014\u0010\u001a\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0002J\u0012\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0002J\u0010\u0010\u001f\u001a\u00020\u000e2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002J\u0012\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010!\u001a\u00020\u0015H\u0002J\u0012\u0010\"\u001a\u0004\u0018\u00010\u000e2\u0006\u0010#\u001a\u00020\u0015H\u0002\u00a8\u0006$"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerMediaInfoHelper;",
        "",
        "<init>",
        "()V",
        "extractVideoDetails",
        "Lcom/gunes/tv/MediaVideoDetails;",
        "player",
        "Landroidx/media3/common/Player;",
        "extractAudioDetails",
        "Lcom/gunes/tv/MediaAudioDetails;",
        "extractStreamBitrate",
        "",
        "(Landroidx/media3/common/Player;)Ljava/lang/Long;",
        "extractStreamQualityText",
        "",
        "url",
        "playbackMode",
        "formatSpeed",
        "bitrateEstimateBps",
        "resolveResolutionLabel",
        "width",
        "",
        "height",
        "resolveFrameRateLabel",
        "fps",
        "",
        "resolveVideoCodecLabel",
        "format",
        "Landroidx/media3/common/Format;",
        "isHdrFormat",
        "",
        "resolveAudioCodecLabel",
        "resolveAudioChannelsLabel",
        "channelCount",
        "resolveSampleRateLabel",
        "sampleRate",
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

.field public static final INSTANCE:Lcom/gunes/tv/PlayerMediaInfoHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/PlayerMediaInfoHelper;

    invoke-direct {v0}, Lcom/gunes/tv/PlayerMediaInfoHelper;-><init>()V

    sput-object v0, Lcom/gunes/tv/PlayerMediaInfoHelper;->INSTANCE:Lcom/gunes/tv/PlayerMediaInfoHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final isHdrFormat(Landroidx/media3/common/Format;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 247
    :cond_0
    iget-object p1, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    if-nez p1, :cond_1

    return v0

    .line 248
    :cond_1
    iget v1, p1, Landroidx/media3/common/ColorInfo;->colorTransfer:I

    .line 249
    iget p1, p1, Landroidx/media3/common/ColorInfo;->colorSpace:I

    const/4 v2, 0x6

    if-eq v1, v2, :cond_3

    const/4 v3, 0x7

    if-eq v1, v3, :cond_3

    if-ne p1, v2, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private final resolveAudioChannelsLabel(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 275
    const-string p1, "Mono (1.0)"

    return-object p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 276
    const-string p1, "Stereo (2.0)"

    return-object p1

    :cond_1
    const/4 v0, 0x6

    if-ne p1, v0, :cond_2

    .line 277
    const-string p1, "5.1 Surround"

    return-object p1

    :cond_2
    const/16 v1, 0x8

    if-ne p1, v1, :cond_3

    .line 278
    const-string p1, "7.1 Surround"

    return-object p1

    :cond_3
    const/4 v1, 0x3

    if-gt v1, p1, :cond_4

    if-ge p1, v0, :cond_4

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".0 Kanal"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    if-lez p1, :cond_5

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " Kanal"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method private final resolveAudioCodecLabel(Landroidx/media3/common/Format;)Ljava/lang/String;
    .locals 7

    .line 256
    iget-object v0, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    iget-object v0, p1, Landroidx/media3/common/Format;->containerMimeType:Ljava/lang/String;

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "ROOT"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    iget-object v4, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v4

    :goto_0
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 260
    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "eac3"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v0, v2, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "ec-3"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    const-string v2, "e-ac3"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_4

    .line 261
    :cond_2
    const-string v2, "ac3"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "ac-3"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_3

    .line 262
    :cond_3
    const-string v1, "ac4"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p1, "Dolby AC-4"

    return-object p1

    .line 263
    :cond_4
    const-string v1, "dts"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p1, "DTS"

    return-object p1

    .line 264
    :cond_5
    const-string v1, "opus"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string p1, "Opus"

    return-object p1

    .line 265
    :cond_6
    const-string v1, "flac"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p1, "FLAC"

    return-object p1

    .line 266
    :cond_7
    const-string v1, "mp4a"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "aac"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_2

    .line 267
    :cond_8
    const-string v1, "mpeg"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "mp3"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_1

    .line 268
    :cond_9
    const-string/jumbo v1, "vorbis"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p1, "Vorbis"

    return-object p1

    .line 269
    :cond_a
    iget-object v0, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    if-nez v0, :cond_d

    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz p1, :cond_b

    const/16 v0, 0x2f

    invoke-static {p1, v0, v6, v5, v6}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string/jumbo p1, "toUpperCase(...)"

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_b
    if-nez v6, :cond_c

    const-string p1, "Audio"

    return-object p1

    :cond_c
    return-object v6

    :cond_d
    return-object v0

    .line 267
    :cond_e
    :goto_1
    const-string p1, "MP3"

    return-object p1

    .line 266
    :cond_f
    :goto_2
    const-string p1, "AAC"

    return-object p1

    .line 261
    :cond_10
    :goto_3
    const-string p1, "Dolby Digital (AC-3)"

    return-object p1

    .line 260
    :cond_11
    :goto_4
    const-string p1, "Dolby Digital+ (E-AC3)"

    return-object p1
.end method

.method private final resolveFrameRateLabel(F)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_1

    const/high16 v0, -0x40800000    # -1.0f

    cmpg-float v0, p1, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " FPS"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private final resolveResolutionLabel(II)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x870

    if-ge p2, v0, :cond_b

    const/16 v0, 0xf00

    if-lt p1, v0, :cond_0

    goto :goto_3

    :cond_0
    const/16 v0, 0x5a0

    if-ge p2, v0, :cond_a

    const/16 v0, 0xa00

    if-lt p1, v0, :cond_1

    goto :goto_2

    :cond_1
    const/16 v0, 0x438

    if-ge p2, v0, :cond_9

    const/16 v0, 0x780

    if-lt p1, v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x2d0

    if-ge p2, v0, :cond_8

    const/16 v0, 0x500

    if-lt p1, v0, :cond_3

    goto :goto_0

    :cond_3
    const/16 v0, 0x240

    if-lt p2, v0, :cond_4

    .line 213
    const-string p1, "576p SD"

    return-object p1

    :cond_4
    const/16 v0, 0x1e0

    if-lt p2, v0, :cond_5

    .line 214
    const-string p1, "480p SD"

    return-object p1

    :cond_5
    if-lez p2, :cond_6

    .line 215
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "p"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6
    if-lez p1, :cond_7

    .line 216
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "w"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 217
    :cond_7
    const-string p1, "HD"

    return-object p1

    .line 212
    :cond_8
    :goto_0
    const-string p1, "720p HD"

    return-object p1

    .line 211
    :cond_9
    :goto_1
    const-string p1, "1080p FHD"

    return-object p1

    .line 210
    :cond_a
    :goto_2
    const-string p1, "2K QHD"

    return-object p1

    .line 209
    :cond_b
    :goto_3
    const-string p1, "4K UHD"

    return-object p1
.end method

.method private final resolveSampleRateLabel(I)Ljava/lang/String;
    .locals 5

    if-lez p1, :cond_2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    rem-int/lit16 v0, p1, 0x3e8

    if-nez v0, :cond_1

    .line 287
    div-int/lit16 p1, p1, 0x3e8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " kHz"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 289
    :cond_1
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v1, p1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.1f kHz"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private final resolveVideoCodecLabel(Landroidx/media3/common/Format;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 229
    :cond_0
    iget-object v1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_1

    iget-object v1, p1, Landroidx/media3/common/Format;->containerMimeType:Ljava/lang/String;

    if-nez v1, :cond_1

    move-object v1, v2

    :cond_1
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "ROOT"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    iget-object v5, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v5

    :goto_0
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    check-cast v1, Ljava/lang/CharSequence;

    const-string v3, "hevc"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v1, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "h265"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "hvc"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "hev"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_6

    .line 234
    :cond_3
    const-string v3, "avc"

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v1, v7, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    const-string v7, "h264"

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v1, v7, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto/16 :goto_5

    .line 235
    :cond_4
    const-string/jumbo v3, "vp9"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string/jumbo v3, "vp09"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto/16 :goto_4

    .line 236
    :cond_5
    const-string/jumbo v3, "vp8"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    const-string/jumbo v3, "vp08"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_3

    .line 237
    :cond_6
    const-string v3, "av01"

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v1, v7, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_2

    .line 238
    :cond_7
    const-string v2, "mpeg2"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "mp2v"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_1

    .line 239
    :cond_8
    const-string v2, "mp4v"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2, v5, v6, v0}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string p1, "MPEG-4"

    return-object p1

    .line 240
    :cond_9
    iget-object v1, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    if-eqz v1, :cond_a

    iget-object p1, p1, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    return-object p1

    .line 241
    :cond_a
    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    if-eqz p1, :cond_b

    const/16 v1, 0x2f

    invoke-static {p1, v1, v0, v6, v0}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toUpperCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_b
    return-object v0

    .line 238
    :cond_c
    :goto_1
    const-string p1, "MPEG-2"

    return-object p1

    .line 237
    :cond_d
    :goto_2
    const-string p1, "AV1"

    return-object p1

    .line 236
    :cond_e
    :goto_3
    const-string p1, "VP8"

    return-object p1

    .line 235
    :cond_f
    :goto_4
    const-string p1, "VP9"

    return-object p1

    .line 234
    :cond_10
    :goto_5
    const-string p1, "AVC (H.264)"

    return-object p1

    .line 233
    :cond_11
    :goto_6
    const-string p1, "HEVC (H.265)"

    return-object p1
.end method


# virtual methods
.method public final extractAudioDetails(Landroidx/media3/common/Player;)Lcom/gunes/tv/MediaAudioDetails;
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 94
    :cond_0
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object p1

    const-string v1, "getCurrentTracks(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p1

    const-string v1, "iterator(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v0

    :cond_1
    invoke-virtual {p1}, Lcom/google/common/collect/UnmodifiableIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p1}, Lcom/google/common/collect/UnmodifiableIterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/common/Tracks$Group;

    .line 96
    invoke-virtual {v2}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    invoke-virtual {v2}, Landroidx/media3/common/Tracks$Group;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 97
    iget v3, v2, Landroidx/media3/common/Tracks$Group;->length:I

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    .line 98
    invoke-virtual {v2, v4}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 99
    invoke-virtual {v2, v4}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v1

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v1, :cond_1

    :cond_4
    if-nez v1, :cond_5

    return-object v0

    .line 109
    :cond_5
    invoke-direct {p0, v1}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveAudioCodecLabel(Landroidx/media3/common/Format;)Ljava/lang/String;

    move-result-object p1

    .line 110
    iget v2, v1, Landroidx/media3/common/Format;->channelCount:I

    invoke-direct {p0, v2}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveAudioChannelsLabel(I)Ljava/lang/String;

    move-result-object v2

    .line 111
    iget v3, v1, Landroidx/media3/common/Format;->sampleRate:I

    invoke-direct {p0, v3}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveSampleRateLabel(I)Ljava/lang/String;

    move-result-object v3

    .line 112
    iget-object v1, v1, Landroidx/media3/common/Format;->language:Ljava/lang/String;

    if-eqz v1, :cond_6

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string/jumbo v4, "und"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    move-object v0, v1

    .line 114
    :cond_6
    new-instance v1, Lcom/gunes/tv/MediaAudioDetails;

    invoke-direct {v1, p1, v2, v3, v0}, Lcom/gunes/tv/MediaAudioDetails;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public final extractStreamBitrate(Landroidx/media3/common/Player;)Ljava/lang/Long;
    .locals 14

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 127
    :cond_0
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object p1

    const-string v1, "getCurrentTracks(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object p1

    const-string v1, "iterator(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v5, v3

    :cond_1
    invoke-virtual {p1}, Lcom/google/common/collect/UnmodifiableIterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-virtual {p1}, Lcom/google/common/collect/UnmodifiableIterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/media3/common/Tracks$Group;

    .line 129
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->isSelected()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 130
    iget v8, v7, Landroidx/media3/common/Tracks$Group;->length:I

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v8, :cond_1

    .line 131
    invoke-virtual {v7, v9}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 132
    invoke-virtual {v7, v9}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v10

    const-string v11, "getTrackFormat(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v11

    const/4 v12, 0x2

    const/4 v13, -0x1

    if-ne v11, v12, :cond_5

    .line 135
    iget v11, v10, Landroidx/media3/common/Format;->bitrate:I

    if-lez v11, :cond_2

    iget v11, v10, Landroidx/media3/common/Format;->bitrate:I

    if-eq v11, v13, :cond_2

    iget v10, v10, Landroidx/media3/common/Format;->bitrate:I

    :goto_1
    int-to-long v10, v10

    goto :goto_2

    .line 136
    :cond_2
    iget v11, v10, Landroidx/media3/common/Format;->peakBitrate:I

    if-lez v11, :cond_3

    iget v11, v10, Landroidx/media3/common/Format;->peakBitrate:I

    if-eq v11, v13, :cond_3

    iget v10, v10, Landroidx/media3/common/Format;->peakBitrate:I

    goto :goto_1

    .line 137
    :cond_3
    iget v11, v10, Landroidx/media3/common/Format;->averageBitrate:I

    if-lez v11, :cond_4

    iget v11, v10, Landroidx/media3/common/Format;->averageBitrate:I

    if-eq v11, v13, :cond_4

    iget v10, v10, Landroidx/media3/common/Format;->averageBitrate:I

    goto :goto_1

    :cond_4
    move-wide v10, v1

    :goto_2
    cmp-long v12, v10, v1

    if-lez v12, :cond_9

    move-wide v3, v10

    goto :goto_5

    .line 141
    :cond_5
    invoke-virtual {v7}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_9

    .line 143
    iget v11, v10, Landroidx/media3/common/Format;->bitrate:I

    if-lez v11, :cond_6

    iget v11, v10, Landroidx/media3/common/Format;->bitrate:I

    if-eq v11, v13, :cond_6

    iget v10, v10, Landroidx/media3/common/Format;->bitrate:I

    :goto_3
    int-to-long v10, v10

    goto :goto_4

    .line 144
    :cond_6
    iget v11, v10, Landroidx/media3/common/Format;->averageBitrate:I

    if-lez v11, :cond_7

    iget v11, v10, Landroidx/media3/common/Format;->averageBitrate:I

    if-eq v11, v13, :cond_7

    iget v10, v10, Landroidx/media3/common/Format;->averageBitrate:I

    goto :goto_3

    .line 145
    :cond_7
    iget v11, v10, Landroidx/media3/common/Format;->peakBitrate:I

    if-lez v11, :cond_8

    iget v11, v10, Landroidx/media3/common/Format;->peakBitrate:I

    if-eq v11, v13, :cond_8

    iget v10, v10, Landroidx/media3/common/Format;->peakBitrate:I

    goto :goto_3

    :cond_8
    move-wide v10, v1

    :goto_4
    cmp-long v12, v10, v1

    if-lez v12, :cond_9

    move-wide v5, v10

    :cond_9
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_a
    add-long/2addr v5, v3

    cmp-long p1, v5, v1

    if-lez p1, :cond_b

    .line 157
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_b
    cmp-long p1, v3, v1

    if-lez p1, :cond_c

    .line 158
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_c
    return-object v0
.end method

.method public final extractStreamQualityText(Landroidx/media3/common/Player;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string/jumbo v0, "url"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playbackMode"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    const-string v0, "http://"

    const/4 v1, 0x1

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 165
    const-string v0, "https://"

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 167
    :cond_0
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 168
    const-string/jumbo p1, "\ud83d\udcc1 Yerel Medya"

    return-object p1

    .line 172
    :cond_1
    :goto_0
    check-cast p2, Ljava/lang/CharSequence;

    const-string v0, ".m3u8"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p2, "HLS"

    goto :goto_1

    .line 173
    :cond_2
    const-string v0, ".mpd"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p2, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "DASH"

    goto :goto_1

    .line 174
    :cond_3
    const-string p2, "live"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "Canl\u0131"

    goto :goto_1

    .line 175
    :cond_4
    const-string/jumbo p2, "vod"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "VOD"

    goto :goto_1

    .line 176
    :cond_5
    const-string p2, "Stream"

    .line 179
    :goto_1
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerMediaInfoHelper;->extractStreamBitrate(Landroidx/media3/common/Player;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 180
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    sget-object p1, Lcom/gunes/tv/PlayerMediaInfoHelper;->INSTANCE:Lcom/gunes/tv/PlayerMediaInfoHelper;

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerMediaInfoHelper;->formatSpeed(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    const/4 p1, 0x0

    .line 182
    :goto_2
    move-object p3, p1

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_8

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-nez p3, :cond_7

    goto :goto_3

    .line 183
    :cond_7
    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\ud83d\udcca Yay\u0131n Kalitesi: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 185
    :cond_8
    :goto_3
    const-string/jumbo p1, "\ud83d\udcca Yay\u0131n Ak\u0131\u015f\u0131: "

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final extractVideoDetails(Landroidx/media3/common/Player;)Lcom/gunes/tv/MediaVideoDetails;
    .locals 8

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 50
    :cond_0
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v1

    const-string v2, "getCurrentTracks(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-virtual {v1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList;->iterator()Lcom/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    const-string v2, "iterator(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    :cond_1
    invoke-virtual {v1}, Lcom/google/common/collect/UnmodifiableIterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Lcom/google/common/collect/UnmodifiableIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Tracks$Group;

    .line 52
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_3

    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 53
    iget v5, v3, Landroidx/media3/common/Tracks$Group;->length:I

    move v6, v4

    :goto_0
    if-ge v6, v5, :cond_3

    .line 54
    invoke-virtual {v3, v6}, Landroidx/media3/common/Tracks$Group;->isTrackSelected(I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 55
    invoke-virtual {v3, v6}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v2

    goto :goto_1

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v2, :cond_1

    .line 63
    :cond_4
    invoke-interface {p1}, Landroidx/media3/common/Player;->getVideoSize()Landroidx/media3/common/VideoSize;

    move-result-object p1

    const-string v1, "getVideoSize(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v2, :cond_5

    .line 65
    iget v1, v2, Landroidx/media3/common/Format;->width:I

    if-lez v1, :cond_5

    iget v1, v2, Landroidx/media3/common/Format;->width:I

    goto :goto_2

    .line 66
    :cond_5
    iget v1, p1, Landroidx/media3/common/VideoSize;->width:I

    if-lez v1, :cond_6

    iget v1, p1, Landroidx/media3/common/VideoSize;->width:I

    goto :goto_2

    :cond_6
    move v1, v4

    :goto_2
    if-eqz v2, :cond_7

    .line 70
    iget v3, v2, Landroidx/media3/common/Format;->height:I

    if-lez v3, :cond_7

    iget v4, v2, Landroidx/media3/common/Format;->height:I

    goto :goto_3

    .line 71
    :cond_7
    iget v3, p1, Landroidx/media3/common/VideoSize;->height:I

    if-lez v3, :cond_8

    iget v4, p1, Landroidx/media3/common/VideoSize;->height:I

    :cond_8
    :goto_3
    if-gtz v1, :cond_9

    if-gtz v4, :cond_9

    return-object v0

    .line 77
    :cond_9
    invoke-direct {p0, v1, v4}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveResolutionLabel(II)Ljava/lang/String;

    move-result-object p1

    if-eqz v2, :cond_a

    .line 78
    iget v0, v2, Landroidx/media3/common/Format;->frameRate:F

    goto :goto_4

    :cond_a
    const/high16 v0, -0x40800000    # -1.0f

    :goto_4
    invoke-direct {p0, v0}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveFrameRateLabel(F)Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-direct {p0, v2}, Lcom/gunes/tv/PlayerMediaInfoHelper;->resolveVideoCodecLabel(Landroidx/media3/common/Format;)Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-direct {p0, v2}, Lcom/gunes/tv/PlayerMediaInfoHelper;->isHdrFormat(Landroidx/media3/common/Format;)Z

    move-result v2

    .line 82
    new-instance v3, Lcom/gunes/tv/MediaVideoDetails;

    invoke-direct {v3, p1, v0, v1, v2}, Lcom/gunes/tv/MediaVideoDetails;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v3
.end method

.method public final formatSpeed(J)Ljava/lang/String;
    .locals 5

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-wide/32 v0, 0x3b9aca00

    cmp-long v0, p1, v0

    .line 192
    const-string v1, "format(...)"

    const/4 v2, 0x1

    if-ltz v0, :cond_1

    .line 193
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide v3, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f Gbps"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_1
    const-wide/32 v3, 0xf4240

    cmp-long v0, p1, v3

    if-ltz v0, :cond_2

    .line 196
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide v3, 0x412e848000000000L    # 1000000.0

    div-double/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f Mbps"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    :cond_2
    const-wide/16 v3, 0x3e8

    cmp-long v0, p1, v3

    if-ltz v0, :cond_3

    .line 199
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v3

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.0f kbps"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1

    .line 202
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " bps"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
