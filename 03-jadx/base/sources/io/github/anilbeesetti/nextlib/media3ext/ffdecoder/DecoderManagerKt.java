package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DecoderManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0002H\u0000¨\u0006\u0004"}, d2 = {"requiresMediaCodecRestart", "", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "other", "media3ext"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class DecoderManagerKt {
    public static final boolean requiresMediaCodecRestart(DecoderMode decoderMode, DecoderMode other) {
        Intrinsics.checkNotNullParameter(decoderMode, "<this>");
        Intrinsics.checkNotNullParameter(other, "other");
        return (decoderMode == other || decoderMode == DecoderMode.FFMPEG || other == DecoderMode.FFMPEG) ? false : true;
    }
}
