package androidx.media3.cast;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.mediarouter.media.MediaRouteSelector;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MediaRouteButton.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "androidx.media3.cast.MediaRouteButtonKt$MediaRouteButtonContainer$1$1", f = "MediaRouteButton.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
final class MediaRouteButtonKt$MediaRouteButtonContainer$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $context;
    final /* synthetic */ MutableState<MediaRouteSelector> $selector$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MediaRouteButtonKt$MediaRouteButtonContainer$1$1(Context context, MutableState<MediaRouteSelector> mutableState, Continuation<? super MediaRouteButtonKt$MediaRouteButtonContainer$1$1> continuation) {
        super(2, continuation);
        this.$context = context;
        this.$selector$delegate = mutableState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MediaRouteButtonKt$MediaRouteButtonContainer$1$1(this.$context, this.$selector$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MediaRouteButtonKt$MediaRouteButtonContainer$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        Cast singletonInstance = Cast.getSingletonInstance(this.$context);
        singletonInstance.ensureInitialized(this.$context);
        final MutableState<MediaRouteSelector> mutableState = this.$selector$delegate;
        MediaRouteSelector mediaRouteSelectorRegisterListenerAndGetCurrentSelector = singletonInstance.registerListenerAndGetCurrentSelector(new Cast.MediaRouteSelectorListener() { // from class: androidx.media3.cast.MediaRouteButtonKt$MediaRouteButtonContainer$1$1$mediaRouteSelectorListener$1
            @Override // androidx.media3.cast.Cast.MediaRouteSelectorListener
            protected void onMediaRouteSelectorChanged(MediaRouteSelector mediaRouteSelector) {
                Intrinsics.checkNotNullParameter(mediaRouteSelector, "mediaRouteSelector");
                mutableState.setValue(mediaRouteSelector);
            }
        });
        if (mediaRouteSelectorRegisterListenerAndGetCurrentSelector != null) {
            this.$selector$delegate.setValue(mediaRouteSelectorRegisterListenerAndGetCurrentSelector);
        }
        return Unit.INSTANCE;
    }
}
