package androidx.paging;

import androidx.mediarouter.media.GlobalMediaRouter;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;
import org.conscrypt.metrics.ConscryptStatsLog;

/* JADX INFO: compiled from: Collect.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00028\u00000\u0001J\u0019\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00028\u0000H\u0096@ø\u0001\u0000¢\u0006\u0002\u0010\u0005\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006\u0006¸\u0006\u0000"}, d2 = {"kotlinx/coroutines/flow/FlowKt__CollectKt$collect$3", "Lkotlinx/coroutines/flow/FlowCollector;", "emit", "", "value", "(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "kotlinx-coroutines-core"}, k = 1, mv = {1, 5, 1}, xi = 48)
public final class PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1 implements FlowCollector<Unit> {
    final /* synthetic */ CoroutineScope $$this$launch$inlined;
    final /* synthetic */ PageFetcherSnapshot this$0;

    /* JADX INFO: renamed from: androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1$1, reason: invalid class name */
    @Metadata(k = 3, mv = {1, 5, 1}, xi = 48)
    @DebugMetadata(c = "androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1", f = "PageFetcherSnapshot.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 5, 5, 5, 5, 6, 6, 6, 6, 6, 7, 7, 7, 7, 8, 8, 8, 8, 8, 9, 9, 9, 10, 10, 10, 10, 11, 11, 11, 11, 12, 12, 12, 13, 13, 13, 13, 14, 14, 15, 15, 15}, l = {142, 164, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384, 181, 169, 195, 213, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384, 224, 169, 235, 247, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_REMOVED, 169, 269}, m = "emit", n = {"this", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this", "this_$iv", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "this_$iv", "loadType", "this", "this_$iv", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "$this$withLock_u24default$iv$iv", "this", "loadType", "this_$iv", "$this$withLock_u24default$iv$iv", "this", "loadType", "this", "this_$iv", "$this$withLock_u24default$iv$iv"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$0", "L$1", "L$2"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1.this.emit(null, this);
        }
    }

    public PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1(PageFetcherSnapshot pageFetcherSnapshot, CoroutineScope coroutineScope) {
        this.this$0 = pageFetcherSnapshot;
        this.$$this$launch$inlined = coroutineScope;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0333  */
    /* JADX WARN: Code duplicated, block: B:104:0x0351  */
    /* JADX WARN: Code duplicated, block: B:105:0x0353  */
    /* JADX WARN: Code duplicated, block: B:110:0x0360  */
    /* JADX WARN: Code duplicated, block: B:113:0x036f  */
    /* JADX WARN: Code duplicated, block: B:114:0x0374  */
    /* JADX WARN: Code duplicated, block: B:117:0x0398  */
    /* JADX WARN: Code duplicated, block: B:123:0x03c8  */
    /* JADX WARN: Code duplicated, block: B:126:0x03ce  */
    /* JADX WARN: Code duplicated, block: B:136:0x040e A[PHI: r5 r6
      0x040e: PHI (r5v53 androidx.paging.LoadStates) = (r5v48 androidx.paging.LoadStates), (r5v55 androidx.paging.LoadStates), (r5v55 androidx.paging.LoadStates) binds: [B:125:0x03cc, B:131:0x03ff, B:132:0x0401] A[DONT_GENERATE, DONT_INLINE]
      0x040e: PHI (r6v43 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1) = 
      (r6v39 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r6v44 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r6v44 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
     binds: [B:125:0x03cc, B:131:0x03ff, B:132:0x0401] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:137:0x0410 A[PHI: r5 r12
      0x0410: PHI (r5v52 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1) = 
      (r5v25 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r5v54 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
     binds: [B:94:0x030c, B:136:0x040e] A[DONT_GENERATE, DONT_INLINE]
      0x0410: PHI (r12v59 androidx.paging.LoadStates) = (r12v32 androidx.paging.LoadStates), (r12v65 androidx.paging.LoadStates) binds: [B:94:0x030c, B:136:0x040e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:140:0x041c  */
    /* JADX WARN: Code duplicated, block: B:142:0x0420  */
    /* JADX WARN: Code duplicated, block: B:145:0x043e A[Catch: all -> 0x007a, PHI: r2 r5 r12 r13
      0x043e: PHI (r2v69 androidx.paging.PageFetcherSnapshotState$Holder) = (r2v64 androidx.paging.PageFetcherSnapshotState$Holder), (r2v74 androidx.paging.PageFetcherSnapshotState$Holder) binds: [B:143:0x043a, B:20:0x007d] A[DONT_GENERATE, DONT_INLINE]
      0x043e: PHI (r5v58 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1) = 
      (r5v52 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r5v61 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
     binds: [B:143:0x043a, B:20:0x007d] A[DONT_GENERATE, DONT_INLINE]
      0x043e: PHI (r12v71 kotlinx.coroutines.sync.Mutex) = (r12v100 kotlinx.coroutines.sync.Mutex), (r12v101 kotlinx.coroutines.sync.Mutex) binds: [B:143:0x043a, B:20:0x007d] A[DONT_GENERATE, DONT_INLINE]
      0x043e: PHI (r13v66 androidx.paging.LoadType) = (r13v60 androidx.paging.LoadType), (r13v67 androidx.paging.LoadType) binds: [B:143:0x043a, B:20:0x007d] A[DONT_GENERATE, DONT_INLINE], TRY_ENTER, TryCatch #5 {all -> 0x007a, blocks: (B:16:0x0075, B:149:0x0459, B:145:0x043e), top: B:196:0x0023 }] */
    /* JADX WARN: Code duplicated, block: B:147:0x0456  */
    /* JADX WARN: Code duplicated, block: B:148:0x0458  */
    /* JADX WARN: Code duplicated, block: B:153:0x0463  */
    /* JADX WARN: Code duplicated, block: B:156:0x0471  */
    /* JADX WARN: Code duplicated, block: B:157:0x0476  */
    /* JADX WARN: Code duplicated, block: B:160:0x0497  */
    /* JADX WARN: Code duplicated, block: B:166:0x04c4  */
    /* JADX WARN: Code duplicated, block: B:169:0x04c9  */
    /* JADX WARN: Code duplicated, block: B:172:0x04e4  */
    /* JADX WARN: Code duplicated, block: B:176:0x04fc  */
    /* JADX WARN: Code duplicated, block: B:48:0x01f7  */
    /* JADX WARN: Code duplicated, block: B:52:0x0208  */
    /* JADX WARN: Code duplicated, block: B:54:0x020c  */
    /* JADX WARN: Code duplicated, block: B:57:0x022b  */
    /* JADX WARN: Code duplicated, block: B:60:0x0248  */
    /* JADX WARN: Code duplicated, block: B:61:0x024a  */
    /* JADX WARN: Code duplicated, block: B:66:0x0257  */
    /* JADX WARN: Code duplicated, block: B:69:0x0266  */
    /* JADX WARN: Code duplicated, block: B:70:0x026b  */
    /* JADX WARN: Code duplicated, block: B:73:0x028e  */
    /* JADX WARN: Code duplicated, block: B:79:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code duplicated, block: B:82:0x02c3  */
    /* JADX WARN: Code duplicated, block: B:92:0x0302 A[PHI: r5 r6
      0x0302: PHI (r5v27 androidx.paging.LoadStates) = (r5v21 androidx.paging.LoadStates), (r5v29 androidx.paging.LoadStates), (r5v29 androidx.paging.LoadStates) binds: [B:81:0x02c1, B:87:0x02f3, B:88:0x02f5] A[DONT_GENERATE, DONT_INLINE]
      0x0302: PHI (r6v22 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1) = 
      (r6v18 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r6v23 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r6v23 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
     binds: [B:81:0x02c1, B:87:0x02f3, B:88:0x02f5] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:93:0x0304 A[PHI: r5 r12
      0x0304: PHI (r5v25 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1) = 
      (r5v1 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
      (r5v28 androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1)
     binds: [B:50:0x0204, B:92:0x0302] A[DONT_GENERATE, DONT_INLINE]
      0x0304: PHI (r12v32 androidx.paging.LoadStates) = (r12v9 androidx.paging.LoadStates), (r12v34 androidx.paging.LoadStates) binds: [B:50:0x0204, B:92:0x0302] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:96:0x0310  */
    /* JADX WARN: Code duplicated, block: B:98:0x0314  */
    /* JADX WARN: Code restructure failed: missing block: B:127:0x03e8, code lost:
    
        if (r12.lock(null, r0) == r1) goto L171;
     */
    /* JADX WARN: Code restructure failed: missing block: B:83:0x02dc, code lost:
    
        if (r12.lock(null, r0) == r1) goto L171;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v0, types: [kotlin.Unit] */
    /* JADX WARN: Type inference failed for: r12v1, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v102 */
    /* JADX WARN: Type inference failed for: r12v103 */
    /* JADX WARN: Type inference failed for: r12v105 */
    /* JADX WARN: Type inference failed for: r12v106 */
    /* JADX WARN: Type inference failed for: r12v18, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v2, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v3, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v45, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v76, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r12v98 */
    /* JADX WARN: Type inference failed for: r12v99 */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object emit(kotlin.Unit r12, kotlin.coroutines.Continuation<? super kotlin.Unit> r13) {
        /*
            Method dump skipped, instruction units count: 1350
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.paging.PageFetcherSnapshot$pageEventFlow$1$4$invokeSuspend$$inlined$collect$1.emit(java.lang.Object, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
