package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: DecoderMode.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0007\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007¨\u0006\b"}, d2 = {"Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "", "<init>", "(Ljava/lang/String;I)V", "AUTO", "HARDWARE", "SOFTWARE", "FFMPEG", "media3ext"}, k = 1, mv = {2, 2, 0}, xi = 48)
public enum DecoderMode {
    AUTO,
    HARDWARE,
    SOFTWARE,
    FFMPEG;

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    public static EnumEntries<DecoderMode> getEntries() {
        return $ENTRIES;
    }
}
