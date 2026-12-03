package org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.playlist;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Queue;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.mozilla.thirdparty.com.google.android.exoplayer2.C;
import org.mozilla.thirdparty.com.google.android.exoplayer2.Format;
import org.mozilla.thirdparty.com.google.android.exoplayer2.ParserException;
import org.mozilla.thirdparty.com.google.android.exoplayer2.drm.DrmInitData;
import org.mozilla.thirdparty.com.google.android.exoplayer2.extractor.mp4.PsshAtomUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.metadata.Metadata;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.UnrecognizedInputFormatException;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.HlsTrackMetadataEntry;
import org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.ParsingLoadable;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Assertions;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.MimeTypes;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.UriUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Util;

/* JADX INFO: loaded from: classes8.dex */
public final class HlsPlaylistParser implements ParsingLoadable.Parser<HlsPlaylist> {
    private static final String ATTR_CLOSED_CAPTIONS_NONE = "CLOSED-CAPTIONS=NONE";
    private static final String BOOLEAN_FALSE = "NO";
    private static final String BOOLEAN_TRUE = "YES";
    private static final String KEYFORMAT_IDENTITY = "identity";
    private static final String KEYFORMAT_PLAYREADY = "com.microsoft.playready";
    private static final String KEYFORMAT_WIDEVINE_PSSH_BINARY = "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed";
    private static final String KEYFORMAT_WIDEVINE_PSSH_JSON = "com.widevine";
    private static final String METHOD_AES_128 = "AES-128";
    private static final String METHOD_NONE = "NONE";
    private static final String METHOD_SAMPLE_AES = "SAMPLE-AES";
    private static final String METHOD_SAMPLE_AES_CENC = "SAMPLE-AES-CENC";
    private static final String METHOD_SAMPLE_AES_CTR = "SAMPLE-AES-CTR";
    private static final String PLAYLIST_HEADER = "#EXTM3U";
    private static final String TAG_BYTERANGE = "#EXT-X-BYTERANGE";
    private static final String TAG_DEFINE = "#EXT-X-DEFINE";
    private static final String TAG_DISCONTINUITY = "#EXT-X-DISCONTINUITY";
    private static final String TAG_DISCONTINUITY_SEQUENCE = "#EXT-X-DISCONTINUITY-SEQUENCE";
    private static final String TAG_ENDLIST = "#EXT-X-ENDLIST";
    private static final String TAG_GAP = "#EXT-X-GAP";
    private static final String TAG_INDEPENDENT_SEGMENTS = "#EXT-X-INDEPENDENT-SEGMENTS";
    private static final String TAG_INIT_SEGMENT = "#EXT-X-MAP";
    private static final String TAG_KEY = "#EXT-X-KEY";
    private static final String TAG_MEDIA = "#EXT-X-MEDIA";
    private static final String TAG_MEDIA_DURATION = "#EXTINF";
    private static final String TAG_MEDIA_SEQUENCE = "#EXT-X-MEDIA-SEQUENCE";
    private static final String TAG_PLAYLIST_TYPE = "#EXT-X-PLAYLIST-TYPE";
    private static final String TAG_PREFIX = "#EXT";
    private static final String TAG_PROGRAM_DATE_TIME = "#EXT-X-PROGRAM-DATE-TIME";
    private static final String TAG_SESSION_KEY = "#EXT-X-SESSION-KEY";
    private static final String TAG_START = "#EXT-X-START";
    private static final String TAG_STREAM_INF = "#EXT-X-STREAM-INF";
    private static final String TAG_TARGET_DURATION = "#EXT-X-TARGETDURATION";
    private static final String TAG_VERSION = "#EXT-X-VERSION";
    private static final String TYPE_AUDIO = "AUDIO";
    private static final String TYPE_CLOSED_CAPTIONS = "CLOSED-CAPTIONS";
    private static final String TYPE_SUBTITLES = "SUBTITLES";
    private static final String TYPE_VIDEO = "VIDEO";
    private final HlsMasterPlaylist masterPlaylist;
    private static final Pattern REGEX_AVERAGE_BANDWIDTH = Pattern.compile("AVERAGE-BANDWIDTH=(\\d+)\\b");
    private static final Pattern REGEX_VIDEO = Pattern.compile("VIDEO=\"(.+?)\"");
    private static final Pattern REGEX_AUDIO = Pattern.compile("AUDIO=\"(.+?)\"");
    private static final Pattern REGEX_SUBTITLES = Pattern.compile("SUBTITLES=\"(.+?)\"");
    private static final Pattern REGEX_CLOSED_CAPTIONS = Pattern.compile("CLOSED-CAPTIONS=\"(.+?)\"");
    private static final Pattern REGEX_BANDWIDTH = Pattern.compile("[^-]BANDWIDTH=(\\d+)\\b");
    private static final Pattern REGEX_CHANNELS = Pattern.compile("CHANNELS=\"(.+?)\"");
    private static final Pattern REGEX_CODECS = Pattern.compile("CODECS=\"(.+?)\"");
    private static final Pattern REGEX_RESOLUTION = Pattern.compile("RESOLUTION=(\\d+x\\d+)");
    private static final Pattern REGEX_FRAME_RATE = Pattern.compile("FRAME-RATE=([\\d\\.]+)\\b");
    private static final Pattern REGEX_TARGET_DURATION = Pattern.compile("#EXT-X-TARGETDURATION:(\\d+)\\b");
    private static final Pattern REGEX_VERSION = Pattern.compile("#EXT-X-VERSION:(\\d+)\\b");
    private static final Pattern REGEX_PLAYLIST_TYPE = Pattern.compile("#EXT-X-PLAYLIST-TYPE:(.+)\\b");
    private static final Pattern REGEX_MEDIA_SEQUENCE = Pattern.compile("#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b");
    private static final Pattern REGEX_MEDIA_DURATION = Pattern.compile("#EXTINF:([\\d\\.]+)\\b");
    private static final Pattern REGEX_MEDIA_TITLE = Pattern.compile("#EXTINF:[\\d\\.]+\\b,(.+)");
    private static final Pattern REGEX_TIME_OFFSET = Pattern.compile("TIME-OFFSET=(-?[\\d\\.]+)\\b");
    private static final Pattern REGEX_BYTERANGE = Pattern.compile("#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b");
    private static final Pattern REGEX_ATTR_BYTERANGE = Pattern.compile("BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\"");
    private static final Pattern REGEX_METHOD = Pattern.compile("METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)");
    private static final Pattern REGEX_KEYFORMAT = Pattern.compile("KEYFORMAT=\"(.+?)\"");
    private static final Pattern REGEX_KEYFORMATVERSIONS = Pattern.compile("KEYFORMATVERSIONS=\"(.+?)\"");
    private static final Pattern REGEX_URI = Pattern.compile("URI=\"(.+?)\"");
    private static final Pattern REGEX_IV = Pattern.compile("IV=([^,.*]+)");
    private static final Pattern REGEX_TYPE = Pattern.compile("TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)");
    private static final Pattern REGEX_LANGUAGE = Pattern.compile("LANGUAGE=\"(.+?)\"");
    private static final Pattern REGEX_NAME = Pattern.compile("NAME=\"(.+?)\"");
    private static final Pattern REGEX_GROUP_ID = Pattern.compile("GROUP-ID=\"(.+?)\"");
    private static final Pattern REGEX_CHARACTERISTICS = Pattern.compile("CHARACTERISTICS=\"(.+?)\"");
    private static final Pattern REGEX_INSTREAM_ID = Pattern.compile("INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\"");
    private static final Pattern REGEX_AUTOSELECT = compileBooleanAttrPattern("AUTOSELECT");
    private static final Pattern REGEX_DEFAULT = compileBooleanAttrPattern("DEFAULT");
    private static final Pattern REGEX_FORCED = compileBooleanAttrPattern("FORCED");
    private static final Pattern REGEX_VALUE = Pattern.compile("VALUE=\"(.+?)\"");
    private static final Pattern REGEX_IMPORT = Pattern.compile("IMPORT=\"(.+?)\"");
    private static final Pattern REGEX_VARIABLE_REFERENCE = Pattern.compile("\\{\\$([a-zA-Z0-9\\-_]+)\\}");

