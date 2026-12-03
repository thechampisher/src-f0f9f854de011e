package androidx.media3.cast;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.graphics.Color;
import android.os.Build;
import android.util.TypedValue;
import androidx.compose.material3.IconButtonKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt__SnapshotStateKt;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.mediarouter.app.MediaRouteChooserDialog;
import androidx.mediarouter.app.MediaRouteControllerDialog;
import androidx.mediarouter.app.SystemOutputSwitcherDialogController;
import androidx.mediarouter.media.MediaRouteSelector;
import androidx.mediarouter.media.MediaRouterParams;
import androidx.mediarouter.media.MediaTransferReceiver;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.internal.ws.WebSocketProtocol;

/* JADX INFO: compiled from: MediaRouteButton.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000P\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a!\u0010\u0000\u001a\u00020\u00012\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0006\u001a\u001f\u0010\u0007\u001a\u00020\u0001*\u00020\b2\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\nH\u0003¢\u0006\u0002\u0010\u000b\u001a\f\u0010\f\u001a\u00020\r*\u00020\bH\u0002\u001a\u001f\u0010\u000e\u001a\u00020\u0001*\u00020\b2\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\nH\u0003¢\u0006\u0002\u0010\u000b\u001a\u001f\u0010\u000f\u001a\u00020\u0001*\u00020\b2\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00010\nH\u0003¢\u0006\u0002\u0010\u000b\u001a+\u0010\u0010\u001a\u00020\u00012\u001c\u0010\u0011\u001a\u0018\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00010\u0012¢\u0006\u0002\b\u0013¢\u0006\u0002\b\u0014H\u0001¢\u0006\u0002\u0010\u0015\u001a\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0001\"&\u0010\u0016\u001a\u0018\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\u00010\u0012¢\u0006\u0002\b\u0013¢\u0006\u0002\b\u0014X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0017¨\u0006\u001c²\u0006\u0012\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001eX\u008a\u008e\u0002"}, d2 = {"MediaRouteButton", "", "modifier", "Landroidx/compose/ui/Modifier;", RemoteConfigConstants.ResponseFieldKey.STATE, "Landroidx/media3/cast/MediaRouteButtonState;", "(Landroidx/compose/ui/Modifier;Landroidx/media3/cast/MediaRouteButtonState;Landroidx/compose/runtime/Composer;II)V", "MediaRouteDialog", "Landroidx/media3/cast/MediaRouterState;", "onDismissRequest", "Lkotlin/Function0;", "(Landroidx/media3/cast/MediaRouterState;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "isMediaTransferEnabled", "", "MediaRouteChooserDialog", "MediaRouteControllerDialog", "MediaRouteButtonContainer", FirebaseAnalytics.Param.CONTENT, "Lkotlin/Function1;", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "(Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V", "mediaRouteButtonIcon", "Lkotlin/jvm/functions/Function3;", "resolveDialogTheme", "", "context", "Landroid/content/Context;", "lib-cast", "selector", "Landroidx/mediarouter/media/MediaRouteSelector;", "kotlin.jvm.PlatformType"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MediaRouteButtonKt {
    private static final Function3<MediaRouterState, Composer, Integer, Unit> mediaRouteButtonIcon = ComposableSingletons$MediaRouteButtonKt.INSTANCE.m9403getLambda$508245284$lib_cast();

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButton$lambda$6(Modifier modifier, MediaRouteButtonState mediaRouteButtonState, int i, int i2, Composer composer, int i3) {
        MediaRouteButton(modifier, mediaRouteButtonState, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButtonContainer$lambda$22(Function3 function3, int i, Composer composer, int i2) {
        MediaRouteButtonContainer(function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteChooserDialog$lambda$12(MediaRouterState mediaRouterState, Function0 function0, int i, Composer composer, int i2) {
        MediaRouteChooserDialog(mediaRouterState, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteControllerDialog$lambda$17(MediaRouterState mediaRouterState, Function0 function0, int i, Composer composer, int i2) {
        MediaRouteControllerDialog(mediaRouterState, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteDialog$lambda$7(MediaRouterState mediaRouterState, Function0 function0, int i, Composer composer, int i2) {
        MediaRouteDialog(mediaRouterState, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    public static final void MediaRouteButton(final Modifier modifier, final MediaRouteButtonState mediaRouteButtonState, Composer composer, final int i, final int i2) {
        int i3;
        Composer composerStartRestartGroup = composer.startRestartGroup(2093589466);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MediaRouteButton)N(modifier,state)100@3821L640,100@3795L666:MediaRouteButton.kt#rixhmv");
        int i4 = i2 & 1;
        if (i4 != 0) {
            i3 = i | 6;
        } else if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(modifier) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        if ((i & 48) == 0) {
            i3 |= ((i2 & 2) == 0 && composerStartRestartGroup.changed(mediaRouteButtonState)) ? 32 : 16;
        }
        if (composerStartRestartGroup.shouldExecute((i3 & 19) != 18, i3 & 1)) {
            composerStartRestartGroup.startDefaults();
            ComposerKt.sourceInformation(composerStartRestartGroup, "97@3725L31");
            if ((i & 1) == 0 || composerStartRestartGroup.getDefaultsInvalid()) {
                if (i4 != 0) {
                    modifier = Modifier.INSTANCE;
                }
                if ((i2 & 2) != 0) {
                    mediaRouteButtonState = MediaRouteButtonStateKt.rememberMediaRouteButtonState(composerStartRestartGroup, 0);
                    i3 &= -113;
                }
            } else {
                composerStartRestartGroup.skipToGroupEnd();
                if ((i2 & 2) != 0) {
                    i3 &= -113;
                }
            }
            composerStartRestartGroup.endDefaults();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2093589466, i3, -1, "androidx.media3.cast.MediaRouteButton (MediaRouteButton.kt:98)");
            }
            CastUtils.verifyMainThread();
            MediaRouteButtonContainer(ComposableLambdaKt.rememberComposableLambda(1960289677, true, new Function3() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda12
                @Override // kotlin.jvm.functions.Function3
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    return MediaRouteButtonKt.MediaRouteButton$lambda$5(mediaRouteButtonState, modifier, (MediaRouterState) obj, (Composer) obj2, ((Integer) obj3).intValue());
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda1
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MediaRouteButtonKt.MediaRouteButton$lambda$6(modifier, mediaRouteButtonState, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButton$lambda$5(final MediaRouteButtonState mediaRouteButtonState, Modifier modifier, final MediaRouterState MediaRouteButtonContainer, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(MediaRouteButtonContainer, "$this$MediaRouteButtonContainer");
        ComposerKt.sourceInformation(composer, "C102@3855L426,111@4305L36,101@3827L514:MediaRouteButton.kt#rixhmv");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1960289677, i, -1, "androidx.media3.cast.MediaRouteButton.<anonymous> (MediaRouteButton.kt:101)");
        }
        ComposerKt.sourceInformationMarkerStart(composer, -1652261833, "CC(remember):MediaRouteButton.kt#9igjgp");
        boolean zChangedInstance = composer.changedInstance(MediaRouteButtonContainer) | composer.changed(mediaRouteButtonState);
        Object objRememberedValue = composer.rememberedValue();
        if (zChangedInstance || objRememberedValue == Composer.INSTANCE.getEmpty()) {
            objRememberedValue = new Function0() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda8
                @Override // kotlin.jvm.functions.Function0
                public final Object invoke() {
                    return MediaRouteButtonKt.MediaRouteButton$lambda$5$lambda$1$lambda$0(MediaRouteButtonContainer, mediaRouteButtonState);
                }
            };
            composer.updateRememberedValue(objRememberedValue);
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        IconButtonKt.IconButton((Function0) objRememberedValue, modifier, false, null, null, null, ComposableLambdaKt.rememberComposableLambda(-728038865, true, new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda9
            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(Object obj, Object obj2) {
                return MediaRouteButtonKt.MediaRouteButton$lambda$5$lambda$2(MediaRouteButtonContainer, (Composer) obj, ((Integer) obj2).intValue());
            }
        }, composer, 54), composer, 1572864, 60);
        if (!mediaRouteButtonState.isPickerVisible()) {
            composer.startReplaceGroup(315652373);
        } else {
            composer.startReplaceGroup(319993985);
            ComposerKt.sourceInformation(composer, "115@4417L33,115@4381L70");
            ComposerKt.sourceInformationMarkerStart(composer, -1652244242, "CC(remember):MediaRouteButton.kt#9igjgp");
            boolean zChanged = composer.changed(mediaRouteButtonState);
            Object objRememberedValue2 = composer.rememberedValue();
            if (zChanged || objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda10
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MediaRouteButtonKt.MediaRouteButton$lambda$5$lambda$4$lambda$3(mediaRouteButtonState);
                    }
                };
                composer.updateRememberedValue(objRememberedValue2);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            MediaRouteDialog(MediaRouteButtonContainer, (Function0) objRememberedValue2, composer, i & 14);
        }
        composer.endReplaceGroup();
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButton$lambda$5$lambda$1$lambda$0(MediaRouterState mediaRouterState, MediaRouteButtonState mediaRouteButtonState) {
        MediaRouterParams routerParams = mediaRouterState.getMediaRouter().getRouterParams();
        boolean z = false;
        if (((routerParams != null ? routerParams.isOutputSwitcherEnabled() : false) && isMediaTransferEnabled(mediaRouterState)) && SystemOutputSwitcherDialogController.showDialog(mediaRouterState.getContext())) {
            z = true;
        }
        mediaRouteButtonState.setPickerVisible$lib_cast(!z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButton$lambda$5$lambda$2(MediaRouterState mediaRouterState, Composer composer, int i) {
        ComposerKt.sourceInformation(composer, "C112@4313L22:MediaRouteButton.kt#rixhmv");
        if (!composer.shouldExecute((i & 3) != 2, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-728038865, i, -1, "androidx.media3.cast.MediaRouteButton.<anonymous>.<anonymous> (MediaRouteButton.kt:112)");
            }
            mediaRouteButtonIcon.invoke(mediaRouterState, composer, 48);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit MediaRouteButton$lambda$5$lambda$4$lambda$3(MediaRouteButtonState mediaRouteButtonState) {
        mediaRouteButtonState.setPickerVisible$lib_cast(false);
        return Unit.INSTANCE;
    }

    private static final void MediaRouteDialog(final MediaRouterState mediaRouterState, final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1520914999);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MediaRouteDialog)N(onDismissRequest):MediaRouteButton.kt#rixhmv");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(mediaRouterState) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 32 : 16;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 19) != 18, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1520914999, i2, -1, "androidx.media3.cast.MediaRouteDialog (MediaRouteButton.kt:121)");
            }
            if (mediaRouterState.isConnectedToRemote()) {
                composerStartRestartGroup.startReplaceGroup(-1968611965);
                ComposerKt.sourceInformation(composerStartRestartGroup, "123@4588L44");
                MediaRouteControllerDialog(mediaRouterState, function0, composerStartRestartGroup, i2 & WebSocketProtocol.PAYLOAD_SHORT);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(-1968552538);
                ComposerKt.sourceInformation(composerStartRestartGroup, "125@4648L41");
                MediaRouteChooserDialog(mediaRouterState, function0, composerStartRestartGroup, i2 & WebSocketProtocol.PAYLOAD_SHORT);
                composerStartRestartGroup.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda7
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MediaRouteButtonKt.MediaRouteDialog$lambda$7(mediaRouterState, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final boolean isMediaTransferEnabled(MediaRouterState mediaRouterState) {
        if (Build.VERSION.SDK_INT < 30) {
            return false;
        }
        Intent intent = new Intent(mediaRouterState.getContext(), (Class<?>) MediaTransferReceiver.class);
        intent.setPackage(mediaRouterState.getContext().getPackageName());
        List<ResolveInfo> listQueryBroadcastReceivers = mediaRouterState.getContext().getPackageManager().queryBroadcastReceivers(intent, 0);
        Intrinsics.checkNotNullExpressionValue(listQueryBroadcastReceivers, "queryBroadcastReceivers(...)");
        boolean zIsEmpty = listQueryBroadcastReceivers.isEmpty();
        MediaRouterParams routerParams = mediaRouterState.getMediaRouter().getRouterParams();
        return !zIsEmpty && (routerParams == null || routerParams.isMediaTransferReceiverEnabled());
    }

    private static final void MediaRouteChooserDialog(final MediaRouterState mediaRouterState, final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(277942384);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MediaRouteChooserDialog)N(onDismissRequest)145@5392L250,145@5369L273:MediaRouteButton.kt#rixhmv");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(mediaRouterState) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 32 : 16;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 19) != 18, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(277942384, i2, -1, "androidx.media3.cast.MediaRouteChooserDialog (MediaRouteButton.kt:144)");
            }
            Unit unit = Unit.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 814662826, "CC(remember):MediaRouteButton.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(mediaRouterState) | ((i2 & 112) == 32);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function1() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return MediaRouteButtonKt.MediaRouteChooserDialog$lambda$11$lambda$10(mediaRouterState, function0, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            EffectsKt.DisposableEffect(unit, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) objRememberedValue, composerStartRestartGroup, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda4
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MediaRouteButtonKt.MediaRouteChooserDialog$lambda$12(mediaRouterState, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult MediaRouteChooserDialog$lambda$11$lambda$10(MediaRouterState mediaRouterState, final Function0 function0, DisposableEffectScope DisposableEffect) {
        Intrinsics.checkNotNullParameter(DisposableEffect, "$this$DisposableEffect");
        final MediaRouteChooserDialog mediaRouteChooserDialog = new MediaRouteChooserDialog(mediaRouterState.getContext(), resolveDialogTheme(mediaRouterState.getContext()));
        mediaRouteChooserDialog.setRouteSelector(mediaRouterState.getSelector());
        mediaRouteChooserDialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                function0.invoke();
            }
        });
        mediaRouteChooserDialog.show();
        return new DisposableEffectResult() { // from class: androidx.media3.cast.MediaRouteButtonKt$MediaRouteChooserDialog$lambda$11$lambda$10$$inlined$onDispose$1
            @Override // androidx.compose.runtime.DisposableEffectResult
            public void dispose() {
                mediaRouteChooserDialog.dismiss();
            }
        };
    }

    private static final void MediaRouteControllerDialog(final MediaRouterState mediaRouterState, final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1146073139);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MediaRouteControllerDialog)N(onDismissRequest)157@5771L217,157@5748L240:MediaRouteButton.kt#rixhmv");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(mediaRouterState) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 32 : 16;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 19) != 18, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1146073139, i2, -1, "androidx.media3.cast.MediaRouteControllerDialog (MediaRouteButton.kt:156)");
            }
            Unit unit = Unit.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1864654586, "CC(remember):MediaRouteButton.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(mediaRouterState) | ((i2 & 112) == 32);
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function1() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda2
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return MediaRouteButtonKt.MediaRouteControllerDialog$lambda$16$lambda$15(mediaRouterState, function0, (DisposableEffectScope) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            EffectsKt.DisposableEffect(unit, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) objRememberedValue, composerStartRestartGroup, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MediaRouteButtonKt.MediaRouteControllerDialog$lambda$17(mediaRouterState, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult MediaRouteControllerDialog$lambda$16$lambda$15(MediaRouterState mediaRouterState, final Function0 function0, DisposableEffectScope DisposableEffect) {
        Intrinsics.checkNotNullParameter(DisposableEffect, "$this$DisposableEffect");
        final MediaRouteControllerDialog mediaRouteControllerDialog = new MediaRouteControllerDialog(mediaRouterState.getContext(), resolveDialogTheme(mediaRouterState.getContext()));
        mediaRouteControllerDialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                function0.invoke();
            }
        });
        mediaRouteControllerDialog.show();
        return new DisposableEffectResult() { // from class: androidx.media3.cast.MediaRouteButtonKt$MediaRouteControllerDialog$lambda$16$lambda$15$$inlined$onDispose$1
            @Override // androidx.compose.runtime.DisposableEffectResult
            public void dispose() {
                mediaRouteControllerDialog.dismiss();
            }
        };
    }

    public static final void MediaRouteButtonContainer(final Function3<? super MediaRouterState, ? super Composer, ? super Integer, Unit> content, Composer composer, final int i) {
        int i2;
        Intrinsics.checkNotNullParameter(content, "content");
        Composer composerStartRestartGroup = composer.startRestartGroup(1306513474);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MediaRouteButtonContainer)N(content)174@6286L7,175@6312L53,176@6392L522,176@6368L546:MediaRouteButton.kt#rixhmv");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(content) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1306513474, i2, -1, "androidx.media3.cast.MediaRouteButtonContainer (MediaRouteButton.kt:173)");
            }
            ProvidableCompositionLocal<Context> localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Context context = (Context) objConsume;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1429003799, "CC(remember):MediaRouteButton.kt#9igjgp");
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(MediaRouteSelector.EMPTY, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            MutableState mutableState = (MutableState) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1429006828, "CC(remember):MediaRouteButton.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(context);
            MediaRouteButtonKt$MediaRouteButtonContainer$1$1 mediaRouteButtonKt$MediaRouteButtonContainer$1$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || mediaRouteButtonKt$MediaRouteButtonContainer$1$1RememberedValue == Composer.INSTANCE.getEmpty()) {
                mediaRouteButtonKt$MediaRouteButtonContainer$1$1RememberedValue = new MediaRouteButtonKt$MediaRouteButtonContainer$1$1(context, mutableState, null);
                composerStartRestartGroup.updateRememberedValue(mediaRouteButtonKt$MediaRouteButtonContainer$1$1RememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            EffectsKt.LaunchedEffect(context, (Function2<? super CoroutineScope, ? super Continuation<? super Unit>, ? extends Object>) mediaRouteButtonKt$MediaRouteButtonContainer$1$1RememberedValue, composerStartRestartGroup, 0);
            if (MediaRouteButtonContainer$lambda$19(mutableState).isEmpty()) {
                composerStartRestartGroup.startReplaceGroup(1343180672);
            } else {
                composerStartRestartGroup.startReplaceGroup(1350068097);
                ComposerKt.sourceInformation(composerStartRestartGroup, "191@6946L43,191@6990L9");
                MediaRouteSelector mediaRouteSelectorMediaRouteButtonContainer$lambda$19 = MediaRouteButtonContainer$lambda$19(mutableState);
                Intrinsics.checkNotNullExpressionValue(mediaRouteSelectorMediaRouteButtonContainer$lambda$19, "MediaRouteButtonContainer$lambda$19(...)");
                content.invoke(MediaRouterStateKt.rememberMediaRouterState(context, mediaRouteSelectorMediaRouteButtonContainer$lambda$19, composerStartRestartGroup, 0), composerStartRestartGroup, Integer.valueOf((i2 << 3) & 112));
            }
            composerStartRestartGroup.endReplaceGroup();
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: androidx.media3.cast.MediaRouteButtonKt$$ExternalSyntheticLambda5
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MediaRouteButtonKt.MediaRouteButtonContainer$lambda$22(content, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final MediaRouteSelector MediaRouteButtonContainer$lambda$19(MutableState<MediaRouteSelector> mutableState) {
        return mutableState.getValue();
    }

    public static final int resolveDialogTheme(Context context) {
        int color;
        Intrinsics.checkNotNullParameter(context, "context");
        Resources.Theme theme = context.getTheme();
        if (theme == null) {
            return R.style.AppThemeDialog;
        }
        TypedValue typedValue = new TypedValue();
        if (theme.resolveAttribute(androidx.appcompat.R.attr.colorPrimary, typedValue, true)) {
            if (typedValue.resourceId != 0) {
                Resources resources = context.getResources();
                if (resources == null) {
                    return R.style.AppThemeDialog;
                }
                color = resources.getColor(typedValue.resourceId, theme);
            } else {
                color = typedValue.data;
            }
            if (Color.alpha(color) == 255) {
                return 0;
            }
        }
        return R.style.AppThemeDialog;
    }
}
