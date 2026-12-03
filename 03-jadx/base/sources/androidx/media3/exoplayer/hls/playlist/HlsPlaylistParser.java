package androidx.media3.exoplayer.hls.playlist;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import androidx.media3.common.C;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.DrmInitData;
import androidx.media3.common.Format;
import androidx.media3.common.Metadata;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.ParserException;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.UriUtil;
import androidx.media3.common.util.Util;
import androidx.media3.exoplayer.hls.HlsTrackMetadataEntry;
import androidx.media3.exoplayer.upstream.ParsingLoadable;
import androidx.media3.extractor.mp4.PsshAtomUtil;
import com.google.common.base.Preconditions;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.math.BigDecimal;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Queue;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;

/* JADX INFO: loaded from: classes6.dex */
public final class HlsPlaylistParser implements ParsingLoadable.Parser<HlsPlaylist> {
    private static final String ATTR_CLOSED_CAPTIONS_NONE = "CLOSED-CAPTIONS=NONE";
    private static final String ATTR_QUOTED_STRING_VALUE_PATTERN = "\"((?:.|\f)+?)\"";
    private static final String BOOLEAN_FALSE = "NO";
    private static final String BOOLEAN_TRUE = "YES";
    private static final String DATERANGE_CLASS_INTERSTITIALS = "com.apple.hls.interstitial";
    private static final String KEYFORMAT_IDENTITY = "identity";
    private static final String KEYFORMAT_PLAYREADY = "com.microsoft.playready";
    private static final String KEYFORMAT_WIDEVINE_PSSH_BINARY = "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed";
    private static final String KEYFORMAT_WIDEVINE_PSSH_JSON = "com.widevine";
    private static final String LOG_TAG = "HlsPlaylistParser";
    private static final String METHOD_AES_128 = "AES-128";
    private static final String METHOD_NONE = "NONE";
    private static final String METHOD_SAMPLE_AES = "SAMPLE-AES";
    private static final String METHOD_SAMPLE_AES_CENC = "SAMPLE-AES-CENC";
    private static final String METHOD_SAMPLE_AES_CTR = "SAMPLE-AES-CTR";
    private static final String PLAYLIST_HEADER = "#EXTM3U";
    private static final String TAG_BYTERANGE = "#EXT-X-BYTERANGE";
    private static final String TAG_CONTENT_STEERING = "#EXT-X-CONTENT-STEERING";
    private static final String TAG_DATERANGE = "#EXT-X-DATERANGE";
    private static final String TAG_DEFINE = "#EXT-X-DEFINE";
    private static final String TAG_DISCONTINUITY = "#EXT-X-DISCONTINUITY";
    private static final String TAG_DISCONTINUITY_SEQUENCE = "#EXT-X-DISCONTINUITY-SEQUENCE";
    private static final String TAG_ENDLIST = "#EXT-X-ENDLIST";
    private static final String TAG_GAP = "#EXT-X-GAP";
    private static final String TAG_IFRAME = "#EXT-X-I-FRAMES-ONLY";
    private static final String TAG_INDEPENDENT_SEGMENTS = "#EXT-X-INDEPENDENT-SEGMENTS";
    private static final String TAG_INIT_SEGMENT = "#EXT-X-MAP";
    private static final String TAG_I_FRAME_STREAM_INF = "#EXT-X-I-FRAME-STREAM-INF";
    private static final String TAG_KEY = "#EXT-X-KEY";
    private static final String TAG_MEDIA = "#EXT-X-MEDIA";
    private static final String TAG_MEDIA_DURATION = "#EXTINF";
    private static final String TAG_MEDIA_SEQUENCE = "#EXT-X-MEDIA-SEQUENCE";
    private static final String TAG_PART = "#EXT-X-PART";
    private static final String TAG_PART_INF = "#EXT-X-PART-INF";
    private static final String TAG_PLAYLIST_TYPE = "#EXT-X-PLAYLIST-TYPE";
    private static final String TAG_PREFIX = "#EXT";
    private static final String TAG_PRELOAD_HINT = "#EXT-X-PRELOAD-HINT";
    private static final String TAG_PROGRAM_DATE_TIME = "#EXT-X-PROGRAM-DATE-TIME";
    private static final String TAG_RENDITION_REPORT = "#EXT-X-RENDITION-REPORT";
    private static final String TAG_SERVER_CONTROL = "#EXT-X-SERVER-CONTROL";
    private static final String TAG_SESSION_KEY = "#EXT-X-SESSION-KEY";
    private static final String TAG_SKIP = "#EXT-X-SKIP";
    private static final String TAG_START = "#EXT-X-START";
    private static final String TAG_STREAM_INF = "#EXT-X-STREAM-INF";
    private static final String TAG_TARGET_DURATION = "#EXT-X-TARGETDURATION";
    private static final String TAG_VERSION = "#EXT-X-VERSION";
    private static final String TYPE_AUDIO = "AUDIO";
    private static final String TYPE_CLOSED_CAPTIONS = "CLOSED-CAPTIONS";
    private static final String TYPE_MAP = "MAP";
    private static final String TYPE_PART = "PART";
    private static final String TYPE_SUBTITLES = "SUBTITLES";
    private static final String TYPE_VIDEO = "VIDEO";
    private final HlsMultivariantPlaylist multivariantPlaylist;
    private final HlsMediaPlaylist previousMediaPlaylist;
    private static final Pattern REGEX_AVERAGE_BANDWIDTH = Pattern.compile("AVERAGE-BANDWIDTH=(\\d+)\\b");
    private static final Pattern REGEX_VIDEO = Pattern.compile("VIDEO=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_AUDIO = Pattern.compile("AUDIO=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_SUBTITLES = Pattern.compile("SUBTITLES=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_CLOSED_CAPTIONS = Pattern.compile("CLOSED-CAPTIONS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_BANDWIDTH = Pattern.compile("[^-]BANDWIDTH=(\\d+)\\b");
    private static final Pattern REGEX_CHANNELS = Pattern.compile("CHANNELS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_SAMPLE_RATE = Pattern.compile("SAMPLE-RATE=(\\d+)\\b");
    private static final Pattern REGEX_VIDEO_RANGE = Pattern.compile("VIDEO-RANGE=(SDR|PQ|HLG)");
    private static final Pattern REGEX_CODECS = Pattern.compile("CODECS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_SUPPLEMENTAL_CODECS = Pattern.compile("SUPPLEMENTAL-CODECS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_RESOLUTION = Pattern.compile("RESOLUTION=(\\d+x\\d+)");
    private static final Pattern REGEX_FRAME_RATE = Pattern.compile("FRAME-RATE=([\\d\\.]+)\\b");
    private static final Pattern REGEX_SCORE = Pattern.compile("SCORE=([\\d\\.]+)\\b");
    private static final Pattern REGEX_SERVER_URI = Pattern.compile("SERVER-URI=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_PATHWAY_ID = Pattern.compile("PATHWAY-ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_STABLE_VARIANT_ID = Pattern.compile("STABLE-VARIANT-ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_STABLE_RENDITION_ID = Pattern.compile("STABLE-RENDITION-ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_TARGET_DURATION = Pattern.compile("#EXT-X-TARGETDURATION:(\\d+)\\b");
    private static final Pattern REGEX_ATTR_DURATION = Pattern.compile("DURATION=([\\d\\.]+)\\b");
    private static final Pattern REGEX_ATTR_DURATION_PREFIXED = Pattern.compile("[:,]DURATION=([\\d\\.]+)\\b");
    private static final Pattern REGEX_PART_TARGET_DURATION = Pattern.compile("PART-TARGET=([\\d\\.]+)\\b");
    private static final Pattern REGEX_VERSION = Pattern.compile("#EXT-X-VERSION:(\\d+)\\b");
    private static final Pattern REGEX_PLAYLIST_TYPE = Pattern.compile("#EXT-X-PLAYLIST-TYPE:(.+)\\b");
    private static final Pattern REGEX_CAN_SKIP_UNTIL = Pattern.compile("CAN-SKIP-UNTIL=([\\d\\.]+)\\b");
    private static final Pattern REGEX_CAN_SKIP_DATE_RANGES = compileBooleanAttrPattern("CAN-SKIP-DATERANGES");
    private static final Pattern REGEX_SKIPPED_SEGMENTS = Pattern.compile("SKIPPED-SEGMENTS=(\\d+)\\b");
    private static final Pattern REGEX_HOLD_BACK = Pattern.compile("[:|,]HOLD-BACK=([\\d\\.]+)\\b");
    private static final Pattern REGEX_PART_HOLD_BACK = Pattern.compile("PART-HOLD-BACK=([\\d\\.]+)\\b");
    private static final Pattern REGEX_CAN_BLOCK_RELOAD = compileBooleanAttrPattern("CAN-BLOCK-RELOAD");
    private static final Pattern REGEX_MEDIA_SEQUENCE = Pattern.compile("#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b");
    private static final Pattern REGEX_MEDIA_DURATION = Pattern.compile("#EXTINF:([\\d\\.]+)\\b");
    private static final Pattern REGEX_MEDIA_TITLE = Pattern.compile("#EXTINF:[\\d\\.]+\\b,(.+)");
    private static final Pattern REGEX_LAST_MSN = Pattern.compile("LAST-MSN=(\\d+)\\b");
    private static final Pattern REGEX_LAST_PART = Pattern.compile("LAST-PART=(\\d+)\\b");
    private static final Pattern REGEX_TIME_OFFSET = Pattern.compile("TIME-OFFSET=(-?[\\d\\.]+)\\b");
    private static final Pattern REGEX_BYTERANGE = Pattern.compile("#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b");
    private static final Pattern REGEX_ATTR_BYTERANGE = Pattern.compile("BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\"");
    private static final Pattern REGEX_BYTERANGE_START = Pattern.compile("BYTERANGE-START=(\\d+)\\b");
    private static final Pattern REGEX_BYTERANGE_LENGTH = Pattern.compile("BYTERANGE-LENGTH=(\\d+)\\b");
    private static final Pattern REGEX_METHOD = Pattern.compile("METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)");
    private static final Pattern REGEX_KEYFORMAT = Pattern.compile("KEYFORMAT=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_KEYFORMATVERSIONS = Pattern.compile("KEYFORMATVERSIONS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_URI = Pattern.compile("URI=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_IV = Pattern.compile("IV=([^,.*]+)");
    private static final Pattern REGEX_TYPE = Pattern.compile("TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)");
    private static final Pattern REGEX_PRELOAD_HINT_TYPE = Pattern.compile("TYPE=(PART|MAP)");
    private static final Pattern REGEX_LANGUAGE = Pattern.compile("LANGUAGE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_NAME = Pattern.compile("NAME=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_QUERY_PARAM = Pattern.compile("QUERYPARAM=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_GROUP_ID = Pattern.compile("GROUP-ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_CHARACTERISTICS = Pattern.compile("CHARACTERISTICS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_INSTREAM_ID = Pattern.compile("INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\"");
    private static final Pattern REGEX_AUTOSELECT = compileBooleanAttrPattern("AUTOSELECT");
    private static final Pattern REGEX_DEFAULT = compileBooleanAttrPattern("DEFAULT");
    private static final Pattern REGEX_FORCED = compileBooleanAttrPattern("FORCED");
    private static final Pattern REGEX_INDEPENDENT = compileBooleanAttrPattern("INDEPENDENT");
    private static final Pattern REGEX_GAP = compileBooleanAttrPattern("GAP");
    private static final Pattern REGEX_PRECISE = compileBooleanAttrPattern("PRECISE");
    private static final Pattern REGEX_VALUE = Pattern.compile("VALUE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_IMPORT = Pattern.compile("IMPORT=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_ID = Pattern.compile("[:,]ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_CLASS = Pattern.compile("CLASS=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_START_DATE = Pattern.compile("START-DATE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_CUE = Pattern.compile("CUE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_END_DATE = Pattern.compile("END-DATE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_PLANNED_DURATION = Pattern.compile("PLANNED-DURATION=([\\d\\.]+)\\b");
    private static final Pattern REGEX_END_ON_NEXT = compileBooleanAttrPattern("END-ON-NEXT");
    private static final Pattern REGEX_ASSET_URI = Pattern.compile("X-ASSET-URI=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_ASSET_LIST_URI = Pattern.compile("X-ASSET-LIST=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_RESUME_OFFSET = Pattern.compile("X-RESUME-OFFSET=(-?[\\d\\.]+)\\b");
    private static final Pattern REGEX_PLAYOUT_LIMIT = Pattern.compile("X-PLAYOUT-LIMIT=([\\d\\.]+)\\b");
    private static final Pattern REGEX_SNAP = Pattern.compile("X-SNAP=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_RESTRICT = Pattern.compile("X-RESTRICT=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_CONTENT_MAY_VARY = Pattern.compile("X-CONTENT-MAY-VARY=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_TIMELINE_OCCUPIES = Pattern.compile("X-TIMELINE-OCCUPIES=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_TIMELINE_STYLE = Pattern.compile("X-TIMELINE-STYLE=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_SKIP_CONTROL_OFFSET = Pattern.compile("X-SKIP-CONTROL-OFFSET=([\\d\\.]+)\\b");
    private static final Pattern REGEX_SKIP_CONTROL_DURATION = Pattern.compile("X-SKIP-CONTROL-DURATION=([\\d\\.]+)\\b");
    private static final Pattern REGEX_SKIP_CONTROL_LABEL_ID = Pattern.compile("X-SKIP-CONTROL-LABEL-ID=\"((?:.|\f)+?)\"");
    private static final Pattern REGEX_VARIABLE_REFERENCE = Pattern.compile("\\{\\$([a-zA-Z0-9\\-_]+)\\}");
    private static final Pattern REGEX_CLIENT_DEFINED_ATTRIBUTE_PREFIX = Pattern.compile("\\b(X-[A-Z0-9-]+)=");

    public static final class DeltaUpdateException extends IOException {
    }

    public HlsPlaylistParser() {
        this(HlsMultivariantPlaylist.EMPTY, null);
    }

    public HlsPlaylistParser(HlsMultivariantPlaylist hlsMultivariantPlaylist, HlsMediaPlaylist hlsMediaPlaylist) {
        this.multivariantPlaylist = hlsMultivariantPlaylist;
        this.previousMediaPlaylist = hlsMediaPlaylist;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // androidx.media3.exoplayer.upstream.ParsingLoadable.Parser
    public HlsPlaylist parse(Uri uri, InputStream inputStream) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        ArrayDeque arrayDeque = new ArrayDeque();
        MatcherCache matcherCache = new MatcherCache();
        try {
            if (!checkPlaylistHeader(bufferedReader)) {
                throw ParserException.createForMalformedManifest("Input does not start with the #EXTM3U header.", null);
            }
            while (true) {
                String line = bufferedReader.readLine();
                if (line != null) {
                    String strTrim = line.trim();
                    if (!strTrim.isEmpty()) {
                        if (strTrim.startsWith(TAG_STREAM_INF)) {
                            arrayDeque.add(strTrim);
                            HlsMultivariantPlaylist multivariantPlaylist = parseMultivariantPlaylist(new LineIterator(arrayDeque, bufferedReader), uri, matcherCache);
                            Util.closeQuietly(bufferedReader);
                            return multivariantPlaylist;
                        }
                        if (!strTrim.startsWith(TAG_TARGET_DURATION) && !strTrim.startsWith(TAG_MEDIA_SEQUENCE) && !strTrim.startsWith(TAG_MEDIA_DURATION) && !strTrim.startsWith(TAG_KEY) && !strTrim.startsWith(TAG_BYTERANGE) && !strTrim.equals(TAG_DISCONTINUITY) && !strTrim.equals(TAG_DISCONTINUITY_SEQUENCE) && !strTrim.equals(TAG_ENDLIST)) {
                            arrayDeque.add(strTrim);
                        }
                        arrayDeque.add(strTrim);
                        HlsMediaPlaylist mediaPlaylist = parseMediaPlaylist(this.multivariantPlaylist, this.previousMediaPlaylist, new LineIterator(arrayDeque, bufferedReader), uri, matcherCache);
                        Util.closeQuietly(bufferedReader);
                        return mediaPlaylist;
                    }
                } else {
                    Util.closeQuietly(bufferedReader);
                    throw ParserException.createForMalformedManifest("Failed to parse the playlist, could not identify any tags.", null);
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

    private static boolean isDolbyVisionFormat(String str, String str2, String str3, String str4) {
        if (!MimeTypes.isDolbyVisionCodec(str2, str3)) {
            return false;
        }
        if (str3 == null) {
            return true;
        }
        if (str == null || str4 == null) {
            return false;
        }
        return (!str.equals("PQ") || str4.equals("db1p")) && (!str.equals("SDR") || str4.equals("db2g")) && (!str.equals("HLG") || str4.startsWith("db4"));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:112:0x0410  */
    /* JADX WARN: Code duplicated, block: B:187:0x02f6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:58:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:61:0x01d9  */
    /* JADX WARN: Code duplicated, block: B:62:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:63:0x01ef  */
    /* JADX WARN: Code duplicated, block: B:66:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:69:0x0211  */
    /* JADX WARN: Code duplicated, block: B:72:0x021d  */
    /* JADX WARN: Code duplicated, block: B:73:0x0222  */
    /* JADX WARN: Code duplicated, block: B:76:0x022b  */
    /* JADX WARN: Code duplicated, block: B:79:0x0255  */
    /* JADX WARN: Code duplicated, block: B:81:0x0262  */
    /* JADX WARN: Code duplicated, block: B:83:0x0268  */
    /* JADX WARN: Code duplicated, block: B:86:0x02c8  */
    /* JADX WARN: Failed to find 'out' block for switch in B:129:0x043e. Please report as an issue. */
    /* JADX WARN: Instruction removed from duplicated block: B:61:0x01d9, please report this as an issue */
    private static HlsMultivariantPlaylist parseMultivariantPlaylist(LineIterator lineIterator, Uri uri, MatcherCache matcherCache) throws IOException {
        ArrayList arrayList;
        String mediaMimeType;
        int i;
        String str;
        Format formatBuild;
        String mediaMimeType2;
        int i2;
        String str2;
        String str3;
        String codecsOfType;
        ColorInfo colorInfoForDolbyVision;
        String optionalStringAttr;
        int i3;
        int i4;
        String optionalStringAttr2;
        float f;
        Uri uriResolveToUri;
        Uri uri2;
        ArrayList arrayList2;
        String codecsWithoutType;
        String string = uri.toString();
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        ArrayList arrayList5 = new ArrayList();
        ArrayList arrayList6 = new ArrayList();
        ArrayList arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList();
        ArrayList arrayList9 = new ArrayList();
        ArrayList arrayList10 = new ArrayList();
        boolean z = false;
        boolean z2 = false;
        HlsMultivariantPlaylist.ContentSteeringInfo contentSteeringInfo = null;
        while (true) {
            ArrayList arrayList11 = arrayList7;
            if (lineIterator.hasNext()) {
                String next = lineIterator.next();
                boolean z3 = z;
                if (next.startsWith(TAG_PREFIX)) {
                    arrayList10.add(next);
                }
                boolean zStartsWith = next.startsWith(TAG_I_FRAME_STREAM_INF);
                ArrayList arrayList12 = arrayList10;
                if (next.startsWith(TAG_DEFINE)) {
                    String optionalStringAttr3 = parseOptionalStringAttr(next, REGEX_NAME, map2, matcherCache);
                    if (optionalStringAttr3 != null) {
                        verifyVariableNameNotContainedOrThrow(optionalStringAttr3, map2);
                        map2.put(optionalStringAttr3, parseStringAttr(next, REGEX_VALUE, map2, matcherCache));
                    } else {
                        String stringAttr = parseStringAttr(next, REGEX_QUERY_PARAM, map2, matcherCache);
                        verifyVariableNameNotContainedOrThrow(stringAttr, map2);
                        String queryParameter = uri.getQueryParameter(stringAttr);
                        if (queryParameter == null) {
                            throw ParserException.createForMalformedManifest("QUERYPARAM \"" + stringAttr + "\" not found in playlist URI", null);
                        }
                        map2.put(stringAttr, queryParameter);
                    }
                } else {
                    if (next.equals(TAG_INDEPENDENT_SEGMENTS)) {
                        arrayList8 = arrayList8;
                        arrayList4 = arrayList4;
                        arrayList5 = arrayList5;
                        arrayList6 = arrayList6;
                        z = z3;
                        z2 = true;
                    } else if (next.startsWith(TAG_MEDIA)) {
                        arrayList8.add(next);
                    } else if (next.startsWith(TAG_SESSION_KEY)) {
                        DrmInitData.SchemeData drmSchemeData = parseDrmSchemeData(next, parseOptionalStringAttr(next, REGEX_KEYFORMAT, KEYFORMAT_IDENTITY, map2, matcherCache), map2, matcherCache);
                        if (drmSchemeData != null) {
                            arrayList9.add(new DrmInitData(parseEncryptionScheme(parseStringAttr(next, REGEX_METHOD, map2, matcherCache)), drmSchemeData));
                        }
                    } else if (next.startsWith(TAG_CONTENT_STEERING)) {
                        if (contentSteeringInfo != null) {
                            throw ParserException.createForMalformedManifest("The #EXT-X-CONTENT-STEERING tag must not appear more than once in a multivariant playlist", null);
                        }
                        contentSteeringInfo = new HlsMultivariantPlaylist.ContentSteeringInfo(UriUtil.resolveToUri(string, parseStringAttr(next, REGEX_SERVER_URI, map2, matcherCache)), parseOptionalStringAttr(next, REGEX_PATHWAY_ID, map2, matcherCache));
                        z = z3;
                    } else if (next.startsWith(TAG_STREAM_INF) || zStartsWith) {
                        boolean zContains = z3 | next.contains(ATTR_CLOSED_CAPTIONS_NONE);
                        int i5 = zStartsWith ? 16384 : 0;
                        int intAttr = parseIntAttr(next, REGEX_BANDWIDTH, matcherCache);
                        boolean z4 = z2;
                        int optionalIntAttr = parseOptionalIntAttr(next, REGEX_AVERAGE_BANDWIDTH, -1, matcherCache);
                        String optionalStringAttr4 = parseOptionalStringAttr(next, REGEX_VIDEO_RANGE, map2, matcherCache);
                        arrayList6 = arrayList6;
                        String optionalStringAttr5 = parseOptionalStringAttr(next, REGEX_CODECS, map2, matcherCache);
                        arrayList5 = arrayList5;
                        String optionalStringAttr6 = parseOptionalStringAttr(next, REGEX_SUPPLEMENTAL_CODECS, map2, matcherCache);
                        arrayList4 = arrayList4;
                        if (optionalStringAttr6 != null) {
                            String[] strArrSplit = Util.split(Util.splitAtFirst(optionalStringAttr6, ",")[0], "/");
                            String str4 = strArrSplit[0];
                            if (strArrSplit.length > 1) {
                                str3 = strArrSplit[1];
                                map = map;
                                arrayList8 = arrayList8;
                                str2 = str4;
                                i2 = 2;
                            } else {
                                str2 = str4;
                                i2 = 2;
                            }
                            codecsOfType = Util.getCodecsOfType(optionalStringAttr5, i2);
                            if (isDolbyVisionFormat(optionalStringAttr4, codecsOfType, str2, str3)) {
                                colorInfoForDolbyVision = Util.getColorInfoForDolbyVision(optionalStringAttr5, str2, str3);
                                if (str2 == null) {
                                    str2 = codecsOfType;
                                }
                                codecsWithoutType = Util.getCodecsWithoutType(optionalStringAttr5, i2);
                                if (codecsWithoutType != null) {
                                    optionalStringAttr5 = str2 + "," + codecsWithoutType;
                                } else {
                                    optionalStringAttr5 = str2;
                                }
                            } else {
                                colorInfoForDolbyVision = null;
                            }
                            optionalStringAttr = parseOptionalStringAttr(next, REGEX_RESOLUTION, map2, matcherCache);
                            if (optionalStringAttr != null) {
                                String[] strArrSplit2 = Util.split(optionalStringAttr, "x");
                                i4 = Integer.parseInt(strArrSplit2[0]);
                                i3 = Integer.parseInt(strArrSplit2[1]);
                                if (i4 > 0 || i3 <= 0) {
                                    i3 = -1;
                                    i4 = -1;
                                }
                            } else {
                                i3 = -1;
                                i4 = -1;
                            }
                            optionalStringAttr2 = parseOptionalStringAttr(next, REGEX_FRAME_RATE, map2, matcherCache);
                            if (optionalStringAttr2 != null) {
                                f = Float.parseFloat(optionalStringAttr2);
                            } else {
                                f = -1.0f;
                            }
                            String optionalStringAttr7 = parseOptionalStringAttr(next, REGEX_SCORE, map2, matcherCache);
                            float f2 = optionalStringAttr7 != null ? Float.parseFloat(optionalStringAttr7) : -1.0f;
                            String optionalStringAttr8 = parseOptionalStringAttr(next, REGEX_PATHWAY_ID, map2, matcherCache);
                            String optionalStringAttr9 = parseOptionalStringAttr(next, REGEX_VIDEO, map2, matcherCache);
                            String optionalStringAttr10 = parseOptionalStringAttr(next, REGEX_AUDIO, map2, matcherCache);
                            String optionalStringAttr11 = parseOptionalStringAttr(next, REGEX_SUBTITLES, map2, matcherCache);
                            String optionalStringAttr12 = parseOptionalStringAttr(next, REGEX_CLOSED_CAPTIONS, map2, matcherCache);
                            String optionalStringAttr13 = parseOptionalStringAttr(next, REGEX_STABLE_VARIANT_ID, map2, matcherCache);
                            if (zStartsWith) {
                                uriResolveToUri = UriUtil.resolveToUri(string, parseStringAttr(next, REGEX_URI, map2, matcherCache));
                            } else {
                                if (lineIterator.hasNext()) {
                                    throw ParserException.createForMalformedManifest("#EXT-X-STREAM-INF must be followed by another line", null);
                                }
                                uriResolveToUri = UriUtil.resolveToUri(string, replaceVariableReferences(lineIterator.next(), map2, matcherCache));
                            }
                            uri2 = uriResolveToUri;
                            arrayList3.add(new HlsMultivariantPlaylist.Variant(uri2, new Format.Builder().setId(arrayList3.size()).setContainerMimeType("application/x-mpegURL").setCodecs(optionalStringAttr5).setAverageBitrate(optionalIntAttr).setPeakBitrate(intAttr).setWidth(i4).setHeight(i3).setFrameRate(f).setSelectionPriority(f2).setRoleFlags(i5).setColorInfo(colorInfoForDolbyVision).build(), optionalStringAttr9, optionalStringAttr10, optionalStringAttr11, optionalStringAttr12, optionalStringAttr8, optionalStringAttr13));
                            map = map;
                            arrayList2 = (ArrayList) map.get(uri2);
                            if (arrayList2 == null) {
                                arrayList2 = new ArrayList();
                                map.put(uri2, arrayList2);
                            }
                            arrayList2.add(new HlsTrackMetadataEntry.VariantInfo(optionalIntAttr, intAttr, optionalStringAttr9, optionalStringAttr10, optionalStringAttr11, optionalStringAttr12));
                            z = zContains;
                            z2 = z4;
                        } else {
                            i2 = 2;
                            str2 = null;
                        }
                        str3 = null;
                        codecsOfType = Util.getCodecsOfType(optionalStringAttr5, i2);
                        if (isDolbyVisionFormat(optionalStringAttr4, codecsOfType, str2, str3)) {
                            colorInfoForDolbyVision = Util.getColorInfoForDolbyVision(optionalStringAttr5, str2, str3);
                            if (str2 == null) {
                                str2 = codecsOfType;
                            }
                            codecsWithoutType = Util.getCodecsWithoutType(optionalStringAttr5, i2);
                            if (codecsWithoutType != null) {
                                optionalStringAttr5 = str2 + "," + codecsWithoutType;
                            } else {
                                optionalStringAttr5 = str2;
                            }
                        } else {
                            colorInfoForDolbyVision = null;
                        }
                        optionalStringAttr = parseOptionalStringAttr(next, REGEX_RESOLUTION, map2, matcherCache);
                        if (optionalStringAttr != null) {
                            String[] strArrSplit3 = Util.split(optionalStringAttr, "x");
                            i4 = Integer.parseInt(strArrSplit3[0]);
                            i3 = Integer.parseInt(strArrSplit3[1]);
                            if (i4 > 0) {
                                i3 = -1;
                                i4 = -1;
                            } else {
                                i3 = -1;
                                i4 = -1;
                            }
                        } else {
                            i3 = -1;
                            i4 = -1;
                        }
                        optionalStringAttr2 = parseOptionalStringAttr(next, REGEX_FRAME_RATE, map2, matcherCache);
                        if (optionalStringAttr2 != null) {
                            f = Float.parseFloat(optionalStringAttr2);
                        } else {
                            f = -1.0f;
                        }
                        String optionalStringAttr14 = parseOptionalStringAttr(next, REGEX_SCORE, map2, matcherCache);
                        if (optionalStringAttr14 != null) {
                        }
                        String optionalStringAttr15 = parseOptionalStringAttr(next, REGEX_PATHWAY_ID, map2, matcherCache);
                        String optionalStringAttr16 = parseOptionalStringAttr(next, REGEX_VIDEO, map2, matcherCache);
                        String optionalStringAttr17 = parseOptionalStringAttr(next, REGEX_AUDIO, map2, matcherCache);
                        String optionalStringAttr18 = parseOptionalStringAttr(next, REGEX_SUBTITLES, map2, matcherCache);
                        String optionalStringAttr19 = parseOptionalStringAttr(next, REGEX_CLOSED_CAPTIONS, map2, matcherCache);
                        String optionalStringAttr110 = parseOptionalStringAttr(next, REGEX_STABLE_VARIANT_ID, map2, matcherCache);
                        if (zStartsWith) {
                            uriResolveToUri = UriUtil.resolveToUri(string, parseStringAttr(next, REGEX_URI, map2, matcherCache));
                        } else {
                            if (lineIterator.hasNext()) {
                                throw ParserException.createForMalformedManifest("#EXT-X-STREAM-INF must be followed by another line", null);
                            }
                            uriResolveToUri = UriUtil.resolveToUri(string, replaceVariableReferences(lineIterator.next(), map2, matcherCache));
                        }
                        uri2 = uriResolveToUri;
                        arrayList3.add(new HlsMultivariantPlaylist.Variant(uri2, new Format.Builder().setId(arrayList3.size()).setContainerMimeType("application/x-mpegURL").setCodecs(optionalStringAttr5).setAverageBitrate(optionalIntAttr).setPeakBitrate(intAttr).setWidth(i4).setHeight(i3).setFrameRate(f).setSelectionPriority(f2).setRoleFlags(i5).setColorInfo(colorInfoForDolbyVision).build(), optionalStringAttr16, optionalStringAttr17, optionalStringAttr18, optionalStringAttr19, optionalStringAttr15, optionalStringAttr110));
                        map = map;
                        arrayList2 = (ArrayList) map.get(uri2);
                        if (arrayList2 == null) {
                            arrayList2 = new ArrayList();
                            map.put(uri2, arrayList2);
                        }
                        arrayList2.add(new HlsTrackMetadataEntry.VariantInfo(optionalIntAttr, intAttr, optionalStringAttr16, optionalStringAttr17, optionalStringAttr18, optionalStringAttr19));
                        z = zContains;
                        z2 = z4;
                    }
                    arrayList7 = arrayList11;
                    arrayList10 = arrayList12;
                    arrayList9 = arrayList9;
                    arrayList6 = arrayList6;
                    arrayList5 = arrayList5;
                    arrayList4 = arrayList4;
                    arrayList8 = arrayList8;
                }
                z = z3;
                arrayList7 = arrayList11;
                arrayList10 = arrayList12;
                arrayList9 = arrayList9;
                arrayList6 = arrayList6;
                arrayList5 = arrayList5;
                arrayList4 = arrayList4;
                arrayList8 = arrayList8;
            } else {
                ArrayList arrayList13 = arrayList8;
                ArrayList arrayList14 = arrayList10;
                ArrayList arrayList15 = arrayList4;
                ArrayList arrayList16 = arrayList5;
                ArrayList arrayList17 = arrayList6;
                boolean z5 = z;
                boolean z6 = z2;
                ArrayList arrayList18 = arrayList9;
                ArrayList arrayList19 = new ArrayList();
                HashSet hashSet = new HashSet();
                for (int i6 = 0; i6 < arrayList3.size(); i6++) {
                    HlsMultivariantPlaylist.Variant variant = (HlsMultivariantPlaylist.Variant) arrayList3.get(i6);
                    if (hashSet.add(variant.url)) {
                        Preconditions.checkState(variant.format.metadata == null);
                        arrayList19.add(variant.copyWithFormat(variant.format.buildUpon().setMetadata(new Metadata(new HlsTrackMetadataEntry(null, null, (List) Preconditions.checkNotNull((ArrayList) map.get(variant.url))))).build()));
                    }
                }
                Format format = null;
                List arrayList20 = null;
                int i7 = 0;
                while (i7 < arrayList13.size()) {
                    ArrayList arrayList21 = arrayList13;
                    String str5 = (String) arrayList21.get(i7);
                    String stringAttr2 = parseStringAttr(str5, REGEX_GROUP_ID, map2, matcherCache);
                    String stringAttr3 = parseStringAttr(str5, REGEX_NAME, map2, matcherCache);
                    String optionalStringAttr20 = parseOptionalStringAttr(str5, REGEX_STABLE_RENDITION_ID, map2, matcherCache);
                    Format.Builder builder = new Format.Builder();
                    StringBuilder sb = new StringBuilder();
                    sb.append(stringAttr2);
                    Format format2 = format;
                    sb.append(":");
                    sb.append(stringAttr3);
                    Format.Builder language = builder.setId(sb.toString()).setLabel(stringAttr3).setContainerMimeType("application/x-mpegURL").setSelectionFlags(parseSelectionFlags(str5, matcherCache)).setRoleFlags(parseRoleFlags(str5, map2, matcherCache)).setLanguage(parseOptionalStringAttr(str5, REGEX_LANGUAGE, map2, matcherCache));
                    String optionalStringAttr21 = parseOptionalStringAttr(str5, REGEX_URI, map2, matcherCache);
                    Uri uriResolveToUri2 = optionalStringAttr21 == null ? null : UriUtil.resolveToUri(string, optionalStringAttr21);
                    String str6 = string;
                    ArrayList arrayList22 = arrayList19;
                    Metadata metadata = new Metadata(new HlsTrackMetadataEntry(stringAttr2, stringAttr3, Collections.EMPTY_LIST));
                    String stringAttr4 = parseStringAttr(str5, REGEX_TYPE, map2, matcherCache);
                    stringAttr4.hashCode();
                    switch (stringAttr4) {
                        case "SUBTITLES":
                            arrayList = arrayList16;
                            HlsMultivariantPlaylist.Variant variantWithSubtitleGroup = getVariantWithSubtitleGroup(arrayList3, stringAttr2);
                            if (variantWithSubtitleGroup != null) {
                                String codecsOfType2 = Util.getCodecsOfType(variantWithSubtitleGroup.format.codecs, 3);
                                language.setCodecs(codecsOfType2);
                                mediaMimeType = MimeTypes.getMediaMimeType(codecsOfType2);
                            } else {
                                mediaMimeType = null;
                            }
                            if (mediaMimeType == null) {
                                mediaMimeType = "text/vtt";
                            }
                            language.setSampleMimeType(mediaMimeType).setMetadata(metadata);
                            if (uriResolveToUri2 != null) {
                                HlsMultivariantPlaylist.Rendition rendition = new HlsMultivariantPlaylist.Rendition(uriResolveToUri2, language.build(), stringAttr2, stringAttr3, optionalStringAttr20);
                                arrayList17 = arrayList17;
                                arrayList17.add(rendition);
                            } else {
                                arrayList17 = arrayList17;
                                Log.w(LOG_TAG, "EXT-X-MEDIA tag with missing mandatory URI attribute: skipping");
                            }
                            formatBuild = format2;
                            break;
                        case "CLOSED-CAPTIONS":
                            arrayList = arrayList16;
                            String stringAttr5 = parseStringAttr(str5, REGEX_INSTREAM_ID, map2, matcherCache);
                            if (stringAttr5.startsWith("CC")) {
                                i = Integer.parseInt(stringAttr5.substring(2));
                                str = "application/cea-608";
                            } else {
                                i = Integer.parseInt(stringAttr5.substring(7));
                                str = "application/cea-708";
                            }
                            if (arrayList20 == null) {
                                arrayList20 = new ArrayList();
                            }
                            language.setSampleMimeType(str).setAccessibilityChannel(i);
                            arrayList20.add(language.build());
                            formatBuild = format2;
                            break;
                        case "AUDIO":
                            ArrayList arrayList23 = arrayList15;
                            HlsMultivariantPlaylist.Variant variantWithAudioGroup = getVariantWithAudioGroup(arrayList3, stringAttr2);
                            if (variantWithAudioGroup != null) {
                                String codecsOfType3 = Util.getCodecsOfType(variantWithAudioGroup.format.codecs, 1);
                                language.setCodecs(codecsOfType3);
                                mediaMimeType2 = MimeTypes.getMediaMimeType(codecsOfType3);
                            } else {
                                mediaMimeType2 = null;
                            }
                            String optionalStringAttr22 = parseOptionalStringAttr(str5, REGEX_CHANNELS, map2, matcherCache);
                            if (optionalStringAttr22 != null) {
                                arrayList15 = arrayList23;
                                language.setChannelCount(Integer.parseInt(Util.splitAtFirst(optionalStringAttr22, "/")[0]));
                                if ("audio/eac3".equals(mediaMimeType2) && optionalStringAttr22.endsWith("/JOC")) {
                                    language.setCodecs(MimeTypes.CODEC_E_AC3_JOC);
                                    mediaMimeType2 = "audio/eac3-joc";
                                }
                            } else {
                                arrayList15 = arrayList23;
                            }
                            int optionalIntAttr2 = parseOptionalIntAttr(str5, REGEX_SAMPLE_RATE, -1, matcherCache);
                            if (optionalIntAttr2 != -1) {
                                language.setSampleRate(optionalIntAttr2);
                            }
                            language.setSampleMimeType(mediaMimeType2);
                            if (uriResolveToUri2 == null) {
                                arrayList = arrayList16;
                                if (variantWithAudioGroup != null) {
                                    formatBuild = language.build();
                                }
                                break;
                            } else {
                                language.setMetadata(metadata);
                                arrayList = arrayList16;
                                arrayList.add(new HlsMultivariantPlaylist.Rendition(uriResolveToUri2, language.build(), stringAttr2, stringAttr3, optionalStringAttr20));
                            }
                            arrayList17 = arrayList17;
                            formatBuild = format2;
                            break;
                        case "VIDEO":
                            HlsMultivariantPlaylist.Variant variantWithVideoGroup = getVariantWithVideoGroup(arrayList3, stringAttr2);
                            if (variantWithVideoGroup != null) {
                                Format format3 = variantWithVideoGroup.format;
                                String codecsOfType4 = Util.getCodecsOfType(format3.codecs, 2);
                                language.setCodecs(codecsOfType4).setSampleMimeType(MimeTypes.getMediaMimeType(codecsOfType4)).setWidth(format3.width).setHeight(format3.height).setFrameRate(format3.frameRate);
                            }
                            if (uriResolveToUri2 != null) {
                                language.setMetadata(metadata);
                                arrayList15.add(new HlsMultivariantPlaylist.Rendition(uriResolveToUri2, language.build(), stringAttr2, stringAttr3, optionalStringAttr20));
                                break;
                            }
                        default:
                            arrayList17 = arrayList17;
                            arrayList = arrayList16;
                            formatBuild = format2;
                            break;
                    }
                    i7++;
                    arrayList16 = arrayList;
                    arrayList17 = arrayList17;
                    format = formatBuild;
                    arrayList13 = arrayList21;
                    string = str6;
                    arrayList19 = arrayList22;
                }
                Format format4 = format;
                ArrayList arrayList24 = arrayList19;
                ArrayList arrayList25 = arrayList17;
                ArrayList arrayList26 = arrayList16;
                if (z5) {
                    arrayList20 = Collections.EMPTY_LIST;
                }
                return new HlsMultivariantPlaylist(uri.toString(), arrayList14, arrayList24, arrayList15, arrayList26, arrayList25, arrayList11, format4, arrayList20, z6, map2, arrayList18, contentSteeringInfo);
            }
        }
    }

    private static HlsMultivariantPlaylist.Variant getVariantWithAudioGroup(ArrayList<HlsMultivariantPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMultivariantPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.audioGroupId)) {
                return variant;
            }
        }
        return null;
    }

    private static HlsMultivariantPlaylist.Variant getVariantWithVideoGroup(ArrayList<HlsMultivariantPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMultivariantPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.videoGroupId)) {
                return variant;
            }
        }
        return null;
    }

    private static HlsMultivariantPlaylist.Variant getVariantWithSubtitleGroup(ArrayList<HlsMultivariantPlaylist.Variant> arrayList, String str) {
        for (int i = 0; i < arrayList.size(); i++) {
            HlsMultivariantPlaylist.Variant variant = arrayList.get(i);
            if (str.equals(variant.subtitleGroupId)) {
                return variant;
            }
        }
        return null;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 32141. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    private static androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist parseMediaPlaylist(androidx.media3.exoplayer.hls.playlist.HlsMultivariantPlaylist r101, androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist r102, androidx.media3.exoplayer.hls.playlist.HlsPlaylistParser.LineIterator r103, android.net.Uri r104, androidx.media3.exoplayer.hls.playlist.HlsPlaylistParser.MatcherCache r105) throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 3214
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.media3.exoplayer.hls.playlist.HlsPlaylistParser.parseMediaPlaylist(androidx.media3.exoplayer.hls.playlist.HlsMultivariantPlaylist, androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist, androidx.media3.exoplayer.hls.playlist.HlsPlaylistParser$LineIterator, android.net.Uri, androidx.media3.exoplayer.hls.playlist.HlsPlaylistParser$MatcherCache):androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist");
    }

    private static DrmInitData getPlaylistProtectionSchemes(String str, DrmInitData.SchemeData[] schemeDataArr) {
        DrmInitData.SchemeData[] schemeDataArr2 = new DrmInitData.SchemeData[schemeDataArr.length];
        for (int i = 0; i < schemeDataArr.length; i++) {
            schemeDataArr2[i] = schemeDataArr[i].copyWithData(null);
        }
        return new DrmInitData(str, schemeDataArr2);
    }

    private static String getSegmentEncryptionIV(long j, String str, String str2) {
        if (str == null) {
            return null;
        }
        return str2 != null ? str2 : Long.toHexString(j);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2, types: [int] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    private static int parseSelectionFlags(String str, MatcherCache matcherCache) {
        boolean optionalBooleanAttribute = parseOptionalBooleanAttribute(str, REGEX_DEFAULT, false, matcherCache);
        ?? r0 = optionalBooleanAttribute;
        if (parseOptionalBooleanAttribute(str, REGEX_FORCED, false, matcherCache)) {
            r0 = (optionalBooleanAttribute ? 1 : 0) | 2;
        }
        return parseOptionalBooleanAttribute(str, REGEX_AUTOSELECT, false, matcherCache) ? r0 | 4 : r0;
    }

    private static int parseRoleFlags(String str, Map<String, String> map, MatcherCache matcherCache) {
        String optionalStringAttr = parseOptionalStringAttr(str, REGEX_CHARACTERISTICS, map, matcherCache);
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

    private static DrmInitData.SchemeData parseDrmSchemeData(String str, String str2, Map<String, String> map, MatcherCache matcherCache) throws ParserException {
        String optionalStringAttr = parseOptionalStringAttr(str, REGEX_KEYFORMATVERSIONS, "1", map, matcherCache);
        if (KEYFORMAT_WIDEVINE_PSSH_BINARY.equals(str2)) {
            String stringAttr = parseStringAttr(str, REGEX_URI, map, matcherCache);
            return new DrmInitData.SchemeData(C.WIDEVINE_UUID, "video/mp4", Base64.decode(stringAttr.substring(stringAttr.indexOf(44)), 0));
        }
        if (KEYFORMAT_WIDEVINE_PSSH_JSON.equals(str2)) {
            return new DrmInitData.SchemeData(C.WIDEVINE_UUID, DownloadRequest.TYPE_HLS, Util.getUtf8Bytes(str));
        }
        if (!KEYFORMAT_PLAYREADY.equals(str2) || !"1".equals(optionalStringAttr)) {
            return null;
        }
        String stringAttr2 = parseStringAttr(str, REGEX_URI, map, matcherCache);
        return new DrmInitData.SchemeData(C.PLAYREADY_UUID, "video/mp4", PsshAtomUtil.buildPsshAtom(C.PLAYREADY_UUID, Base64.decode(stringAttr2.substring(stringAttr2.indexOf(44)), 0)));
    }

    private static HlsMediaPlaylist.ServerControl parseServerControl(String str, MatcherCache matcherCache) {
        double optionalDoubleAttr = parseOptionalDoubleAttr(str, REGEX_CAN_SKIP_UNTIL, -9.223372036854776E18d, matcherCache);
        long j = optionalDoubleAttr == -9.223372036854776E18d ? -9223372036854775807L : (long) (optionalDoubleAttr * 1000000.0d);
        boolean optionalBooleanAttribute = parseOptionalBooleanAttribute(str, REGEX_CAN_SKIP_DATE_RANGES, false, matcherCache);
        double optionalDoubleAttr2 = parseOptionalDoubleAttr(str, REGEX_HOLD_BACK, -9.223372036854776E18d, matcherCache);
        long j2 = optionalDoubleAttr2 == -9.223372036854776E18d ? -9223372036854775807L : (long) (optionalDoubleAttr2 * 1000000.0d);
        double optionalDoubleAttr3 = parseOptionalDoubleAttr(str, REGEX_PART_HOLD_BACK, -9.223372036854776E18d, matcherCache);
        return new HlsMediaPlaylist.ServerControl(j, optionalBooleanAttribute, j2, optionalDoubleAttr3 == -9.223372036854776E18d ? -9223372036854775807L : (long) (optionalDoubleAttr3 * 1000000.0d), parseOptionalBooleanAttribute(str, REGEX_CAN_BLOCK_RELOAD, false, matcherCache));
    }

    private static String parseEncryptionScheme(String str) {
        if (METHOD_SAMPLE_AES_CENC.equals(str) || METHOD_SAMPLE_AES_CTR.equals(str)) {
            return "cenc";
        }
        return "cbcs";
    }

    private static int parseIntAttr(String str, Pattern pattern, MatcherCache matcherCache) throws ParserException {
        return Integer.parseInt(parseStringAttr(str, pattern, Collections.EMPTY_MAP, matcherCache));
    }

    private static int parseOptionalIntAttr(String str, Pattern pattern, int i, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(pattern, str);
        return matcherObtainMatcher.find() ? Integer.parseInt((String) Preconditions.checkNotNull(matcherObtainMatcher.group(1))) : i;
    }

    private static long parseLongAttr(String str, Pattern pattern, MatcherCache matcherCache) throws ParserException {
        return Long.parseLong(parseStringAttr(str, pattern, Collections.EMPTY_MAP, matcherCache));
    }

    private static long parseOptionalLongAttr(String str, Pattern pattern, long j, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(pattern, str);
        return matcherObtainMatcher.find() ? Long.parseLong((String) Preconditions.checkNotNull(matcherObtainMatcher.group(1))) : j;
    }

    private static long parseTimeSecondsToUs(String str, Pattern pattern, MatcherCache matcherCache) throws ParserException {
        return new BigDecimal(parseStringAttr(str, pattern, Collections.EMPTY_MAP, matcherCache)).multiply(new BigDecimal(1000000L)).longValue();
    }

    private static double parseDoubleAttr(String str, Pattern pattern, MatcherCache matcherCache) throws ParserException {
        return Double.parseDouble(parseStringAttr(str, pattern, Collections.EMPTY_MAP, matcherCache));
    }

    private static String parseStringAttr(String str, Pattern pattern, Map<String, String> map, MatcherCache matcherCache) throws ParserException {
        String optionalStringAttr = parseOptionalStringAttr(str, pattern, map, matcherCache);
        if (optionalStringAttr != null) {
            return optionalStringAttr;
        }
        throw ParserException.createForMalformedManifest("Couldn't match " + pattern.pattern() + " in " + str, null);
    }

    private static String parseOptionalStringAttr(String str, Pattern pattern, Map<String, String> map, MatcherCache matcherCache) {
        return parseOptionalStringAttr(str, pattern, null, map, matcherCache);
    }

    private static String parseOptionalStringAttr(String str, Pattern pattern, String str2, Map<String, String> map, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(pattern, str);
        if (matcherObtainMatcher.find()) {
            str2 = (String) Preconditions.checkNotNull(matcherObtainMatcher.group(1));
        }
        return (map.isEmpty() || str2 == null) ? str2 : replaceVariableReferences(str2, map, matcherCache);
    }

    private static double parseOptionalDoubleAttr(String str, Pattern pattern, double d, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(pattern, str);
        return matcherObtainMatcher.find() ? Double.parseDouble((String) Preconditions.checkNotNull(matcherObtainMatcher.group(1))) : d;
    }

    private static HlsMediaPlaylist.ClientDefinedAttribute parseClientDefinedAttribute(String str, String str2, Map<String, String> map, MatcherCache matcherCache) throws ParserException {
        String str3 = str2 + "=";
        int iIndexOf = str.indexOf(str3) + str3.length();
        String strSubstring = str.substring(iIndexOf, (str.length() == iIndexOf + 1 ? 1 : 2) + iIndexOf);
        if (strSubstring.startsWith("\"")) {
            return new HlsMediaPlaylist.ClientDefinedAttribute(str2, parseStringAttr(str, Pattern.compile(str2 + "=\"((?:.|\f)+?)\""), map, matcherCache), 0);
        }
        if (strSubstring.equals("0x") || strSubstring.equals("0X")) {
            return new HlsMediaPlaylist.ClientDefinedAttribute(str2, parseStringAttr(str, Pattern.compile(str2 + "=(0[xX][A-F0-9]+)"), map, matcherCache), 1);
        }
        return new HlsMediaPlaylist.ClientDefinedAttribute(str2, parseDoubleAttr(str, Pattern.compile(str2 + "=([\\d\\.]+)\\b"), matcherCache));
    }

    private static String replaceVariableReferences(String str, Map<String, String> map, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(REGEX_VARIABLE_REFERENCE, str);
        StringBuffer stringBuffer = new StringBuffer();
        while (matcherObtainMatcher.find()) {
            String strGroup = matcherObtainMatcher.group(1);
            if (map.containsKey(strGroup)) {
                matcherObtainMatcher.appendReplacement(stringBuffer, Matcher.quoteReplacement(map.get(strGroup)));
            }
        }
        matcherObtainMatcher.appendTail(stringBuffer);
        return stringBuffer.toString();
    }

    private static void verifyVariableNameNotContainedOrThrow(String str, Map<String, String> map) throws ParserException {
        if (map.containsKey(str)) {
            throw ParserException.createForMalformedManifest("duplicate variable name \"" + str + "\"", null);
        }
    }

    private static boolean parseOptionalBooleanAttribute(String str, Pattern pattern, boolean z, MatcherCache matcherCache) {
        Matcher matcherObtainMatcher = matcherCache.obtainMatcher(pattern, str);
        return matcherObtainMatcher.find() ? BOOLEAN_TRUE.equals(matcherObtainMatcher.group(1)) : z;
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
                this.next = (String) Preconditions.checkNotNull(this.extraLines.poll());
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

    private static final class MatcherCache extends LinkedHashMap<Pattern, Matcher> {
        static /* synthetic */ Matcher access$100(MatcherCache matcherCache, Pattern pattern, CharSequence charSequence) {
            return matcherCache.obtainMatcher(pattern, charSequence);
        }

        private MatcherCache() {
            super(16, 0.75f, true);
        }

        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<Pattern, Matcher> entry) {
            return size() > 32;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Matcher obtainMatcher(Pattern pattern, CharSequence charSequence) {
            Matcher matcher = get(pattern);
            if (matcher == null) {
                Matcher matcher2 = pattern.matcher(charSequence);
                put(pattern, matcher2);
                return matcher2;
            }
            matcher.reset(charSequence);
            return matcher;
        }
    }
}
