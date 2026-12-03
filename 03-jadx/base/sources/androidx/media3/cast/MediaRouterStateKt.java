package androidx.media3.cast;

import android.content.Context;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.EffectsKt;
import androidx.mediarouter.media.MediaRouteSelector;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MediaRouterState.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u001d\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0001¢\u0006\u0002\u0010\u0006¨\u0006\u0007"}, d2 = {"rememberMediaRouterState", "Landroidx/media3/cast/MediaRouterState;", "context", "Landroid/content/Context;", "selector", "Landroidx/mediarouter/media/MediaRouteSelector;", "(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;Landroidx/compose/runtime/Composer;I)Landroidx/media3/cast/MediaRouterState;", "lib-cast"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MediaRouterStateKt {
    public static final MediaRouterState rememberMediaRouterState(Context context, MediaRouteSelector selector, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(selector, "selector");
        ComposerKt.sourceInformationMarkerStart(composer, 1559956043, "C(rememberMediaRouterState)N(context,selector)44@1715L67,45@1818L30,45@1785L63:MediaRouterState.kt#rixhmv");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1559956043, i, -1, "androidx.media3.cast.rememberMediaRouterState (MediaRouterState.kt:43)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, 174175886, "CC(remember):MediaRouterState.kt#9igjgp");
        boolean zChanged = composer.changed(context) | composer.changed(selector);
        Object objRememberedValue = composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.INSTANCE.getEmpty()) {
            objRememberedValue = new MediaRouterState(context, selector);
            composer.updateRememberedValue(objRememberedValue);
        }
        MediaRouterState mediaRouterState = (MediaRouterState) objRememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        ComposerKt.sourceInformationMarkerStart(composer, 174179145, "CC(remember):MediaRouterState.kt#9igjgp");
        boolean zChangedInstance = composer.changedInstance(mediaRouterState);
        Object objRememberedValue2 = composer.rememberedValue();
        if (zChangedInstance || objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
            objRememberedValue2 = (Function2) new MediaRouterStateKt$rememberMediaRouterState$1$1(mediaRouterState, null);
            composer.updateRememberedValue(objRememberedValue2);
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        EffectsKt.LaunchedEffect(mediaRouterState, (Function2<? super CoroutineScope, ? super Continuation<? super Unit>, ? extends Object>) objRememberedValue2, composer, 0);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return mediaRouterState;
    }
}