    public HlsPlaylistParser() {
        this(HlsMasterPlaylist.EMPTY);
    }

    public HlsPlaylistParser(HlsMasterPlaylist hlsMasterPlaylist) {
        this.masterPlaylist = hlsMasterPlaylist;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.upstream.ParsingLoadable.Parser
    public HlsPlaylist parse(Uri uri, InputStream inputStream) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        ArrayDeque arrayDeque = new ArrayDeque();
        try {
            if (!checkPlaylistHeader(bufferedReader)) {
                throw new UnrecognizedInputFormatException("Input does not start with the #EXTM3U header.", uri);
            }
            while (true) {
                String line = bufferedReader.readLine();
                if (line != null) {
                    String strTrim = line.trim();
                    if (!strTrim.isEmpty()) {
                        if (strTrim.startsWith(TAG_STREAM_INF)) {
                            arrayDeque.add(strTrim);
                            HlsMasterPlaylist masterPlaylist = parseMasterPlaylist(new LineIterator(arrayDeque, bufferedReader), uri.toString());
                            Util.closeQuietly(bufferedReader);
                            return masterPlaylist;
                        }
                        if (!strTrim.startsWith(TAG_TARGET_DURATION) && !strTrim.startsWith(TAG_MEDIA_SEQUENCE) && !strTrim.startsWith(TAG_MEDIA_DURATION) && !strTrim.startsWith(TAG_KEY) && !strTrim.startsWith(TAG_BYTERANGE) && !strTrim.equals(TAG_DISCONTINUITY) && !strTrim.equals(TAG_DISCONTINUITY_SEQUENCE) && !strTrim.equals(TAG_ENDLIST)) {
                            arrayDeque.add(strTrim);
                        }
                        arrayDeque.add(strTrim);
                        HlsMediaPlaylist mediaPlaylist = parseMediaPlaylist(this.masterPlaylist, new LineIterator(arrayDeque, bufferedReader), uri.toString());
                        Util.closeQuietly(bufferedReader);
                        return mediaPlaylist;
                    }
                } else {
                    Util.closeQuietly(bufferedReader);
                    throw new ParserException("Failed to parse the playlist, could not identify any tags.");
                }
            }
        } catch (Throwable th) {
            Util.closeQuietly(bufferedReader);
            throw th;
        }
    }

