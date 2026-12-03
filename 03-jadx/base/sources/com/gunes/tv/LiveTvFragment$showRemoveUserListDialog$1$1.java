package com.gunes.tv;

import android.widget.Toast;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: compiled from: LiveTvFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.LiveTvFragment$showRemoveUserListDialog$1$1", f = "LiveTvFragment.kt", i = {}, l = {376}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class LiveTvFragment$showRemoveUserListDialog$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Service $service;
    final /* synthetic */ long $userListId;
    int label;
    final /* synthetic */ LiveTvFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LiveTvFragment$showRemoveUserListDialog$1$1(LiveTvFragment liveTvFragment, Service service, long j, Continuation<? super LiveTvFragment$showRemoveUserListDialog$1$1> continuation) {
        super(2, continuation);
        this.this$0 = liveTvFragment;
        this.$service = service;
        this.$userListId = j;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new LiveTvFragment$showRemoveUserListDialog$1$1(this.this$0, this.$service, this.$userListId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((LiveTvFragment$showRemoveUserListDialog$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        ServiceCardAdapter serviceCardAdapter = null;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new LiveTvFragment$showRemoveUserListDialog$1$1$removed$1(this.this$0, this.$userListId, null), this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        if (((Boolean) obj).booleanValue()) {
            ServiceCardAdapter serviceCardAdapter2 = this.this$0.serviceAdapter;
            if (serviceCardAdapter2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("serviceAdapter");
            } else {
                serviceCardAdapter = serviceCardAdapter2;
            }
            serviceCardAdapter.removeItem(this.$service);
            Toast.makeText(this.this$0.getContext(), this.this$0.getString(R.string.toast_user_channel_list_removed_format, this.$service.getName()), 0).show();
        }
        return Unit.INSTANCE;
    }
}
