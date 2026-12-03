package androidx.paging;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: compiled from: PageFetcherSnapshot.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000¢\u0001\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\b\u0000\u0018\u0000*\b\b\u0000\u0010\u0001*\u00020\u0002*\b\b\u0001\u0010\u0003*\u00020\u00022\u00020\u0002B\u0083\u0001\u0012\b\u0010\u0004\u001a\u0004\u0018\u00018\u0000\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n\u0012\b\b\u0002\u0010\f\u001a\u00020\r\u0012\u0016\b\u0002\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0018\u00010\u000f\u0012\u0016\b\u0002\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0018\u00010\u0011\u0012\u000e\b\u0002\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0013¢\u0006\u0002\u0010\u0014J\u000e\u0010*\u001a\u00020\u000b2\u0006\u0010+\u001a\u00020,J\u0006\u0010-\u001a\u00020\u000bJ\u001d\u0010.\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0011H\u0086@ø\u0001\u0000¢\u0006\u0002\u0010/J\u0011\u00100\u001a\u00020\u000bH\u0082@ø\u0001\u0000¢\u0006\u0002\u0010/J!\u00101\u001a\u00020\u000b2\u0006\u00102\u001a\u0002032\u0006\u00104\u001a\u000205H\u0082@ø\u0001\u0000¢\u0006\u0002\u00106J%\u00107\u001a\b\u0012\u0004\u0012\u00028\u0000082\u0006\u00102\u001a\u0002032\b\u00109\u001a\u0004\u0018\u00018\u0000H\u0002¢\u0006\u0002\u0010:J\b\u0010;\u001a\u00020\u000bH\u0002J#\u0010<\u001a\u00020\u000b2\u0006\u00102\u001a\u0002032\b\u0010+\u001a\u0004\u0018\u00010,H\u0082@ø\u0001\u0000¢\u0006\u0002\u0010=J#\u0010>\u001a\u00020\u000b*\b\u0012\u0004\u0012\u00020?0\n2\u0006\u00102\u001a\u000203H\u0082@ø\u0001\u0000¢\u0006\u0002\u0010@J7\u0010A\u001a\u0004\u0018\u00018\u0000*\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010B2\u0006\u00102\u001a\u0002032\u0006\u0010C\u001a\u00020?2\u0006\u0010D\u001a\u00020?H\u0002¢\u0006\u0002\u0010EJ1\u0010F\u001a\u00020\u000b*\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010B2\u0006\u00102\u001a\u0002032\u0006\u0010G\u001a\u00020HH\u0082@ø\u0001\u0000¢\u0006\u0002\u0010IJ)\u0010J\u001a\u00020\u000b*\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010B2\u0006\u00102\u001a\u000203H\u0082@ø\u0001\u0000¢\u0006\u0002\u0010KJ\f\u0010L\u001a\u00020\u000b*\u00020MH\u0002R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0018\u0010\u0004\u001a\u0004\u0018\u00018\u0000X\u0080\u0004¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u0017\u0010\u0018R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u001a\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00010\u001c0\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010!\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00010\u001c0\n¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R \u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010\u0006X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b$\u0010%R\u001c\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0018\u00010\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u001f\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u0001\u0018\u00010\u000f¢\u0006\b\n\u0000\u001a\u0004\b&\u0010'R\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010(\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00028\u00010)X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006N"}, d2 = {"Landroidx/paging/PageFetcherSnapshot;", "Key", "", "Value", "initialKey", "pagingSource", "Landroidx/paging/PagingSource;", "config", "Landroidx/paging/PagingConfig;", "retryFlow", "Lkotlinx/coroutines/flow/Flow;", "", "triggerRemoteRefresh", "", "remoteMediatorConnection", "Landroidx/paging/RemoteMediatorConnection;", "previousPagingState", "Landroidx/paging/PagingState;", "invalidate", "Lkotlin/Function0;", "(Ljava/lang/Object;Landroidx/paging/PagingSource;Landroidx/paging/PagingConfig;Lkotlinx/coroutines/flow/Flow;ZLandroidx/paging/RemoteMediatorConnection;Landroidx/paging/PagingState;Lkotlin/jvm/functions/Function0;)V", "hintHandler", "Landroidx/paging/HintHandler;", "getInitialKey$paging_common", "()Ljava/lang/Object;", "Ljava/lang/Object;", "pageEventCh", "Lkotlinx/coroutines/channels/Channel;", "Landroidx/paging/PageEvent;", "pageEventChCollected", "Ljava/util/concurrent/atomic/AtomicBoolean;", "pageEventChannelFlowJob", "Lkotlinx/coroutines/CompletableJob;", "pageEventFlow", "getPageEventFlow", "()Lkotlinx/coroutines/flow/Flow;", "getPagingSource$paging_common", "()Landroidx/paging/PagingSource;", "getRemoteMediatorConnection", "()Landroidx/paging/RemoteMediatorConnection;", "stateHolder", "Landroidx/paging/PageFetcherSnapshotState$Holder;", "accessHint", "viewportHint", "Landroidx/paging/ViewportHint;", "close", "currentPagingState", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "doInitialLoad", "doLoad", "loadType", "Landroidx/paging/LoadType;", "generationalHint", "Landroidx/paging/GenerationalViewportHint;", "(Landroidx/paging/LoadType;Landroidx/paging/GenerationalViewportHint;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "loadParams", "Landroidx/paging/PagingSource$LoadParams;", "key", "(Landroidx/paging/LoadType;Ljava/lang/Object;)Landroidx/paging/PagingSource$LoadParams;", "onInvalidLoad", "retryLoadError", "(Landroidx/paging/LoadType;Landroidx/paging/ViewportHint;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "collectAsGenerationalViewportHints", "", "(Lkotlinx/coroutines/flow/Flow;Landroidx/paging/LoadType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "nextLoadKeyOrNull", "Landroidx/paging/PageFetcherSnapshotState;", "generationId", "presentedItemsBeyondAnchor", "(Landroidx/paging/PageFetcherSnapshotState;Landroidx/paging/LoadType;II)Ljava/lang/Object;", "setError", "error", "Landroidx/paging/LoadState$Error;", "(Landroidx/paging/PageFetcherSnapshotState;Landroidx/paging/LoadType;Landroidx/paging/LoadState$Error;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "setLoading", "(Landroidx/paging/PageFetcherSnapshotState;Landroidx/paging/LoadType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "startConsumingHints", "Lkotlinx/coroutines/CoroutineScope;", "paging-common"}, k = 1, mv = {1, 5, 1}, xi = 48)
public final class PageFetcherSnapshot<Key, Value> {
    private final PagingConfig config;
    private final HintHandler hintHandler;
    private final Key initialKey;
    private final Function0<Unit> invalidate;
    private final Channel<PageEvent<Value>> pageEventCh;
    private final AtomicBoolean pageEventChCollected;
    private final CompletableJob pageEventChannelFlowJob;
    private final Flow<PageEvent<Value>> pageEventFlow;
    private final PagingSource<Key, Value> pagingSource;
    private final PagingState<Key, Value> previousPagingState;
    private final RemoteMediatorConnection<Key, Value> remoteMediatorConnection;
    private final Flow<Unit> retryFlow;
    private final PageFetcherSnapshotState.Holder<Key, Value> stateHolder;
    private final boolean triggerRemoteRefresh;

    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[LoadType.values().length];
            iArr[LoadType.REFRESH.ordinal()] = 1;
            iArr[LoadType.PREPEND.ordinal()] = 2;
            iArr[LoadType.APPEND.ordinal()] = 3;
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$currentPagingState$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot", f = "PageFetcherSnapshot.kt", i = {0, 0, 0}, l = {TypedValues.MotionType.TYPE_DRAW_PATH}, m = "currentPagingState", n = {"this", "this_$iv", "$this$withLock_u24default$iv$iv"}, s = {"L$0", "L$1", "L$2"})
    static final class C04861 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PageFetcherSnapshot<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04861(PageFetcherSnapshot<Key, Value> pageFetcherSnapshot, Continuation<? super C04861> continuation) {
            super(continuation);
            this.this$0 = pageFetcherSnapshot;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.currentPagingState(this);
        }
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$doInitialLoad$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot", f = "PageFetcherSnapshot.kt", i = {0, 0, 0, 1, 1, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 8}, l = {TypedValues.MotionType.TYPE_DRAW_PATH, 280, 283, 619, 630, 317, 641, 652, 341}, m = "doInitialLoad", n = {"this", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "$this$withLock_u24default$iv$iv", "this", "this", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "result", "$this$withLock_u24default$iv$iv", "this", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "$this$withLock_u24default$iv$iv"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$0", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0"})
    static final class C04871 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PageFetcherSnapshot<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04871(PageFetcherSnapshot<Key, Value> pageFetcherSnapshot, Continuation<? super C04871> continuation) {
            super(continuation);
            this.this$0 = pageFetcherSnapshot;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.doInitialLoad(this);
        }
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$doLoad$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot", f = "PageFetcherSnapshot.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10}, l = {TypedValues.MotionType.TYPE_POLAR_RELATIVETO, 620, 398, 406, 631, 642, 448, 653, 470, 496, 664}, m = "doLoad", n = {"this", "loadType", "generationalHint", "itemsLoaded", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "params", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "params", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "result", "this_$iv", "$this$withLock_u24default$iv$iv", "loadType", "generationalHint", "$this$withLock_u24default$iv$iv", RemoteConfigConstants.ResponseFieldKey.STATE, "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "params", "result", "dropType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "params", "result", "$this$withLock_u24default$iv$iv", RemoteConfigConstants.ResponseFieldKey.STATE, "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "params", "result", "$this$withLock_u24default$iv$iv", "this", "loadType", "generationalHint", "itemsLoaded", "loadKey", "endOfPaginationReached", "this_$iv", "$this$withLock_u24default$iv$iv", "endsPrepend", "endsAppend"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "I$0", "I$1"})
    static final class C04881 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PageFetcherSnapshot<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04881(PageFetcherSnapshot<Key, Value> pageFetcherSnapshot, Continuation<? super C04881> continuation) {
            super(continuation);
            this.this$0 = pageFetcherSnapshot;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.doLoad(null, null, this);
        }
    }

    public PageFetcherSnapshot(Key key, PagingSource<Key, Value> pagingSource, PagingConfig config, Flow<Unit> retryFlow, boolean z, RemoteMediatorConnection<Key, Value> remoteMediatorConnection, PagingState<Key, Value> pagingState, Function0<Unit> invalidate) {
        Intrinsics.checkNotNullParameter(pagingSource, "pagingSource");
        Intrinsics.checkNotNullParameter(config, "config");
        Intrinsics.checkNotNullParameter(retryFlow, "retryFlow");
        Intrinsics.checkNotNullParameter(invalidate, "invalidate");
        this.initialKey = key;
        this.pagingSource = pagingSource;
        this.config = config;
        this.retryFlow = retryFlow;
        this.triggerRemoteRefresh = z;
        this.remoteMediatorConnection = remoteMediatorConnection;
        this.previousPagingState = pagingState;
        this.invalidate = invalidate;
        if (!(config.jumpThreshold == Integer.MIN_VALUE || pagingSource.getJumpingSupported())) {
            throw new IllegalArgumentException("PagingConfig.jumpThreshold was set, but the associated PagingSource has not marked support for jumps by overriding PagingSource.jumpingSupported to true.".toString());
        }
        this.hintHandler = new HintHandler();
        this.pageEventChCollected = new AtomicBoolean(false);
        this.pageEventCh = ChannelKt.Channel$default(-2, null, null, 6, null);
        this.stateHolder = new PageFetcherSnapshotState.Holder<>(config);
        CompletableJob completableJobJob$default = JobKt__JobKt.Job$default((Job) null, 1, (Object) null);
        this.pageEventChannelFlowJob = completableJobJob$default;
        this.pageEventFlow = FlowKt.onStart(CancelableChannelFlowKt.cancelableChannelFlow(completableJobJob$default, new PageFetcherSnapshot$pageEventFlow$1(this, null)), new PageFetcherSnapshot$pageEventFlow$2(this, null));
    }

    public final Key getInitialKey$paging_common() {
        return this.initialKey;
    }

    public final PagingSource<Key, Value> getPagingSource$paging_common() {
        return this.pagingSource;
    }

    public final RemoteMediatorConnection<Key, Value> getRemoteMediatorConnection() {
        return this.remoteMediatorConnection;
    }

    public /* synthetic */ PageFetcherSnapshot(Object obj, PagingSource pagingSource, PagingConfig pagingConfig, Flow flow, boolean z, RemoteMediatorConnection remoteMediatorConnection, PagingState pagingState, Function0 function0, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(obj, pagingSource, pagingConfig, flow, (i & 16) != 0 ? false : z, (i & 32) != 0 ? null : remoteMediatorConnection, (i & 64) != 0 ? null : pagingState, (i & 128) != 0 ? new Function0<Unit>() { // from class: androidx.paging.PageFetcherSnapshot.1
            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2() {
            }

            @Override // kotlin.jvm.functions.Function0
            public /* bridge */ /* synthetic */ Unit invoke() {
                invoke2();
                return Unit.INSTANCE;
            }
        } : function0);
    }

    public final Flow<PageEvent<Value>> getPageEventFlow() {
        return this.pageEventFlow;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object retryLoadError(LoadType loadType, ViewportHint viewportHint, Continuation<? super Unit> continuation) throws Throwable {
        if (WhenMappings.$EnumSwitchMapping$0[loadType.ordinal()] == 1) {
            Object objDoInitialLoad = doInitialLoad(continuation);
            return objDoInitialLoad == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDoInitialLoad : Unit.INSTANCE;
        }
        if (!(viewportHint != null)) {
            throw new IllegalStateException("Cannot retry APPEND / PREPEND load on PagingSource without ViewportHint".toString());
        }
        this.hintHandler.forceSetHint(loadType, viewportHint);
        return Unit.INSTANCE;
    }

    public final void accessHint(ViewportHint viewportHint) {
        Intrinsics.checkNotNullParameter(viewportHint, "viewportHint");
        this.hintHandler.processHint(viewportHint);
    }

    public final void close() {
        Job.DefaultImpls.cancel$default((Job) this.pageEventChannelFlowJob, (CancellationException) null, 1, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object currentPagingState(Continuation<? super PagingState<Key, Value>> continuation) {
        C04861 c04861;
        PageFetcherSnapshotState.Holder<Key, Value> holder;
        PageFetcherSnapshot<Key, Value> pageFetcherSnapshot;
        Mutex mutex;
        if (continuation instanceof C04861) {
            c04861 = (C04861) continuation;
            if ((c04861.label & Integer.MIN_VALUE) != 0) {
                c04861.label -= Integer.MIN_VALUE;
            } else {
                c04861 = new C04861(this, continuation);
            }
        } else {
            c04861 = new C04861(this, continuation);
        }
        Object obj = c04861.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c04861.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            holder = this.stateHolder;
            Mutex mutex2 = ((PageFetcherSnapshotState.Holder) holder).lock;
            c04861.L$0 = this;
            c04861.L$1 = holder;
            c04861.L$2 = mutex2;
            c04861.label = 1;
            if (mutex2.lock(null, c04861) == coroutine_suspended) {
                return coroutine_suspended;
            }
            pageFetcherSnapshot = this;
            mutex = mutex2;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            mutex = (Mutex) c04861.L$2;
            holder = (PageFetcherSnapshotState.Holder) c04861.L$1;
            pageFetcherSnapshot = (PageFetcherSnapshot) c04861.L$0;
            ResultKt.throwOnFailure(obj);
        }
        try {
            return ((PageFetcherSnapshotState.Holder) holder).state.currentPagingState$paging_common(pageFetcherSnapshot.hintHandler.getLastAccessHint());
        } finally {
            mutex.unlock(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startConsumingHints(CoroutineScope coroutineScope) {
        if (this.config.jumpThreshold != Integer.MIN_VALUE) {
            Iterator it = CollectionsKt.listOf((Object[]) new LoadType[]{LoadType.APPEND, LoadType.PREPEND}).iterator();
            while (it.hasNext()) {
                BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new PageFetcherSnapshot$startConsumingHints$1$1(this, (LoadType) it.next(), null), 3, null);
            }
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new C04893(this, null), 3, null);
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$startConsumingHints$2, reason: invalid class name */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0003\"\b\b\u0001\u0010\u0004*\u00020\u0003*\u00020\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Key", "", "Value", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot$startConsumingHints$2", f = "PageFetcherSnapshot.kt", i = {0, 0}, l = {TypedValues.MotionType.TYPE_DRAW_PATH, 229}, m = "invokeSuspend", n = {"this_$iv", "$this$withLock_u24default$iv$iv"}, s = {"L$0", "L$1"})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        final /* synthetic */ PageFetcherSnapshot<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(PageFetcherSnapshot<Key, Value> pageFetcherSnapshot, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.this$0 = pageFetcherSnapshot;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0067, code lost:
        
            if (r1.collectAsGenerationalViewportHints(r8, androidx.paging.LoadType.PREPEND, r7) == r0) goto L17;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r7.label
                r2 = 2
                r3 = 1
                r4 = 0
                if (r1 == 0) goto L2b
                if (r1 == r3) goto L1b
                if (r1 != r2) goto L13
                kotlin.ResultKt.throwOnFailure(r8)
                goto L6a
            L13:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L1b:
                java.lang.Object r1 = r7.L$2
                androidx.paging.PageFetcherSnapshot r1 = (androidx.paging.PageFetcherSnapshot) r1
                java.lang.Object r3 = r7.L$1
                kotlinx.coroutines.sync.Mutex r3 = (kotlinx.coroutines.sync.Mutex) r3
                java.lang.Object r5 = r7.L$0
                androidx.paging.PageFetcherSnapshotState$Holder r5 = (androidx.paging.PageFetcherSnapshotState.Holder) r5
                kotlin.ResultKt.throwOnFailure(r8)
                goto L4b
            L2b:
                kotlin.ResultKt.throwOnFailure(r8)
                androidx.paging.PageFetcherSnapshot<Key, Value> r1 = r7.this$0
                androidx.paging.PageFetcherSnapshotState$Holder r5 = androidx.paging.PageFetcherSnapshot.access$getStateHolder$p(r1)
                kotlinx.coroutines.sync.Mutex r8 = androidx.paging.PageFetcherSnapshotState.Holder.access$getLock$p(r5)
                r6 = r7
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r7.L$0 = r5
                r7.L$1 = r8
                r7.L$2 = r1
                r7.label = r3
                java.lang.Object r3 = r8.lock(r4, r6)
                if (r3 != r0) goto L4a
                goto L69
            L4a:
                r3 = r8
            L4b:
                androidx.paging.PageFetcherSnapshotState r8 = androidx.paging.PageFetcherSnapshotState.Holder.access$getState$p(r5)     // Catch: java.lang.Throwable -> L6d
                kotlinx.coroutines.flow.Flow r8 = r8.consumePrependGenerationIdAsFlow()     // Catch: java.lang.Throwable -> L6d
                r3.unlock(r4)
                androidx.paging.LoadType r3 = androidx.paging.LoadType.PREPEND
                r5 = r7
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r7.L$0 = r4
                r7.L$1 = r4
                r7.L$2 = r4
                r7.label = r2
                java.lang.Object r8 = androidx.paging.PageFetcherSnapshot.access$collectAsGenerationalViewportHints(r1, r8, r3, r5)
                if (r8 != r0) goto L6a
            L69:
                return r0
            L6a:
                kotlin.Unit r8 = kotlin.Unit.INSTANCE
                return r8
            L6d:
                r8 = move-exception
                r3.unlock(r4)
                throw r8
            */
            throw new UnsupportedOperationException("Method not decompiled: androidx.paging.PageFetcherSnapshot.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$startConsumingHints$3, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0003\"\b\b\u0001\u0010\u0004*\u00020\u0003*\u00020\u0005H\u008a@"}, d2 = {"<anonymous>", "", "Key", "", "Value", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot$startConsumingHints$3", f = "PageFetcherSnapshot.kt", i = {0, 0}, l = {TypedValues.MotionType.TYPE_DRAW_PATH, 234}, m = "invokeSuspend", n = {"this_$iv", "$this$withLock_u24default$iv$iv"}, s = {"L$0", "L$1"})
    static final class C04893 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        final /* synthetic */ PageFetcherSnapshot<Key, Value> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04893(PageFetcherSnapshot<Key, Value> pageFetcherSnapshot, Continuation<? super C04893> continuation) {
            super(2, continuation);
            this.this$0 = pageFetcherSnapshot;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C04893(this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C04893) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0067, code lost:
        
            if (r1.collectAsGenerationalViewportHints(r8, androidx.paging.LoadType.APPEND, r7) == r0) goto L17;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r7.label
                r2 = 2
                r3 = 1
                r4 = 0
                if (r1 == 0) goto L2b
                if (r1 == r3) goto L1b
                if (r1 != r2) goto L13
                kotlin.ResultKt.throwOnFailure(r8)
                goto L6a
            L13:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L1b:
                java.lang.Object r1 = r7.L$2
                androidx.paging.PageFetcherSnapshot r1 = (androidx.paging.PageFetcherSnapshot) r1
                java.lang.Object r3 = r7.L$1
                kotlinx.coroutines.sync.Mutex r3 = (kotlinx.coroutines.sync.Mutex) r3
                java.lang.Object r5 = r7.L$0
                androidx.paging.PageFetcherSnapshotState$Holder r5 = (androidx.paging.PageFetcherSnapshotState.Holder) r5
                kotlin.ResultKt.throwOnFailure(r8)
                goto L4b
            L2b:
                kotlin.ResultKt.throwOnFailure(r8)
                androidx.paging.PageFetcherSnapshot<Key, Value> r1 = r7.this$0
                androidx.paging.PageFetcherSnapshotState$Holder r5 = androidx.paging.PageFetcherSnapshot.access$getStateHolder$p(r1)
                kotlinx.coroutines.sync.Mutex r8 = androidx.paging.PageFetcherSnapshotState.Holder.access$getLock$p(r5)
                r6 = r7
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r7.L$0 = r5
                r7.L$1 = r8
                r7.L$2 = r1
                r7.label = r3
                java.lang.Object r3 = r8.lock(r4, r6)
                if (r3 != r0) goto L4a
                goto L69
            L4a:
                r3 = r8
            L4b:
                androidx.paging.PageFetcherSnapshotState r8 = androidx.paging.PageFetcherSnapshotState.Holder.access$getState$p(r5)     // Catch: java.lang.Throwable -> L6d
                kotlinx.coroutines.flow.Flow r8 = r8.consumeAppendGenerationIdAsFlow()     // Catch: java.lang.Throwable -> L6d
                r3.unlock(r4)
                androidx.paging.LoadType r3 = androidx.paging.LoadType.APPEND
                r5 = r7
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                r7.L$0 = r4
                r7.L$1 = r4
                r7.L$2 = r4
                r7.label = r2
                java.lang.Object r8 = androidx.paging.PageFetcherSnapshot.access$collectAsGenerationalViewportHints(r1, r8, r3, r5)
                if (r8 != r0) goto L6a
            L69:
                return r0
            L6a:
                kotlin.Unit r8 = kotlin.Unit.INSTANCE
                return r8
            L6d:
                r8 = move-exception
                r3.unlock(r4)
                throw r8
            */
            throw new UnsupportedOperationException("Method not decompiled: androidx.paging.PageFetcherSnapshot.C04893.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$collectAsGenerationalViewportHints$3, reason: invalid class name */
    /* JADX INFO: compiled from: PageFetcherSnapshot.kt */
    @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\u0010\u0000\u001a\u00020\u0001\"\b\b\u0000\u0010\u0002*\u00020\u0003\"\b\b\u0001\u0010\u0004*\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001H\u008a@"}, d2 = {"<anonymous>", "Landroidx/paging/GenerationalViewportHint;", "Key", "", "Value", "previous", "next"}, k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot$collectAsGenerationalViewportHints$3", f = "PageFetcherSnapshot.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass3 extends SuspendLambda implements Function3<GenerationalViewportHint, GenerationalViewportHint, Continuation<? super GenerationalViewportHint>, Object> {
        final /* synthetic */ LoadType $loadType;
        /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(LoadType loadType, Continuation<? super AnonymousClass3> continuation) {
            super(3, continuation);
            this.$loadType = loadType;
        }

        @Override // kotlin.jvm.functions.Function3
        public final Object invoke(GenerationalViewportHint generationalViewportHint, GenerationalViewportHint generationalViewportHint2, Continuation<? super GenerationalViewportHint> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$loadType, continuation);
            anonymousClass3.L$0 = generationalViewportHint;
            anonymousClass3.L$1 = generationalViewportHint2;
            return anonymousClass3.invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            GenerationalViewportHint generationalViewportHint = (GenerationalViewportHint) this.L$0;
            GenerationalViewportHint generationalViewportHint2 = (GenerationalViewportHint) this.L$1;
            return PageFetcherSnapshotKt.shouldPrioritizeOver(generationalViewportHint2, generationalViewportHint, this.$loadType) ? generationalViewportHint2 : generationalViewportHint;
        }
    }

    private final PagingSource.LoadParams<Key> loadParams(LoadType loadType, Key key) {
        return PagingSource.LoadParams.INSTANCE.create(loadType, key, loadType == LoadType.REFRESH ? this.config.initialLoadSize : this.config.pageSize, this.config.enablePlaceholders);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:103:0x0291  */
    /* JADX WARN: Code duplicated, block: B:111:0x02a2  */
    /* JADX WARN: Code duplicated, block: B:113:0x02a6  */
    /* JADX WARN: Code duplicated, block: B:125:0x026d A[EXC_TOP_SPLITTER, PHI: r4 r5 r6 r12
      0x026d: PHI (r4v31 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>) = 
      (r4v9 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>)
      (r4v34 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>)
     binds: [B:98:0x026a, B:17:0x0039] A[DONT_GENERATE, DONT_INLINE]
      0x026d: PHI (r5v19 androidx.paging.PagingSource$LoadResult) = (r5v6 androidx.paging.PagingSource$LoadResult), (r5v24 androidx.paging.PagingSource$LoadResult) binds: [B:98:0x026a, B:17:0x0039] A[DONT_GENERATE, DONT_INLINE]
      0x026d: PHI (r6v11 ??) = (r6v14 ??), (r6v15 ??) binds: [B:98:0x026a, B:17:0x0039] A[DONT_GENERATE, DONT_INLINE]
      0x026d: PHI (r12v35 kotlinx.coroutines.sync.Mutex) = (r12v15 kotlinx.coroutines.sync.Mutex), (r12v37 kotlinx.coroutines.sync.Mutex) binds: [B:98:0x026a, B:17:0x0039] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:127:0x0142 A[EXC_TOP_SPLITTER, PHI: r2 r4 r5 r6
      0x0142: PHI (r2v19 kotlinx.coroutines.sync.Mutex) = (r2v16 kotlinx.coroutines.sync.Mutex), (r2v24 kotlinx.coroutines.sync.Mutex) binds: [B:49:0x013e, B:25:0x008d] A[DONT_GENERATE, DONT_INLINE]
      0x0142: PHI (r4v11 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>) = 
      (r4v10 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>)
      (r4v17 androidx.paging.PageFetcherSnapshotState$Holder<Key, Value>)
     binds: [B:49:0x013e, B:25:0x008d] A[DONT_GENERATE, DONT_INLINE]
      0x0142: PHI (r5v7 androidx.paging.PagingSource$LoadResult) = (r5v6 androidx.paging.PagingSource$LoadResult), (r5v10 androidx.paging.PagingSource$LoadResult) binds: [B:49:0x013e, B:25:0x008d] A[DONT_GENERATE, DONT_INLINE]
      0x0142: PHI (r6v4 ??) = (r6v18 ??), (r6v19 ??) binds: [B:49:0x013e, B:25:0x008d] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:40:0x00fe  */
    /* JADX WARN: Code duplicated, block: B:45:0x0121  */
    /* JADX WARN: Code duplicated, block: B:48:0x0129  */
    /* JADX WARN: Code duplicated, block: B:53:0x016a A[Catch: all -> 0x024b, TryCatch #5 {all -> 0x024b, blocks: (B:51:0x0142, B:53:0x016a, B:54:0x017b, B:56:0x0184), top: B:127:0x0142 }] */
    /* JADX WARN: Code duplicated, block: B:56:0x0184 A[Catch: all -> 0x024b, TRY_LEAVE, TryCatch #5 {all -> 0x024b, blocks: (B:51:0x0142, B:53:0x016a, B:54:0x017b, B:56:0x0184), top: B:127:0x0142 }] */
    /* JADX WARN: Code duplicated, block: B:59:0x019a  */
    /* JADX WARN: Code duplicated, block: B:62:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:65:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:66:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:71:0x01e2  */
    /* JADX WARN: Code duplicated, block: B:74:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:76:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code duplicated, block: B:81:0x0212  */
    /* JADX WARN: Code duplicated, block: B:85:0x022d  */
    /* JADX WARN: Code duplicated, block: B:88:0x023c  */
    /* JADX WARN: Code duplicated, block: B:95:0x0250  */
    /* JADX WARN: Code duplicated, block: B:97:0x0254  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v21 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5, types: [androidx.paging.PageFetcherSnapshot] */
    /* JADX WARN: Type inference failed for: r2v0, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r2v2, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r2v30, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r2v42 */
    /* JADX WARN: Type inference failed for: r2v43 */
    /* JADX WARN: Type inference failed for: r2v45 */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v9, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v35 */
    /* JADX WARN: Type inference failed for: r4v6, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v12 */
    /* JADX WARN: Type inference failed for: r5v15, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v16 */
    /* JADX WARN: Type inference failed for: r5v25 */
    /* JADX WARN: Type inference failed for: r5v26 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v11, types: [androidx.paging.PageFetcherSnapshot] */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v15 */
    /* JADX WARN: Type inference failed for: r6v16 */
    /* JADX WARN: Type inference failed for: r6v17 */
    /* JADX WARN: Type inference failed for: r6v18 */
    /* JADX WARN: Type inference failed for: r6v19 */
    /* JADX WARN: Type inference failed for: r6v2, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v4, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v7, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    public final Object doInitialLoad(Continuation<? super Unit> continuation) throws Throwable {
        C04871 c04871;
        PageFetcherSnapshotState.Holder<Key, Value> holder;
        PageFetcherSnapshot pageFetcherSnapshot;
        Mutex mutex;
        PageFetcherSnapshotState<Key, Value> pageFetcherSnapshotState;
        LoadType loadType;
        ?? r4;
        ?? r6;
        PagingSource.LoadResult loadResult;
        PageFetcherSnapshotState.Holder<Key, Value> holder2;
        Mutex mutex2;
        PageFetcherSnapshotState.Holder<Key, Value> holder3;
        Mutex mutex3;
        ?? r7;
        PageFetcherSnapshotState pageFetcherSnapshotState2;
        boolean zInsert;
        PagingSource.LoadResult loadResult2;
        ?? r5;
        PageFetcherSnapshotState.Holder<Key, Value> holder4;
        Mutex mutex4;
        Mutex mutex5;
        ?? r8;
        Channel<PageEvent<Value>> channel;
        PageEvent<Value> pageEvent$paging_common;
        ?? r9;
        PagingSource.LoadResult.Page page;
        PageFetcherSnapshotState.Holder<Key, Value> holder5;
        Mutex mutex6;
        Mutex mutex7;
        ?? r0;
        PagingState<Key, Value> pagingStateCurrentPagingState$paging_common;
        PagingSource.LoadResult.Page page2;
        ?? r10;
        Mutex mutex8;
        Throwable th;
        PageFetcherSnapshotState pageFetcherSnapshotState3;
        LoadState.Error error;
        LoadType loadType2;
        if (continuation instanceof C04871) {
            c04871 = (C04871) continuation;
            if ((c04871.label & Integer.MIN_VALUE) != 0) {
                c04871.label -= Integer.MIN_VALUE;
            } else {
                c04871 = new C04871(this, continuation);
            }
        } else {
            c04871 = new C04871(this, continuation);
        }
        Object objLoad = c04871.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        ?? r2 = c04871.label;
        try {
            try {
                switch (r2) {
                    case 0:
                        ResultKt.throwOnFailure(objLoad);
                        holder = this.stateHolder;
                        Mutex mutex9 = ((PageFetcherSnapshotState.Holder) holder).lock;
                        c04871.L$0 = this;
                        c04871.L$1 = holder;
                        c04871.L$2 = mutex9;
                        c04871.label = 1;
                        if (mutex9.lock(null, c04871) != coroutine_suspended) {
                            pageFetcherSnapshot = this;
                            mutex = mutex9;
                            pageFetcherSnapshotState = ((PageFetcherSnapshotState.Holder) holder).state;
                            loadType = LoadType.REFRESH;
                            c04871.L$0 = pageFetcherSnapshot;
                            c04871.L$1 = mutex;
                            c04871.L$2 = null;
                            c04871.label = 2;
                            if (pageFetcherSnapshot.setLoading(pageFetcherSnapshotState, loadType, c04871) == coroutine_suspended) {
                                r4 = pageFetcherSnapshot;
                                r2 = mutex;
                                Unit unit = Unit.INSTANCE;
                                r2.unlock(null);
                                PagingSource.LoadParams<Key> loadParams = r4.loadParams(LoadType.REFRESH, r4.getInitialKey$paging_common());
                                PagingSource pagingSource$paging_common = r4.getPagingSource$paging_common();
                                c04871.L$0 = r4;
                                c04871.L$1 = null;
                                c04871.label = 3;
                                objLoad = pagingSource$paging_common.load(loadParams, c04871);
                                if (objLoad != coroutine_suspended) {
                                    r6 = r4;
                                    loadResult = (PagingSource.LoadResult) objLoad;
                                    if (loadResult instanceof PagingSource.LoadResult.Page) {
                                        holder3 = r6.stateHolder;
                                        mutex3 = ((PageFetcherSnapshotState.Holder) holder3).lock;
                                        c04871.L$0 = r6;
                                        c04871.L$1 = loadResult;
                                        c04871.L$2 = holder3;
                                        c04871.L$3 = mutex3;
                                        c04871.label = 4;
                                        r7 = r6;
                                        if (mutex3.lock(null, c04871) != coroutine_suspended) {
                                            try {
                                                pageFetcherSnapshotState2 = ((PageFetcherSnapshotState.Holder) holder3).state;
                                                zInsert = pageFetcherSnapshotState2.insert(0, LoadType.REFRESH, (PagingSource.LoadResult.Page) loadResult);
                                                pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.REFRESH, LoadState.NotLoading.INSTANCE.getIncomplete$paging_common());
                                                if (((PagingSource.LoadResult.Page) loadResult).getPrevKey() == null) {
                                                    pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.PREPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                                }
                                                if (((PagingSource.LoadResult.Page) loadResult).getNextKey() == null) {
                                                    pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.APPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                                }
                                                mutex3.unlock(null);
                                                if (zInsert) {
                                                    holder4 = r7.stateHolder;
                                                    mutex4 = ((PageFetcherSnapshotState.Holder) holder4).lock;
                                                    c04871.L$0 = r7;
                                                    c04871.L$1 = loadResult;
                                                    c04871.L$2 = holder4;
                                                    c04871.L$3 = mutex4;
                                                    c04871.label = 5;
                                                    if (mutex4.lock(null, c04871) != coroutine_suspended) {
                                                        mutex5 = mutex4;
                                                        r8 = r7;
                                                        PageFetcherSnapshotState pageFetcherSnapshotState4 = ((PageFetcherSnapshotState.Holder) holder4).state;
                                                        channel = r8.pageEventCh;
                                                        pageEvent$paging_common = pageFetcherSnapshotState4.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                                                        c04871.L$0 = r8;
                                                        c04871.L$1 = loadResult;
                                                        c04871.L$2 = mutex5;
                                                        c04871.L$3 = null;
                                                        c04871.label = 6;
                                                        if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                                                            loadResult2 = loadResult;
                                                            r9 = r8;
                                                            r2 = mutex5;
                                                            Unit unit2 = Unit.INSTANCE;
                                                            r2.unlock(null);
                                                            r5 = r9;
                                                            if (r5.getRemoteMediatorConnection() != null) {
                                                                page = (PagingSource.LoadResult.Page) loadResult2;
                                                                if (page.getPrevKey() != null || page.getNextKey() == null) {
                                                                    holder5 = r5.stateHolder;
                                                                    mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                                    c04871.L$0 = r5;
                                                                    c04871.L$1 = loadResult2;
                                                                    c04871.L$2 = holder5;
                                                                    c04871.L$3 = mutex6;
                                                                    c04871.label = 7;
                                                                    if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                                        mutex7 = mutex6;
                                                                        r0 = r5;
                                                                        try {
                                                                            pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                                            mutex7.unlock(null);
                                                                            page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                                            if (page2.getPrevKey() == null) {
                                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                                            }
                                                                            if (page2.getNextKey() == null) {
                                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                                            }
                                                                        } catch (Throwable th2) {
                                                                            mutex7.unlock(null);
                                                                            throw th2;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            return Unit.INSTANCE;
                                                        }
                                                    }
                                                } else {
                                                    loadResult2 = loadResult;
                                                    r5 = r7;
                                                    if (r5.getRemoteMediatorConnection() != null) {
                                                        page = (PagingSource.LoadResult.Page) loadResult2;
                                                        if (page.getPrevKey() != null) {
                                                        }
                                                        holder5 = r5.stateHolder;
                                                        mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                        c04871.L$0 = r5;
                                                        c04871.L$1 = loadResult2;
                                                        c04871.L$2 = holder5;
                                                        c04871.L$3 = mutex6;
                                                        c04871.label = 7;
                                                        if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                            mutex7 = mutex6;
                                                            r0 = r5;
                                                            pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                            mutex7.unlock(null);
                                                            page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                            if (page2.getPrevKey() == null) {
                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                            }
                                                            if (page2.getNextKey() == null) {
                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                            }
                                                        }
                                                    }
                                                    return Unit.INSTANCE;
                                                }
                                            } catch (Throwable th3) {
                                                mutex3.unlock(null);
                                                throw th3;
                                            }
                                        }
                                        break;
                                    } else {
                                        if (loadResult instanceof PagingSource.LoadResult.Error) {
                                            if (loadResult instanceof PagingSource.LoadResult.Invalid) {
                                                r6.onInvalidLoad();
                                            }
                                            return Unit.INSTANCE;
                                        }
                                        holder2 = r6.stateHolder;
                                        mutex2 = ((PageFetcherSnapshotState.Holder) holder2).lock;
                                        c04871.L$0 = r6;
                                        c04871.L$1 = loadResult;
                                        c04871.L$2 = holder2;
                                        c04871.L$3 = mutex2;
                                        c04871.label = 8;
                                        r10 = r6;
                                        if (mutex2.lock(null, c04871) != coroutine_suspended) {
                                            try {
                                                pageFetcherSnapshotState3 = ((PageFetcherSnapshotState.Holder) holder2).state;
                                                error = new LoadState.Error(((PagingSource.LoadResult.Error) loadResult).getThrowable());
                                                loadType2 = LoadType.REFRESH;
                                                c04871.L$0 = mutex2;
                                                c04871.L$1 = null;
                                                c04871.L$2 = null;
                                                c04871.L$3 = null;
                                                c04871.label = 9;
                                                if (r10.setError(pageFetcherSnapshotState3, loadType2, error, c04871) != coroutine_suspended) {
                                                    mutex8 = mutex2;
                                                    Unit unit3 = Unit.INSTANCE;
                                                    mutex8.unlock(null);
                                                    return Unit.INSTANCE;
                                                }
                                            } catch (Throwable th4) {
                                                mutex8 = mutex2;
                                                th = th4;
                                                mutex8.unlock(null);
                                                throw th;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        return coroutine_suspended;
                    case 1:
                        Mutex mutex10 = (Mutex) c04871.L$2;
                        holder = (PageFetcherSnapshotState.Holder) c04871.L$1;
                        pageFetcherSnapshot = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        mutex = mutex10;
                        pageFetcherSnapshotState = ((PageFetcherSnapshotState.Holder) holder).state;
                        loadType = LoadType.REFRESH;
                        c04871.L$0 = pageFetcherSnapshot;
                        c04871.L$1 = mutex;
                        c04871.L$2 = null;
                        c04871.label = 2;
                        if (pageFetcherSnapshot.setLoading(pageFetcherSnapshotState, loadType, c04871) == coroutine_suspended) {
                            r4 = pageFetcherSnapshot;
                            r2 = mutex;
                            Unit unit4 = Unit.INSTANCE;
                            r2.unlock(null);
                            PagingSource.LoadParams<Key> loadParams2 = r4.loadParams(LoadType.REFRESH, r4.getInitialKey$paging_common());
                            PagingSource pagingSource$paging_common2 = r4.getPagingSource$paging_common();
                            c04871.L$0 = r4;
                            c04871.L$1 = null;
                            c04871.label = 3;
                            objLoad = pagingSource$paging_common2.load(loadParams2, c04871);
                            if (objLoad != coroutine_suspended) {
                                r6 = r4;
                                loadResult = (PagingSource.LoadResult) objLoad;
                                if (loadResult instanceof PagingSource.LoadResult.Page) {
                                    holder3 = r6.stateHolder;
                                    mutex3 = ((PageFetcherSnapshotState.Holder) holder3).lock;
                                    c04871.L$0 = r6;
                                    c04871.L$1 = loadResult;
                                    c04871.L$2 = holder3;
                                    c04871.L$3 = mutex3;
                                    c04871.label = 4;
                                    r7 = r6;
                                    if (mutex3.lock(null, c04871) != coroutine_suspended) {
                                        pageFetcherSnapshotState2 = ((PageFetcherSnapshotState.Holder) holder3).state;
                                        zInsert = pageFetcherSnapshotState2.insert(0, LoadType.REFRESH, (PagingSource.LoadResult.Page) loadResult);
                                        pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.REFRESH, LoadState.NotLoading.INSTANCE.getIncomplete$paging_common());
                                        if (((PagingSource.LoadResult.Page) loadResult).getPrevKey() == null) {
                                            pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.PREPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                        }
                                        if (((PagingSource.LoadResult.Page) loadResult).getNextKey() == null) {
                                            pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.APPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                        }
                                        mutex3.unlock(null);
                                        if (zInsert) {
                                            holder4 = r7.stateHolder;
                                            mutex4 = ((PageFetcherSnapshotState.Holder) holder4).lock;
                                            c04871.L$0 = r7;
                                            c04871.L$1 = loadResult;
                                            c04871.L$2 = holder4;
                                            c04871.L$3 = mutex4;
                                            c04871.label = 5;
                                            if (mutex4.lock(null, c04871) != coroutine_suspended) {
                                                mutex5 = mutex4;
                                                r8 = r7;
                                                PageFetcherSnapshotState pageFetcherSnapshotState5 = ((PageFetcherSnapshotState.Holder) holder4).state;
                                                channel = r8.pageEventCh;
                                                pageEvent$paging_common = pageFetcherSnapshotState5.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                                                c04871.L$0 = r8;
                                                c04871.L$1 = loadResult;
                                                c04871.L$2 = mutex5;
                                                c04871.L$3 = null;
                                                c04871.label = 6;
                                                if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                                                    loadResult2 = loadResult;
                                                    r9 = r8;
                                                    r2 = mutex5;
                                                    Unit unit5 = Unit.INSTANCE;
                                                    r2.unlock(null);
                                                    r5 = r9;
                                                    if (r5.getRemoteMediatorConnection() != null) {
                                                        page = (PagingSource.LoadResult.Page) loadResult2;
                                                        if (page.getPrevKey() != null) {
                                                        }
                                                        holder5 = r5.stateHolder;
                                                        mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                        c04871.L$0 = r5;
                                                        c04871.L$1 = loadResult2;
                                                        c04871.L$2 = holder5;
                                                        c04871.L$3 = mutex6;
                                                        c04871.label = 7;
                                                        if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                            mutex7 = mutex6;
                                                            r0 = r5;
                                                            pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                            mutex7.unlock(null);
                                                            page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                            if (page2.getPrevKey() == null) {
                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                            }
                                                            if (page2.getNextKey() == null) {
                                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                            }
                                                        }
                                                        break;
                                                    }
                                                    return Unit.INSTANCE;
                                                }
                                            }
                                        } else {
                                            loadResult2 = loadResult;
                                            r5 = r7;
                                            if (r5.getRemoteMediatorConnection() != null) {
                                                page = (PagingSource.LoadResult.Page) loadResult2;
                                                if (page.getPrevKey() != null) {
                                                }
                                                holder5 = r5.stateHolder;
                                                mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                c04871.L$0 = r5;
                                                c04871.L$1 = loadResult2;
                                                c04871.L$2 = holder5;
                                                c04871.L$3 = mutex6;
                                                c04871.label = 7;
                                                if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                    mutex7 = mutex6;
                                                    r0 = r5;
                                                    pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                    mutex7.unlock(null);
                                                    page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                    if (page2.getPrevKey() == null) {
                                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                    }
                                                    if (page2.getNextKey() == null) {
                                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                    }
                                                }
                                                break;
                                            }
                                            return Unit.INSTANCE;
                                        }
                                    }
                                } else {
                                    if (loadResult instanceof PagingSource.LoadResult.Error) {
                                        if (loadResult instanceof PagingSource.LoadResult.Invalid) {
                                            r6.onInvalidLoad();
                                        }
                                        return Unit.INSTANCE;
                                    }
                                    holder2 = r6.stateHolder;
                                    mutex2 = ((PageFetcherSnapshotState.Holder) holder2).lock;
                                    c04871.L$0 = r6;
                                    c04871.L$1 = loadResult;
                                    c04871.L$2 = holder2;
                                    c04871.L$3 = mutex2;
                                    c04871.label = 8;
                                    r10 = r6;
                                    if (mutex2.lock(null, c04871) != coroutine_suspended) {
                                        pageFetcherSnapshotState3 = ((PageFetcherSnapshotState.Holder) holder2).state;
                                        error = new LoadState.Error(((PagingSource.LoadResult.Error) loadResult).getThrowable());
                                        loadType2 = LoadType.REFRESH;
                                        c04871.L$0 = mutex2;
                                        c04871.L$1 = null;
                                        c04871.L$2 = null;
                                        c04871.L$3 = null;
                                        c04871.label = 9;
                                        if (r10.setError(pageFetcherSnapshotState3, loadType2, error, c04871) != coroutine_suspended) {
                                            mutex8 = mutex2;
                                            Unit unit6 = Unit.INSTANCE;
                                            mutex8.unlock(null);
                                            return Unit.INSTANCE;
                                        }
                                    }
                                }
                            }
                            break;
                        }
                        return coroutine_suspended;
                    case 2:
                        Mutex mutex11 = (Mutex) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot2 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        r2 = mutex11;
                        r4 = pageFetcherSnapshot2;
                        Unit unit7 = Unit.INSTANCE;
                        r2.unlock(null);
                        PagingSource.LoadParams<Key> loadParams3 = r4.loadParams(LoadType.REFRESH, r4.getInitialKey$paging_common());
                        PagingSource pagingSource$paging_common3 = r4.getPagingSource$paging_common();
                        c04871.L$0 = r4;
                        c04871.L$1 = null;
                        c04871.label = 3;
                        objLoad = pagingSource$paging_common3.load(loadParams3, c04871);
                        if (objLoad != coroutine_suspended) {
                            r6 = r4;
                            loadResult = (PagingSource.LoadResult) objLoad;
                            if (loadResult instanceof PagingSource.LoadResult.Page) {
                                holder3 = r6.stateHolder;
                                mutex3 = ((PageFetcherSnapshotState.Holder) holder3).lock;
                                c04871.L$0 = r6;
                                c04871.L$1 = loadResult;
                                c04871.L$2 = holder3;
                                c04871.L$3 = mutex3;
                                c04871.label = 4;
                                r7 = r6;
                                if (mutex3.lock(null, c04871) != coroutine_suspended) {
                                    pageFetcherSnapshotState2 = ((PageFetcherSnapshotState.Holder) holder3).state;
                                    zInsert = pageFetcherSnapshotState2.insert(0, LoadType.REFRESH, (PagingSource.LoadResult.Page) loadResult);
                                    pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.REFRESH, LoadState.NotLoading.INSTANCE.getIncomplete$paging_common());
                                    if (((PagingSource.LoadResult.Page) loadResult).getPrevKey() == null) {
                                        pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.PREPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                    }
                                    if (((PagingSource.LoadResult.Page) loadResult).getNextKey() == null) {
                                        pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.APPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                    }
                                    mutex3.unlock(null);
                                    if (zInsert) {
                                        holder4 = r7.stateHolder;
                                        mutex4 = ((PageFetcherSnapshotState.Holder) holder4).lock;
                                        c04871.L$0 = r7;
                                        c04871.L$1 = loadResult;
                                        c04871.L$2 = holder4;
                                        c04871.L$3 = mutex4;
                                        c04871.label = 5;
                                        if (mutex4.lock(null, c04871) != coroutine_suspended) {
                                            mutex5 = mutex4;
                                            r8 = r7;
                                            PageFetcherSnapshotState pageFetcherSnapshotState6 = ((PageFetcherSnapshotState.Holder) holder4).state;
                                            channel = r8.pageEventCh;
                                            pageEvent$paging_common = pageFetcherSnapshotState6.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                                            c04871.L$0 = r8;
                                            c04871.L$1 = loadResult;
                                            c04871.L$2 = mutex5;
                                            c04871.L$3 = null;
                                            c04871.label = 6;
                                            if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                                                loadResult2 = loadResult;
                                                r9 = r8;
                                                r2 = mutex5;
                                                Unit unit8 = Unit.INSTANCE;
                                                r2.unlock(null);
                                                r5 = r9;
                                                if (r5.getRemoteMediatorConnection() != null) {
                                                    page = (PagingSource.LoadResult.Page) loadResult2;
                                                    if (page.getPrevKey() != null) {
                                                    }
                                                    holder5 = r5.stateHolder;
                                                    mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                    c04871.L$0 = r5;
                                                    c04871.L$1 = loadResult2;
                                                    c04871.L$2 = holder5;
                                                    c04871.L$3 = mutex6;
                                                    c04871.label = 7;
                                                    if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                        mutex7 = mutex6;
                                                        r0 = r5;
                                                        pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                        mutex7.unlock(null);
                                                        page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                        if (page2.getPrevKey() == null) {
                                                            r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                        }
                                                        if (page2.getNextKey() == null) {
                                                            r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                        }
                                                    }
                                                    break;
                                                }
                                                return Unit.INSTANCE;
                                            }
                                        }
                                    } else {
                                        loadResult2 = loadResult;
                                        r5 = r7;
                                        if (r5.getRemoteMediatorConnection() != null) {
                                            page = (PagingSource.LoadResult.Page) loadResult2;
                                            if (page.getPrevKey() != null) {
                                            }
                                            holder5 = r5.stateHolder;
                                            mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                            c04871.L$0 = r5;
                                            c04871.L$1 = loadResult2;
                                            c04871.L$2 = holder5;
                                            c04871.L$3 = mutex6;
                                            c04871.label = 7;
                                            if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                mutex7 = mutex6;
                                                r0 = r5;
                                                pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                mutex7.unlock(null);
                                                page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                if (page2.getPrevKey() == null) {
                                                    r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                }
                                                if (page2.getNextKey() == null) {
                                                    r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                }
                                            }
                                            break;
                                        }
                                        return Unit.INSTANCE;
                                    }
                                }
                            } else {
                                if (loadResult instanceof PagingSource.LoadResult.Error) {
                                    if (loadResult instanceof PagingSource.LoadResult.Invalid) {
                                        r6.onInvalidLoad();
                                    }
                                    return Unit.INSTANCE;
                                }
                                holder2 = r6.stateHolder;
                                mutex2 = ((PageFetcherSnapshotState.Holder) holder2).lock;
                                c04871.L$0 = r6;
                                c04871.L$1 = loadResult;
                                c04871.L$2 = holder2;
                                c04871.L$3 = mutex2;
                                c04871.label = 8;
                                r10 = r6;
                                if (mutex2.lock(null, c04871) != coroutine_suspended) {
                                    pageFetcherSnapshotState3 = ((PageFetcherSnapshotState.Holder) holder2).state;
                                    error = new LoadState.Error(((PagingSource.LoadResult.Error) loadResult).getThrowable());
                                    loadType2 = LoadType.REFRESH;
                                    c04871.L$0 = mutex2;
                                    c04871.L$1 = null;
                                    c04871.L$2 = null;
                                    c04871.L$3 = null;
                                    c04871.label = 9;
                                    if (r10.setError(pageFetcherSnapshotState3, loadType2, error, c04871) != coroutine_suspended) {
                                        mutex8 = mutex2;
                                        Unit unit9 = Unit.INSTANCE;
                                        mutex8.unlock(null);
                                        return Unit.INSTANCE;
                                    }
                                }
                            }
                            break;
                        }
                        return coroutine_suspended;
                    case 3:
                        PageFetcherSnapshot pageFetcherSnapshot3 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        r6 = pageFetcherSnapshot3;
                        loadResult = (PagingSource.LoadResult) objLoad;
                        if (loadResult instanceof PagingSource.LoadResult.Page) {
                            holder3 = r6.stateHolder;
                            mutex3 = ((PageFetcherSnapshotState.Holder) holder3).lock;
                            c04871.L$0 = r6;
                            c04871.L$1 = loadResult;
                            c04871.L$2 = holder3;
                            c04871.L$3 = mutex3;
                            c04871.label = 4;
                            r7 = r6;
                            if (mutex3.lock(null, c04871) != coroutine_suspended) {
                                pageFetcherSnapshotState2 = ((PageFetcherSnapshotState.Holder) holder3).state;
                                zInsert = pageFetcherSnapshotState2.insert(0, LoadType.REFRESH, (PagingSource.LoadResult.Page) loadResult);
                                pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.REFRESH, LoadState.NotLoading.INSTANCE.getIncomplete$paging_common());
                                if (((PagingSource.LoadResult.Page) loadResult).getPrevKey() == null) {
                                    pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.PREPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                }
                                if (((PagingSource.LoadResult.Page) loadResult).getNextKey() == null) {
                                    pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.APPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                                }
                                mutex3.unlock(null);
                                if (zInsert) {
                                    holder4 = r7.stateHolder;
                                    mutex4 = ((PageFetcherSnapshotState.Holder) holder4).lock;
                                    c04871.L$0 = r7;
                                    c04871.L$1 = loadResult;
                                    c04871.L$2 = holder4;
                                    c04871.L$3 = mutex4;
                                    c04871.label = 5;
                                    if (mutex4.lock(null, c04871) != coroutine_suspended) {
                                        mutex5 = mutex4;
                                        r8 = r7;
                                        PageFetcherSnapshotState pageFetcherSnapshotState7 = ((PageFetcherSnapshotState.Holder) holder4).state;
                                        channel = r8.pageEventCh;
                                        pageEvent$paging_common = pageFetcherSnapshotState7.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                                        c04871.L$0 = r8;
                                        c04871.L$1 = loadResult;
                                        c04871.L$2 = mutex5;
                                        c04871.L$3 = null;
                                        c04871.label = 6;
                                        if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                                            loadResult2 = loadResult;
                                            r9 = r8;
                                            r2 = mutex5;
                                            Unit unit10 = Unit.INSTANCE;
                                            r2.unlock(null);
                                            r5 = r9;
                                            if (r5.getRemoteMediatorConnection() != null) {
                                                page = (PagingSource.LoadResult.Page) loadResult2;
                                                if (page.getPrevKey() != null) {
                                                }
                                                holder5 = r5.stateHolder;
                                                mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                                c04871.L$0 = r5;
                                                c04871.L$1 = loadResult2;
                                                c04871.L$2 = holder5;
                                                c04871.L$3 = mutex6;
                                                c04871.label = 7;
                                                if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                                    mutex7 = mutex6;
                                                    r0 = r5;
                                                    pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                                    mutex7.unlock(null);
                                                    page2 = (PagingSource.LoadResult.Page) loadResult2;
                                                    if (page2.getPrevKey() == null) {
                                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                                    }
                                                    if (page2.getNextKey() == null) {
                                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                                    }
                                                }
                                                break;
                                            }
                                            return Unit.INSTANCE;
                                        }
                                    }
                                } else {
                                    loadResult2 = loadResult;
                                    r5 = r7;
                                    if (r5.getRemoteMediatorConnection() != null) {
                                        page = (PagingSource.LoadResult.Page) loadResult2;
                                        if (page.getPrevKey() != null) {
                                        }
                                        holder5 = r5.stateHolder;
                                        mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                        c04871.L$0 = r5;
                                        c04871.L$1 = loadResult2;
                                        c04871.L$2 = holder5;
                                        c04871.L$3 = mutex6;
                                        c04871.label = 7;
                                        if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                            mutex7 = mutex6;
                                            r0 = r5;
                                            pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                            mutex7.unlock(null);
                                            page2 = (PagingSource.LoadResult.Page) loadResult2;
                                            if (page2.getPrevKey() == null) {
                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                            }
                                            if (page2.getNextKey() == null) {
                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                            }
                                        }
                                        break;
                                    }
                                    return Unit.INSTANCE;
                                }
                            }
                            break;
                        } else {
                            if (loadResult instanceof PagingSource.LoadResult.Error) {
                                if (loadResult instanceof PagingSource.LoadResult.Invalid) {
                                    r6.onInvalidLoad();
                                }
                                return Unit.INSTANCE;
                            }
                            holder2 = r6.stateHolder;
                            mutex2 = ((PageFetcherSnapshotState.Holder) holder2).lock;
                            c04871.L$0 = r6;
                            c04871.L$1 = loadResult;
                            c04871.L$2 = holder2;
                            c04871.L$3 = mutex2;
                            c04871.label = 8;
                            r10 = r6;
                            if (mutex2.lock(null, c04871) != coroutine_suspended) {
                                pageFetcherSnapshotState3 = ((PageFetcherSnapshotState.Holder) holder2).state;
                                error = new LoadState.Error(((PagingSource.LoadResult.Error) loadResult).getThrowable());
                                loadType2 = LoadType.REFRESH;
                                c04871.L$0 = mutex2;
                                c04871.L$1 = null;
                                c04871.L$2 = null;
                                c04871.L$3 = null;
                                c04871.label = 9;
                                if (r10.setError(pageFetcherSnapshotState3, loadType2, error, c04871) != coroutine_suspended) {
                                    mutex8 = mutex2;
                                    Unit unit11 = Unit.INSTANCE;
                                    mutex8.unlock(null);
                                    return Unit.INSTANCE;
                                }
                            }
                        }
                        return coroutine_suspended;
                    case 4:
                        mutex3 = (Mutex) c04871.L$3;
                        holder3 = (PageFetcherSnapshotState.Holder) c04871.L$2;
                        loadResult = (PagingSource.LoadResult) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot4 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        r7 = pageFetcherSnapshot4;
                        pageFetcherSnapshotState2 = ((PageFetcherSnapshotState.Holder) holder3).state;
                        zInsert = pageFetcherSnapshotState2.insert(0, LoadType.REFRESH, (PagingSource.LoadResult.Page) loadResult);
                        pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.REFRESH, LoadState.NotLoading.INSTANCE.getIncomplete$paging_common());
                        if (((PagingSource.LoadResult.Page) loadResult).getPrevKey() == null) {
                            pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.PREPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                        }
                        if (((PagingSource.LoadResult.Page) loadResult).getNextKey() == null) {
                            pageFetcherSnapshotState2.getSourceLoadStates().set(LoadType.APPEND, LoadState.NotLoading.INSTANCE.getComplete$paging_common());
                            break;
                        }
                        mutex3.unlock(null);
                        if (zInsert) {
                            holder4 = r7.stateHolder;
                            mutex4 = ((PageFetcherSnapshotState.Holder) holder4).lock;
                            c04871.L$0 = r7;
                            c04871.L$1 = loadResult;
                            c04871.L$2 = holder4;
                            c04871.L$3 = mutex4;
                            c04871.label = 5;
                            if (mutex4.lock(null, c04871) != coroutine_suspended) {
                                mutex5 = mutex4;
                                r8 = r7;
                                PageFetcherSnapshotState pageFetcherSnapshotState8 = ((PageFetcherSnapshotState.Holder) holder4).state;
                                channel = r8.pageEventCh;
                                pageEvent$paging_common = pageFetcherSnapshotState8.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                                c04871.L$0 = r8;
                                c04871.L$1 = loadResult;
                                c04871.L$2 = mutex5;
                                c04871.L$3 = null;
                                c04871.label = 6;
                                if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                                    loadResult2 = loadResult;
                                    r9 = r8;
                                    r2 = mutex5;
                                    Unit unit12 = Unit.INSTANCE;
                                    r2.unlock(null);
                                    r5 = r9;
                                    if (r5.getRemoteMediatorConnection() != null) {
                                        page = (PagingSource.LoadResult.Page) loadResult2;
                                        if (page.getPrevKey() != null) {
                                        }
                                        holder5 = r5.stateHolder;
                                        mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                        c04871.L$0 = r5;
                                        c04871.L$1 = loadResult2;
                                        c04871.L$2 = holder5;
                                        c04871.L$3 = mutex6;
                                        c04871.label = 7;
                                        if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                            mutex7 = mutex6;
                                            r0 = r5;
                                            pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                            mutex7.unlock(null);
                                            page2 = (PagingSource.LoadResult.Page) loadResult2;
                                            if (page2.getPrevKey() == null) {
                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                            }
                                            if (page2.getNextKey() == null) {
                                                r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                            }
                                        }
                                        break;
                                    }
                                    return Unit.INSTANCE;
                                }
                            }
                        } else {
                            loadResult2 = loadResult;
                            r5 = r7;
                            if (r5.getRemoteMediatorConnection() != null) {
                                page = (PagingSource.LoadResult.Page) loadResult2;
                                if (page.getPrevKey() != null) {
                                }
                                holder5 = r5.stateHolder;
                                mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                c04871.L$0 = r5;
                                c04871.L$1 = loadResult2;
                                c04871.L$2 = holder5;
                                c04871.L$3 = mutex6;
                                c04871.label = 7;
                                if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                    mutex7 = mutex6;
                                    r0 = r5;
                                    pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                    mutex7.unlock(null);
                                    page2 = (PagingSource.LoadResult.Page) loadResult2;
                                    if (page2.getPrevKey() == null) {
                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                    }
                                    if (page2.getNextKey() == null) {
                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                    }
                                }
                                break;
                            }
                            return Unit.INSTANCE;
                        }
                        return coroutine_suspended;
                    case 5:
                        Mutex mutex12 = (Mutex) c04871.L$3;
                        holder4 = (PageFetcherSnapshotState.Holder) c04871.L$2;
                        loadResult = (PagingSource.LoadResult) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot5 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        mutex5 = mutex12;
                        r8 = pageFetcherSnapshot5;
                        PageFetcherSnapshotState pageFetcherSnapshotState9 = ((PageFetcherSnapshotState.Holder) holder4).state;
                        channel = r8.pageEventCh;
                        pageEvent$paging_common = pageFetcherSnapshotState9.toPageEvent$paging_common((PagingSource.LoadResult.Page) loadResult, LoadType.REFRESH);
                        c04871.L$0 = r8;
                        c04871.L$1 = loadResult;
                        c04871.L$2 = mutex5;
                        c04871.L$3 = null;
                        c04871.label = 6;
                        if (channel.send(pageEvent$paging_common, c04871) == coroutine_suspended) {
                            loadResult2 = loadResult;
                            r9 = r8;
                            r2 = mutex5;
                            Unit unit13 = Unit.INSTANCE;
                            r2.unlock(null);
                            r5 = r9;
                            if (r5.getRemoteMediatorConnection() != null) {
                                page = (PagingSource.LoadResult.Page) loadResult2;
                                if (page.getPrevKey() != null) {
                                }
                                holder5 = r5.stateHolder;
                                mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                                c04871.L$0 = r5;
                                c04871.L$1 = loadResult2;
                                c04871.L$2 = holder5;
                                c04871.L$3 = mutex6;
                                c04871.label = 7;
                                if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                    mutex7 = mutex6;
                                    r0 = r5;
                                    pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                    mutex7.unlock(null);
                                    page2 = (PagingSource.LoadResult.Page) loadResult2;
                                    if (page2.getPrevKey() == null) {
                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                    }
                                    if (page2.getNextKey() == null) {
                                        r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                    }
                                }
                                break;
                            }
                            return Unit.INSTANCE;
                        }
                        return coroutine_suspended;
                    case 6:
                        Mutex mutex13 = (Mutex) c04871.L$2;
                        loadResult2 = (PagingSource.LoadResult) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot6 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        r2 = mutex13;
                        r9 = pageFetcherSnapshot6;
                        Unit unit14 = Unit.INSTANCE;
                        r2.unlock(null);
                        r5 = r9;
                        if (r5.getRemoteMediatorConnection() != null) {
                            page = (PagingSource.LoadResult.Page) loadResult2;
                            if (page.getPrevKey() != null) {
                                break;
                            }
                            holder5 = r5.stateHolder;
                            mutex6 = ((PageFetcherSnapshotState.Holder) holder5).lock;
                            c04871.L$0 = r5;
                            c04871.L$1 = loadResult2;
                            c04871.L$2 = holder5;
                            c04871.L$3 = mutex6;
                            c04871.label = 7;
                            if (mutex6.lock(null, c04871) != coroutine_suspended) {
                                mutex7 = mutex6;
                                r0 = r5;
                                pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                                mutex7.unlock(null);
                                page2 = (PagingSource.LoadResult.Page) loadResult2;
                                if (page2.getPrevKey() == null) {
                                    r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                                }
                                if (page2.getNextKey() == null) {
                                    r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                                }
                            }
                            return coroutine_suspended;
                        }
                        return Unit.INSTANCE;
                    case 7:
                        mutex7 = (Mutex) c04871.L$3;
                        holder5 = (PageFetcherSnapshotState.Holder) c04871.L$2;
                        loadResult2 = (PagingSource.LoadResult) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot7 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        r0 = pageFetcherSnapshot7;
                        pagingStateCurrentPagingState$paging_common = ((PageFetcherSnapshotState.Holder) holder5).state.currentPagingState$paging_common(r0.hintHandler.getLastAccessHint());
                        mutex7.unlock(null);
                        page2 = (PagingSource.LoadResult.Page) loadResult2;
                        if (page2.getPrevKey() == null) {
                            r0.getRemoteMediatorConnection().requestLoad(LoadType.PREPEND, pagingStateCurrentPagingState$paging_common);
                        }
                        if (page2.getNextKey() == null) {
                            r0.getRemoteMediatorConnection().requestLoad(LoadType.APPEND, pagingStateCurrentPagingState$paging_common);
                        }
                        return Unit.INSTANCE;
                    case 8:
                        Mutex mutex14 = (Mutex) c04871.L$3;
                        holder2 = (PageFetcherSnapshotState.Holder) c04871.L$2;
                        loadResult = (PagingSource.LoadResult) c04871.L$1;
                        PageFetcherSnapshot pageFetcherSnapshot8 = (PageFetcherSnapshot) c04871.L$0;
                        ResultKt.throwOnFailure(objLoad);
                        mutex2 = mutex14;
                        r10 = pageFetcherSnapshot8;
                        pageFetcherSnapshotState3 = ((PageFetcherSnapshotState.Holder) holder2).state;
                        error = new LoadState.Error(((PagingSource.LoadResult.Error) loadResult).getThrowable());
                        loadType2 = LoadType.REFRESH;
                        c04871.L$0 = mutex2;
                        c04871.L$1 = null;
                        c04871.L$2 = null;
                        c04871.L$3 = null;
                        c04871.label = 9;
                        if (r10.setError(pageFetcherSnapshotState3, loadType2, error, c04871) != coroutine_suspended) {
                            mutex8 = mutex2;
                            Unit unit15 = Unit.INSTANCE;
                            mutex8.unlock(null);
                            return Unit.INSTANCE;
                        }
                        return coroutine_suspended;
                    case 9:
                        mutex8 = (Mutex) c04871.L$0;
                        try {
                            ResultKt.throwOnFailure(objLoad);
                            Unit unit16 = Unit.INSTANCE;
                            mutex8.unlock(null);
                            return Unit.INSTANCE;
                        } catch (Throwable th5) {
                            th = th5;
                            mutex8.unlock(null);
                            throw th;
                        }
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
            } catch (Throwable th6) {
                r2.unlock(null);
                throw th6;
            }
        } catch (Throwable th7) {
            r2.unlock(null);
            throw th7;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:140:0x0479  */
    /* JADX WARN: Code duplicated, block: B:142:0x047e  */
    /* JADX WARN: Code duplicated, block: B:145:0x049e  */
    /* JADX WARN: Code duplicated, block: B:149:0x04c9  */
    /* JADX WARN: Code duplicated, block: B:157:0x04e8  */
    /* JADX WARN: Code duplicated, block: B:159:0x04ec  */
    /* JADX WARN: Code duplicated, block: B:163:0x04fd  */
    /* JADX WARN: Code duplicated, block: B:164:0x0500  */
    /* JADX WARN: Code duplicated, block: B:168:0x052d  */
    /* JADX WARN: Code duplicated, block: B:171:0x0546  */
    /* JADX WARN: Code duplicated, block: B:179:0x059c A[Catch: all -> 0x00bd, TryCatch #7 {all -> 0x00bd, blocks: (B:177:0x0583, B:179:0x059c, B:181:0x05a8, B:183:0x05b0, B:185:0x05bd, B:184:0x05b7, B:186:0x05c2, B:190:0x05f5, B:176:0x057b, B:14:0x0087, B:17:0x00b8), top: B:252:0x0029 }] */
    /* JADX WARN: Code duplicated, block: B:183:0x05b0 A[Catch: all -> 0x00bd, TryCatch #7 {all -> 0x00bd, blocks: (B:177:0x0583, B:179:0x059c, B:181:0x05a8, B:183:0x05b0, B:185:0x05bd, B:184:0x05b7, B:186:0x05c2, B:190:0x05f5, B:176:0x057b, B:14:0x0087, B:17:0x00b8), top: B:252:0x0029 }] */
    /* JADX WARN: Code duplicated, block: B:184:0x05b7 A[Catch: all -> 0x00bd, TryCatch #7 {all -> 0x00bd, blocks: (B:177:0x0583, B:179:0x059c, B:181:0x05a8, B:183:0x05b0, B:185:0x05bd, B:184:0x05b7, B:186:0x05c2, B:190:0x05f5, B:176:0x057b, B:14:0x0087, B:17:0x00b8), top: B:252:0x0029 }] */
    /* JADX WARN: Code duplicated, block: B:188:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:189:0x05ed  */
    /* JADX WARN: Code duplicated, block: B:193:0x05ff  */
    /* JADX WARN: Code duplicated, block: B:196:0x060a  */
    /* JADX WARN: Code duplicated, block: B:199:0x060f  */
    /* JADX WARN: Code duplicated, block: B:202:0x0619  */
    /* JADX WARN: Code duplicated, block: B:205:0x0620 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:221:0x0685  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code duplicated, block: B:87:0x0357  */
    /* JADX WARN: Code duplicated, block: B:90:0x037f  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v28 */
    /* JADX WARN: Type inference failed for: r0v70 */
    /* JADX WARN: Type inference failed for: r0v77 */
    /* JADX WARN: Type inference failed for: r10v21 */
    /* JADX WARN: Type inference failed for: r10v23, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v25, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v27 */
    /* JADX WARN: Type inference failed for: r10v34 */
    /* JADX WARN: Type inference failed for: r10v35 */
    /* JADX WARN: Type inference failed for: r12v18 */
    /* JADX WARN: Type inference failed for: r12v37 */
    /* JADX WARN: Type inference failed for: r12v38 */
    /* JADX WARN: Type inference failed for: r12v39 */
    /* JADX WARN: Type inference failed for: r12v47, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r12v49, types: [androidx.paging.PageFetcherSnapshot] */
    /* JADX WARN: Type inference failed for: r12v52 */
    /* JADX WARN: Type inference failed for: r12v55 */
    /* JADX WARN: Type inference failed for: r12v56 */
    /* JADX WARN: Type inference failed for: r14v22, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r14v25 */
    /* JADX WARN: Type inference failed for: r14v43 */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v21 */
    /* JADX WARN: Type inference failed for: r15v6 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r1v14, types: [T, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v13, types: [T] */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r5v0, types: [int] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v2, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r5v38, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r5v42, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r5v44 */
    /* JADX WARN: Type inference failed for: r5v48 */
    /* JADX WARN: Type inference failed for: r5v79 */
    /* JADX WARN: Type inference failed for: r5v80 */
    /* JADX WARN: Type inference failed for: r5v81 */
    /* JADX WARN: Type inference failed for: r7v57 */
    /* JADX WARN: Type inference failed for: r9v33 */
    /* JADX WARN: Type inference failed for: r9v45, types: [androidx.paging.PageFetcherSnapshot] */
    /* JADX WARN: Type inference failed for: r9v53, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r9v56 */
    /* JADX WARN: Type inference failed for: r9v57, types: [androidx.paging.PageFetcherSnapshot, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r9v61 */
    /* JADX WARN: Type inference failed for: r9v65 */
    /* JADX WARN: Type inference failed for: r9v66 */
    /* JADX WARN: Type inference failed for: r9v67 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:210:0x064c -> B:254:0x0652). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object doLoad(androidx.paging.LoadType r19, androidx.paging.GenerationalViewportHint r20, kotlin.coroutines.Continuation<? super kotlin.Unit> r21) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 1748
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.paging.PageFetcherSnapshot.doLoad(androidx.paging.LoadType, androidx.paging.GenerationalViewportHint, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object setLoading(PageFetcherSnapshotState<Key, Value> pageFetcherSnapshotState, LoadType loadType, Continuation<? super Unit> continuation) {
        if (!Intrinsics.areEqual(pageFetcherSnapshotState.getSourceLoadStates().get(loadType), LoadState.Loading.INSTANCE)) {
            pageFetcherSnapshotState.getSourceLoadStates().set(loadType, LoadState.Loading.INSTANCE);
            Object objSend = this.pageEventCh.send(new PageEvent.LoadStateUpdate(pageFetcherSnapshotState.getSourceLoadStates().snapshot(), null), continuation);
            return objSend == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objSend : Unit.INSTANCE;
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object setError(PageFetcherSnapshotState<Key, Value> pageFetcherSnapshotState, LoadType loadType, LoadState.Error error, Continuation<? super Unit> continuation) {
        if (!Intrinsics.areEqual(pageFetcherSnapshotState.getSourceLoadStates().get(loadType), error)) {
            pageFetcherSnapshotState.getSourceLoadStates().set(loadType, error);
            Object objSend = this.pageEventCh.send(new PageEvent.LoadStateUpdate(pageFetcherSnapshotState.getSourceLoadStates().snapshot(), null), continuation);
            return objSend == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objSend : Unit.INSTANCE;
        }
        return Unit.INSTANCE;
    }

    private final Key nextLoadKeyOrNull(PageFetcherSnapshotState<Key, Value> pageFetcherSnapshotState, LoadType loadType, int i, int i2) {
        if (i != pageFetcherSnapshotState.generationId$paging_common(loadType) || (pageFetcherSnapshotState.getSourceLoadStates().get(loadType) instanceof LoadState.Error) || i2 >= this.config.prefetchDistance) {
            return null;
        }
        if (loadType == LoadType.PREPEND) {
            return (Key) ((PagingSource.LoadResult.Page) CollectionsKt.first((List) pageFetcherSnapshotState.getPages$paging_common())).getPrevKey();
        }
        return (Key) ((PagingSource.LoadResult.Page) CollectionsKt.last((List) pageFetcherSnapshotState.getPages$paging_common())).getNextKey();
    }

    private final void onInvalidLoad() {
        close();
        this.pagingSource.invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object collectAsGenerationalViewportHints(Flow<Integer> flow, final LoadType loadType, Continuation<? super Unit> continuation) {
        Object objCollect = FlowKt.conflate(FlowExtKt.simpleRunningReduce(FlowExtKt.simpleTransformLatest(flow, new PageFetcherSnapshot$collectAsGenerationalViewportHints$$inlined$simpleFlatMapLatest$1(null, this, loadType)), new AnonymousClass3(loadType, null))).collect(new FlowCollector<GenerationalViewportHint>() { // from class: androidx.paging.PageFetcherSnapshot$collectAsGenerationalViewportHints$$inlined$collect$1
            @Override // kotlinx.coroutines.flow.FlowCollector
            public Object emit(GenerationalViewportHint generationalViewportHint, Continuation<? super Unit> continuation2) throws Throwable {
                Object objDoLoad = this.this$0.doLoad(loadType, generationalViewportHint, continuation2);
                return objDoLoad == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDoLoad : Unit.INSTANCE;
            }
        }, continuation);
        return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : Unit.INSTANCE;
    }
}
