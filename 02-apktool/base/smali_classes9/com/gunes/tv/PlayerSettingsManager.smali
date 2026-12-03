.class public final Lcom/gunes/tv/PlayerSettingsManager;
.super Ljava/lang/Object;
.source "PlayerSettingsManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerSettingsManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerSettingsManager.kt\ncom/gunes/tv/PlayerSettingsManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,319:1\n1#2:320\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0013\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008)\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008-\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010G\u001a\u00020\u00072\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u000e\u0010K\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010L\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010M\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010N\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010O\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010P\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010Q\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u000e\u0010R\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010S\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010U\u001a\u00020\u0005J\u000e\u0010V\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010X\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010Y\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010Z\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020IJ\u0016\u0010[\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010\\\u001a\u00020\u001bJ\u000e\u0010]\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010^\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010_\u001a\u00020\u0005J\u000e\u0010`\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020IJ\u0016\u0010a\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u001fJ\u001e\u0010c\u001a\u00020\u001f2\u0006\u0010d\u001a\u00020W2\u0006\u0010e\u001a\u00020\u001f2\u0006\u0010f\u001a\u00020WJ\"\u0010c\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\u0008\u0008\u0002\u0010e\u001a\u00020\u001f2\u0008\u0008\u0002\u0010g\u001a\u00020\u001fJ\u000e\u0010h\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u001e\u0010i\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020\u0007J\u001e\u0010k\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020WJ\u001e\u0010l\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020\u0005J\u000e\u0010m\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010n\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u0005J\u000e\u0010o\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010p\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u0005J\u001e\u0010r\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010s\u001a\u00020\u001fJ\u001e\u0010t\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010u\u001a\u00020\u001fJ\u000e\u0010v\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u0016\u0010w\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010x\u001a\u00020WJ\u000e\u0010y\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u0016\u0010z\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010x\u001a\u00020WJ\u0016\u0010{\u001a\u00020W2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u001e\u0010|\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010x\u001a\u00020WJ\u000e\u0010}\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010~\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u0005J\u0016\u0010\u007f\u001a\u00020W2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u001f\u0010\u0080\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010x\u001a\u00020WJ\u001f\u0010\u0081\u0001\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010s\u001a\u00020\u001fJ\u001f\u0010\u0082\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010u\u001a\u00020\u001fJ\u000f\u0010\u0083\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020IJ\u001c\u0010\u0084\u0001\u001a\r \u0086\u0001*\u0005\u0018\u00010\u0085\u00010\u0085\u00012\u0006\u0010H\u001a\u00020IH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001fX\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0087\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/PlayerSettingsManager;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "DEF_MIN_BUFFER_MS",
        "",
        "DEF_MAX_BUFFER_MS",
        "DEF_PLAY_BUFFER_MS",
        "DEF_REBUFFER_MS",
        "DEF_BACK_BUFFER_MS",
        "DEF_DOUBLE_TAP_MS",
        "DEF_LIVE_OFFSET_MS",
        "KEY_MIN_BUFFER",
        "KEY_MAX_BUFFER",
        "KEY_PLAY_BUFFER",
        "KEY_REBUFFER",
        "KEY_BACK_BUFFER",
        "KEY_DOUBLE_TAP",
        "KEY_LIVE_OFFSET",
        "KEY_DECODER_MODE",
        "KEY_CHANNEL_LIST_LAYOUT",
        "KEY_GESTURES_ENABLED",
        "KEY_SHOW_MEDIA_INFO",
        "KEY_PLAYBACK_SPEED",
        "DEF_PLAYBACK_SPEED",
        "",
        "KEY_YOUTUBE_TRAILER_QUALITY",
        "DEF_YOUTUBE_TRAILER_QUALITY",
        "RESIZE_MODE_AUTO",
        "",
        "KEY_RESIZE_MODE",
        "DEF_RESIZE_MODE",
        "KEY_RESIZE_MODE_MIGRATED",
        "DECODER_MODE_AUTO",
        "DECODER_MODE_HARDWARE",
        "DECODER_MODE_SOFTWARE",
        "DEF_DECODER_MODE",
        "CHANNEL_LIST_LAYOUT_HORIZONTAL",
        "CHANNEL_LIST_LAYOUT_VERTICAL",
        "DEF_CHANNEL_LIST_LAYOUT",
        "KEY_SOURCE_SWITCH_MODE",
        "SOURCE_SWITCH_MODE_HYBRID",
        "SOURCE_SWITCH_MODE_ASK",
        "SOURCE_SWITCH_MODE_MANUAL",
        "DEF_SOURCE_SWITCH_MODE",
        "KEY_VISION_PRO_MODE",
        "DEF_VISION_PRO_MODE",
        "KEY_VISION_CUSTOM_TURF",
        "KEY_VISION_CUSTOM_SHARP",
        "KEY_VISION_CUSTOM_CLEAN",
        "KEY_VISION_CUSTOM_HDR",
        "KEY_VISION_AMBILIGHT",
        "KEY_VISION_AFR",
        "KEY_VISION_BOOST_MOTION",
        "KEY_VISION_BOOST_HDR",
        "KEY_VISION_BOOST_CRYSTAL_HD",
        "KEY_VISION_BOOST_QUANTUM_COLOR",
        "KEY_AUDIO_PRO_MODE",
        "DEF_AUDIO_PRO_MODE",
        "KEY_AUDIO_BOOST_DIALOGUE",
        "KEY_AUDIO_BOOST_NIGHT_GUARD",
        "KEY_AUDIO_BOOST_SURROUND_3D",
        "KEY_AUDIO_BOOST_DEEP_BASS",
        "KEY_AUDIO_CUSTOM_BASS",
        "KEY_AUDIO_CUSTOM_TREBLE",
        "KEY_AUDIO_CUSTOM_VOCAL",
        "KEY_AUDIO_CUSTOM_SURROUND",
        "KEY_AUDIO_CUSTOM_NIGHT",
        "LEGACY_KEY_LIVE_SEEK_BACK",
        "getUserBufferOverrideMs",
        "ctx",
        "Landroid/content/Context;",
        "key",
        "getMinBufferMs",
        "getMaxBufferMs",
        "getPlayBufferMs",
        "getRebufferMs",
        "getBackBufferMs",
        "getDoubleTapMs",
        "getDecoderMode",
        "getChannelListLayout",
        "setChannelListLayout",
        "",
        "layout",
        "isChannelListVertical",
        "",
        "isGesturesEnabled",
        "isMediaInfoEnabled",
        "getPlaybackSpeed",
        "setPlaybackSpeed",
        "speed",
        "getYouTubeTrailerQuality",
        "setYouTubeTrailerQuality",
        "quality",
        "getResizeMode",
        "setResizeMode",
        "mode",
        "resolveResizeMode",
        "isTv",
        "configuredMode",
        "isPortrait",
        "orientation",
        "getLiveOffsetMs",
        "setLong",
        "value",
        "setBoolean",
        "setString",
        "getSourceSwitchMode",
        "setSourceSwitchMode",
        "getVisionProMode",
        "setVisionProMode",
        "modeId",
        "getVisionCustomSlider",
        "defaultPct",
        "setVisionCustomSlider",
        "pct",
        "isVisionAmbilightEnabled",
        "setVisionAmbilightEnabled",
        "enabled",
        "isVisionAfrEnabled",
        "setVisionAfrEnabled",
        "isVisionBoosterEnabled",
        "setVisionBoosterEnabled",
        "getAudioProMode",
        "setAudioProMode",
        "isAudioBoosterEnabled",
        "setAudioBoosterEnabled",
        "getAudioCustomSlider",
        "setAudioCustomSlider",
        "resetToDefaults",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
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
.field public static final $stable:I = 0x0

