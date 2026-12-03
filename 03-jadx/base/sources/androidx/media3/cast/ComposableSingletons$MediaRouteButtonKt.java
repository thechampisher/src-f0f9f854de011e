package androidx.media3.cast;

import androidx.compose.material3.IconKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.painter.Painter;
import androidx.compose.ui.res.PainterResources_androidKt;
import androidx.compose.ui.res.StringResources_androidKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MediaRouteButton.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
public final class ComposableSingletons$MediaRouteButtonKt {
    public static final ComposableSingletons$MediaRouteButtonKt INSTANCE = new ComposableSingletons$MediaRouteButtonKt();

    /* JADX INFO: renamed from: lambda$-508245284, reason: not valid java name */
    private static Function3<MediaRouterState, Composer, Integer, Unit> f44lambda$508245284 = ComposableLambdaKt.composableLambdaInstance(-508245284, false, new Function3() { // from class: androidx.media3.cast.ComposableSingletons$MediaRouteButtonKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(Object obj, Object obj2, Object obj3) {
            return ComposableSingletons$MediaRouteButtonKt.lambda__508245284$lambda$0((MediaRouterState) obj, (Composer) obj2, ((Integer) obj3).intValue());
        }
    });

    /* JADX INFO: renamed from: getLambda$-508245284$lib_cast, reason: not valid java name */
    public final Function3<MediaRouterState, Composer, Integer, Unit> m9403getLambda$508245284$lib_cast() {
        return f44lambda$508245284;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit lambda__508245284$lambda$0(MediaRouterState mediaRouterState, Composer composer, int i) {
        Painter painterPainterResource;
        String strStringResource;
        Intrinsics.checkNotNullParameter(mediaRouterState, "<this>");
        ComposerKt.sourceInformation(composer, "C211@7718L33:MediaRouteButton.kt#rixhmv");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-508245284, i, -1, "androidx.media3.cast.ComposableSingletons$MediaRouteButtonKt.lambda$-508245284.<anonymous> (MediaRouteButton.kt:197)");
        }
        if (mediaRouterState.getConnectionState() == 2) {
            composer.startReplaceGroup(1202557364);
            ComposerKt.sourceInformation(composer, "200@7206L56");
            painterPainterResource = PainterResources_androidKt.painterResource(R.drawable.media_route_button_connected, composer, 0);
            composer.endReplaceGroup();
        } else {
            composer.startReplaceGroup(1202559703);
            ComposerKt.sourceInformation(composer, "201@7279L59");
            painterPainterResource = PainterResources_androidKt.painterResource(R.drawable.media_route_button_disconnected, composer, 0);
            composer.endReplaceGroup();
        }
        Painter painter = painterPainterResource;
        int connectionState = mediaRouterState.getConnectionState();
        if (connectionState == 1) {
            composer.startReplaceGroup(1202569266);
            ComposerKt.sourceInformation(composer, "208@7578L54");
            strStringResource = StringResources_androidKt.stringResource(R.string.media_route_button_connecting, composer, 0);
            composer.endReplaceGroup();
        } else if (connectionState == 2) {
            composer.startReplaceGroup(1202565649);
            ComposerKt.sourceInformation(composer, "206@7465L53");
            strStringResource = StringResources_androidKt.stringResource(R.string.media_route_button_connected, composer, 0);
            composer.endReplaceGroup();
        } else {
            composer.startReplaceGroup(1202571540);
            ComposerKt.sourceInformation(composer, "209@7649L56");
            strStringResource = StringResources_androidKt.stringResource(R.string.media_route_button_disconnected, composer, 0);
            composer.endReplaceGroup();
        }
        IconKt.m3033Iconww6aTOc(painter, strStringResource, (Modifier) null, 0L, composer, Painter.$stable, 12);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        return Unit.INSTANCE;
    }
}
