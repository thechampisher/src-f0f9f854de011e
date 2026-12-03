package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: VodListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/VodTypeCounts;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodListFragment$onViewCreated$2$counts$1", f = "VodListFragment.kt", i = {}, l = {ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodListFragment$onViewCreated$2$counts$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super VodTypeCounts>, Object> {
    int label;
    final /* synthetic */ VodListFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodListFragment$onViewCreated$2$counts$1(VodListFragment vodListFragment, Continuation<? super VodListFragment$onViewCreated$2$counts$1> continuation) {
        super(2, continuation);
        this.this$0 = vodListFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodListFragment$onViewCreated$2$counts$1(this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super VodTypeCounts> continuation) {
        return ((VodListFragment$onViewCreated$2$counts$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodDao vodDao = this.this$0.getVodDao();
            if (vodDao == null) {
                return null;
            }
            this.label = 1;
            obj = vodDao.getTypeCountsForSource(this.this$0.sourceId, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return (VodTypeCounts) obj;
    }
}