.field public static final CHANNEL_LIST_LAYOUT_HORIZONTAL:Ljava/lang/String; = "horizontal"

.field public static final CHANNEL_LIST_LAYOUT_VERTICAL:Ljava/lang/String; = "vertical"

.field public static final DECODER_MODE_AUTO:Ljava/lang/String; = "auto"

.field public static final DECODER_MODE_HARDWARE:Ljava/lang/String; = "hardware"

.field public static final DECODER_MODE_SOFTWARE:Ljava/lang/String; = "software"

.field public static final DEF_AUDIO_PRO_MODE:Ljava/lang/String; = "off"

.field public static final DEF_BACK_BUFFER_MS:J = 0x0L

.field public static final DEF_CHANNEL_LIST_LAYOUT:Ljava/lang/String; = "horizontal"

.field public static final DEF_DECODER_MODE:Ljava/lang/String; = "auto"

.field public static final DEF_DOUBLE_TAP_MS:J = 0x2710L

.field public static final DEF_LIVE_OFFSET_MS:J = 0x0L

.field public static final DEF_MAX_BUFFER_MS:J = 0xc350L

.field public static final DEF_MIN_BUFFER_MS:J = 0x3a98L

.field public static final DEF_PLAYBACK_SPEED:F = 1.0f

.field public static final DEF_PLAY_BUFFER_MS:J = 0x5dcL

