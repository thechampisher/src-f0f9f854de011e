package androidx.paging;

import androidx.compose.ui.spatial.RectListKt;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: Add missing generic type declarations: [Value] */
/* JADX INFO: compiled from: PageFetcher.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0003\"\b\b\u0001\u0010\u0004*\u00020\u0003*\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00040\u00060\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Key", "", "Value", "Landroidx/paging/SimpleProducerScope;", "Landroidx/paging/PagingData;"}, k = 3, mv = {1, 5, 1}, xi = 48)
@DebugMetadata(c = "androidx.paging.PageFetcher$flow$1", f = "PageFetcher.kt", i = {}, l = {233}, m = "invokeSuspend", n = {}, s = {})
final class PageFetcher$flow$1<Value> extends SuspendLambda implements Function2<SimpleProducerScope<PagingData<Value>>, Continuation<? super Unit>, Object> {
    final /* synthetic */ RemoteMediator<Key, Value> $remoteMediator;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ PageFetcher<Key, Value> this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PageFetcher$flow$1(RemoteMediator<Key, Value> remoteMediator, PageFetcher<Key, Value> pageFetcher, Continuation<? super PageFetcher$flow$1> continuation) {
        super(2, continuation);
        this.$remoteMediator = remoteMediator;
        this.this$0 = pageFetcher;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        PageFetcher$flow$1 pageFetcher$flow$1 = new PageFetcher$flow$1(this.$remoteMediator, this.this$0, continuation);
        pageFetcher$flow$1.L$0 = obj;
        return pageFetcher$flow$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(SimpleProducerScope<PagingData<Value>> simpleProducerScope, Continuation<? super Unit> continuation) {
        return ((PageFetcher$flow$1) create(simpleProducerScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            final SimpleProducerScope simpleProducerScope = (SimpleProducerScope) this.L$0;
            RemoteMediator<Key, Value> remoteMediator = this.$remoteMediator;
            RemoteMediatorAccessor RemoteMediatorAccessor = remoteMediator == 0 ? null : RemoteMediatorAccessorKt.RemoteMediatorAccessor(simpleProducerScope, remoteMediator);
            this.label = 1;
            if (FlowExtKt.simpleTransformLatest(FlowKt.filterNotNull(FlowExtKt.simpleScan(FlowKt.onStart(((PageFetcher) this.this$0).refreshEvents.getFlow(), new AnonymousClass1(RemoteMediatorAccessor, null)), null, new AnonymousClass2(this.this$0, RemoteMediatorAccessor, null))), new PageFetcher$flow$1$invokeSuspend$$inlined$simpleMapLatest$1(null, this.this$0, RemoteMediatorAccessor)).collect(new FlowCollector<PagingData<Value>>() { // from class: androidx.paging.PageFetcher$flow$1$invokeSuspend$$inlined$collect$1
                @Override // kotlinx.coroutines.flow.FlowCollector
                public Object emit(PagingData<Value> pagingData, Continuation<? super Unit> continuation) {
                    Object objSend = simpleProducerScope.send(pagingData, continuation);
                    return objSend == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objSend : Unit.INSTANCE;
                }
            }, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcher$flow$1$1, reason: invalid class name */
    /* JADX INFO: compiled from: PageFetcher.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0003\"\b\b\u0001\u0010\u0004*\u00020\u0003*\b\u0012\u0004\u0012\u00020\u00060\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Key", "", "Value", "Lkotlinx/coroutines/flow/FlowCollector;", ""}, k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcher$flow$1$1", f = "PageFetcher.kt", i = {}, l = {RectListKt.BitOffsetForGesturable, RectListKt.BitOffsetForGesturable}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<FlowCollector<? super Boolean>, Continuation<? super Unit>, Object> {
        final /* synthetic */ RemoteMediatorAccessor<Key, Value> $remoteMediatorAccessor;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(RemoteMediatorAccessor<Key, Value> remoteMediatorAccessor, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$remoteMediatorAccessor = remoteMediatorAccessor;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$remoteMediatorAccessor, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(FlowCollector<? super Boolean> flowCollector, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(flowCollector, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:20:0x0046  */
        /* JADX WARN: Code restructure failed: missing block: B:14:0x003c, code lost:
        
            if (r7 == r0) goto L23;
         */
        /* JADX WARN: Code restructure failed: missing block: B:22:0x0056, code lost:
        
            if (r1.emit(kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r4), r6) == r0) goto L23;
         */
        /* JADX WARN: Type inference incomplete: some casts might be missing */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r7) {
            /*
                r6 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r6.label
                r2 = 0
                r3 = 2
                r4 = 1
                if (r1 == 0) goto L23
                if (r1 == r4) goto L1b
                if (r1 != r3) goto L13
                kotlin.ResultKt.throwOnFailure(r7)
                goto L59
            L13:
                java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r7.<init>(r0)
                throw r7
            L1b:
                java.lang.Object r1 = r6.L$0
                kotlinx.coroutines.flow.FlowCollector r1 = (kotlinx.coroutines.flow.FlowCollector) r1
                kotlin.ResultKt.throwOnFailure(r7)
                goto L3f
            L23:
                kotlin.ResultKt.throwOnFailure(r7)
                java.lang.Object r7 = r6.L$0
                r1 = r7
                kotlinx.coroutines.flow.FlowCollector r1 = (kotlinx.coroutines.flow.FlowCollector) r1
                androidx.paging.RemoteMediatorAccessor<Key, Value> r7 = r6.$remoteMediatorAccessor
                if (r7 != 0) goto L31
                r7 = r2
                goto L41
            L31:
                r5 = r6
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r6.L$0 = r1
                r6.label = r4
                java.lang.Object r7 = r7.initialize(r5)
                if (r7 != r0) goto L3f
                goto L58
            L3f:
                androidx.paging.RemoteMediator$InitializeAction r7 = (androidx.paging.RemoteMediator.InitializeAction) r7
            L41:
                androidx.paging.RemoteMediator$InitializeAction r5 = androidx.paging.RemoteMediator.InitializeAction.LAUNCH_INITIAL_REFRESH
                if (r7 != r5) goto L46
                goto L47
            L46:
                r4 = 0
            L47:
                java.lang.Boolean r7 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r4)
                r4 = r6
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r6.L$0 = r2
                r6.label = r3
                java.lang.Object r7 = r1.emit(r7, r4)
                if (r7 != r0) goto L59
            L58:
                return r0
            L59:
                kotlin.Unit r7 = kotlin.Unit.INSTANCE
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: androidx.paging.PageFetcher$flow$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Add missing generic type declarations: [Key] */
    /* JADX INFO: renamed from: androidx.paging.PageFetcher$flow$1$2, reason: invalid class name */
    /* JADX INFO: compiled from: PageFetcher.kt */
    @Metadata(d1 = {"\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000b\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u0003\u0018\u00010\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0004\"\b\b\u0001\u0010\u0003*\u00020\u00042\u0014\u0010\u0005\u001a\u0010\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u0003\u0018\u00010\u00012\u0006\u0010\u0006\u001a\u00020\u0007H\u008a@"}, d2 = {"<anonymous>", "Landroidx/paging/PageFetcher$GenerationInfo;", "Key", "Value", "", "previousGeneration", "triggerRemoteRefresh", ""}, k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcher$flow$1$2", f = "PageFetcher.kt", i = {0, 0, 1, 1, 1}, l = {66, 70}, m = "invokeSuspend", n = {"previousGeneration", "triggerRemoteRefresh", "previousGeneration", "pagingSource", "triggerRemoteRefresh"}, s = {"L$0", "Z$0", "L$0", "L$1", "Z$0"})
    static final class AnonymousClass2<Key> extends SuspendLambda implements Function3<PageFetcher.GenerationInfo<Key, Value>, Boolean, Continuation<? super PageFetcher.GenerationInfo<Key, Value>>, Object> {
        final /* synthetic */ RemoteMediatorAccessor<Key, Value> $remoteMediatorAccessor;
        /* synthetic */ Object L$0;
        Object L$1;
        /* synthetic */ boolean Z$0;
        int label;
        final /* synthetic */ PageFetcher<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(PageFetcher<Key, Value> pageFetcher, RemoteMediatorAccessor<Key, Value> remoteMediatorAccessor, Continuation<? super AnonymousClass2> continuation) {
            super(3, continuation);
            this.this$0 = pageFetcher;
            this.$remoteMediatorAccessor = remoteMediatorAccessor;
        }

        public final Object invoke(PageFetcher.GenerationInfo<Key, Value> generationInfo, boolean z, Continuation<? super PageFetcher.GenerationInfo<Key, Value>> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.this$0, this.$remoteMediatorAccessor, continuation);
            anonymousClass2.L$0 = generationInfo;
            anonymousClass2.Z$0 = z;
            return anonymousClass2.invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.jvm.functions.Function3
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Boolean bool, Object obj2) {
            return invoke((PageFetcher.GenerationInfo) obj, bool.booleanValue(), (Continuation) obj2);
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0089  */
        /* JADX WARN: Code duplicated, block: B:28:0x008b  */
        /* JADX WARN: Code duplicated, block: B:45:0x00b9  */
        /* JADX WARN: Code duplicated, block: B:46:0x00bb  */
        /* JADX WARN: Code duplicated, block: B:48:0x00c1  */
        /* JADX WARN: Code duplicated, block: B:49:0x00c3  */
        /* JADX WARN: Code duplicated, block: B:55:0x00d2  */
        /* JADX WARN: Code duplicated, block: B:58:0x00d9  */
        /* JADX WARN: Code duplicated, block: B:59:0x00db  */
        /* JADX WARN: Code duplicated, block: B:61:0x00e1  */
        /* JADX WARN: Code duplicated, block: B:65:0x00eb  */
        /* JADX WARN: Code duplicated, block: B:68:0x00f5  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objGenerateNewPagingSource;
            PageFetcher.GenerationInfo generationInfo;
            boolean z;
            Object objCurrentPagingState;
            boolean z2;
            PagingSource pagingSource;
            boolean z3;
            PagingState<Key, Value> state;
            PagingSource pagingSource2;
            List<PagingSource.LoadResult.Page<Key, Value>> pages;
            List<PagingSource.LoadResult.Page<Key, Value>> list;
            PagingState<Key, Value> state2;
            List<PagingSource.LoadResult.Page<Key, Value>> pages2;
            Integer anchorPosition;
            PagingState<Key, Value> pagingState;
            Object refreshKey;
            PagingState<Key, Value> state3;
            Integer anchorPosition2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                PageFetcher.GenerationInfo generationInfo2 = (PageFetcher.GenerationInfo) this.L$0;
                boolean z4 = this.Z$0;
                PageFetcher<Key, Value> pageFetcher = this.this$0;
                PagingSource<Key, Value> pagingSource$paging_common = generationInfo2 == null ? null : generationInfo2.getSnapshot().getPagingSource$paging_common();
                this.L$0 = generationInfo2;
                this.Z$0 = z4;
                this.label = 1;
                objGenerateNewPagingSource = pageFetcher.generateNewPagingSource(pagingSource$paging_common, this);
                if (objGenerateNewPagingSource != coroutine_suspended) {
                    generationInfo = generationInfo2;
                    z = z4;
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                z = this.Z$0;
                generationInfo = (PageFetcher.GenerationInfo) this.L$0;
                ResultKt.throwOnFailure(obj);
                objGenerateNewPagingSource = obj;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                z2 = this.Z$0;
                pagingSource = (PagingSource) this.L$1;
                PageFetcher.GenerationInfo generationInfo3 = (PageFetcher.GenerationInfo) this.L$0;
                ResultKt.throwOnFailure(obj);
                generationInfo = generationInfo3;
                objCurrentPagingState = obj;
            }
            state = (PagingState) objCurrentPagingState;
            z3 = z2;
            pagingSource2 = pagingSource;
            if (state == null) {
                pages = null;
            } else {
                pages = state.getPages();
            }
            list = pages;
            if ((list != null || list.isEmpty()) && generationInfo != null && (state2 = generationInfo.getState()) != null && (pages2 = state2.getPages()) != null && (!pages2.isEmpty())) {
            }
            if (state == null) {
                anchorPosition = null;
            } else {
                anchorPosition = state.getAnchorPosition();
            }
            if (anchorPosition == null) {
                if (generationInfo == null && (state3 = generationInfo.getState()) != null) {
                    anchorPosition2 = state3.getAnchorPosition();
                } else {
                    anchorPosition2 = null;
                }
                if (anchorPosition2 != null) {
                    state = generationInfo.getState();
                }
            }
            pagingState = state;
            if (pagingState == null) {
                refreshKey = null;
            } else {
                refreshKey = pagingSource2.getRefreshKey(pagingState);
            }
            if (refreshKey == null) {
                refreshKey = ((PageFetcher) this.this$0).initialKey;
            }
            Object obj2 = refreshKey;
            if (generationInfo != null) {
                generationInfo.getSnapshot().close();
            }
            if (generationInfo != null) {
                Job.DefaultImpls.cancel$default(generationInfo.getJob(), (CancellationException) null, 1, (Object) null);
            }
            return new PageFetcher.GenerationInfo(new PageFetcherSnapshot(obj2, pagingSource2, ((PageFetcher) this.this$0).config, ((PageFetcher) this.this$0).retryEvents.getFlow(), z3, this.$remoteMediatorAccessor, pagingState, new AnonymousClass1(this.this$0)), pagingState, JobKt__JobKt.Job$default((Job) null, 1, (Object) null));
            PagingSource pagingSource3 = (PagingSource) objGenerateNewPagingSource;
            if (generationInfo != null) {
                this.L$0 = generationInfo;
                this.L$1 = pagingSource3;
                this.Z$0 = z;
                this.label = 2;
                objCurrentPagingState = generationInfo.getSnapshot().currentPagingState(this);
                if (objCurrentPagingState != coroutine_suspended) {
                    z2 = z;
                    pagingSource = pagingSource3;
                    state = (PagingState) objCurrentPagingState;
                    z3 = z2;
                    pagingSource2 = pagingSource;
                }
                return coroutine_suspended;
            }
            z3 = z;
            state = null;
            pagingSource2 = pagingSource3;
            if (state == null) {
                pages = null;
            } else {
                pages = state.getPages();
            }
            list = pages;
            state = list != null ? generationInfo.getState() : generationInfo.getState();
            if (state == null) {
                anchorPosition = null;
            } else {
                anchorPosition = state.getAnchorPosition();
            }
            if (anchorPosition == null) {
                if (generationInfo == null) {
                    anchorPosition2 = null;
                } else {
                    anchorPosition2 = state3.getAnchorPosition();
                }
                if (anchorPosition2 != null) {
                    state = generationInfo.getState();
                }
            }
            pagingState = state;
            if (pagingState == null) {
                refreshKey = null;
            } else {
                refreshKey = pagingSource2.getRefreshKey(pagingState);
            }
            if (refreshKey == null) {
                refreshKey = ((PageFetcher) this.this$0).initialKey;
            }
            Object obj3 = refreshKey;
            if (generationInfo != null) {
                generationInfo.getSnapshot().close();
            }
            if (generationInfo != null) {
                Job.DefaultImpls.cancel$default(generationInfo.getJob(), (CancellationException) null, 1, (Object) null);
            }
            return new PageFetcher.GenerationInfo(new PageFetcherSnapshot(obj3, pagingSource2, ((PageFetcher) this.this$0).config, ((PageFetcher) this.this$0).retryEvents.getFlow(), z3, this.$remoteMediatorAccessor, pagingState, new AnonymousClass1(this.this$0)), pagingState, JobKt__JobKt.Job$default((Job) null, 1, (Object) null));
        }

        /* JADX INFO: renamed from: androidx.paging.PageFetcher$flow$1$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: PageFetcher.kt */
        @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
        /* synthetic */ class AnonymousClass1 extends FunctionReferenceImpl implements Function0<Unit> {
            AnonymousClass1(Object obj) {
                super(0, obj, PageFetcher.class, "refresh", "refresh()V", 0);
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
                ((PageFetcher) this.receiver).refresh();
            }
        }
    }
}
