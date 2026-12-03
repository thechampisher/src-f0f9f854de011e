package com.gunes.tv;

import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import androidx.media3.common.Player;
import androidx.media3.common.Tracks;
import androidx.media3.common.VideoSize;
import androidx.media3.exoplayer.rtsp.RtpPayloadFormat;
import com.google.android.gms.cast.HlsSegmentFormat;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.collect.UnmodifiableIterator;
import java.util.Arrays;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.math.MathKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: PlayerMediaInfoHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0012\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0012\u0010\b\u001a\u0004\u0018\u00010\t2\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007J\u0017\u0010\n\u001a\u0004\u0018\u00010\u000b2\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\u0002\u0010\fJ\"\u0010\r\u001a\u0004\u0018\u00010\u000e2\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0012\u001a\u00020\u000bJ\u0018\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0015H\u0002J\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0014\u0010\u001a\u001a\u0004\u0018\u00010\u000e2\b\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0002J\u0012\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001b\u001a\u0004\u0018\u00010\u001cH\u0002J\u0010\u0010\u001f\u001a\u00020\u000e2\u0006\u0010\u001b\u001a\u00020\u001cH\u0002J\u0012\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010!\u001a\u00020\u0015H\u0002J\u0012\u0010\"\u001a\u0004\u0018\u00010\u000e2\u0006\u0010#\u001a\u00020\u0015H\u0002¨\u0006$"}, d2 = {"Lcom/gunes/tv/PlayerMediaInfoHelper;", "", "<init>", "()V", "extractVideoDetails", "Lcom/gunes/tv/MediaVideoDetails;", "player", "Landroidx/media3/common/Player;", "extractAudioDetails", "Lcom/gunes/tv/MediaAudioDetails;", "extractStreamBitrate", "", "(Landroidx/media3/common/Player;)Ljava/lang/Long;", "extractStreamQualityText", "", ImagesContract.URL, "playbackMode", "formatSpeed", "bitrateEstimateBps", "resolveResolutionLabel", "width", "", "height", "resolveFrameRateLabel", "fps", "", "resolveVideoCodecLabel", "format", "Landroidx/media3/common/Format;", "isHdrFormat", "", "resolveAudioCodecLabel", "resolveAudioChannelsLabel", "channelCount", "resolveSampleRateLabel", "sampleRate", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlayerMediaInfoHelper {
    public static final int $stable = 0;
    public static final PlayerMediaInfoHelper INSTANCE = new PlayerMediaInfoHelper();

    private PlayerMediaInfoHelper() {
    }

    public final MediaVideoDetails extractVideoDetails(Player player) {
        int i;
        int i2;
        if (player == null) {
            return null;
        }
        Tracks currentTracks = player.getCurrentTracks();
        Intrinsics.checkNotNullExpressionValue(currentTracks, "getCurrentTracks(...)");
        UnmodifiableIterator<Tracks.Group> it = currentTracks.getGroups().iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        Format trackFormat = null;
        do {
            i = 0;
            if (!it.hasNext()) {
                break;
            }
            Tracks.Group next = it.next();
            if (next.getType() == 2 && next.isSelected()) {
                int i3 = next.length;
                for (int i4 = 0; i4 < i3; i4++) {
                    if (next.isTrackSelected(i4)) {
                        trackFormat = next.getTrackFormat(i4);
                        break;
                    }
                }
            }
        } while (trackFormat == null);
        VideoSize videoSize = player.getVideoSize();
        Intrinsics.checkNotNullExpressionValue(videoSize, "getVideoSize(...)");
        if (trackFormat == null || trackFormat.width <= 0) {
            i2 = videoSize.width > 0 ? videoSize.width : 0;
        } else {
            i2 = trackFormat.width;
        }
        if (trackFormat != null && trackFormat.height > 0) {
            i = trackFormat.height;
        } else if (videoSize.height > 0) {
            i = videoSize.height;
        }
        if (i2 > 0 || i > 0) {
            return new MediaVideoDetails(resolveResolutionLabel(i2, i), resolveFrameRateLabel(trackFormat != null ? trackFormat.frameRate : -1.0f), resolveVideoCodecLabel(trackFormat), isHdrFormat(trackFormat));
        }
        return null;
    }

    public final MediaAudioDetails extractAudioDetails(Player player) {
        String str = null;
        if (player == null) {
            return null;
        }
        Tracks currentTracks = player.getCurrentTracks();
        Intrinsics.checkNotNullExpressionValue(currentTracks, "getCurrentTracks(...)");
        UnmodifiableIterator<Tracks.Group> it = currentTracks.getGroups().iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        Format trackFormat = null;
        while (it.hasNext()) {
            Tracks.Group next = it.next();
            if (next.getType() == 1 && next.isSelected()) {
                int i = next.length;
                for (int i2 = 0; i2 < i; i2++) {
                    if (next.isTrackSelected(i2)) {
                        trackFormat = next.getTrackFormat(i2);
                        break;
                    }
                }
            }
            if (trackFormat != null) {
                break;
            }
        }
        if (trackFormat == null) {
            return null;
        }
        String strResolveAudioCodecLabel = resolveAudioCodecLabel(trackFormat);
        String strResolveAudioChannelsLabel = resolveAudioChannelsLabel(trackFormat.channelCount);
        String strResolveSampleRateLabel = resolveSampleRateLabel(trackFormat.sampleRate);
        String str2 = trackFormat.language;
        if (str2 != null && !StringsKt.isBlank(str2) && !Intrinsics.areEqual(str2, "und")) {
            str = str2;
        }
        return new MediaAudioDetails(strResolveAudioCodecLabel, strResolveAudioChannelsLabel, strResolveSampleRateLabel, str);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0073  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:75:0x00a4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x00a4 A[SYNTHETIC] */
    public final Long extractStreamBitrate(Player player) {
        long j;
        int i;
        long j2;
        int i2;
        if (player == null) {
            return null;
        }
        Tracks currentTracks = player.getCurrentTracks();
        Intrinsics.checkNotNullExpressionValue(currentTracks, "getCurrentTracks(...)");
        UnmodifiableIterator<Tracks.Group> it = currentTracks.getGroups().iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        long j3 = 0;
        long j4 = 0;
        while (it.hasNext()) {
            Tracks.Group next = it.next();
            if (next.isSelected()) {
                int i3 = next.length;
                for (int i4 = 0; i4 < i3; i4++) {
                    if (next.isTrackSelected(i4)) {
                        Format trackFormat = next.getTrackFormat(i4);
                        Intrinsics.checkNotNullExpressionValue(trackFormat, "getTrackFormat(...)");
                        if (next.getType() == 2) {
                            if (trackFormat.bitrate > 0 && trackFormat.bitrate != -1) {
                                i2 = trackFormat.bitrate;
                            } else if (trackFormat.peakBitrate <= 0 || trackFormat.peakBitrate == -1) {
                                if (trackFormat.averageBitrate <= 0 || trackFormat.averageBitrate == -1) {
                                    j2 = 0;
                                } else {
                                    i2 = trackFormat.averageBitrate;
                                }
                                if (j2 > 0) {
                                    j3 = j2;
                                }
                            } else {
                                i2 = trackFormat.peakBitrate;
                            }
                            j2 = i2;
                            if (j2 > 0) {
                                j3 = j2;
                            }
                        } else if (next.getType() == 1) {
                            if (trackFormat.bitrate > 0 && trackFormat.bitrate != -1) {
                                i = trackFormat.bitrate;
                            } else if (trackFormat.averageBitrate <= 0 || trackFormat.averageBitrate == -1) {
                                if (trackFormat.peakBitrate <= 0 || trackFormat.peakBitrate == -1) {
                                    j = 0;
                                } else {
                                    i = trackFormat.peakBitrate;
                                }
                                if (j > 0) {
                                    j4 = j;
                                }
                            } else {
                                i = trackFormat.averageBitrate;
                            }
                            j = i;
                            if (j > 0) {
                                j4 = j;
                            }
                        }
                    }
                }
            }
        }
        long j5 = j4 + j3;
        if (j5 > 0) {
            return Long.valueOf(j5);
        }
        if (j3 > 0) {
            return Long.valueOf(j3);
        }
        return null;
    }

    public final String extractStreamQualityText(Player player, String url, String playbackMode) {
        String str;
        String speed;
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(playbackMode, "playbackMode");
        if (!StringsKt.startsWith(url, "http://", true) && !StringsKt.startsWith(url, "https://", true) && !StringsKt.isBlank(url)) {
            return "📁 Yerel Medya";
        }
        String str2 = url;
        if (StringsKt.contains((CharSequence) str2, (CharSequence) ".m3u8", true)) {
            str = "HLS";
        } else if (StringsKt.contains((CharSequence) str2, (CharSequence) ".mpd", true)) {
            str = "DASH";
        } else if (Intrinsics.areEqual(playbackMode, "live")) {
            str = "Canlı";
        } else {
            str = Intrinsics.areEqual(playbackMode, "vod") ? "VOD" : "Stream";
        }
        Long lExtractStreamBitrate = extractStreamBitrate(player);
        if (lExtractStreamBitrate != null) {
            speed = INSTANCE.formatSpeed(lExtractStreamBitrate.longValue());
        } else {
            speed = null;
        }
        String str3 = speed;
        if (str3 != null && str3.length() != 0) {
            return "📊 Yayın Kalitesi: " + speed + " (" + str + ")";
        }
        return "📊 Yayın Akışı: ".concat(str);
    }

    public final String formatSpeed(long bitrateEstimateBps) {
        if (bitrateEstimateBps <= 0) {
            return null;
        }
        if (bitrateEstimateBps >= 1000000000) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.US, "%.1f Gbps", Arrays.copyOf(new Object[]{Double.valueOf(bitrateEstimateBps / 1.0E9d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        if (bitrateEstimateBps >= 1000000) {
            StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
            String str2 = String.format(Locale.US, "%.1f Mbps", Arrays.copyOf(new Object[]{Double.valueOf(bitrateEstimateBps / 1000000.0d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
            return str2;
        }
        if (bitrateEstimateBps >= 1000) {
            StringCompanionObject stringCompanionObject3 = StringCompanionObject.INSTANCE;
            String str3 = String.format(Locale.US, "%.0f kbps", Arrays.copyOf(new Object[]{Double.valueOf(bitrateEstimateBps / 1000.0d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str3, "format(...)");
            return str3;
        }
        return bitrateEstimateBps + " bps";
    }

    private final String resolveResolutionLabel(int width, int height) {
        if (height >= 2160 || width >= 3840) {
            return "4K UHD";
        }
        if (height >= 1440 || width >= 2560) {
            return "2K QHD";
        }
        if (height >= 1080 || width >= 1920) {
            return "1080p FHD";
        }
        if (height >= 720 || width >= 1280) {
            return "720p HD";
        }
        if (height >= 576) {
            return "576p SD";
        }
        if (height >= 480) {
            return "480p SD";
        }
        if (height > 0) {
            return height + "p";
        }
        if (width > 0) {
            return width + "w";
        }
        return "HD";
    }

    private final String resolveFrameRateLabel(float fps) {
        if (fps <= 0.0f || fps == -1.0f) {
            return null;
        }
        return MathKt.roundToInt(fps) + " FPS";
    }

    private final String resolveVideoCodecLabel(Format format) {
        String strSubstringAfterLast$default;
        if (format == null) {
            return null;
        }
        String str = format.sampleMimeType;
        if (str == null && (str = format.containerMimeType) == null) {
            str = "";
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = format.codecs;
        String str3 = str2 != null ? str2 : "";
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = str3.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String str4 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "hevc", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "h265", false, 2, (Object) null)) {
            return "HEVC (H.265)";
        }
        String str5 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "hvc", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "hev", false, 2, (Object) null)) {
            return "HEVC (H.265)";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "avc", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "h264", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "avc", false, 2, (Object) null)) {
            return "AVC (H.264)";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "vp9", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "vp09", false, 2, (Object) null)) {
            return RtpPayloadFormat.RTP_MEDIA_VP9;
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "vp8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "vp08", false, 2, (Object) null)) {
            return RtpPayloadFormat.RTP_MEDIA_VP8;
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "av01", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "av01", false, 2, (Object) null)) {
            return "AV1";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "mpeg2", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) "mp2v", false, 2, (Object) null)) {
            return "MPEG-2";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "mp4v", false, 2, (Object) null)) {
            return "MPEG-4";
        }
        if (format.codecs != null) {
            return format.codecs;
        }
        String str6 = format.sampleMimeType;
        if (str6 == null || (strSubstringAfterLast$default = StringsKt.substringAfterLast$default(str6, '/', (String) null, 2, (Object) null)) == null) {
            return null;
        }
        Locale ROOT3 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
        String upperCase = strSubstringAfterLast$default.toUpperCase(ROOT3);
        Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        return upperCase;
    }

    private final boolean isHdrFormat(Format format) {
        ColorInfo colorInfo;
        if (format == null || (colorInfo = format.colorInfo) == null) {
            return false;
        }
        int i = colorInfo.colorTransfer;
        return i == 6 || i == 7 || colorInfo.colorSpace == 6;
    }

    private final String resolveAudioCodecLabel(Format format) {
        String strSubstringAfterLast$default;
        String str = format.sampleMimeType;
        if (str == null && (str = format.containerMimeType) == null) {
            str = "";
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = format.codecs;
        String str3 = str2 != null ? str2 : "";
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = str3.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String str4 = lowerCase;
        String upperCase = null;
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "eac3", false, 2, (Object) null)) {
            return "Dolby Digital+ (E-AC3)";
        }
        String str5 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str5, (CharSequence) "ec-3", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) HlsSegmentFormat.E_AC3, false, 2, (Object) null)) {
            return "Dolby Digital+ (E-AC3)";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) HlsSegmentFormat.AC3, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str5, (CharSequence) "ac-3", false, 2, (Object) null)) {
            return "Dolby Digital (AC-3)";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "ac4", false, 2, (Object) null)) {
            return "Dolby AC-4";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "dts", false, 2, (Object) null)) {
            return "DTS";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "opus", false, 2, (Object) null)) {
            return "Opus";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "flac", false, 2, (Object) null)) {
            return "FLAC";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "mp4a", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) HlsSegmentFormat.AAC, false, 2, (Object) null)) {
            return "AAC";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "mpeg", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str4, (CharSequence) HlsSegmentFormat.MP3, false, 2, (Object) null)) {
            return "MP3";
        }
        if (StringsKt.contains$default((CharSequence) str4, (CharSequence) "vorbis", false, 2, (Object) null)) {
            return "Vorbis";
        }
        String str6 = format.codecs;
        if (str6 != null) {
            return str6;
        }
        String str7 = format.sampleMimeType;
        if (str7 != null && (strSubstringAfterLast$default = StringsKt.substringAfterLast$default(str7, '/', (String) null, 2, (Object) null)) != null) {
            Locale ROOT3 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT3, "ROOT");
            upperCase = strSubstringAfterLast$default.toUpperCase(ROOT3);
            Intrinsics.checkNotNullExpressionValue(upperCase, "toUpperCase(...)");
        }
        return upperCase == null ? "Audio" : upperCase;
    }

    private final String resolveAudioChannelsLabel(int channelCount) {
        if (channelCount == 1) {
            return "Mono (1.0)";
        }
        if (channelCount == 2) {
            return "Stereo (2.0)";
        }
        if (channelCount == 6) {
            return "5.1 Surround";
        }
        if (channelCount == 8) {
            return "7.1 Surround";
        }
        if (3 <= channelCount && channelCount < 6) {
            return channelCount + ".0 Kanal";
        }
        if (channelCount <= 0) {
            return null;
        }
        return channelCount + " Kanal";
    }

    private final String resolveSampleRateLabel(int sampleRate) {
        if (sampleRate <= 0 || sampleRate == -1) {
            return null;
        }
        if (sampleRate % 1000 == 0) {
            return (sampleRate / 1000) + " kHz";
        }
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format(Locale.US, "%.1f kHz", Arrays.copyOf(new Object[]{Double.valueOf(((double) sampleRate) / 1000.0d)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }
}