.field public static final DEF_REBUFFER_MS:J = 0x1388L

.field public static final DEF_RESIZE_MODE:I = -0x1

.field public static final DEF_SOURCE_SWITCH_MODE:Ljava/lang/String; = "hybrid"

.field public static final DEF_VISION_PRO_MODE:Ljava/lang/String; = "off"

.field public static final DEF_YOUTUBE_TRAILER_QUALITY:Ljava/lang/String; = "hd720"

.field public static final INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

.field public static final KEY_AUDIO_BOOST_DEEP_BASS:Ljava/lang/String; = "audio_boost_deep_bass"

.field public static final KEY_AUDIO_BOOST_DIALOGUE:Ljava/lang/String; = "audio_boost_dialogue"

.field public static final KEY_AUDIO_BOOST_NIGHT_GUARD:Ljava/lang/String; = "audio_boost_night_guard"

.field public static final KEY_AUDIO_BOOST_SURROUND_3D:Ljava/lang/String; = "audio_boost_surround_3d"

.field public static final KEY_AUDIO_CUSTOM_BASS:Ljava/lang/String; = "audio_custom_bass"

.field public static final KEY_AUDIO_CUSTOM_NIGHT:Ljava/lang/String; = "audio_custom_night"

.field public static final KEY_AUDIO_CUSTOM_SURROUND:Ljava/lang/String; = "audio_custom_surround"

.field public static final KEY_AUDIO_CUSTOM_TREBLE:Ljava/lang/String; = "audio_custom_treble"

.field public static final KEY_AUDIO_CUSTOM_VOCAL:Ljava/lang/String; = "audio_custom_vocal"

.field public static final KEY_AUDIO_PRO_MODE:Ljava/lang/String; = "gunes_audio_pro_mode"

.field public static final KEY_BACK_BUFFER:Ljava/lang/String; = "back_buffer"

.field public static final KEY_CHANNEL_LIST_LAYOUT:Ljava/lang/String; = "channel_list_layout"

.field public static final KEY_DECODER_MODE:Ljava/lang/String; = "decoder_mode"

.field public static final KEY_DOUBLE_TAP:Ljava/lang/String; = "double_tap_ms"

.field public static final KEY_GESTURES_ENABLED:Ljava/lang/String; = "gestures_enabled"

.field public static final KEY_LIVE_OFFSET:Ljava/lang/String; = "live_offset_ms"

.field public static final KEY_MAX_BUFFER:Ljava/lang/String; = "max_buffer"

.field public static final KEY_MIN_BUFFER:Ljava/lang/String; = "min_buffer"

.field public static final KEY_PLAYBACK_SPEED:Ljava/lang/String; = "vod_playback_speed"

.field public static final KEY_PLAY_BUFFER:Ljava/lang/String; = "play_buffer"

.field public static final KEY_REBUFFER:Ljava/lang/String; = "rebuffer_ms"

.field public static final KEY_RESIZE_MODE:Ljava/lang/String; = "player_resize_mode"

.field private static final KEY_RESIZE_MODE_MIGRATED:Ljava/lang/String; = "resize_mode_migrated_v2"

