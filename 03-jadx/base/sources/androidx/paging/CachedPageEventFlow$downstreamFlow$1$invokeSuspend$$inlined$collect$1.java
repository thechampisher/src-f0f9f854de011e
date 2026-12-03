package androidx.paging;

import androidx.media3.extractor.ts.TsExtractor;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.IndexedValue;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: Add missing generic type declarations: [T] */
/* JADX INFO: compiled from: Collect.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001J\u0019\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00028\u0000H\u0096@ø\u0001\u0000¢\u0006\u0002\u0010\u0005\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006\u0006¸\u0006\u0000"}, d2 = {"kotlinx/coroutines/flow/FlowKt__CollectKt$collect$3", "Lkotlinx/coroutines/flow/FlowCollector;", "emit", "", "value", "(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "kotlinx-coroutines-core"}, k = 1, mv = {1, 5, 1}, xi = 48)
public final class CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1<T> implements FlowCollector<IndexedValue<? extends PageEvent<T>>> {
    final /* synthetic */ FlowCollector $$this$flow$inlined;
    final /* synthetic */ Ref.IntRef $maxEventIndex$inlined;

    /* JADX INFO: renamed from: androidx.paging.CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1$1, reason: invalid class name */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1", f = "CachedPageEventFlow.kt", i = {0, 0}, l = {TsExtractor.TS_STREAM_TYPE_DTS_HD}, m = "emit", n = {"this", "indexedValue"}, s = {"L$0", "L$1"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1.this.emit(null, this);
        }
    }

    public CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1(Ref.IntRef intRef, FlowCollector flowCollector) {
        this.$maxEventIndex$inlined = intRef;
        this.$$this$flow$inlined = flowCollector;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public Object emit(IndexedValue<? extends PageEvent<T>> indexedValue, Continuation<? super Unit> continuation) {
        AnonymousClass1 anonymousClass1;
        IndexedValue<? extends PageEvent<T>> indexedValue2;
        CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1<T> cachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            indexedValue2 = indexedValue;
            Intrinsics.checkNotNull(indexedValue2);
            if (indexedValue2.getIndex() > this.$maxEventIndex$inlined.element) {
                FlowCollector flowCollector = this.$$this$flow$inlined;
                PageEvent<T> value = indexedValue2.getValue();
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = indexedValue2;
                anonymousClass1.label = 1;
                if (flowCollector.emit(value, anonymousClass1) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                cachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1 = this;
            }
            return Unit.INSTANCE;
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        indexedValue2 = (IndexedValue) anonymousClass1.L$1;
        cachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1 = (CachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1) anonymousClass1.L$0;
        ResultKt.throwOnFailure(obj);
        cachedPageEventFlow$downstreamFlow$1$invokeSuspend$$inlined$collect$1.$maxEventIndex$inlined.element = indexedValue2.getIndex();
        return Unit.INSTANCE;
    }
}