    private static boolean checkPlaylistHeader(BufferedReader bufferedReader) throws IOException {
        int i = bufferedReader.read();
        if (i == 239) {
            if (bufferedReader.read() != 187 || bufferedReader.read() != 191) {
                return false;
            }
            i = bufferedReader.read();
        }
        int iSkipIgnorableWhitespace = skipIgnorableWhitespace(bufferedReader, true, i);
        for (int i2 = 0; i2 < 7; i2++) {
            if (iSkipIgnorableWhitespace != PLAYLIST_HEADER.charAt(i2)) {
                return false;
            }
            iSkipIgnorableWhitespace = bufferedReader.read();
        }
        return Util.isLinebreak(skipIgnorableWhitespace(bufferedReader, false, iSkipIgnorableWhitespace));
    }

    private static int skipIgnorableWhitespace(BufferedReader bufferedReader, boolean z, int i) throws IOException {
        while (i != -1 && Character.isWhitespace(i) && (z || !Util.isLinebreak(i))) {
            i = bufferedReader.read();
        }
        return i;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:70:0x0280  */
    private static HlsMasterPlaylist parseMasterPlaylist(LineIterator lineIterator, String str) throws IOException {
        boolean z;
        String mediaMimeType;
        String str2;
        int i;
        String str3;
        String str4;
        int i2;
        int i3;
        String str5;
        int i4;
        float f;
        ArrayList arrayList;
        int i5;
        int i6;
        String str6 = str;
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        ArrayList arrayList5 = new ArrayList();
        ArrayList arrayList6 = new ArrayList();
        ArrayList arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList();
        ArrayList arrayList9 = new ArrayList();
        boolean zContains = false;
        boolean z2 = false;
        while (lineIterator.hasNext()) {
            String next = lineIterator.next();
            if (next.startsWith(TAG_PREFIX)) {
                arrayList9.add(next);
            }
            if (next.startsWith(TAG_DEFINE)) {
                map2.put(parseStringAttr(next, REGEX_NAME, map2), parseStringAttr(next, REGEX_VALUE, map2));
            } else if (next.equals(TAG_INDEPENDENT_SEGMENTS)) {
                z2 = true;
            } else if (next.startsWith(TAG_MEDIA)) {
                arrayList7.add(next);
            } else {
                if (next.startsWith(TAG_SESSION_KEY)) {
                    DrmInitData.SchemeData drmSchemeData = parseDrmSchemeData(next, parseOptionalStringAttr(next, REGEX_KEYFORMAT, KEYFORMAT_IDENTITY, map2), map2);
                    if (drmSchemeData != null) {
                        arrayList = arrayList6;
                        arrayList8.add(new DrmInitData(parseEncryptionScheme(parseStringAttr(next, REGEX_METHOD, map2)), drmSchemeData));
                    }
                } else {
                    arrayList = arrayList6;
                    if (next.startsWith(TAG_STREAM_INF)) {
                        zContains |= next.contains(ATTR_CLOSED_CAPTIONS_NONE);
                        int intAttr = parseIntAttr(next, REGEX_BANDWIDTH);
                        int i7 = -1;
                        parseOptionalIntAttr(next, REGEX_AVERAGE_BANDWIDTH, -1);
                        String optionalStringAttr = parseOptionalStringAttr(next, REGEX_CODECS, map2);
                        String optionalStringAttr2 = parseOptionalStringAttr(next, REGEX_RESOLUTION, map2);
                        if (optionalStringAttr2 != null) {
                            String[] strArrSplit = optionalStringAttr2.split("x");
                            int i8 = Integer.parseInt(strArrSplit[0]);
                            int i9 = Integer.parseInt(strArrSplit[1]);
                            if (i8 <= 0 || i9 <= 0) {
                                i9 = -1;
                            } else {
                                i7 = i8;
                            }
                            i6 = i9;
                            i5 = i7;
                        } else {
                            i5 = -1;
                            i6 = -1;
                        }
                        String optionalStringAttr3 = parseOptionalStringAttr(next, REGEX_FRAME_RATE, map2);
                        float f2 = optionalStringAttr3 != null ? Float.parseFloat(optionalStringAttr3) : -1.0f;
                        String optionalStringAttr4 = parseOptionalStringAttr(next, REGEX_VIDEO, map2);
                        String optionalStringAttr5 = parseOptionalStringAttr(next, REGEX_AUDIO, map2);
                        String optionalStringAttr6 = parseOptionalStringAttr(next, REGEX_SUBTITLES, map2);
                        String optionalStringAttr7 = parseOptionalStringAttr(next, REGEX_CLOSED_CAPTIONS, map2);
                        if (!lineIterator.hasNext()) {
                            throw new ParserException("#EXT-X-STREAM-INF tag must be followed by another line");
                        }
                        Uri uriResolveToUri = UriUtil.resolveToUri(str6, replaceVariableReferences(lineIterator.next(), map2));
                        arrayList2.add(new HlsMasterPlaylist.Variant(uriResolveToUri, Format.createVideoContainerFormat(Integer.toString(arrayList2.size()), null, "application/x-mpegURL", null, optionalStringAttr, null, intAttr, i5, i6, f2, null, 0, 0), optionalStringAttr4, optionalStringAttr5, optionalStringAttr6, optionalStringAttr7));
                        ArrayList arrayList10 = (ArrayList) map.get(uriResolveToUri);
                        if (arrayList10 == null) {
                            arrayList10 = new ArrayList();
                            map.put(uriResolveToUri, arrayList10);
                        }
                        arrayList10.add(new HlsTrackMetadataEntry.VariantInfo(intAttr, optionalStringAttr4, optionalStringAttr5, optionalStringAttr6, optionalStringAttr7));
                    }
                    arrayList9 = arrayList9;
                    arrayList6 = arrayList;
                }
                arrayList9 = arrayList9;
                arrayList6 = arrayList;
            }
            arrayList = arrayList6;
            arrayList9 = arrayList9;
            arrayList6 = arrayList;
        }
        ArrayList arrayList11 = arrayList6;
        ArrayList arrayList12 = arrayList9;
        ArrayList arrayList13 = new ArrayList();
        HashSet hashSet = new HashSet();
        int i10 = 0;
        while (true) {
            z = zContains;
            if (i10 >= arrayList2.size()) {
                break;
            }
            HlsMasterPlaylist.Variant variant = (HlsMasterPlaylist.Variant) arrayList2.get(i10);
            if (hashSet.add(variant.url)) {
                Assertions.checkState(variant.format.metadata == null);
                arrayList13.add(variant.copyWithFormat(variant.format.copyWithMetadata(new Metadata(new HlsTrackMetadataEntry(null, null, (List) Assertions.checkNotNull((ArrayList) map.get(variant.url)))))));
            }
            i10++;
            zContains = z;
            hashSet = hashSet;
            map = map;
            arrayList8 = arrayList8;
        }
        ArrayList arrayList14 = arrayList8;
        Format format = null;
        List arrayList15 = null;
        int i11 = 0;
        while (i11 < arrayList7.size()) {
            String str7 = (String) arrayList7.get(i11);
            String stringAttr = parseStringAttr(str7, REGEX_GROUP_ID, map2);
            String stringAttr2 = parseStringAttr(str7, REGEX_NAME, map2);
            ArrayList arrayList16 = arrayList7;
            String optionalStringAttr8 = parseOptionalStringAttr(str7, REGEX_URI, map2);
            Uri uriResolveToUri2 = optionalStringAttr8 == null ? null : UriUtil.resolveToUri(str6, optionalStringAttr8);
            String optionalStringAttr9 = parseOptionalStringAttr(str7, REGEX_LANGUAGE, map2);
            int selectionFlags = parseSelectionFlags(str7);
            int roleFlags = parseRoleFlags(str7, map2);
            StringBuilder sb = new StringBuilder();
            sb.append(stringAttr);
            ArrayList arrayList17 = arrayList13;
            sb.append(":");
            sb.append(stringAttr2);
            String string = sb.toString();
            int i12 = i11;
            Format format2 = format;
            Metadata metadata = new Metadata(new HlsTrackMetadataEntry(stringAttr, stringAttr2, Collections.EMPTY_LIST));
            String stringAttr3 = parseStringAttr(str7, REGEX_TYPE, map2);
            stringAttr3.hashCode();
            switch (stringAttr3) {
                case "SUBTITLES":
                    HlsMasterPlaylist.Variant variantWithSubtitleGroup = getVariantWithSubtitleGroup(arrayList2, stringAttr);
                    if (variantWithSubtitleGroup != null) {
                        String codecsOfType = Util.getCodecsOfType(variantWithSubtitleGroup.format.codecs, 3);
                        mediaMimeType = MimeTypes.getMediaMimeType(codecsOfType);
                        str2 = codecsOfType;
                    } else {
                        mediaMimeType = null;
                        str2 = null;
                    }
                    if (mediaMimeType == null) {
                        mediaMimeType = "text/vtt";
                    }
                    arrayList5.add(new HlsMasterPlaylist.Rendition(uriResolveToUri2, Format.createTextContainerFormat(string, stringAttr2, "application/x-mpegURL", mediaMimeType, str2, -1, selectionFlags, roleFlags, optionalStringAttr9).copyWithMetadata(metadata), stringAttr, stringAttr2));
                    format = format2;
                    break;
                case "CLOSED-CAPTIONS":
                    String stringAttr4 = parseStringAttr(str7, REGEX_INSTREAM_ID, map2);
                    if (stringAttr4.startsWith("CC")) {
                        i = Integer.parseInt(stringAttr4.substring(2));
                        str3 = "application/cea-608";
                    } else {
                        i = Integer.parseInt(stringAttr4.substring(7));
                        str3 = "application/cea-708";
                    }
                    int i13 = i;
                    String str8 = str3;
                    if (arrayList15 == null) {
                        arrayList15 = new ArrayList();
                    }
                    arrayList15.add(Format.createTextContainerFormat(string, stringAttr2, null, str8, null, -1, selectionFlags, roleFlags, optionalStringAttr9, i13));
                    format = format2;
                    break;
                case "AUDIO":
                    HlsMasterPlaylist.Variant variantWithAudioGroup = getVariantWithAudioGroup(arrayList2, stringAttr);
                    String codecsOfType2 = variantWithAudioGroup != null ? Util.getCodecsOfType(variantWithAudioGroup.format.codecs, 1) : null;
                    String mediaMimeType2 = codecsOfType2 != null ? MimeTypes.getMediaMimeType(codecsOfType2) : null;
                    String optionalStringAttr10 = parseOptionalStringAttr(str7, REGEX_CHANNELS, map2);
                    if (optionalStringAttr10 != null) {
                        i2 = Integer.parseInt(Util.splitAtFirst(optionalStringAttr10, "/")[0]);
                        if ("audio/eac3".equals(mediaMimeType2) && optionalStringAttr10.endsWith("/JOC")) {
                            mediaMimeType2 = "audio/eac3-joc";
                        }
                        str4 = mediaMimeType2;
                    } else {
                        str4 = mediaMimeType2;
                        i2 = -1;
                    }
                    Format formatCreateAudioContainerFormat = Format.createAudioContainerFormat(string, stringAttr2, "application/x-mpegURL", str4, codecsOfType2, null, -1, i2, -1, null, selectionFlags, roleFlags, optionalStringAttr9);
                    if (uriResolveToUri2 != null) {
                        arrayList4.add(new HlsMasterPlaylist.Rendition(uriResolveToUri2, formatCreateAudioContainerFormat.copyWithMetadata(metadata), stringAttr, stringAttr2));
                        format = format2;
                        break;
                    } else {
                        format = formatCreateAudioContainerFormat;
                        break;
                    }
                    break;
                case "VIDEO":
                    HlsMasterPlaylist.Variant variantWithVideoGroup = getVariantWithVideoGroup(arrayList2, stringAttr);
                    if (variantWithVideoGroup != null) {
                        Format format3 = variantWithVideoGroup.format;
                        String codecsOfType3 = Util.getCodecsOfType(format3.codecs, 2);
                        i3 = format3.width;
                        int i14 = format3.height;
                        f = format3.frameRate;
                        str5 = codecsOfType3;
                        i4 = i14;
                    } else {
                        i3 = -1;
                        str5 = null;
                        i4 = -1;
                        f = -1.0f;
                    }
                    Format formatCopyWithMetadata = Format.createVideoContainerFormat(string, stringAttr2, "application/x-mpegURL", str5 != null ? MimeTypes.getMediaMimeType(str5) : null, str5, null, -1, i3, i4, f, null, selectionFlags, roleFlags).copyWithMetadata(metadata);
                    if (uriResolveToUri2 != null) {
                        arrayList3.add(new HlsMasterPlaylist.Rendition(uriResolveToUri2, formatCopyWithMetadata, stringAttr, stringAttr2));
                    }
                    format = format2;
                    break;
                default:
                    format = format2;
                    break;
            }
            i11 = i12 + 1;
            str6 = str;
            arrayList7 = arrayList16;
            arrayList13 = arrayList17;
        }
        ArrayList arrayList18 = arrayList13;
        Format format4 = format;
        if (z) {
            arrayList15 = Collections.EMPTY_LIST;
        }
        return new HlsMasterPlaylist(str, arrayList12, arrayList18, arrayList3, arrayList4, arrayList5, arrayList11, format4, arrayList15, z2, map2, arrayList14);
    }

    private static HlsMasterPlaylist.Variant getVariantWithAudioGroup(ArrayList<HlsMasterPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMasterPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.audioGroupId)) {
                return variant;
            }
        }
        return null;
    }

    private static HlsMasterPlaylist.Variant getVariantWithVideoGroup(ArrayList<HlsMasterPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMasterPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.videoGroupId)) {
                return variant;
            }
        }
        return null;
    }

    private static HlsMasterPlaylist.Variant getVariantWithSubtitleGroup(ArrayList<HlsMasterPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMasterPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.subtitleGroupId)) {
                return variant;
            }
        }
        return null;
    }

    private static HlsMediaPlaylist parseMediaPlaylist(HlsMasterPlaylist hlsMasterPlaylist, LineIterator lineIterator, String str) throws IOException {
        String next;
        int i;
        ArrayList arrayList;
        String str2;
        String hexString;
        HlsMasterPlaylist hlsMasterPlaylist2 = hlsMasterPlaylist;
        boolean z = hlsMasterPlaylist2.hasIndependentSegments;
        HashMap map = new HashMap();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        TreeMap treeMap = new TreeMap();
        long doubleAttr = -9223372036854775807L;
        long jMsToUs = 0;
        String optionalStringAttr = "";
        boolean z2 = z;
        long intAttr = -9223372036854775807L;
        long j = 0;
        long j2 = 0;
        long j3 = 0;
        long longAttr = 0;
        long j4 = 0;
        long j5 = -1;
        int i2 = 0;
        String encryptionScheme = null;
        boolean z3 = false;
        int intAttr2 = 1;
        boolean z4 = false;
        int i3 = 0;
        DrmInitData drmInitData = null;
        HlsMediaPlaylist.Segment segment = null;
        String stringAttr = null;
        String str3 = null;
        int i4 = 0;
        DrmInitData drmInitData2 = null;
        while (true) {
            boolean z5 = false;
            while (true) {
                if (lineIterator.hasNext()) {
                    next = lineIterator.next();
                    if (next.startsWith(TAG_PREFIX)) {
                        arrayList3.add(next);
                    }
                    if (next.startsWith(TAG_PLAYLIST_TYPE)) {
                        String stringAttr2 = parseStringAttr(next, REGEX_PLAYLIST_TYPE, map);
                        if ("VOD".equals(stringAttr2)) {
                            i2 = 1;
                        } else if ("EVENT".equals(stringAttr2)) {
                            i2 = 2;
                        }
                    } else if (next.startsWith(TAG_START)) {
                        doubleAttr = (long) (parseDoubleAttr(next, REGEX_TIME_OFFSET) * 1000000.0d);
                    } else {
                        i = i2;
                        if (next.startsWith(TAG_INIT_SEGMENT)) {
                            String stringAttr3 = parseStringAttr(next, REGEX_URI, map);
                            arrayList = arrayList3;
                            String optionalStringAttr2 = parseOptionalStringAttr(next, REGEX_ATTR_BYTERANGE, map);
                            if (optionalStringAttr2 != null) {
                                String[] strArrSplit = optionalStringAttr2.split("@");
                                j5 = Long.parseLong(strArrSplit[0]);
                                if (strArrSplit.length > 1) {
                                    j2 = Long.parseLong(strArrSplit[1]);
                                }
                            }
                            long j6 = j2;
                            long j7 = j5;
                            if (stringAttr != null && str3 == null) {
                                throw new ParserException("The encryption IV attribute must be present when an initialization segment is encrypted with METHOD=AES-128.");
                            }
                            segment = new HlsMediaPlaylist.Segment(stringAttr3, j6, j7, stringAttr, str3);
                            j2 = 0;
                            j5 = -1;
                        } else {
                            arrayList = arrayList3;
                            String str4 = str3;
                            if (next.startsWith(TAG_TARGET_DURATION)) {
                                str2 = str4;
                                intAttr = 1000000 * ((long) parseIntAttr(next, REGEX_TARGET_DURATION));
                            } else {
                                str2 = str4;
                                if (next.startsWith(TAG_MEDIA_SEQUENCE)) {
                                    longAttr = parseLongAttr(next, REGEX_MEDIA_SEQUENCE);
                                    str3 = str2;
                                    j = longAttr;
                                } else if (next.startsWith(TAG_VERSION)) {
                                    intAttr2 = parseIntAttr(next, REGEX_VERSION);
                                } else {
                                    if (next.startsWith(TAG_DEFINE)) {
                                        String optionalStringAttr3 = parseOptionalStringAttr(next, REGEX_IMPORT, map);
                                        if (optionalStringAttr3 != null) {
                                            String str5 = hlsMasterPlaylist2.variableDefinitions.get(optionalStringAttr3);
                                            if (str5 != null) {
                                                map.put(optionalStringAttr3, str5);
                                            }
                                        } else {
                                            map.put(parseStringAttr(next, REGEX_NAME, map), parseStringAttr(next, REGEX_VALUE, map));
                                        }
                                    } else if (next.startsWith(TAG_MEDIA_DURATION)) {
                                        long doubleAttr2 = (long) (parseDoubleAttr(next, REGEX_MEDIA_DURATION) * 1000000.0d);
                                        optionalStringAttr = parseOptionalStringAttr(next, REGEX_MEDIA_TITLE, "", map);
                                        j4 = doubleAttr2;
                                        str3 = str2;
                                        i2 = i;
                                        arrayList3 = arrayList;
                                        hlsMasterPlaylist2 = hlsMasterPlaylist;
                                    } else if (next.startsWith(TAG_KEY)) {
                                        String stringAttr4 = parseStringAttr(next, REGEX_METHOD, map);
                                        String optionalStringAttr4 = parseOptionalStringAttr(next, REGEX_KEYFORMAT, KEYFORMAT_IDENTITY, map);
                                        if (METHOD_NONE.equals(stringAttr4)) {
                                            treeMap.clear();
                                            stringAttr = null;
                                            str3 = null;
                                        } else {
                                            String optionalStringAttr5 = parseOptionalStringAttr(next, REGEX_IV, map);
                                            if (KEYFORMAT_IDENTITY.equals(optionalStringAttr4)) {
                                                if (METHOD_AES_128.equals(stringAttr4)) {
                                                    stringAttr = parseStringAttr(next, REGEX_URI, map);
                                                    str3 = optionalStringAttr5;
                                                }
                                                hlsMasterPlaylist2 = hlsMasterPlaylist;
                                            } else {
                                                if (encryptionScheme == null) {
                                                    encryptionScheme = parseEncryptionScheme(stringAttr4);
                                                }
                                                DrmInitData.SchemeData drmSchemeData = parseDrmSchemeData(next, optionalStringAttr4, map);
                                                if (drmSchemeData != null) {
                                                    treeMap.put(optionalStringAttr4, drmSchemeData);
                                                    str3 = optionalStringAttr5;
                                                    stringAttr = null;
                                                }
                                                hlsMasterPlaylist2 = hlsMasterPlaylist;
                                            }
                                            str3 = optionalStringAttr5;
                                            stringAttr = null;
                                            hlsMasterPlaylist2 = hlsMasterPlaylist;
                                        }
                                        drmInitData2 = null;
                                        hlsMasterPlaylist2 = hlsMasterPlaylist;
                                    } else {
                                        if (next.startsWith(TAG_BYTERANGE)) {
                                            String[] strArrSplit2 = parseStringAttr(next, REGEX_BYTERANGE, map).split("@");
                                            j5 = Long.parseLong(strArrSplit2[0]);
                                            if (strArrSplit2.length > 1) {
                                                j2 = Long.parseLong(strArrSplit2[1]);
                                            }
                                        } else if (next.startsWith(TAG_DISCONTINUITY_SEQUENCE)) {
                                            i3 = Integer.parseInt(next.substring(next.indexOf(58) + 1));
                                            hlsMasterPlaylist2 = hlsMasterPlaylist;
                                            str3 = str2;
                                            i2 = i;
                                            arrayList3 = arrayList;
                                            z4 = true;
                                        } else if (!next.equals(TAG_DISCONTINUITY)) {
                                            if (!next.startsWith(TAG_PROGRAM_DATE_TIME)) {
                                                if (!next.equals(TAG_GAP)) {
                                                    if (!next.equals(TAG_INDEPENDENT_SEGMENTS)) {
                                                        if (!next.equals(TAG_ENDLIST)) {
                                                            if (!next.startsWith("#")) {
                                                                break;
                                                            }
                                                        } else {
                                                            hlsMasterPlaylist2 = hlsMasterPlaylist;
                                                            str3 = str2;
                                                            z3 = true;
                                                        }
                                                    } else {
                                                        hlsMasterPlaylist2 = hlsMasterPlaylist;
                                                        str3 = str2;
                                                        z2 = true;
                                                    }
                                                } else {
                                                    hlsMasterPlaylist2 = hlsMasterPlaylist;
                                                    str3 = str2;
                                                    z5 = true;
                                                }
                                            } else if (jMsToUs == 0) {
                                                jMsToUs = C.msToUs(Util.parseXsDateTime(next.substring(next.indexOf(58) + 1))) - j3;
                                            }
                                        } else {
                                            i4++;
                                        }
                                        hlsMasterPlaylist2 = hlsMasterPlaylist;
                                    }
                                    hlsMasterPlaylist2 = hlsMasterPlaylist;
                                    str3 = str2;
                                    j4 = j4;
                                    z5 = z5;
                                    treeMap = treeMap;
                                    i2 = i;
                                    arrayList3 = arrayList;
                                    optionalStringAttr = optionalStringAttr;
                                }
                            }
                            str3 = str2;
                        }
                        i2 = i;
                        arrayList3 = arrayList;
                    }
                } else {
                    return new HlsMediaPlaylist(i2, str, arrayList3, doubleAttr, jMsToUs, z4, i3, j, intAttr2, intAttr, z2, z3, jMsToUs != 0, drmInitData, arrayList2);
                }
            }
            if (stringAttr == null) {
                hexString = null;
            } else {
                hexString = str2 != null ? str2 : Long.toHexString(longAttr);
            }
            long j8 = longAttr + 1;
            int i5 = (j5 > (-1L) ? 1 : (j5 == (-1L) ? 0 : -1));
            if (i5 == 0) {
                j2 = 0;
            }
            if (drmInitData2 != null || treeMap.isEmpty()) {
                i5 = i5;
            } else {
                DrmInitData.SchemeData[] schemeDataArr = (DrmInitData.SchemeData[]) treeMap.values().toArray(new DrmInitData.SchemeData[0]);
                DrmInitData drmInitData3 = new DrmInitData(encryptionScheme, schemeDataArr);
                if (drmInitData == null) {
                    DrmInitData.SchemeData[] schemeDataArr2 = new DrmInitData.SchemeData[schemeDataArr.length];
                    int i6 = 0;
                    while (i6 < schemeDataArr.length) {
                        schemeDataArr2[i6] = schemeDataArr[i6].copyWithData(null);
                        i6++;
                        schemeDataArr = schemeDataArr;
                    }
                    drmInitData = new DrmInitData(encryptionScheme, schemeDataArr2);
                }
                drmInitData2 = drmInitData3;
            }
            long j9 = j2;
            long j10 = j3;
            String str6 = stringAttr;
            int i7 = i4;
            DrmInitData drmInitData4 = drmInitData2;
            long j11 = j4;
            HlsMediaPlaylist.Segment segment2 = new HlsMediaPlaylist.Segment(replaceVariableReferences(next, map), segment, optionalStringAttr, j11, i7, j10, drmInitData4, str6, hexString, j9, j5, z5);
            j2 = j9;
            drmInitData2 = drmInitData4;
            i4 = i7;
            stringAttr = str6;
            arrayList2.add(segment2);
            j3 = j10 + j11;
            if (i5 != 0) {
                j2 += j5;
            }
            hlsMasterPlaylist2 = hlsMasterPlaylist;
            str3 = str2;
            j4 = 0;
            j5 = -1;
            treeMap = treeMap;
            i2 = i;
            arrayList3 = arrayList;
            longAttr = j8;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2, types: [int] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    private static int parseSelectionFlags(String str) {
        boolean optionalBooleanAttribute = parseOptionalBooleanAttribute(str, REGEX_DEFAULT, false);
        ?? r0 = optionalBooleanAttribute;
        if (parseOptionalBooleanAttribute(str, REGEX_FORCED, false)) {
            r0 = (optionalBooleanAttribute ? 1 : 0) | 2;
        }
        return parseOptionalBooleanAttribute(str, REGEX_AUTOSELECT, false) ? r0 | 4 : r0;
    }

    private static int parseRoleFlags(String str, Map<String, String> map) {
        String optionalStringAttr = parseOptionalStringAttr(str, REGEX_CHARACTERISTICS, map);
        if (TextUtils.isEmpty(optionalStringAttr)) {
            return 0;
        }
        String[] strArrSplit = Util.split(optionalStringAttr, ",");
        int i = Util.contains(strArrSplit, "public.accessibility.describes-video") ? 512 : 0;
        if (Util.contains(strArrSplit, "public.accessibility.transcribes-spoken-dialog")) {
            i |= 4096;
        }
        if (Util.contains(strArrSplit, "public.accessibility.describes-music-and-sound")) {
            i |= 1024;
        }
        return Util.contains(strArrSplit, "public.easy-to-read") ? i | 8192 : i;
    }

    private static DrmInitData.SchemeData parseDrmSchemeData(String str, String str2, Map<String, String> map) throws ParserException {
        String optionalStringAttr = parseOptionalStringAttr(str, REGEX_KEYFORMATVERSIONS, "1", map);
        if (KEYFORMAT_WIDEVINE_PSSH_BINARY.equals(str2)) {
            String stringAttr = parseStringAttr(str, REGEX_URI, map);
            return new DrmInitData.SchemeData(C.WIDEVINE_UUID, "video/mp4", Base64.decode(stringAttr.substring(stringAttr.indexOf(44)), 0));
        }
        if (KEYFORMAT_WIDEVINE_PSSH_JSON.equals(str2)) {
            return new DrmInitData.SchemeData(C.WIDEVINE_UUID, DownloadRequest.TYPE_HLS, Util.getUtf8Bytes(str));
        }
        if (!KEYFORMAT_PLAYREADY.equals(str2) || !"1".equals(optionalStringAttr)) {
            return null;
        }
        String stringAttr2 = parseStringAttr(str, REGEX_URI, map);
        return new DrmInitData.SchemeData(C.PLAYREADY_UUID, "video/mp4", PsshAtomUtil.buildPsshAtom(C.PLAYREADY_UUID, Base64.decode(stringAttr2.substring(stringAttr2.indexOf(44)), 0)));
    }

    private static String parseEncryptionScheme(String str) {
        if (METHOD_SAMPLE_AES_CENC.equals(str) || METHOD_SAMPLE_AES_CTR.equals(str)) {
            return "cenc";
        }
        return "cbcs";
    }

    private static int parseIntAttr(String str, Pattern pattern) throws ParserException {
        return Integer.parseInt(parseStringAttr(str, pattern, Collections.EMPTY_MAP));
    }

    private static int parseOptionalIntAttr(String str, Pattern pattern, int i) {
        Matcher matcher = pattern.matcher(str);
        return matcher.find() ? Integer.parseInt(matcher.group(1)) : i;
    }

    private static long parseLongAttr(String str, Pattern pattern) throws ParserException {
        return Long.parseLong(parseStringAttr(str, pattern, Collections.EMPTY_MAP));
    }

    private static double parseDoubleAttr(String str, Pattern pattern) throws ParserException {
        return Double.parseDouble(parseStringAttr(str, pattern, Collections.EMPTY_MAP));
    }

    private static String parseStringAttr(String str, Pattern pattern, Map<String, String> map) throws ParserException {
        String optionalStringAttr = parseOptionalStringAttr(str, pattern, map);
        if (optionalStringAttr != null) {
            return optionalStringAttr;
        }
        throw new ParserException("Couldn't match " + pattern.pattern() + " in " + str);
    }

    private static String parseOptionalStringAttr(String str, Pattern pattern, Map<String, String> map) {
        return parseOptionalStringAttr(str, pattern, null, map);
    }

    private static String parseOptionalStringAttr(String str, Pattern pattern, String str2, Map<String, String> map) {
        Matcher matcher = pattern.matcher(str);
        if (matcher.find()) {
            str2 = matcher.group(1);
        }
        return (map.isEmpty() || str2 == null) ? str2 : replaceVariableReferences(str2, map);
    }

    private static String replaceVariableReferences(String str, Map<String, String> map) {
        Matcher matcher = REGEX_VARIABLE_REFERENCE.matcher(str);
        StringBuffer stringBuffer = new StringBuffer();
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            if (map.containsKey(strGroup)) {
                matcher.appendReplacement(stringBuffer, Matcher.quoteReplacement(map.get(strGroup)));
            }
        }
        matcher.appendTail(stringBuffer);
        return stringBuffer.toString();
    }

    private static boolean parseOptionalBooleanAttribute(String str, Pattern pattern, boolean z) {
        Matcher matcher = pattern.matcher(str);
        return matcher.find() ? matcher.group(1).equals(BOOLEAN_TRUE) : z;
    }

    private static Pattern compileBooleanAttrPattern(String str) {
        return Pattern.compile(str + "=(NO|YES)");
    }

    private static class LineIterator {
        private final Queue<String> extraLines;
        private String next;
        private final BufferedReader reader;

        public LineIterator(Queue<String> queue, BufferedReader bufferedReader) {
            this.extraLines = queue;
            this.reader = bufferedReader;
        }

        @EnsuresNonNullIf(expression = {"next"}, result = true)
        public boolean hasNext() throws IOException {
            String strTrim;
            if (this.next != null) {
                return true;
            }
            if (!this.extraLines.isEmpty()) {
                this.next = (String) Assertions.checkNotNull(this.extraLines.poll());
                return true;
            }
            do {
                String line = this.reader.readLine();
                this.next = line;
                if (line == null) {
                    return false;
                }
                strTrim = line.trim();
                this.next = strTrim;
            } while (strTrim.isEmpty());
            return true;
        }

        public String next() throws IOException {
            if (hasNext()) {
                String str = this.next;
                this.next = null;
                return str;
            }
            throw new NoSuchElementException();
        }
    }
}