.field public static final KEY_SHOW_MEDIA_INFO:Ljava/lang/String; = "show_media_info"

.field public static final KEY_SOURCE_SWITCH_MODE:Ljava/lang/String; = "stream_source_switch_mode"

.field public static final KEY_VISION_AFR:Ljava/lang/String; = "vision_afr_enabled"

.field public static final KEY_VISION_AMBILIGHT:Ljava/lang/String; = "vision_ambilight_enabled"

.field public static final KEY_VISION_BOOST_CRYSTAL_HD:Ljava/lang/String; = "vision_boost_crystal_hd"

.field public static final KEY_VISION_BOOST_HDR:Ljava/lang/String; = "vision_boost_hdr_tone"

.field public static final KEY_VISION_BOOST_MOTION:Ljava/lang/String; = "vision_boost_motion_deblur"

.field public static final KEY_VISION_BOOST_QUANTUM_COLOR:Ljava/lang/String; = "vision_boost_quantum_color"

.field public static final KEY_VISION_CUSTOM_CLEAN:Ljava/lang/String; = "vision_custom_clean"

.field public static final KEY_VISION_CUSTOM_HDR:Ljava/lang/String; = "vision_custom_hdr"

.field public static final KEY_VISION_CUSTOM_SHARP:Ljava/lang/String; = "vision_custom_sharp"

.field public static final KEY_VISION_CUSTOM_TURF:Ljava/lang/String; = "vision_custom_turf"

.field public static final KEY_VISION_PRO_MODE:Ljava/lang/String; = "vision_pro_mode"

.field public static final KEY_YOUTUBE_TRAILER_QUALITY:Ljava/lang/String; = "youtube_trailer_quality"

.field private static final LEGACY_KEY_LIVE_SEEK_BACK:Ljava/lang/String; = "live_seek_back_ms"

.field private static final PREFS:Ljava/lang/String; = "player_buffer_prefs"

.field public static final RESIZE_MODE_AUTO:I = -0x1

.field public static final SOURCE_SWITCH_MODE_ASK:Ljava/lang/String; = "ask"

.field public static final SOURCE_SWITCH_MODE_HYBRID:Ljava/lang/String; = "hybrid"

