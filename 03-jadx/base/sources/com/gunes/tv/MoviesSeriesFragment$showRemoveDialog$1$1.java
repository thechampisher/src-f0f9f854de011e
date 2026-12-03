package com.gunes.tv;

import android.content.Context;
import android.widget.Toast;
import androidx.mediarouter.media.GlobalMediaRouter;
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

/* JADX INFO: compiled from: MoviesSeriesFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MoviesSeriesFragment$showRemoveDialog$1$1", f = "MoviesSeriesFragment.kt", i = {}, l = {GlobalMediaRouter.CallbackHandler.MSG_ROUTE_ANOTHER_SELECTED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class MoviesSeriesFragment$showRemoveDialog$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ VodSource $source;
    int label;
    final /* synthetic */ MoviesSeriesFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MoviesSeriesFragment$showRemoveDialog$1$1(MoviesSeriesFragment moviesSeriesFragment, VodSource vodSource, Continuation<? super MoviesSeriesFragment$showRemoveDialog$1$1> continuation) {
        super(2, continuation);
        this.this$0 = moviesSeriesFragment;
        this.$source = vodSource;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MoviesSeriesFragment$showRemoveDialog$1$1(this.this$0, this.$source, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MoviesSeriesFragment$showRemoveDialog$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodSourceCardMetadataStore vodSourceCardMetadataStore = VodSourceCardMetadataStore.INSTANCE;
            Context contextRequireContext = this.this$0.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
            vodSourceCardMetadataStore.clearSource(contextRequireContext, this.$source.getId());
            VodDao vodDao = this.this$0.getVodDao();
            if (vodDao != null) {
                this.label = 1;
                if (vodDao.deleteSourceAndItsContent(this.$source.getId(), this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_vod_source_removed_format, this.$source.getName()), 0).show();
        VodSourceAdapter vodSourceAdapter = this.this$0.vodSourceAdapter;
        VodSourceAdapter vodSourceAdapter2 = null;
        if (vodSourceAdapter == null) {
            Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            vodSourceAdapter = null;
        }
        if (vodSourceAdapter.getItemCount() == 0) {
            VodSourceAdapter vodSourceAdapter3 = this.this$0.vodSourceAdapter;
            if (vodSourceAdapter3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("vodSourceAdapter");
            } else {
                vodSourceAdapter2 = vodSourceAdapter3;
            }
            vodSourceAdapter2.toggleRemoveMode(false);
            this.this$0.updateButtonStates();
        }
        return Unit.INSTANCE;
    }
}
