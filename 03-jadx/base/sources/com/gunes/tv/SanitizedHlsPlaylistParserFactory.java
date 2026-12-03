package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.media3.exoplayer.hls.playlist.DefaultHlsPlaylistParserFactory;
import androidx.media3.exoplayer.hls.playlist.HlsMediaPlaylist;
import androidx.media3.exoplayer.hls.playlist.HlsMultivariantPlaylist;
import androidx.media3.exoplayer.hls.playlist.HlsPlaylist;
import androidx.media3.exoplayer.hls.playlist.HlsPlaylistParserFactory;
import androidx.media3.exoplayer.upstream.ParsingLoadable;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SanitizedHlsPlaylistParserFactory.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0001\u0012\b\b\u0002\u0010\u0003\u001a\u00020\u0004\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0004¢\u0006\u0004\b\u0006\u0010\u0007J\u000e\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\tH\u0016J \u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory;", "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;", "delegate", "preferLowestVariant", "", "forPreviewExtractor", "<init>", "(Landroidx/media3/exoplayer/hls/playlist/HlsPlaylistParserFactory;ZZ)V", "createPlaylistParser", "Landroidx/media3/exoplayer/upstream/ParsingLoadable$Parser;", "Landroidx/media3/exoplayer/hls/playlist/HlsPlaylist;", "multivariantPlaylist", "Landroidx/media3/exoplayer/hls/playlist/HlsMultivariantPlaylist;", "previousMediaPlaylist", "Landroidx/media3/exoplayer/hls/playlist/HlsMediaPlaylist;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SanitizedHlsPlaylistParserFactory implements HlsPlaylistParserFactory {
    private static final String TAG = "SanitizedHlsParser";
    private static final String ZERO_IV = "IV=0x00000000000000000000000000000000";
    private final HlsPlaylistParserFactory delegate;
    private final boolean forPreviewExtractor;
    private final boolean preferLowestVariant;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final Regex AUDIO_ATTR_REGEX = new Regex(",?\\s*AUDIO=\"[^\"]*\"", RegexOption.IGNORE_CASE);
    private static final Regex SUBTITLES_ATTR_REGEX = new Regex(",?\\s*SUBTITLES=\"[^\"]*\"", RegexOption.IGNORE_CASE);
    private static final Regex CC_ATTR_REGEX = new Regex(",?\\s*CLOSED-CAPTIONS=\"[^\"]*\"", RegexOption.IGNORE_CASE);

    public SanitizedHlsPlaylistParserFactory() {
        this(null, false, false, 7, null);
    }

    public SanitizedHlsPlaylistParserFactory(HlsPlaylistParserFactory delegate, boolean z, boolean z2) {
        Intrinsics.checkNotNullParameter(delegate, "delegate");
        this.delegate = delegate;
        this.preferLowestVariant = z;
        this.forPreviewExtractor = z2;
    }

    public /* synthetic */ SanitizedHlsPlaylistParserFactory(DefaultHlsPlaylistParserFactory defaultHlsPlaylistParserFactory, boolean z, boolean z2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? new DefaultHlsPlaylistParserFactory() : defaultHlsPlaylistParserFactory, (i & 2) != 0 ? false : z, (i & 4) != 0 ? false : z2);
    }

    /* JADX INFO: compiled from: SanitizedHlsPlaylistParserFactory.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J.\u0010\u000b\u001a\u00020\u00052\u0006\u0010\f\u001a\u00020\u00052\b\b\u0002\u0010\r\u001a\u00020\u000e2\b\b\u0002\u0010\u000f\u001a\u00020\u000e2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011J*\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0002J\u0010\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002J\u0018\u0010\u0016\u001a\u00020\u00052\u0006\u0010\u0017\u001a\u00020\u00052\u0006\u0010\u0018\u001a\u00020\u0005H\u0002J.\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001a2\b\b\u0002\u0010\r\u001a\u00020\u000e2\b\b\u0002\u0010\u000f\u001a\u00020\u000e2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/SanitizedHlsPlaylistParserFactory$Companion;", "", "<init>", "()V", "TAG", "", "ZERO_IV", "AUDIO_ATTR_REGEX", "Lkotlin/text/Regex;", "SUBTITLES_ATTR_REGEX", "CC_ATTR_REGEX", "sanitizeHlsPlaylistText", "rawText", "preferLowestVariant", "", "forPreviewExtractor", "playlistUri", "Landroid/net/Uri;", "reorderMultivariantVariants", "text", "sanitizeStreamInfForPreview", "streamInfLine", "resolveVariantUri", "baseUriStr", "relativeOrAbs", "sanitizeHlsInputStream", "Ljava/io/InputStream;", "inputStream", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public static /* synthetic */ String sanitizeHlsPlaylistText$default(Companion companion, String str, boolean z, boolean z2, Uri uri, int i, Object obj) {
            if ((i & 2) != 0) {
                z = false;
            }
            if ((i & 4) != 0) {
                z2 = false;
            }
            if ((i & 8) != 0) {
                uri = null;
            }
            return companion.sanitizeHlsPlaylistText(str, z, z2, uri);
        }

        public final String sanitizeHlsPlaylistText(String rawText, boolean preferLowestVariant, boolean forPreviewExtractor, Uri playlistUri) {
            String string;
            Intrinsics.checkNotNullParameter(rawText, "rawText");
            if (!StringsKt.contains$default((CharSequence) rawText, (CharSequence) "#EXTM3U", false, 2, (Object) null)) {
                return rawText;
            }
            if (StringsKt.startsWith$default(rawText, "\ufeff", false, 2, (Object) null)) {
                rawText = rawText.substring(1);
                Intrinsics.checkNotNullExpressionValue(rawText, "substring(...)");
            }
            if (forPreviewExtractor) {
                String str = rawText;
                if (!StringsKt.contains((CharSequence) str, (CharSequence) "#EXT-X-INDEPENDENT-SEGMENTS", true)) {
                    rawText = new Regex("#EXTM3U[^\\r\\n]*", RegexOption.IGNORE_CASE).replaceFirst(str, "$0\n#EXT-X-INDEPENDENT-SEGMENTS");
                }
            }
            if (StringsKt.contains((CharSequence) rawText, (CharSequence) "#EXT-X-STREAM-INF:", true)) {
                rawText = reorderMultivariantVariants(rawText, preferLowestVariant, forPreviewExtractor, playlistUri);
            }
            String str2 = rawText;
            if (!StringsKt.contains$default((CharSequence) str2, (CharSequence) "#EXT-X-KEY:", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str2, (CharSequence) "#EXT-X-MAP:", false, 2, (Object) null)) {
                return rawText;
            }
            List<String> listLines = StringsKt.lines(str2);
            ArrayList arrayList = new ArrayList(listLines.size() + 4);
            Iterator<String> it = listLines.iterator();
            boolean z = false;
            loop0: while (true) {
                String str3 = null;
                while (true) {
                    if (!it.hasNext()) {
                        break loop0;
                    }
                    string = StringsKt.trim((CharSequence) it.next()).toString();
                    if (StringsKt.startsWith(string, "#EXT-X-KEY:", true)) {
                        String str4 = string;
                        str3 = (!(StringsKt.contains((CharSequence) str4, (CharSequence) "METHOD=AES-128", true) || StringsKt.contains((CharSequence) str4, (CharSequence) "METHOD=SAMPLE-AES", true)) || StringsKt.contains((CharSequence) str4, (CharSequence) "IV=", true)) ? null : string;
                        arrayList.add(string);
                    } else if (!StringsKt.startsWith(string, "#EXT-X-MAP:", true) || str3 == null) {
                        arrayList.add(string);
                    }
                }
                int size = arrayList.size() - 1;
                if (size >= 0) {
                    while (true) {
                        int i = size - 1;
                        if (Intrinsics.areEqual(arrayList.get(size), str3)) {
                            arrayList.set(size, str3 + ",IV=0x00000000000000000000000000000000");
                            z = true;
                            break;
                        }
                        if (i < 0) {
                            break;
                        }
                        size = i;
                    }
                }
                arrayList.add(string);
                arrayList.add(str3);
            }
            if (z) {
                Log.d(SanitizedHlsPlaylistParserFactory.TAG, "🛠️ HLS manifesti sanitize edildi (Init segment AES-128 IV uyumluluğu eklendi)");
            }
            return CollectionsKt.joinToString$default(arrayList, "\n", null, null, 0, null, null, 62, null);
        }

        /* JADX WARN: Code duplicated, block: B:152:0x030e  */
        /* JADX WARN: Code duplicated, block: B:172:0x0349  */
        /* JADX WARN: Code duplicated, block: B:174:0x034f  */
        /* JADX WARN: Code duplicated, block: B:177:0x0358  */
        /* JADX WARN: Code duplicated, block: B:179:0x035b  */
        /* JADX WARN: Code duplicated, block: B:180:0x035d  */
        /* JADX WARN: Code duplicated, block: B:191:0x03b2  */
        /* JADX WARN: Code duplicated, block: B:193:0x03c8  */
        private final String reorderMultivariantVariants(String text, boolean preferLowestVariant, boolean forPreviewExtractor, Uri playlistUri) {
            ArrayList arrayList;
            ArrayList arrayList2;
            ArrayList arrayList3;
            int size;
            List listSortedWith;
            boolean z;
            Object objPrevious;
            boolean z2;
            boolean z3;
            List list;
            int iIntValue;
            long jLongValue;
            int i;
            int i2;
            List list2;
            String str;
            List<String> groupValues;
            String str2;
            String str3;
            List<String> groupValues2;
            String str4;
            Object obj;
            Iterator it;
            Object objPrevious2;
            List<String> listLines = StringsKt.lines(text);
            ArrayList arrayList4 = new ArrayList();
            ArrayList arrayList5 = new ArrayList();
            ArrayList arrayList6 = new ArrayList();
            ArrayList arrayList7 = new ArrayList();
            boolean z4 = false;
            for (String strSanitizeStreamInfForPreview : listLines) {
                String string = StringsKt.trim((CharSequence) strSanitizeStreamInfForPreview).toString();
                if (forPreviewExtractor && StringsKt.startsWith(string, "#EXT-X-MEDIA:", true)) {
                    String str5 = string;
                    if (StringsKt.contains((CharSequence) str5, (CharSequence) "TYPE=AUDIO", true) || StringsKt.contains((CharSequence) str5, (CharSequence) "TYPE=SUBTITLES", true) || StringsKt.contains((CharSequence) str5, (CharSequence) "TYPE=CLOSED-CAPTIONS", true)) {
                    }
                }
                if (StringsKt.startsWith(string, "#EXT-X-STREAM-INF:", true)) {
                    List list3 = arrayList7;
                    if (!(list3 instanceof Collection) || !list3.isEmpty()) {
                        Iterator it2 = list3.iterator();
                        while (it2.hasNext()) {
                            String string2 = StringsKt.trim((CharSequence) it2.next()).toString();
                            if (string2.length() > 0 && !StringsKt.startsWith$default(string2, "#", false, 2, (Object) null)) {
                                arrayList5.add(arrayList7);
                                break;
                            }
                        }
                    }
                    if (forPreviewExtractor) {
                        strSanitizeStreamInfForPreview = sanitizeStreamInfForPreview(string);
                    }
                    arrayList7 = CollectionsKt.mutableListOf(strSanitizeStreamInfForPreview);
                    z4 = true;
                } else if (!arrayList7.isEmpty()) {
                    arrayList7.add(strSanitizeStreamInfForPreview);
                    if (!StringsKt.startsWith$default(string, "#", false, 2, (Object) null) && string.length() > 0) {
                        arrayList5.add(arrayList7);
                        arrayList7 = new ArrayList();
                    }
                } else if (StringsKt.startsWith(string, "#EXT-X-I-FRAME-STREAM-INF:", true)) {
                    arrayList6.add(strSanitizeStreamInfForPreview);
                } else if (!z4) {
                    arrayList4.add(strSanitizeStreamInfForPreview);
                } else {
                    arrayList6.add(strSanitizeStreamInfForPreview);
                }
            }
            List list4 = arrayList7;
            if (!(list4 instanceof Collection) || !list4.isEmpty()) {
                Iterator it3 = list4.iterator();
                while (it3.hasNext()) {
                    String string3 = StringsKt.trim((CharSequence) it3.next()).toString();
                    if (string3.length() > 0 && !StringsKt.startsWith$default(string3, "#", false, 2, (Object) null)) {
                        arrayList5.add(arrayList7);
                        break;
                    }
                }
            }
            if (arrayList5.isEmpty()) {
                return text;
            }
            final Regex regex = new Regex("RESOLUTION=(\\d+)x(\\d+)", RegexOption.IGNORE_CASE);
            final Regex regex2 = new Regex("BANDWIDTH=(\\d+)", RegexOption.IGNORE_CASE);
            if (forPreviewExtractor) {
                String string4 = playlistUri != null ? playlistUri.toString() : null;
                if (string4 != null) {
                    String str6 = string4;
                    z = StringsKt.contains((CharSequence) str6, (CharSequence) "dplayer", true) || StringsKt.contains((CharSequence) str6, (CharSequence) "nm.php", true) || StringsKt.contains((CharSequence) str6, (CharSequence) "nl.php", true);
                } else {
                    z = false;
                }
                ArrayList arrayList8 = arrayList5;
                if ((arrayList8 instanceof Collection) && arrayList8.isEmpty()) {
                    arrayList = arrayList4;
                    arrayList2 = arrayList5;
                    arrayList3 = arrayList6;
                    z2 = false;
                    break;
                }
                Iterator it4 = arrayList8.iterator();
                while (true) {
                    if (!it4.hasNext()) {
                        arrayList = arrayList4;
                        arrayList2 = arrayList5;
                        arrayList3 = arrayList6;
                        z2 = false;
                        break;
                    }
                    List list5 = (List) it4.next();
                    arrayList = arrayList4;
                    ListIterator listIterator = list5.listIterator(list5.size());
                    while (true) {
                        if (!listIterator.hasPrevious()) {
                            arrayList2 = arrayList5;
                            arrayList3 = arrayList6;
                            objPrevious = null;
                            break;
                        }
                        objPrevious = listIterator.previous();
                        ListIterator listIterator2 = listIterator;
                        String string5 = StringsKt.trim((CharSequence) objPrevious).toString();
                        if (string5.length() > 0) {
                            arrayList2 = arrayList5;
                            arrayList3 = arrayList6;
                            if (!StringsKt.startsWith$default(string5, "#", false, 2, (Object) null)) {
                                break;
                            }
                        } else {
                            arrayList2 = arrayList5;
                            arrayList3 = arrayList6;
                        }
                        listIterator = listIterator2;
                        arrayList5 = arrayList2;
                        arrayList6 = arrayList3;
                    }
                    String str7 = (String) objPrevious;
                    if (str7 == null) {
                        str7 = "";
                    }
                    if (StringsKt.contains((CharSequence) str7, (CharSequence) ".php", true)) {
                        z2 = true;
                        break;
                    }
                    arrayList4 = arrayList;
                    arrayList5 = arrayList2;
                    arrayList6 = arrayList3;
                }
                String str8 = string4;
                if (str8 == null || StringsKt.isBlank(str8)) {
                    z3 = z2;
                    list = null;
                } else {
                    Iterator it5 = arrayList8.iterator();
                    while (true) {
                        if (!it5.hasNext()) {
                            z3 = z2;
                            obj = null;
                            break;
                        }
                        Object next = it5.next();
                        List list6 = (List) next;
                        ListIterator listIterator3 = list6.listIterator(list6.size());
                        while (true) {
                            if (!listIterator3.hasPrevious()) {
                                z3 = z2;
                                it = it5;
                                obj = next;
                                objPrevious2 = null;
                                break;
                            }
                            objPrevious2 = listIterator3.previous();
                            String string6 = StringsKt.trim((CharSequence) objPrevious2).toString();
                            z3 = z2;
                            it = it5;
                            if (string6.length() > 0) {
                                obj = next;
                                if (!StringsKt.startsWith$default(string6, "#", false, 2, (Object) null)) {
                                    break;
                                }
                            } else {
                                obj = next;
                            }
                            z2 = z3;
                            it5 = it;
                            next = obj;
                        }
                        String str9 = (String) objPrevious2;
                        String string7 = str9 != null ? StringsKt.trim((CharSequence) str9).toString() : null;
                        if (string7 != null ? SharedPlaybackSegmentCache.INSTANCE.isCachedOrInFlight(SanitizedHlsPlaylistParserFactory.INSTANCE.resolveVariantUri(string4, string7)) : false) {
                            break;
                        }
                        z2 = z3;
                        it5 = it;
                    }
                    list = (List) obj;
                }
                if (list == null || (str3 = (String) CollectionsKt.firstOrNull(list)) == null) {
                    iIntValue = 0;
                } else {
                    MatchResult matchResultFind$default = Regex.find$default(regex, str3, 0, 2, null);
                    Integer intOrNull = (matchResultFind$default == null || (groupValues2 = matchResultFind$default.getGroupValues()) == null || (str4 = (String) CollectionsKt.getOrNull(groupValues2, 2)) == null) ? null : StringsKt.toIntOrNull(str4);
                    if (intOrNull != null) {
                        iIntValue = intOrNull.intValue();
                    } else {
                        iIntValue = 0;
                    }
                }
                if (list == null || (str = (String) CollectionsKt.firstOrNull(list)) == null) {
                    size = 0;
                } else {
                    size = 0;
                    Long longOrNull = null;
                    MatchResult matchResultFind$default2 = Regex.find$default(regex2, str, 0, 2, null);
                    if (matchResultFind$default2 != null && (groupValues = matchResultFind$default2.getGroupValues()) != null && (str2 = (String) CollectionsKt.getOrNull(groupValues, 1)) != null) {
                        longOrNull = StringsKt.toLongOrNull(str2);
                    }
                    jLongValue = longOrNull != null ? longOrNull.longValue() : 0L;
                    if (1 <= iIntValue || iIntValue >= 481) {
                        if (1 <= jLongValue || jLongValue >= 1500001) {
                            i = size;
                        } else {
                            i = 1;
                        }
                        if (i != 0) {
                            i2 = 1;
                        } else {
                            i2 = size;
                        }
                    } else {
                        i2 = 1;
                    }
                    if (list == null && (z || z3 || i2 != 0 || arrayList2.size() <= 1)) {
                        Log.d(SanitizedHlsPlaylistParserFactory.TAG, "⚡ Önizleme çıkarıcısı ana oynatıcının hafif/güvenli varyantına kilitlendi (0 ek manifest isteği)");
                        ArrayList arrayList9 = new ArrayList(arrayList.size() + list.size() + arrayList3.size());
                        arrayList9.addAll(arrayList);
                        arrayList9.addAll(list);
                        arrayList9.addAll(arrayList3);
                        return CollectionsKt.joinToString$default(arrayList9, "\n", null, null, 0, null, null, 62, null);
                    }
                    if (!z3 || z) {
                        final Comparator comparator = new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$1
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                int intOrNull2;
                                int intOrNull3;
                                List<String> groupValues3;
                                String str10;
                                List<String> groupValues4;
                                String str11;
                                String str12 = (String) CollectionsKt.firstOrNull((List) t);
                                if (str12 == null) {
                                    str12 = "";
                                }
                                MatchResult matchResultFind$default3 = Regex.find$default(regex, str12, 0, 2, null);
                                if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 2)) == null || (intOrNull2 = StringsKt.toIntOrNull(str11)) == null) {
                                    intOrNull2 = 0;
                                }
                                Integer num = intOrNull2;
                                String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                                MatchResult matchResultFind$default4 = Regex.find$default(regex, str13 != null ? str13 : "", 0, 2, null);
                                if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 2)) == null || (intOrNull3 = StringsKt.toIntOrNull(str10)) == null) {
                                    intOrNull3 = 0;
                                }
                                return ComparisonsKt.compareValues(num, intOrNull3);
                            }
                        };
                        list2 = (List) CollectionsKt.maxWithOrNull(arrayList8, new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$1
                            @Override // java.util.Comparator
                            public final int compare(T t, T t2) {
                                long longOrNull2;
                                long longOrNull3;
                                List<String> groupValues3;
                                String str10;
                                List<String> groupValues4;
                                String str11;
                                int iCompare = comparator.compare(t, t2);
                                if (iCompare != 0) {
                                    return iCompare;
                                }
                                String str12 = (String) CollectionsKt.firstOrNull((List) t);
                                if (str12 == null) {
                                    str12 = "";
                                }
                                MatchResult matchResultFind$default3 = Regex.find$default(regex2, str12, 0, 2, null);
                                if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 1)) == null || (longOrNull2 = StringsKt.toLongOrNull(str11)) == null) {
                                    longOrNull2 = 0L;
                                }
                                Long l = longOrNull2;
                                String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                                MatchResult matchResultFind$default4 = Regex.find$default(regex2, str13 != null ? str13 : "", 0, 2, null);
                                if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 1)) == null || (longOrNull3 = StringsKt.toLongOrNull(str10)) == null) {
                                    longOrNull3 = 0L;
                                }
                                return ComparisonsKt.compareValues(l, longOrNull3);
                            }
                        });
                        if (list2 != null) {
                            ArrayList arrayList10 = new ArrayList(arrayList.size() + list2.size() + arrayList3.size());
                            arrayList10.addAll(arrayList);
                            arrayList10.addAll(list2);
                            arrayList10.addAll(arrayList3);
                            return CollectionsKt.joinToString$default(arrayList10, "\n", null, null, 0, null, null, 62, null);
                        }
                    }
                }
                if (1 <= iIntValue) {
                    if (1 <= jLongValue) {
                        i = size;
                    } else {
                        i = size;
                    }
                    if (i != 0) {
                        i2 = 1;
                    } else {
                        i2 = size;
                    }
                } else {
                    if (1 <= jLongValue) {
                        i = size;
                    } else {
                        i = size;
                    }
                    if (i != 0) {
                        i2 = 1;
                    } else {
                        i2 = size;
                    }
                }
                if (list == null) {
                }
                if (!z3) {
                    final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$1
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int intOrNull2;
                            int intOrNull3;
                            List<String> groupValues3;
                            String str10;
                            List<String> groupValues4;
                            String str11;
                            String str12 = (String) CollectionsKt.firstOrNull((List) t);
                            if (str12 == null) {
                                str12 = "";
                            }
                            MatchResult matchResultFind$default3 = Regex.find$default(regex, str12, 0, 2, null);
                            if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 2)) == null || (intOrNull2 = StringsKt.toIntOrNull(str11)) == null) {
                                intOrNull2 = 0;
                            }
                            Integer num = intOrNull2;
                            String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                            MatchResult matchResultFind$default4 = Regex.find$default(regex, str13 != null ? str13 : "", 0, 2, null);
                            if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 2)) == null || (intOrNull3 = StringsKt.toIntOrNull(str10)) == null) {
                                intOrNull3 = 0;
                            }
                            return ComparisonsKt.compareValues(num, intOrNull3);
                        }
                    };
                    list2 = (List) CollectionsKt.maxWithOrNull(arrayList8, new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$1
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            long longOrNull2;
                            long longOrNull3;
                            List<String> groupValues3;
                            String str10;
                            List<String> groupValues4;
                            String str11;
                            int iCompare = comparator2.compare(t, t2);
                            if (iCompare != 0) {
                                return iCompare;
                            }
                            String str12 = (String) CollectionsKt.firstOrNull((List) t);
                            if (str12 == null) {
                                str12 = "";
                            }
                            MatchResult matchResultFind$default3 = Regex.find$default(regex2, str12, 0, 2, null);
                            if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 1)) == null || (longOrNull2 = StringsKt.toLongOrNull(str11)) == null) {
                                longOrNull2 = 0L;
                            }
                            Long l = longOrNull2;
                            String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                            MatchResult matchResultFind$default4 = Regex.find$default(regex2, str13 != null ? str13 : "", 0, 2, null);
                            if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 1)) == null || (longOrNull3 = StringsKt.toLongOrNull(str10)) == null) {
                                longOrNull3 = 0L;
                            }
                            return ComparisonsKt.compareValues(l, longOrNull3);
                        }
                    });
                    if (list2 != null) {
                        ArrayList arrayList11 = new ArrayList(arrayList.size() + list2.size() + arrayList3.size());
                        arrayList11.addAll(arrayList);
                        arrayList11.addAll(list2);
                        arrayList11.addAll(arrayList3);
                        return CollectionsKt.joinToString$default(arrayList11, "\n", null, null, 0, null, null, 62, null);
                    }
                } else {
                    final Comparator comparator3 = new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$1
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int intOrNull2;
                            int intOrNull3;
                            List<String> groupValues3;
                            String str10;
                            List<String> groupValues4;
                            String str11;
                            String str12 = (String) CollectionsKt.firstOrNull((List) t);
                            if (str12 == null) {
                                str12 = "";
                            }
                            MatchResult matchResultFind$default3 = Regex.find$default(regex, str12, 0, 2, null);
                            if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 2)) == null || (intOrNull2 = StringsKt.toIntOrNull(str11)) == null) {
                                intOrNull2 = 0;
                            }
                            Integer num = intOrNull2;
                            String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                            MatchResult matchResultFind$default4 = Regex.find$default(regex, str13 != null ? str13 : "", 0, 2, null);
                            if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 2)) == null || (intOrNull3 = StringsKt.toIntOrNull(str10)) == null) {
                                intOrNull3 = 0;
                            }
                            return ComparisonsKt.compareValues(num, intOrNull3);
                        }
                    };
                    list2 = (List) CollectionsKt.maxWithOrNull(arrayList8, new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$1
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            long longOrNull2;
                            long longOrNull3;
                            List<String> groupValues3;
                            String str10;
                            List<String> groupValues4;
                            String str11;
                            int iCompare = comparator3.compare(t, t2);
                            if (iCompare != 0) {
                                return iCompare;
                            }
                            String str12 = (String) CollectionsKt.firstOrNull((List) t);
                            if (str12 == null) {
                                str12 = "";
                            }
                            MatchResult matchResultFind$default3 = Regex.find$default(regex2, str12, 0, 2, null);
                            if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 1)) == null || (longOrNull2 = StringsKt.toLongOrNull(str11)) == null) {
                                longOrNull2 = 0L;
                            }
                            Long l = longOrNull2;
                            String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                            MatchResult matchResultFind$default4 = Regex.find$default(regex2, str13 != null ? str13 : "", 0, 2, null);
                            if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 1)) == null || (longOrNull3 = StringsKt.toLongOrNull(str10)) == null) {
                                longOrNull3 = 0L;
                            }
                            return ComparisonsKt.compareValues(l, longOrNull3);
                        }
                    });
                    if (list2 != null) {
                        ArrayList arrayList12 = new ArrayList(arrayList.size() + list2.size() + arrayList3.size());
                        arrayList12.addAll(arrayList);
                        arrayList12.addAll(list2);
                        arrayList12.addAll(arrayList3);
                        return CollectionsKt.joinToString$default(arrayList12, "\n", null, null, 0, null, null, 62, null);
                    }
                }
            } else {
                arrayList = arrayList4;
                arrayList2 = arrayList5;
                arrayList3 = arrayList6;
                size = 0;
            }
            if (preferLowestVariant) {
                final Comparator comparator4 = new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareBy$2
                    /* JADX WARN: Code duplicated, block: B:19:0x003f  */
                    /* JADX WARN: Code duplicated, block: B:37:0x007e  */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Integer intOrNull2;
                        Integer num;
                        List<String> groupValues3;
                        String str10;
                        Integer intOrNull3;
                        List<String> groupValues4;
                        String str11;
                        String str12 = (String) CollectionsKt.firstOrNull((List) t);
                        if (str12 == null) {
                            str12 = "";
                        }
                        MatchResult matchResultFind$default3 = Regex.find$default(regex, str12, 0, 2, null);
                        if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 2)) == null || (intOrNull2 = StringsKt.toIntOrNull(str11)) == null) {
                            intOrNull2 = Integer.MAX_VALUE;
                        } else {
                            if (intOrNull2.intValue() <= 0) {
                                intOrNull2 = null;
                            }
                            if (intOrNull2 == null) {
                                intOrNull2 = Integer.MAX_VALUE;
                            }
                        }
                        Integer num2 = intOrNull2;
                        String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                        MatchResult matchResultFind$default4 = Regex.find$default(regex, str13 != null ? str13 : "", 0, 2, null);
                        if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 2)) == null || (intOrNull3 = StringsKt.toIntOrNull(str10)) == null) {
                            num = (Comparable) Integer.MAX_VALUE;
                        } else {
                            Integer num3 = intOrNull3.intValue() > 0 ? intOrNull3 : null;
                            if (num3 != null) {
                                num = num3;
                            } else {
                                num = (Comparable) Integer.MAX_VALUE;
                            }
                        }
                        return ComparisonsKt.compareValues(num2, num);
                    }
                };
                listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenBy$2
                    /* JADX WARN: Code duplicated, block: B:22:0x004f  */
                    /* JADX WARN: Code duplicated, block: B:40:0x0090  */
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        Long longOrNull2;
                        Long l;
                        List<String> groupValues3;
                        String str10;
                        Long longOrNull3;
                        List<String> groupValues4;
                        String str11;
                        int iCompare = comparator4.compare(t, t2);
                        if (iCompare != 0) {
                            return iCompare;
                        }
                        String str12 = (String) CollectionsKt.firstOrNull((List) t);
                        if (str12 == null) {
                            str12 = "";
                        }
                        MatchResult matchResultFind$default3 = Regex.find$default(regex2, str12, 0, 2, null);
                        if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 1)) == null || (longOrNull2 = StringsKt.toLongOrNull(str11)) == null) {
                            longOrNull2 = Long.MAX_VALUE;
                        } else {
                            if (longOrNull2.longValue() <= 0) {
                                longOrNull2 = null;
                            }
                            if (longOrNull2 == null) {
                                longOrNull2 = Long.MAX_VALUE;
                            }
                        }
                        Long l2 = longOrNull2;
                        String str13 = (String) CollectionsKt.firstOrNull((List) t2);
                        MatchResult matchResultFind$default4 = Regex.find$default(regex2, str13 != null ? str13 : "", 0, 2, null);
                        if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 1)) == null || (longOrNull3 = StringsKt.toLongOrNull(str10)) == null) {
                            l = (Comparable) Long.MAX_VALUE;
                        } else {
                            Long l3 = longOrNull3.longValue() > 0 ? longOrNull3 : null;
                            if (l3 != null) {
                                l = l3;
                            } else {
                                l = (Comparable) Long.MAX_VALUE;
                            }
                        }
                        return ComparisonsKt.compareValues(l2, l);
                    }
                });
            } else {
                final Comparator comparator5 = new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$compareByDescending$1
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        int intOrNull2;
                        int intOrNull3;
                        List<String> groupValues3;
                        String str10;
                        List<String> groupValues4;
                        String str11;
                        String str12 = (String) CollectionsKt.firstOrNull((List) t2);
                        if (str12 == null) {
                            str12 = "";
                        }
                        MatchResult matchResultFind$default3 = Regex.find$default(regex, str12, 0, 2, null);
                        if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 2)) == null || (intOrNull2 = StringsKt.toIntOrNull(str11)) == null) {
                            intOrNull2 = 0;
                        }
                        Integer num = intOrNull2;
                        String str13 = (String) CollectionsKt.firstOrNull((List) t);
                        MatchResult matchResultFind$default4 = Regex.find$default(regex, str13 != null ? str13 : "", 0, 2, null);
                        if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 2)) == null || (intOrNull3 = StringsKt.toIntOrNull(str10)) == null) {
                            intOrNull3 = 0;
                        }
                        return ComparisonsKt.compareValues(num, intOrNull3);
                    }
                };
                listSortedWith = CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$Companion$reorderMultivariantVariants$$inlined$thenByDescending$1
                    @Override // java.util.Comparator
                    public final int compare(T t, T t2) {
                        long longOrNull2;
                        long longOrNull3;
                        List<String> groupValues3;
                        String str10;
                        List<String> groupValues4;
                        String str11;
                        int iCompare = comparator5.compare(t, t2);
                        if (iCompare != 0) {
                            return iCompare;
                        }
                        String str12 = (String) CollectionsKt.firstOrNull((List) t2);
                        if (str12 == null) {
                            str12 = "";
                        }
                        MatchResult matchResultFind$default3 = Regex.find$default(regex2, str12, 0, 2, null);
                        if (matchResultFind$default3 == null || (groupValues4 = matchResultFind$default3.getGroupValues()) == null || (str11 = (String) CollectionsKt.getOrNull(groupValues4, 1)) == null || (longOrNull2 = StringsKt.toLongOrNull(str11)) == null) {
                            longOrNull2 = 0L;
                        }
                        Long l = longOrNull2;
                        String str13 = (String) CollectionsKt.firstOrNull((List) t);
                        MatchResult matchResultFind$default4 = Regex.find$default(regex2, str13 != null ? str13 : "", 0, 2, null);
                        if (matchResultFind$default4 == null || (groupValues3 = matchResultFind$default4.getGroupValues()) == null || (str10 = (String) CollectionsKt.getOrNull(groupValues3, 1)) == null || (longOrNull3 = StringsKt.toLongOrNull(str10)) == null) {
                            longOrNull3 = 0L;
                        }
                        return ComparisonsKt.compareValues(l, longOrNull3);
                    }
                });
            }
            List listListOf = (!forPreviewExtractor || listSortedWith.isEmpty()) ? listSortedWith : CollectionsKt.listOf(CollectionsKt.first(listSortedWith));
            Log.d(SanitizedHlsPlaylistParserFactory.TAG, "🎯 Master Playlist varyantları yeniden sıralandı (" + listListOf.size() + "/" + listSortedWith.size() + " varyant, preferLowest=" + preferLowestVariant + ", preview=" + forPreviewExtractor + ")");
            int size2 = arrayList.size();
            Iterator it6 = listListOf.iterator();
            while (it6.hasNext()) {
                size += ((List) it6.next()).size();
            }
            ArrayList arrayList13 = new ArrayList(size2 + size + arrayList3.size());
            arrayList13.addAll(arrayList);
            Iterator it7 = listListOf.iterator();
            while (it7.hasNext()) {
                arrayList13.addAll((List) it7.next());
            }
            arrayList13.addAll(arrayList3);
            return CollectionsKt.joinToString$default(arrayList13, "\n", null, null, 0, null, null, 62, null);
        }

        private final String sanitizeStreamInfForPreview(String streamInfLine) {
            String strReplace$default = StringsKt.replace$default(SanitizedHlsPlaylistParserFactory.CC_ATTR_REGEX.replace(SanitizedHlsPlaylistParserFactory.SUBTITLES_ATTR_REGEX.replace(SanitizedHlsPlaylistParserFactory.AUDIO_ATTR_REGEX.replace(streamInfLine, ""), ""), ""), ":,", ":", false, 4, (Object) null);
            if (StringsKt.contains((CharSequence) strReplace$default, (CharSequence) "CODECS=", true)) {
                return strReplace$default;
            }
            return strReplace$default + ",CODECS=\"avc1.64001f\"";
        }

        private final String resolveVariantUri(String baseUriStr, String relativeOrAbs) {
            if (!StringsKt.startsWith(relativeOrAbs, "http://", true) && !StringsKt.startsWith(relativeOrAbs, "https://", true)) {
                try {
                    String string = new URI(baseUriStr).resolve(relativeOrAbs).toString();
                    Intrinsics.checkNotNull(string);
                    return string;
                } catch (Exception unused) {
                }
            }
            return relativeOrAbs;
        }

        public static /* synthetic */ InputStream sanitizeHlsInputStream$default(Companion companion, InputStream inputStream, boolean z, boolean z2, Uri uri, int i, Object obj) {
            if ((i & 2) != 0) {
                z = false;
            }
            if ((i & 4) != 0) {
                z2 = false;
            }
            if ((i & 8) != 0) {
                uri = null;
            }
            return companion.sanitizeHlsInputStream(inputStream, z, z2, uri);
        }

        public final InputStream sanitizeHlsInputStream(InputStream inputStream, boolean preferLowestVariant, boolean forPreviewExtractor, Uri playlistUri) {
            ByteArrayInputStream byteArrayInputStream;
            Intrinsics.checkNotNullParameter(inputStream, "inputStream");
            try {
                byte[] bytes = ByteStreamsKt.readBytes(inputStream);
                Charset UTF_8 = StandardCharsets.UTF_8;
                Intrinsics.checkNotNullExpressionValue(UTF_8, "UTF_8");
                String str = new String(bytes, UTF_8);
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "#EXTM3U", false, 2, (Object) null) && (forPreviewExtractor || StringsKt.contains$default((CharSequence) str, (CharSequence) "#EXT-X-KEY:", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "#EXT-X-MAP:", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "#EXT-X-STREAM-INF:", false, 2, (Object) null))) {
                    String strSanitizeHlsPlaylistText = sanitizeHlsPlaylistText(str, preferLowestVariant, forPreviewExtractor, playlistUri);
                    Charset UTF_9 = StandardCharsets.UTF_8;
                    Intrinsics.checkNotNullExpressionValue(UTF_9, "UTF_8");
                    byte[] bytes2 = strSanitizeHlsPlaylistText.getBytes(UTF_9);
                    Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
                    byteArrayInputStream = new ByteArrayInputStream(bytes2);
                } else {
                    byteArrayInputStream = new ByteArrayInputStream(bytes);
                }
                return byteArrayInputStream;
            } catch (Exception e) {
                Log.w(SanitizedHlsPlaylistParserFactory.TAG, "HLS stream sanitize hatası: " + e.getMessage());
                return inputStream;
            }
        }
    }

    @Override // androidx.media3.exoplayer.hls.playlist.HlsPlaylistParserFactory
    public ParsingLoadable.Parser<HlsPlaylist> createPlaylistParser() {
        final ParsingLoadable.Parser<HlsPlaylist> parserCreatePlaylistParser = this.delegate.createPlaylistParser();
        Intrinsics.checkNotNullExpressionValue(parserCreatePlaylistParser, "createPlaylistParser(...)");
        return new ParsingLoadable.Parser() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda0
            @Override // androidx.media3.exoplayer.upstream.ParsingLoadable.Parser
            public final Object parse(Uri uri, InputStream inputStream) {
                return SanitizedHlsPlaylistParserFactory.createPlaylistParser$lambda$0(this.f$0, parserCreatePlaylistParser, uri, inputStream);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final HlsPlaylist createPlaylistParser$lambda$0(SanitizedHlsPlaylistParserFactory sanitizedHlsPlaylistParserFactory, ParsingLoadable.Parser parser, Uri uri, InputStream inputStream) throws IOException {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(inputStream, "inputStream");
        Object obj = parser.parse(uri, INSTANCE.sanitizeHlsInputStream(inputStream, sanitizedHlsPlaylistParserFactory.preferLowestVariant, sanitizedHlsPlaylistParserFactory.forPreviewExtractor, uri));
        Intrinsics.checkNotNullExpressionValue(obj, "parse(...)");
        HlsPlaylist hlsPlaylist = (HlsPlaylist) obj;
        if (hlsPlaylist instanceof HlsMediaPlaylist) {
            HlsMediaPlaylist hlsMediaPlaylist = (HlsMediaPlaylist) hlsPlaylist;
            List<HlsMediaPlaylist.Segment> segments = hlsMediaPlaylist.segments;
            Intrinsics.checkNotNullExpressionValue(segments, "segments");
            if (!segments.isEmpty() && (hlsMediaPlaylist.hasEndTag || hlsMediaPlaylist.segments.size() >= 8)) {
                SharedPlaybackSegmentCache sharedPlaybackSegmentCache = SharedPlaybackSegmentCache.INSTANCE;
                List<HlsMediaPlaylist.Segment> segments2 = hlsMediaPlaylist.segments;
                Intrinsics.checkNotNullExpressionValue(segments2, "segments");
                sharedPlaybackSegmentCache.updateVodHlsSegmentStartTimes(segments2, sanitizedHlsPlaylistParserFactory.forPreviewExtractor);
            }
        }
        return hlsPlaylist;
    }

    @Override // androidx.media3.exoplayer.hls.playlist.HlsPlaylistParserFactory
    public ParsingLoadable.Parser<HlsPlaylist> createPlaylistParser(HlsMultivariantPlaylist multivariantPlaylist, HlsMediaPlaylist previousMediaPlaylist) {
        Intrinsics.checkNotNullParameter(multivariantPlaylist, "multivariantPlaylist");
        final ParsingLoadable.Parser<HlsPlaylist> parserCreatePlaylistParser = this.delegate.createPlaylistParser(multivariantPlaylist, previousMediaPlaylist);
        Intrinsics.checkNotNullExpressionValue(parserCreatePlaylistParser, "createPlaylistParser(...)");
        return new ParsingLoadable.Parser() { // from class: com.gunes.tv.SanitizedHlsPlaylistParserFactory$$ExternalSyntheticLambda1
            @Override // androidx.media3.exoplayer.upstream.ParsingLoadable.Parser
            public final Object parse(Uri uri, InputStream inputStream) {
                return SanitizedHlsPlaylistParserFactory.createPlaylistParser$lambda$1(this.f$0, parserCreatePlaylistParser, uri, inputStream);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final HlsPlaylist createPlaylistParser$lambda$1(SanitizedHlsPlaylistParserFactory sanitizedHlsPlaylistParserFactory, ParsingLoadable.Parser parser, Uri uri, InputStream inputStream) throws IOException {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(inputStream, "inputStream");
        Object obj = parser.parse(uri, INSTANCE.sanitizeHlsInputStream(inputStream, sanitizedHlsPlaylistParserFactory.preferLowestVariant, sanitizedHlsPlaylistParserFactory.forPreviewExtractor, uri));
        Intrinsics.checkNotNullExpressionValue(obj, "parse(...)");
        HlsPlaylist hlsPlaylist = (HlsPlaylist) obj;
        if (hlsPlaylist instanceof HlsMediaPlaylist) {
            HlsMediaPlaylist hlsMediaPlaylist = (HlsMediaPlaylist) hlsPlaylist;
            List<HlsMediaPlaylist.Segment> segments = hlsMediaPlaylist.segments;
            Intrinsics.checkNotNullExpressionValue(segments, "segments");
            if (!segments.isEmpty() && (hlsMediaPlaylist.hasEndTag || hlsMediaPlaylist.segments.size() >= 8)) {
                SharedPlaybackSegmentCache sharedPlaybackSegmentCache = SharedPlaybackSegmentCache.INSTANCE;
                List<HlsMediaPlaylist.Segment> segments2 = hlsMediaPlaylist.segments;
                Intrinsics.checkNotNullExpressionValue(segments2, "segments");
                sharedPlaybackSegmentCache.updateVodHlsSegmentStartTimes(segments2, sanitizedHlsPlaylistParserFactory.forPreviewExtractor);
            }
        }
        return hlsPlaylist;
    }
}
