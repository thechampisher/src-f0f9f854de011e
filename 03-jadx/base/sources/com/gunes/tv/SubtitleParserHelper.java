package com.gunes.tv;

import android.text.Html;
import androidx.media3.common.text.Cue;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.nio.charset.CodingErrorAction;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: SubtitleParserHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u001bB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0014\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\fJ\u0014\u0010\r\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u0011\u001a\u00020\u0005J\u0015\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0014\u001a\u00020\u0005¢\u0006\u0002\u0010\u0015J\"\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00170\t2\f\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u0019\u001a\u00020\u0013J\u0010\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0005H\u0002¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/SubtitleParserHelper;", "", "<init>", "()V", "decodeSubtitleBytes", "", "bytes", "", "parseFile", "", "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;", "file", "Ljava/io/File;", "parseInputStream", "inputStream", "Ljava/io/InputStream;", "parseText", "text", "parseTimestampToMs", "", "timestamp", "(Ljava/lang/String;)Ljava/lang/Long;", "findActiveCues", "Landroidx/media3/common/text/Cue;", "cues", "positionMs", "sanitizeSubtitleText", "TimedCue", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SubtitleParserHelper {
    public static final int $stable = 0;
    public static final SubtitleParserHelper INSTANCE = new SubtitleParserHelper();

    private SubtitleParserHelper() {
    }

    /* JADX INFO: compiled from: SubtitleParserHelper.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/SubtitleParserHelper$TimedCue;", "", "startMs", "", "endMs", "cue", "Landroidx/media3/common/text/Cue;", "<init>", "(JJLandroidx/media3/common/text/Cue;)V", "getStartMs", "()J", "getEndMs", "getCue", "()Landroidx/media3/common/text/Cue;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class TimedCue {
        public static final int $stable = 8;
        private final Cue cue;
        private final long endMs;
        private final long startMs;

        public static /* synthetic */ TimedCue copy$default(TimedCue timedCue, long j, long j2, Cue cue, int i, Object obj) {
            if ((i & 1) != 0) {
                j = timedCue.startMs;
            }
            long j3 = j;
            if ((i & 2) != 0) {
                j2 = timedCue.endMs;
            }
            long j4 = j2;
            if ((i & 4) != 0) {
                cue = timedCue.cue;
            }
            return timedCue.copy(j3, j4, cue);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getEndMs() {
            return this.endMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Cue getCue() {
            return this.cue;
        }

        public final TimedCue copy(long startMs, long endMs, Cue cue) {
            Intrinsics.checkNotNullParameter(cue, "cue");
            return new TimedCue(startMs, endMs, cue);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof TimedCue)) {
                return false;
            }
            TimedCue timedCue = (TimedCue) other;
            return this.startMs == timedCue.startMs && this.endMs == timedCue.endMs && Intrinsics.areEqual(this.cue, timedCue.cue);
        }

        public int hashCode() {
            return (((Long.hashCode(this.startMs) * 31) + Long.hashCode(this.endMs)) * 31) + this.cue.hashCode();
        }

        public String toString() {
            return "TimedCue(startMs=" + this.startMs + ", endMs=" + this.endMs + ", cue=" + this.cue + ")";
        }

        public TimedCue(long j, long j2, Cue cue) {
            Intrinsics.checkNotNullParameter(cue, "cue");
            this.startMs = j;
            this.endMs = j2;
            this.cue = cue;
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getEndMs() {
            return this.endMs;
        }

        public final Cue getCue() {
            return this.cue;
        }
    }

    public final String decodeSubtitleBytes(byte[] bytes) {
        String str;
        Intrinsics.checkNotNullParameter(bytes, "bytes");
        if (bytes.length == 0) {
            return "";
        }
        if (bytes.length >= 3 && bytes[0] == -17 && bytes[1] == -69 && bytes[2] == -65) {
            return new String(bytes, 3, bytes.length - 3, Charsets.UTF_8);
        }
        try {
            try {
                try {
                    String string = Charsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bytes)).toString();
                    Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                    return string;
                } catch (Exception unused) {
                    Charset charsetForName = Charset.forName("ISO-8859-9");
                    Intrinsics.checkNotNullExpressionValue(charsetForName, "forName(...)");
                    str = new String(bytes, charsetForName);
                    return str;
                }
            } catch (Exception unused2) {
                Charset charsetForName2 = Charset.forName("windows-1254");
                Intrinsics.checkNotNullExpressionValue(charsetForName2, "forName(...)");
                return new String(bytes, charsetForName2);
            }
        } catch (Exception unused3) {
            str = new String(bytes, Charsets.ISO_8859_1);
            return str;
        }
    }

    public final List<TimedCue> parseFile(File file) {
        Intrinsics.checkNotNullParameter(file, "file");
        if (!file.exists() || file.length() == 0) {
            return CollectionsKt.emptyList();
        }
        return parseText(decodeSubtitleBytes(FilesKt.readBytes(file)));
    }

    public final List<TimedCue> parseInputStream(InputStream inputStream) throws IOException {
        Intrinsics.checkNotNullParameter(inputStream, "inputStream");
        InputStream inputStream2 = inputStream;
        try {
            byte[] bytes = ByteStreamsKt.readBytes(inputStream2);
            CloseableKt.closeFinally(inputStream2, null);
            return parseText(decodeSubtitleBytes(bytes));
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(inputStream2, th);
                throw th2;
            }
        }
    }

    public final List<TimedCue> parseText(String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        if (StringsKt.isBlank(text)) {
            return CollectionsKt.emptyList();
        }
        List<String> listLines = StringsKt.lines(StringsKt.replace$default(StringsKt.replace$default(text, "\r\n", "\n", false, 4, (Object) null), "\r", "\n", false, 4, (Object) null));
        ArrayList arrayList = new ArrayList();
        Ref.LongRef longRef = new Ref.LongRef();
        longRef.element = -1L;
        Ref.LongRef longRef2 = new Ref.LongRef();
        longRef2.element = -1L;
        ArrayList arrayList2 = new ArrayList();
        boolean z = true;
        for (String str : listLines) {
            String string = StringsKt.trim((CharSequence) str).toString();
            if (z) {
                if (!StringsKt.startsWith(string, "WEBVTT", true) && !StringsKt.startsWith(string, "NOTE", true) && !StringsKt.startsWith(string, "STYLE", true) && !StringsKt.startsWith(string, "REGION", true)) {
                    if (string.length() == 0) {
                    }
                    z = false;
                }
            }
            String str2 = string;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "-->", false, 2, (Object) null)) {
                parseText$flushCue(longRef, longRef2, arrayList2, arrayList);
                int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str2, "-->", 0, false, 6, (Object) null);
                String strSubstring = string.substring(0, iIndexOf$default);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                String string2 = StringsKt.trim((CharSequence) strSubstring).toString();
                String strSubstring2 = string.substring(iIndexOf$default + 3);
                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                String string3 = StringsKt.trim((CharSequence) strSubstring2).toString();
                String str3 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) string3, new String[]{" ", "\t"}, false, 0, 6, (Object) null));
                if (str3 != null) {
                    string3 = str3;
                }
                Long timestampToMs = parseTimestampToMs(string2);
                Long timestampToMs2 = parseTimestampToMs(string3);
                if (timestampToMs != null && timestampToMs2 != null) {
                    longRef.element = timestampToMs.longValue();
                    longRef2.element = timestampToMs2.longValue();
                }
                z = false;
            } else if (longRef.element >= 0) {
                if (str2.length() == 0) {
                    parseText$flushCue(longRef, longRef2, arrayList2, arrayList);
                } else {
                    arrayList2.add(str);
                }
            }
        }
        parseText$flushCue(longRef, longRef2, arrayList2, arrayList);
        return CollectionsKt.sortedWith(arrayList, new Comparator() { // from class: com.gunes.tv.SubtitleParserHelper$parseText$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((SubtitleParserHelper.TimedCue) t).getStartMs()), Long.valueOf(((SubtitleParserHelper.TimedCue) t2).getStartMs()));
            }
        });
    }

    private static final void parseText$flushCue(Ref.LongRef longRef, Ref.LongRef longRef2, List<String> list, List<TimedCue> list2) {
        if (longRef.element >= 0 && longRef2.element > longRef.element && !list.isEmpty()) {
            String string = StringsKt.trim((CharSequence) CollectionsKt.joinToString$default(list, "\n", null, null, 0, null, null, 62, null)).toString();
            if (!StringsKt.isBlank(string)) {
                Cue cueBuild = new Cue.Builder().setText(Html.fromHtml(INSTANCE.sanitizeSubtitleText(string), 0)).build();
                Intrinsics.checkNotNullExpressionValue(cueBuild, "build(...)");
                list2.add(new TimedCue(longRef.element, longRef2.element, cueBuild));
            }
        }
        longRef.element = -1L;
        longRef2.element = -1L;
        list.clear();
    }

    public final Long parseTimestampToMs(String timestamp) {
        String strPadEnd;
        String strTake;
        String strPadEnd2;
        String strTake2;
        String strPadEnd3;
        String strTake3;
        Intrinsics.checkNotNullParameter(timestamp, "timestamp");
        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.replace$default(StringsKt.trim((CharSequence) timestamp).toString(), AbstractJsonLexerKt.COMMA, '.', false, 4, (Object) null), new String[]{":"}, false, 0, 6, (Object) null);
        try {
            int size = listSplit$default.size();
            long j = 0;
            if (size == 1) {
                List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.trim((CharSequence) listSplit$default.get(0)).toString(), new String[]{"."}, false, 0, 6, (Object) null);
                long j2 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default2.get(0)).toString());
                String str = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
                if (str != null && (strPadEnd = StringsKt.padEnd(str, 3, '0')) != null && (strTake = StringsKt.take(strPadEnd, 3)) != null) {
                    j = Long.parseLong(strTake);
                }
                return Long.valueOf((j2 * ((long) 1000)) + j);
            }
            if (size == 2) {
                long j3 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default.get(0)).toString());
                List listSplit$default3 = StringsKt.split$default((CharSequence) StringsKt.trim((CharSequence) listSplit$default.get(1)).toString(), new String[]{"."}, false, 0, 6, (Object) null);
                long j4 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default3.get(0)).toString());
                String str2 = (String) CollectionsKt.getOrNull(listSplit$default3, 1);
                if (str2 != null && (strPadEnd2 = StringsKt.padEnd(str2, 3, '0')) != null && (strTake2 = StringsKt.take(strPadEnd2, 3)) != null) {
                    j = Long.parseLong(strTake2);
                }
                return Long.valueOf((((j3 * ((long) 60)) + j4) * ((long) 1000)) + j);
            }
            if (size != 3) {
                return null;
            }
            long j5 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default.get(0)).toString());
            long j6 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default.get(1)).toString());
            List listSplit$default4 = StringsKt.split$default((CharSequence) StringsKt.trim((CharSequence) listSplit$default.get(2)).toString(), new String[]{"."}, false, 0, 6, (Object) null);
            long j7 = Long.parseLong(StringsKt.trim((CharSequence) listSplit$default4.get(0)).toString());
            String str3 = (String) CollectionsKt.getOrNull(listSplit$default4, 1);
            if (str3 != null && (strPadEnd3 = StringsKt.padEnd(str3, 3, '0')) != null && (strTake3 = StringsKt.take(strPadEnd3, 3)) != null) {
                j = Long.parseLong(strTake3);
            }
            return Long.valueOf((((j5 * ((long) 3600)) + (j6 * ((long) 60)) + j7) * ((long) 1000)) + j);
        } catch (Exception unused) {
            return null;
        }
    }

    public final List<Cue> findActiveCues(List<TimedCue> cues, long positionMs) {
        Intrinsics.checkNotNullParameter(cues, "cues");
        if (cues.isEmpty() || positionMs < 0) {
            return CollectionsKt.emptyList();
        }
        int size = cues.size() - 1;
        int i = 0;
        int i2 = -1;
        while (i <= size) {
            int i3 = (i + size) >>> 1;
            if (cues.get(i3).getStartMs() <= positionMs) {
                i = i3 + 1;
                i2 = i3;
            } else {
                size = i3 - 1;
            }
        }
        if (i2 == -1) {
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList = new ArrayList();
        while (i2 >= 0) {
            TimedCue timedCue = cues.get(i2);
            long startMs = timedCue.getStartMs();
            if (positionMs <= timedCue.getEndMs() && startMs <= positionMs) {
                arrayList.add(timedCue.getCue());
            } else if (positionMs - timedCue.getStartMs() > 60000) {
                break;
            }
            i2--;
        }
        return arrayList;
    }

    private final String sanitizeSubtitleText(String text) {
        return StringsKt.replace$default(new Regex("<\\d{2}:\\d{2}[^>]*>").replace(StringsKt.replace$default(new Regex("<c[^>]*>").replace(StringsKt.replace$default(new Regex("<v[^>]*>").replace(text, ""), "</v>", "", false, 4, (Object) null), ""), "</c>", "", false, 4, (Object) null), ""), "\n", "<br/>", false, 4, (Object) null);
    }
}
