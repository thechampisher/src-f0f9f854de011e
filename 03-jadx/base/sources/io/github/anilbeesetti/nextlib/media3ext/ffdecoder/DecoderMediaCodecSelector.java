package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import androidx.media3.common.MimeTypes;
import androidx.media3.exoplayer.mediacodec.MediaCodecInfo;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.mediacodec.MediaCodecUtil;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DecoderRendererController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0001\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0001¢\u0006\u0004\b\u0005\u0010\u0006J&\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;", "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;", "controller", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;", "delegate", "<init>", "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V", "getDecoderInfos", "", "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;", "mimeType", "", "requiresSecureDecoder", "", "requiresTunnelingDecoder", "media3ext"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DecoderMediaCodecSelector implements MediaCodecSelector {
    private final DecoderRendererController controller;
    private final MediaCodecSelector delegate;

    /* JADX INFO: compiled from: DecoderRendererController.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[DecoderMode.values().length];
            try {
                iArr[DecoderMode.AUTO.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[DecoderMode.HARDWARE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[DecoderMode.SOFTWARE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[DecoderMode.FFMPEG.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public DecoderMediaCodecSelector(DecoderRendererController controller, MediaCodecSelector delegate) {
        Intrinsics.checkNotNullParameter(controller, "controller");
        Intrinsics.checkNotNullParameter(delegate, "delegate");
        this.controller = controller;
        this.delegate = delegate;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ DecoderMediaCodecSelector(DecoderRendererController decoderRendererController, MediaCodecSelector DEFAULT, int i, DefaultConstructorMarker defaultConstructorMarker) {
        if ((i & 2) != 0) {
            DEFAULT = MediaCodecSelector.DEFAULT;
            Intrinsics.checkNotNullExpressionValue(DEFAULT, "DEFAULT");
        }
        this(decoderRendererController, DEFAULT);
    }

    @Override // androidx.media3.exoplayer.mediacodec.MediaCodecSelector
    public List<MediaCodecInfo> getDecoderInfos(String mimeType, boolean requiresSecureDecoder, boolean requiresTunnelingDecoder) throws MediaCodecUtil.DecoderQueryException {
        DecoderMode audioMode;
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        List<MediaCodecInfo> decoderInfos = this.delegate.getDecoderInfos(mimeType, requiresSecureDecoder, requiresTunnelingDecoder);
        Intrinsics.checkNotNullExpressionValue(decoderInfos, "getDecoderInfos(...)");
        List<MediaCodecInfo> list = decoderInfos;
        for (MediaCodecInfo mediaCodecInfo : list) {
            this.controller.getDecoderInfos$media3ext().put(mediaCodecInfo.name, mediaCodecInfo);
        }
        if (MimeTypes.isVideo(mimeType)) {
            audioMode = this.controller.getVideoMode();
        } else {
            if (!MimeTypes.isAudio(mimeType)) {
                return decoderInfos;
            }
            audioMode = this.controller.getAudioMode();
        }
        int i = WhenMappings.$EnumSwitchMapping$0[audioMode.ordinal()];
        if (i == 1) {
            return CollectionsKt.sortedWith(list, new Comparator() { // from class: io.github.anilbeesetti.nextlib.media3ext.ffdecoder.DecoderMediaCodecSelector$getDecoderInfos$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Integer.valueOf(DecoderRendererControllerKt.decoderPriority((MediaCodecInfo) t)), Integer.valueOf(DecoderRendererControllerKt.decoderPriority((MediaCodecInfo) t2)));
                }
            });
        }
        if (i == 2) {
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (((MediaCodecInfo) obj).hardwareAccelerated) {
                    arrayList.add(obj);
                }
            }
            return arrayList;
        }
        if (i != 3) {
            if (i != 4) {
                throw new NoWhenBranchMatchedException();
            }
            return CollectionsKt.emptyList();
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : list) {
            if (((MediaCodecInfo) obj2).softwareOnly) {
                arrayList2.add(obj2);
            }
        }
        return arrayList2;
    }
}
