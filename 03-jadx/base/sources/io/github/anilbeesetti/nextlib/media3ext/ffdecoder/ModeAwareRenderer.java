package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import androidx.media3.common.Format;
import androidx.media3.exoplayer.ForwardingRenderer;
import androidx.media3.exoplayer.Renderer;
import androidx.media3.exoplayer.RendererCapabilities;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DecoderRendererController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000)\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000*\u0001\u000b\b\u0001\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ\b\u0010\r\u001a\u00020\u000eH\u0016R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0004\u0010\tR\u0010\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\f¨\u0006\u000f"}, d2 = {"Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;", "Landroidx/media3/exoplayer/ForwardingRenderer;", "delegate", "Landroidx/media3/exoplayer/Renderer;", "isEnabled", "Lkotlin/Function0;", "", "<init>", "(Landroidx/media3/exoplayer/Renderer;Lkotlin/jvm/functions/Function0;)V", "()Lkotlin/jvm/functions/Function0;", "modeAwareCapabilities", "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer$modeAwareCapabilities$1;", "getCapabilities", "Landroidx/media3/exoplayer/RendererCapabilities;", "media3ext"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ModeAwareRenderer extends ForwardingRenderer {
    private final Function0<Boolean> isEnabled;
    private final ModeAwareRenderer$modeAwareCapabilities$1 modeAwareCapabilities;

    public final Function0<Boolean> isEnabled() {
        return this.isEnabled;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r3v1, types: [io.github.anilbeesetti.nextlib.media3ext.ffdecoder.ModeAwareRenderer$modeAwareCapabilities$1] */
    public ModeAwareRenderer(final Renderer delegate, Function0<Boolean> isEnabled) {
        super(delegate);
        Intrinsics.checkNotNullParameter(delegate, "delegate");
        Intrinsics.checkNotNullParameter(isEnabled, "isEnabled");
        this.isEnabled = isEnabled;
        this.modeAwareCapabilities = new RendererCapabilities(this) { // from class: io.github.anilbeesetti.nextlib.media3ext.ffdecoder.ModeAwareRenderer$modeAwareCapabilities$1
            private final /* synthetic */ RendererCapabilities $$delegate_0;
            final /* synthetic */ ModeAwareRenderer this$0;

            @Override // androidx.media3.exoplayer.RendererCapabilities
            public String getName() {
                String name = this.$$delegate_0.getName();
                Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                return name;
            }

            @Override // androidx.media3.exoplayer.RendererCapabilities
            public int getTrackType() {
                return this.$$delegate_0.getTrackType();
            }

            @Override // androidx.media3.exoplayer.RendererCapabilities
            public int supportsMixedMimeTypeAdaptation() {
                return this.$$delegate_0.supportsMixedMimeTypeAdaptation();
            }

            {
                this.this$0 = this;
                this.$$delegate_0 = this.$delegate.getCapabilities();
            }

            @Override // androidx.media3.exoplayer.RendererCapabilities
            public int supportsFormat(Format format) {
                Intrinsics.checkNotNullParameter(format, "format");
                return this.this$0.isEnabled().invoke().booleanValue() ? this.$delegate.getCapabilities().supportsFormat(format) : RendererCapabilities.create(0);
            }
        };
    }

    @Override // androidx.media3.exoplayer.ForwardingRenderer, androidx.media3.exoplayer.Renderer
    public RendererCapabilities getCapabilities() {
        return this.modeAwareCapabilities;
    }
}
