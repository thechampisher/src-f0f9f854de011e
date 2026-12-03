package androidx.media3.cast;

import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import kotlin.Metadata;

/* JADX INFO: compiled from: MediaRouteButtonState.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\r\u0010\u0000\u001a\u00020\u0001H\u0007¢\u0006\u0002\u0010\u0002¨\u0006\u0003"}, d2 = {"rememberMediaRouteButtonState", "Landroidx/media3/cast/MediaRouteButtonState;", "(Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouteButtonState;", "lib-cast"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MediaRouteButtonStateKt {
    public static final MediaRouteButtonState rememberMediaRouteButtonState(Composer composer, int i) {
        ComposerKt.sourceInformationMarkerStart(composer, -2106889234, "C(rememberMediaRouteButtonState)41@1447L36:MediaRouteButtonState.kt#rixhmv");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-2106889234, i, -1, "androidx.media3.cast.rememberMediaRouteButtonState (MediaRouteButtonState.kt:40)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, -1790954382, "CC(remember):MediaRouteButtonState.kt#9igjgp");
        Object objRememberedValue = composer.rememberedValue();
        if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
            objRememberedValue = new MediaRouteButtonState();
            composer.updateRememberedValue(objRememberedValue);
        }
        MediaRouteButtonState mediaRouteButtonState = (MediaRouteButtonState) objRememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return mediaRouteButtonState;
    }
}
