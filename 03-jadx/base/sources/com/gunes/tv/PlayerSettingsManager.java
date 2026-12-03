package com.gunes.tv;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.DisplayMetrics;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: PlayerSettingsManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0013\n\u0002\u0010\u0007\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b)\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b-\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010G\u001a\u00020\u00072\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u000e\u0010K\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010L\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010M\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010N\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010O\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010P\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u000e\u0010Q\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u000e\u0010R\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010S\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010U\u001a\u00020\u0005J\u000e\u0010V\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010X\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010Y\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u000e\u0010Z\u001a\u00020\u001b2\u0006\u0010H\u001a\u00020IJ\u0016\u0010[\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010\\\u001a\u00020\u001bJ\u000e\u0010]\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010^\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010_\u001a\u00020\u0005J\u000e\u0010`\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020IJ\u0016\u0010a\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u001fJ\u001e\u0010c\u001a\u00020\u001f2\u0006\u0010d\u001a\u00020W2\u0006\u0010e\u001a\u00020\u001f2\u0006\u0010f\u001a\u00020WJ\"\u0010c\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\b\b\u0002\u0010e\u001a\u00020\u001f2\b\b\u0002\u0010g\u001a\u00020\u001fJ\u000e\u0010h\u001a\u00020\u00072\u0006\u0010H\u001a\u00020IJ\u001e\u0010i\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020\u0007J\u001e\u0010k\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020WJ\u001e\u0010l\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010j\u001a\u00020\u0005J\u000e\u0010m\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010n\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010b\u001a\u00020\u0005J\u000e\u0010o\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010p\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u0005J\u001e\u0010r\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010s\u001a\u00020\u001fJ\u001e\u0010t\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010u\u001a\u00020\u001fJ\u000e\u0010v\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u0016\u0010w\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010x\u001a\u00020WJ\u000e\u0010y\u001a\u00020W2\u0006\u0010H\u001a\u00020IJ\u0016\u0010z\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010x\u001a\u00020WJ\u0016\u0010{\u001a\u00020W2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u001e\u0010|\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010x\u001a\u00020WJ\u000e\u0010}\u001a\u00020\u00052\u0006\u0010H\u001a\u00020IJ\u0016\u0010~\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010q\u001a\u00020\u0005J\u0016\u0010\u007f\u001a\u00020W2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u0005J\u001f\u0010\u0080\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010x\u001a\u00020WJ\u001f\u0010\u0081\u0001\u001a\u00020\u001f2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010s\u001a\u00020\u001fJ\u001f\u0010\u0082\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020I2\u0006\u0010J\u001a\u00020\u00052\u0006\u0010u\u001a\u00020\u001fJ\u000f\u0010\u0083\u0001\u001a\u00020T2\u0006\u0010H\u001a\u00020IJ\u001c\u0010\u0084\u0001\u001a\r \u0086\u0001*\u0005\u0018\u00010\u0085\u00010\u0085\u00012\u0006\u0010H\u001a\u00020IH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0007X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\u001fX\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010'\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0087\u0001"}, d2 = {"Lcom/gunes/tv/PlayerSettingsManager;", "", "<init>", "()V", "PREFS", "", "DEF_MIN_BUFFER_MS", "", "DEF_MAX_BUFFER_MS", "DEF_PLAY_BUFFER_MS", "DEF_REBUFFER_MS", "DEF_BACK_BUFFER_MS", "DEF_DOUBLE_TAP_MS", "DEF_LIVE_OFFSET_MS", "KEY_MIN_BUFFER", "KEY_MAX_BUFFER", "KEY_PLAY_BUFFER", "KEY_REBUFFER", "KEY_BACK_BUFFER", "KEY_DOUBLE_TAP", "KEY_LIVE_OFFSET", "KEY_DECODER_MODE", "KEY_CHANNEL_LIST_LAYOUT", "KEY_GESTURES_ENABLED", "KEY_SHOW_MEDIA_INFO", "KEY_PLAYBACK_SPEED", "DEF_PLAYBACK_SPEED", "", "KEY_YOUTUBE_TRAILER_QUALITY", "DEF_YOUTUBE_TRAILER_QUALITY", "RESIZE_MODE_AUTO", "", "KEY_RESIZE_MODE", "DEF_RESIZE_MODE", "KEY_RESIZE_MODE_MIGRATED", "DECODER_MODE_AUTO", "DECODER_MODE_HARDWARE", "DECODER_MODE_SOFTWARE", "DEF_DECODER_MODE", "CHANNEL_LIST_LAYOUT_HORIZONTAL", "CHANNEL_LIST_LAYOUT_VERTICAL", "DEF_CHANNEL_LIST_LAYOUT", "KEY_SOURCE_SWITCH_MODE", "SOURCE_SWITCH_MODE_HYBRID", "SOURCE_SWITCH_MODE_ASK", "SOURCE_SWITCH_MODE_MANUAL", "DEF_SOURCE_SWITCH_MODE", "KEY_VISION_PRO_MODE", "DEF_VISION_PRO_MODE", "KEY_VISION_CUSTOM_TURF", "KEY_VISION_CUSTOM_SHARP", "KEY_VISION_CUSTOM_CLEAN", "KEY_VISION_CUSTOM_HDR", "KEY_VISION_AMBILIGHT", "KEY_VISION_AFR", "KEY_VISION_BOOST_MOTION", "KEY_VISION_BOOST_HDR", "KEY_VISION_BOOST_CRYSTAL_HD", "KEY_VISION_BOOST_QUANTUM_COLOR", "KEY_AUDIO_PRO_MODE", "DEF_AUDIO_PRO_MODE", "KEY_AUDIO_BOOST_DIALOGUE", "KEY_AUDIO_BOOST_NIGHT_GUARD", "KEY_AUDIO_BOOST_SURROUND_3D", "KEY_AUDIO_BOOST_DEEP_BASS", "KEY_AUDIO_CUSTOM_BASS", "KEY_AUDIO_CUSTOM_TREBLE", "KEY_AUDIO_CUSTOM_VOCAL", "KEY_AUDIO_CUSTOM_SURROUND", "KEY_AUDIO_CUSTOM_NIGHT", "LEGACY_KEY_LIVE_SEEK_BACK", "getUserBufferOverrideMs", "ctx", "Landroid/content/Context;", "key", "getMinBufferMs", "getMaxBufferMs", "getPlayBufferMs", "getRebufferMs", "getBackBufferMs", "getDoubleTapMs", "getDecoderMode", "getChannelListLayout", "setChannelListLayout", "", "layout", "isChannelListVertical", "", "isGesturesEnabled", "isMediaInfoEnabled", "getPlaybackSpeed", "setPlaybackSpeed", "speed", "getYouTubeTrailerQuality", "setYouTubeTrailerQuality", "quality", "getResizeMode", "setResizeMode", "mode", "resolveResizeMode", "isTv", "configuredMode", "isPortrait", "orientation", "getLiveOffsetMs", "setLong", "value", "setBoolean", "setString", "getSourceSwitchMode", "setSourceSwitchMode", "getVisionProMode", "setVisionProMode", "modeId", "getVisionCustomSlider", "defaultPct", "setVisionCustomSlider", "pct", "isVisionAmbilightEnabled", "setVisionAmbilightEnabled", "enabled", "isVisionAfrEnabled", "setVisionAfrEnabled", "isVisionBoosterEnabled", "setVisionBoosterEnabled", "getAudioProMode", "setAudioProMode", "isAudioBoosterEnabled", "setAudioBoosterEnabled", "getAudioCustomSlider", "setAudioCustomSlider", "resetToDefaults", "prefs", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlayerSettingsManager {
    public static final int $stable = 0;
    public static final String CHANNEL_LIST_LAYOUT_HORIZONTAL = "horizontal";
    public static final String CHANNEL_LIST_LAYOUT_VERTICAL = "vertical";
    public static final String DECODER_MODE_AUTO = "auto";
    public static final String DECODER_MODE_HARDWARE = "hardware";
    public static final String DECODER_MODE_SOFTWARE = "software";
    public static final String DEF_AUDIO_PRO_MODE = "off";
    public static final long DEF_BACK_BUFFER_MS = 0;
    public static final String DEF_CHANNEL_LIST_LAYOUT = "horizontal";
    public static final String DEF_DECODER_MODE = "auto";
    public static final long DEF_DOUBLE_TAP_MS = 10000;
    public static final long DEF_LIVE_OFFSET_MS = 0;
    public static final long DEF_MAX_BUFFER_MS = 50000;
    public static final long DEF_MIN_BUFFER_MS = 15000;
    public static final float DEF_PLAYBACK_SPEED = 1.0f;
    public static final long DEF_PLAY_BUFFER_MS = 1500;
    public static final long DEF_REBUFFER_MS = 5000;
    public static final int DEF_RESIZE_MODE = -1;
    public static final String DEF_SOURCE_SWITCH_MODE = "hybrid";
    public static final String DEF_VISION_PRO_MODE = "off";
    public static final String DEF_YOUTUBE_TRAILER_QUALITY = "hd720";
    public static final PlayerSettingsManager INSTANCE = new PlayerSettingsManager();
    public static final String KEY_AUDIO_BOOST_DEEP_BASS = "audio_boost_deep_bass";
    public static final String KEY_AUDIO_BOOST_DIALOGUE = "audio_boost_dialogue";
    public static final String KEY_AUDIO_BOOST_NIGHT_GUARD = "audio_boost_night_guard";
    public static final String KEY_AUDIO_BOOST_SURROUND_3D = "audio_boost_surround_3d";
    public static final String KEY_AUDIO_CUSTOM_BASS = "audio_custom_bass";
    public static final String KEY_AUDIO_CUSTOM_NIGHT = "audio_custom_night";
    public static final String KEY_AUDIO_CUSTOM_SURROUND = "audio_custom_surround";
    public static final String KEY_AUDIO_CUSTOM_TREBLE = "audio_custom_treble";
    public static final String KEY_AUDIO_CUSTOM_VOCAL = "audio_custom_vocal";
    public static final String KEY_AUDIO_PRO_MODE = "gunes_audio_pro_mode";
    public static final String KEY_BACK_BUFFER = "back_buffer";
    public static final String KEY_CHANNEL_LIST_LAYOUT = "channel_list_layout";
    public static final String KEY_DECODER_MODE = "decoder_mode";
    public static final String KEY_DOUBLE_TAP = "double_tap_ms";
    public static final String KEY_GESTURES_ENABLED = "gestures_enabled";
    public static final String KEY_LIVE_OFFSET = "live_offset_ms";
    public static final String KEY_MAX_BUFFER = "max_buffer";
    public static final String KEY_MIN_BUFFER = "min_buffer";
    public static final String KEY_PLAYBACK_SPEED = "vod_playback_speed";
    public static final String KEY_PLAY_BUFFER = "play_buffer";
    public static final String KEY_REBUFFER = "rebuffer_ms";
    public static final String KEY_RESIZE_MODE = "player_resize_mode";
    private static final String KEY_RESIZE_MODE_MIGRATED = "resize_mode_migrated_v2";
    public static final String KEY_SHOW_MEDIA_INFO = "show_media_info";
    public static final String KEY_SOURCE_SWITCH_MODE = "stream_source_switch_mode";
    public static final String KEY_VISION_AFR = "vision_afr_enabled";
    public static final String KEY_VISION_AMBILIGHT = "vision_ambilight_enabled";
    public static final String KEY_VISION_BOOST_CRYSTAL_HD = "vision_boost_crystal_hd";
    public static final String KEY_VISION_BOOST_HDR = "vision_boost_hdr_tone";
    public static final String KEY_VISION_BOOST_MOTION = "vision_boost_motion_deblur";
    public static final String KEY_VISION_BOOST_QUANTUM_COLOR = "vision_boost_quantum_color";
    public static final String KEY_VISION_CUSTOM_CLEAN = "vision_custom_clean";
    public static final String KEY_VISION_CUSTOM_HDR = "vision_custom_hdr";
    public static final String KEY_VISION_CUSTOM_SHARP = "vision_custom_sharp";
    public static final String KEY_VISION_CUSTOM_TURF = "vision_custom_turf";
    public static final String KEY_VISION_PRO_MODE = "vision_pro_mode";
    public static final String KEY_YOUTUBE_TRAILER_QUALITY = "youtube_trailer_quality";
    private static final String LEGACY_KEY_LIVE_SEEK_BACK = "live_seek_back_ms";
    private static final String PREFS = "player_buffer_prefs";
    public static final int RESIZE_MODE_AUTO = -1;
    public static final String SOURCE_SWITCH_MODE_ASK = "ask";
    public static final String SOURCE_SWITCH_MODE_HYBRID = "hybrid";
    public static final String SOURCE_SWITCH_MODE_MANUAL = "manual";

    public final int resolveResizeMode(boolean isTv, int configuredMode, boolean isPortrait) {
        if (configuredMode != -1) {
            return configuredMode;
        }
        return (!isTv && isPortrait) ? 0 : 3;
    }

    private PlayerSettingsManager() {
    }

    public final long getUserBufferOverrideMs(Context ctx, String key) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        SharedPreferences sharedPreferencesPrefs = prefs(ctx);
        if (sharedPreferencesPrefs.contains(key)) {
            return RangesKt.coerceAtLeast(sharedPreferencesPrefs.getLong(key, 0L), 0L);
        }
        return 0L;
    }

    public final long getMinBufferMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceAtLeast(prefs(ctx).getLong(KEY_MIN_BUFFER, 15000L), 0L);
    }

    public final long getMaxBufferMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceAtLeast(prefs(ctx).getLong(KEY_MAX_BUFFER, 50000L), 0L);
    }

    public final long getPlayBufferMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceAtLeast(prefs(ctx).getLong(KEY_PLAY_BUFFER, 1500L), 0L);
    }

    public final long getRebufferMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceAtLeast(prefs(ctx).getLong(KEY_REBUFFER, 5000L), 1000L);
    }

    public final long getBackBufferMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceAtLeast(prefs(ctx).getLong(KEY_BACK_BUFFER, 0L), 0L);
    }

    public final long getDoubleTapMs(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return prefs(ctx).getLong(KEY_DOUBLE_TAP, 10000L);
    }

    public final String getDecoderMode(Context ctx) {
        int iHashCode;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = prefs(ctx).getString(KEY_DECODER_MODE, "auto");
        return (string == null || ((iHashCode = string.hashCode()) == 3005871 ? !string.equals("auto") : !(iHashCode == 116909544 ? string.equals(DECODER_MODE_HARDWARE) : iHashCode == 1319330215 && string.equals(DECODER_MODE_SOFTWARE)))) ? "auto" : string;
    }

    public final String getChannelListLayout(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = prefs(ctx).getString(KEY_CHANNEL_LIST_LAYOUT, "horizontal");
        return (Intrinsics.areEqual(string, CHANNEL_LIST_LAYOUT_VERTICAL) || Intrinsics.areEqual(string, "horizontal")) ? string : "horizontal";
    }

    public final void setChannelListLayout(Context ctx, String layout) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(layout, "layout");
        setString(ctx, KEY_CHANNEL_LIST_LAYOUT, layout);
    }

    public final boolean isChannelListVertical(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return Intrinsics.areEqual(getChannelListLayout(ctx), CHANNEL_LIST_LAYOUT_VERTICAL);
    }

    public final boolean isGesturesEnabled(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return prefs(ctx).getBoolean(KEY_GESTURES_ENABLED, true);
    }

    public final boolean isMediaInfoEnabled(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return prefs(ctx).getBoolean(KEY_SHOW_MEDIA_INFO, true);
    }

    public final float getPlaybackSpeed(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return RangesKt.coerceIn(prefs(ctx).getFloat(KEY_PLAYBACK_SPEED, 1.0f), 0.25f, 3.0f);
    }

    public final void setPlaybackSpeed(Context ctx, float speed) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        prefs(ctx).edit().putFloat(KEY_PLAYBACK_SPEED, RangesKt.coerceIn(speed, 0.25f, 3.0f)).apply();
    }

    public final String getYouTubeTrailerQuality(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = prefs(ctx).getString(KEY_YOUTUBE_TRAILER_QUALITY, DEF_YOUTUBE_TRAILER_QUALITY);
        return string == null ? DEF_YOUTUBE_TRAILER_QUALITY : string;
    }

    public final void setYouTubeTrailerQuality(Context ctx, String quality) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(quality, "quality");
        prefs(ctx).edit().putString(KEY_YOUTUBE_TRAILER_QUALITY, quality).apply();
    }

    public final int getResizeMode(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        SharedPreferences sharedPreferencesPrefs = prefs(ctx);
        if (!sharedPreferencesPrefs.getBoolean(KEY_RESIZE_MODE_MIGRATED, false)) {
            sharedPreferencesPrefs.edit().putBoolean(KEY_RESIZE_MODE_MIGRATED, true).remove(KEY_RESIZE_MODE).apply();
            return -1;
        }
        int i = sharedPreferencesPrefs.getInt(KEY_RESIZE_MODE, -1);
        if (i == 0 || i == 3 || i == 4) {
            return i;
        }
        return -1;
    }

    public final void setResizeMode(Context ctx, int mode) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        prefs(ctx).edit().putInt(KEY_RESIZE_MODE, mode).apply();
    }

    public static /* synthetic */ int resolveResizeMode$default(PlayerSettingsManager playerSettingsManager, Context context, int i, int i2, int i3, Object obj) {
        if ((i3 & 2) != 0) {
            i = playerSettingsManager.getResizeMode(context);
        }
        if ((i3 & 4) != 0) {
            i2 = context.getResources().getConfiguration().orientation;
        }
        return playerSettingsManager.resolveResizeMode(context, i, i2);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0021  */
    public final int resolveResizeMode(Context ctx, int configuredMode, int orientation) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        boolean zIsTvDevice = MainActivity.INSTANCE.isTvDevice(ctx);
        boolean z = true;
        if (orientation != 1) {
            if (orientation != 2) {
                DisplayMetrics displayMetrics = ctx.getResources().getDisplayMetrics();
                if (displayMetrics.heightPixels <= displayMetrics.widthPixels) {
                    z = false;
                }
            } else {
                z = false;
            }
        }
        return resolveResizeMode(zIsTvDevice, configuredMode, z);
    }

    public final long getLiveOffsetMs(Context ctx) {
        long j;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        SharedPreferences sharedPreferencesPrefs = prefs(ctx);
        if (sharedPreferencesPrefs.contains(KEY_LIVE_OFFSET)) {
            j = sharedPreferencesPrefs.getLong(KEY_LIVE_OFFSET, 0L);
        } else {
            j = sharedPreferencesPrefs.contains(LEGACY_KEY_LIVE_SEEK_BACK) ? sharedPreferencesPrefs.getLong(LEGACY_KEY_LIVE_SEEK_BACK, 0L) : 0L;
        }
        if (j == 6000) {
            sharedPreferencesPrefs.edit().remove(KEY_LIVE_OFFSET).remove(LEGACY_KEY_LIVE_SEEK_BACK).apply();
            return 0L;
        }
        return RangesKt.coerceAtLeast(j, 0L);
    }

    public final void setLong(Context ctx, String key, long value) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        prefs(ctx).edit().putLong(key, value).apply();
    }

    public final void setBoolean(Context ctx, String key, boolean value) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        prefs(ctx).edit().putBoolean(key, value).apply();
    }

    public final void setString(Context ctx, String key, String value) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(value, "value");
        prefs(ctx).edit().putString(key, value).apply();
    }

    public final String getSourceSwitchMode(Context ctx) {
        int iHashCode;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = prefs(ctx).getString(KEY_SOURCE_SWITCH_MODE, "hybrid");
        return (string == null || ((iHashCode = string.hashCode()) == -1202757124 ? !string.equals("hybrid") : !(iHashCode == -1081415738 ? string.equals(SOURCE_SWITCH_MODE_MANUAL) : iHashCode == 96889 && string.equals(SOURCE_SWITCH_MODE_ASK)))) ? "hybrid" : string;
    }

    public final void setSourceSwitchMode(Context ctx, String mode) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(mode, "mode");
        int iHashCode = mode.hashCode();
        if (iHashCode == -1202757124 ? !mode.equals("hybrid") : !(iHashCode == -1081415738 ? mode.equals(SOURCE_SWITCH_MODE_MANUAL) : !(iHashCode != 96889 || !mode.equals(SOURCE_SWITCH_MODE_ASK)))) {
            mode = "hybrid";
        }
        setString(ctx, KEY_SOURCE_SWITCH_MODE, mode);
    }

    public final String getVisionProMode(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return GunesVisionProEngine.Preset.INSTANCE.fromId(prefs(ctx).getString(KEY_VISION_PRO_MODE, "off")).getId();
    }

    public final void setVisionProMode(Context ctx, String modeId) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(modeId, "modeId");
        setString(ctx, KEY_VISION_PRO_MODE, GunesVisionProEngine.Preset.INSTANCE.fromId(modeId).getId());
    }

    public final int getVisionCustomSlider(Context ctx, String key, int defaultPct) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        return RangesKt.coerceIn(prefs(ctx).getInt(key, defaultPct), 0, 100);
    }

    public final void setVisionCustomSlider(Context ctx, String key, int pct) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        prefs(ctx).edit().putInt(key, RangesKt.coerceIn(pct, 0, 100)).apply();
    }

    public final boolean isVisionAmbilightEnabled(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return prefs(ctx).getBoolean(KEY_VISION_AMBILIGHT, false);
    }

    public final void setVisionAmbilightEnabled(Context ctx, boolean enabled) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        setBoolean(ctx, KEY_VISION_AMBILIGHT, enabled);
    }

    public final boolean isVisionAfrEnabled(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return prefs(ctx).getBoolean(KEY_VISION_AFR, false);
    }

    public final void setVisionAfrEnabled(Context ctx, boolean enabled) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        setBoolean(ctx, KEY_VISION_AFR, enabled);
    }

    public final boolean isVisionBoosterEnabled(Context ctx, String key) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        return prefs(ctx).getBoolean(key, false);
    }

    public final void setVisionBoosterEnabled(Context ctx, String key, boolean enabled) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        setBoolean(ctx, key, enabled);
    }

    public final String getAudioProMode(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return GunesAudioProEngine.Preset.INSTANCE.fromId(prefs(ctx).getString(KEY_AUDIO_PRO_MODE, "off")).getId();
    }

    public final void setAudioProMode(Context ctx, String modeId) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(modeId, "modeId");
        setString(ctx, KEY_AUDIO_PRO_MODE, GunesAudioProEngine.Preset.INSTANCE.fromId(modeId).getId());
    }

    public final boolean isAudioBoosterEnabled(Context ctx, String key) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        return prefs(ctx).getBoolean(key, false);
    }

    public final void setAudioBoosterEnabled(Context ctx, String key, boolean enabled) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        setBoolean(ctx, key, enabled);
    }

    public final int getAudioCustomSlider(Context ctx, String key, int defaultPct) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        return RangesKt.coerceIn(prefs(ctx).getInt(key, defaultPct), 0, 100);
    }

    public final void setAudioCustomSlider(Context ctx, String key, int pct) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(key, "key");
        prefs(ctx).edit().putInt(key, RangesKt.coerceIn(pct, 0, 100)).apply();
    }

    public final void resetToDefaults(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        prefs(ctx).edit().remove(KEY_MIN_BUFFER).remove(KEY_MAX_BUFFER).remove(KEY_PLAY_BUFFER).remove(KEY_REBUFFER).remove(KEY_BACK_BUFFER).remove(KEY_DOUBLE_TAP).remove(KEY_LIVE_OFFSET).remove(KEY_DECODER_MODE).remove(KEY_CHANNEL_LIST_LAYOUT).remove(KEY_GESTURES_ENABLED).remove(KEY_SHOW_MEDIA_INFO).remove(KEY_PLAYBACK_SPEED).remove(KEY_RESIZE_MODE).remove(KEY_SOURCE_SWITCH_MODE).remove(KEY_VISION_PRO_MODE).remove(KEY_VISION_CUSTOM_TURF).remove(KEY_VISION_CUSTOM_SHARP).remove(KEY_VISION_CUSTOM_CLEAN).remove(KEY_VISION_CUSTOM_HDR).remove(KEY_VISION_AMBILIGHT).remove(KEY_VISION_AFR).remove(KEY_VISION_BOOST_MOTION).remove(KEY_VISION_BOOST_HDR).remove(KEY_VISION_BOOST_CRYSTAL_HD).remove(KEY_VISION_BOOST_QUANTUM_COLOR).remove(KEY_AUDIO_PRO_MODE).remove(KEY_AUDIO_BOOST_DIALOGUE).remove(KEY_AUDIO_BOOST_NIGHT_GUARD).remove(KEY_AUDIO_BOOST_SURROUND_3D).remove(KEY_AUDIO_BOOST_DEEP_BASS).remove(KEY_AUDIO_CUSTOM_BASS).remove(KEY_AUDIO_CUSTOM_TREBLE).remove(KEY_AUDIO_CUSTOM_VOCAL).remove(KEY_AUDIO_CUSTOM_SURROUND).remove(KEY_AUDIO_CUSTOM_NIGHT).remove(LEGACY_KEY_LIVE_SEEK_BACK).apply();
    }

    private final SharedPreferences prefs(Context ctx) {
        return ctx.getSharedPreferences(PREFS, 0);
    }
}