.field public static final SOURCE_SWITCH_MODE_MANUAL:Ljava/lang/String; = "manual"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/PlayerSettingsManager;

    invoke-direct {v0}, Lcom/gunes/tv/PlayerSettingsManager;-><init>()V

    sput-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 317
    const-string v0, "player_buffer_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic resolveResizeMode$default(Lcom/gunes/tv/PlayerSettingsManager;Landroid/content/Context;IIILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 182
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->getResizeMode(Landroid/content/Context;)I

    move-result p2

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 183
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    iget p3, p3, Landroid/content/res/Configuration;->orientation:I

    .line 180
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerSettingsManager;->resolveResizeMode(Landroid/content/Context;II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final getAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 277
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x0

    const/16 p3, 0x64

    invoke-static {p1, p2, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    return p1
.end method

.method public final getAudioProMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->Companion:Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;

    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "gunes_audio_pro_mode"

    const-string v2, "off"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getBackBufferMs(Landroid/content/Context;)J
    .locals 5

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "back_buffer"

    const-wide/16 v1, 0x0

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-static {v3, v4, v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getChannelListLayout(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "channel_list_layout"

    const-string v1, "horizontal"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 110
    const-string/jumbo v0, "vertical"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 111
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v1

    :cond_1
    :goto_0
    return-object p1
.end method

.method public final getDecoderMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "decoder_mode"

    const-string v1, "auto"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v2, 0x2dddaf

    if-eq v0, v2, :cond_2

    const v2, 0x6f7e5e8

    if-eq v0, v2, :cond_1

    const v2, 0x4ea361a7

    if-eq v0, v2, :cond_0

    goto :goto_1

    :cond_0
    const-string/jumbo v0, "software"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_1
    const-string v0, "hardware"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    return-object p1

    :cond_4
    :goto_1
    return-object v1
.end method

.method public final getDoubleTapMs(Landroid/content/Context;)J
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "double_tap_ms"

    const-wide/16 v1, 0x2710

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getLiveOffsetMs(Landroid/content/Context;)J
    .locals 9

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 197
    const-string v0, "live_offset_ms"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "live_seek_back_ms"

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_0

    invoke-interface {p1, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    goto :goto_0

    .line 198
    :cond_0
    invoke-interface {p1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    goto :goto_0

    :cond_1
    move-wide v5, v3

    :goto_0
    const-wide/16 v7, 0x1770

    cmp-long v1, v5, v7

    if-nez v1, :cond_2

    .line 203
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-wide v3

    .line 206
    :cond_2
    invoke-static {v5, v6, v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getMaxBufferMs(Landroid/content/Context;)J
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "max_buffer"

    const-wide/32 v1, 0xc350

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getMinBufferMs(Landroid/content/Context;)J
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "min_buffer"

    const-wide/16 v1, 0x3a98

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getPlayBufferMs(Landroid/content/Context;)J
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "play_buffer"

    const-wide/16 v1, 0x5dc

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getPlaybackSpeed(Landroid/content/Context;)F
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "vod_playback_speed"

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    const/high16 v0, 0x3e800000    # 0.25f

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    return p1
.end method

.method public final getRebufferMs(Landroid/content/Context;)J
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "rebuffer_ms"

    const-wide/16 v1, 0x1388

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    invoke-static {v0, v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getResizeMode(Landroid/content/Context;)I
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v0, 0x0

    .line 142
    const-string/jumbo v1, "resize_mode_migrated_v2"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v2, "player_resize_mode"

    const/4 v3, -0x1

    if-nez v0, :cond_0

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v3

    .line 146
    :cond_0
    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    return v3

    :cond_1
    return p1
.end method

.method public final getSourceSwitchMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "stream_source_switch_mode"

    const-string v1, "hybrid"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v2, -0x47b09e04

    if-eq v0, v2, :cond_2

    const v2, -0x4075183a

    if-eq v0, v2, :cond_1

    const v2, 0x17a79

    if-eq v0, v2, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "ask"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_1
    const-string v0, "manual"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    return-object p1

    :cond_4
    :goto_1
    return-object v1
.end method

.method public final getUserBufferOverrideMs(Landroid/content/Context;Ljava/lang/String;)J
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 83
    invoke-interface {p1, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    .line 84
    :cond_0
    invoke-interface {p1, p2, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-static {p1, p2, v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 241
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x0

    const/16 p3, 0x64

    invoke-static {p1, p2, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    return p1
.end method

.method public final getVisionProMode(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->Companion:Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;

    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v1, "vision_pro_mode"

    const-string v2, "off"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final getYouTubeTrailerQuality(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "youtube_trailer_quality"

    const-string v1, "hd720"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    return-object p1
.end method

.method public final isAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 271
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final isChannelListVertical(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->getChannelListLayout(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "vertical"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final isGesturesEnabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "gestures_enabled"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final isMediaInfoEnabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "show_media_info"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final isVisionAfrEnabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "vision_afr_enabled"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final isVisionAmbilightEnabled(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string/jumbo v0, "vision_ambilight_enabled"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public final resetToDefaults(Landroid/content/Context;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 283
    const-string v0, "min_buffer"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "max_buffer"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 284
    const-string v0, "play_buffer"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string/jumbo v0, "rebuffer_ms"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "back_buffer"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 285
    const-string v0, "double_tap_ms"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "live_offset_ms"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 286
    const-string v0, "decoder_mode"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 287
    const-string v0, "channel_list_layout"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 288
    const-string v0, "gestures_enabled"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 289
    const-string/jumbo v0, "show_media_info"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 290
    const-string/jumbo v0, "vod_playback_speed"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 291
    const-string v0, "player_resize_mode"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 292
    const-string/jumbo v0, "stream_source_switch_mode"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 293
    const-string/jumbo v0, "vision_pro_mode"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 294
    const-string/jumbo v0, "vision_custom_turf"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 295
    const-string/jumbo v0, "vision_custom_sharp"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 296
    const-string/jumbo v0, "vision_custom_clean"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 297
    const-string/jumbo v0, "vision_custom_hdr"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 298
    const-string/jumbo v0, "vision_ambilight_enabled"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 299
    const-string/jumbo v0, "vision_afr_enabled"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 300
    const-string/jumbo v0, "vision_boost_motion_deblur"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 301
    const-string/jumbo v0, "vision_boost_hdr_tone"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 302
    const-string/jumbo v0, "vision_boost_crystal_hd"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 303
    const-string/jumbo v0, "vision_boost_quantum_color"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 304
    const-string v0, "gunes_audio_pro_mode"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 305
    const-string v0, "audio_boost_dialogue"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 306
    const-string v0, "audio_boost_night_guard"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 307
    const-string v0, "audio_boost_surround_3d"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 308
    const-string v0, "audio_boost_deep_bass"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 309
    const-string v0, "audio_custom_bass"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 310
    const-string v0, "audio_custom_treble"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 311
    const-string v0, "audio_custom_vocal"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 312
    const-string v0, "audio_custom_surround"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 313
    const-string v0, "audio_custom_night"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 314
    const-string v0, "live_seek_back_ms"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 315
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final resolveResizeMode(Landroid/content/Context;II)I
    .locals 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    sget-object v0, Lcom/gunes/tv/MainActivity;->Companion:Lcom/gunes/tv/MainActivity$Companion;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/MainActivity$Companion;->isTvDevice(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eq p3, v1, :cond_1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq p3, v2, :cond_0

    .line 189
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p3, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le p3, p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    .line 191
    :cond_1
    :goto_0
    invoke-virtual {p0, v0, p2, v1}, Lcom/gunes/tv/PlayerSettingsManager;->resolveResizeMode(ZIZ)I

    move-result p1

    return p1
.end method

.method public final resolveResizeMode(ZIZ)I
    .locals 1

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    return p2

    :cond_0
    const/4 p2, 0x3

    if-eqz p1, :cond_1

    return p2

    :cond_1
    if-eqz p3, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    return p2
.end method

.method public final setAudioBoosterEnabled(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 274
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerSettingsManager;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public final setAudioCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 280
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p3, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setAudioProMode(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modeId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    sget-object v0, Lcom/gunes/tv/GunesAudioProEngine$Preset;->Companion:Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/GunesAudioProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesAudioProEngine$Preset;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/GunesAudioProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p2

    const-string v0, "gunes_audio_pro_mode"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setChannelListLayout(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layout"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    const-string v0, "channel_list_layout"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setLong(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3, p4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setPlaybackSpeed(Landroid/content/Context;F)V
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/high16 v0, 0x3e800000    # 0.25f

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p2

    const-string/jumbo v0, "vod_playback_speed"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setResizeMode(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "player_resize_mode"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setSourceSwitchMode(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x47b09e04

    const-string v2, "hybrid"

    if-eq v0, v1, :cond_2

    const v1, -0x4075183a

    if-eq v0, v1, :cond_1

    const v1, 0x17a79

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "ask"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_1
    const-string v0, "manual"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_2
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    :goto_0
    move-object p2, v2

    .line 231
    :cond_4
    :goto_1
    const-string/jumbo v0, "stream_source_switch_mode"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "value"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 213
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setVisionAfrEnabled(Landroid/content/Context;Z)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 256
    const-string/jumbo v0, "vision_afr_enabled"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public final setVisionAmbilightEnabled(Landroid/content/Context;Z)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    const-string/jumbo v0, "vision_ambilight_enabled"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public final setVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 262
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/PlayerSettingsManager;->setBoolean(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method public final setVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p3, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setVisionProMode(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "modeId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 238
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$Preset;->Companion:Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;

    invoke-virtual {v0, p2}, Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "vision_pro_mode"

    invoke-virtual {p0, p1, v0, p2}, Lcom/gunes/tv/PlayerSettingsManager;->setString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setYouTubeTrailerQuality(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "quality"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string/jumbo v0, "youtube_trailer_quality"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
