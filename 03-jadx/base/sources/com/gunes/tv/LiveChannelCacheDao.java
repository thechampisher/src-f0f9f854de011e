package com.gunes.tv;

import androidx.media3.extractor.metadata.dvbsi.AppInfoTableDecoder;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: compiled from: LiveChannelCacheStore.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0010\t\n\u0002\b\u0004\ba\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J\u001c\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b2\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J\"\u0010\n\u001a\b\u0012\u0004\u0012\u00020\t0\b2\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00050\bH§@¢\u0006\u0002\u0010\fJ\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0003H§@¢\u0006\u0002\u0010\u0010J\u001c\u0010\u0011\u001a\u00020\u000e2\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\t0\bH§@¢\u0006\u0002\u0010\fJ\u0016\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J\u0016\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H§@¢\u0006\u0002\u0010\u0006J6\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u00052\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\t0\bH\u0097@¢\u0006\u0002\u0010\u0019J\u0016\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H\u0097@¢\u0006\u0002\u0010\u0006¨\u0006\u001bÀ\u0006\u0003"}, d2 = {"Lcom/gunes/tv/LiveChannelCacheDao;", "", "getMeta", "Lcom/gunes/tv/LiveChannelCacheMetaEntity;", "providerId", "", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getItems", "", "Lcom/gunes/tv/LiveChannelCacheItemEntity;", "getItemsForProviders", "providerIds", "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "upsertMeta", "", "meta", "(Lcom/gunes/tv/LiveChannelCacheMetaEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "insertItems", FirebaseAnalytics.Param.ITEMS, "deleteItems", "deleteMeta", "replaceCache", "updatedAt", "", "headersJson", "(Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "deleteCache", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface LiveChannelCacheDao {

    /* JADX INFO: renamed from: com.gunes.tv.LiveChannelCacheDao$deleteCache$1, reason: invalid class name */
    /* JADX INFO: compiled from: LiveChannelCacheStore.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveChannelCacheDao", f = "LiveChannelCacheStore.kt", i = {0, 0, 1, 1}, l = {128, 129}, m = "deleteCache$suspendImpl", n = {"$this", "providerId", "$this", "providerId"}, s = {"L$0", "L$1", "L$0", "L$1"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LiveChannelCacheDao.deleteCache$suspendImpl(LiveChannelCacheDao.this, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.LiveChannelCacheDao$replaceCache$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: LiveChannelCacheStore.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.LiveChannelCacheDao", f = "LiveChannelCacheStore.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3}, l = {111, 113, AppInfoTableDecoder.APPLICATION_INFORMATION_TABLE_ID, 123}, m = "replaceCache$suspendImpl", n = {"$this", "providerId", "headersJson", FirebaseAnalytics.Param.ITEMS, "updatedAt", "$this", "providerId", "headersJson", FirebaseAnalytics.Param.ITEMS, "updatedAt", "$this", "providerId", "headersJson", FirebaseAnalytics.Param.ITEMS, "updatedAt", "$this", "providerId", "headersJson", FirebaseAnalytics.Param.ITEMS, "updatedAt"}, s = {"L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0", "L$0", "L$1", "L$2", "L$3", "J$0"}, v = 1)
    static final class C05881 extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C05881(Continuation<? super C05881> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return LiveChannelCacheDao.replaceCache$suspendImpl(LiveChannelCacheDao.this, null, 0L, null, null, this);
        }
    }

    default Object deleteCache(String str, Continuation<? super Unit> continuation) {
        return deleteCache$suspendImpl(this, str, continuation);
    }

    Object deleteItems(String str, Continuation<? super Unit> continuation);

    Object deleteMeta(String str, Continuation<? super Unit> continuation);

    Object getItems(String str, Continuation<? super List<LiveChannelCacheItemEntity>> continuation);

    Object getItemsForProviders(List<String> list, Continuation<? super List<LiveChannelCacheItemEntity>> continuation);

    Object getMeta(String str, Continuation<? super LiveChannelCacheMetaEntity> continuation);

    Object insertItems(List<LiveChannelCacheItemEntity> list, Continuation<? super Unit> continuation);

    default Object replaceCache(String str, long j, String str2, List<LiveChannelCacheItemEntity> list, Continuation<? super Unit> continuation) {
        return replaceCache$suspendImpl(this, str, j, str2, list, continuation);
    }

    Object upsertMeta(LiveChannelCacheMetaEntity liveChannelCacheMetaEntity, Continuation<? super Unit> continuation);

    /* JADX INFO: compiled from: LiveChannelCacheStore.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final class DefaultImpls {
        @Deprecated
        public static Object replaceCache(LiveChannelCacheDao liveChannelCacheDao, String str, long j, String str2, List<LiveChannelCacheItemEntity> list, Continuation<? super Unit> continuation) {
            return LiveChannelCacheDao.super.replaceCache(str, j, str2, list, continuation);
        }

        @Deprecated
        public static Object deleteCache(LiveChannelCacheDao liveChannelCacheDao, String str, Continuation<? super Unit> continuation) {
            return LiveChannelCacheDao.super.deleteCache(str, continuation);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00d1, code lost:
    
        if (r9.deleteMeta(r10, r0) == r1) goto L36;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x011e, code lost:
    
        if (r14.insertItems(r11, r0) == r1) goto L36;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static /* synthetic */ java.lang.Object replaceCache$suspendImpl(com.gunes.tv.LiveChannelCacheDao r9, java.lang.String r10, long r11, java.lang.String r13, java.util.List<com.gunes.tv.LiveChannelCacheItemEntity> r14, kotlin.coroutines.Continuation<? super kotlin.Unit> r15) {
        /*
            Method dump skipped, instruction units count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.LiveChannelCacheDao.replaceCache$suspendImpl(com.gunes.tv.LiveChannelCacheDao, java.lang.String, long, java.lang.String, java.util.List, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x006c, code lost:
    
        if (r5.deleteMeta(r6, r0) == r1) goto L21;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static /* synthetic */ java.lang.Object deleteCache$suspendImpl(com.gunes.tv.LiveChannelCacheDao r5, java.lang.String r6, kotlin.coroutines.Continuation<? super kotlin.Unit> r7) {
        /*
            boolean r0 = r7 instanceof com.gunes.tv.LiveChannelCacheDao.AnonymousClass1
            if (r0 == 0) goto L14
            r0 = r7
            com.gunes.tv.LiveChannelCacheDao$deleteCache$1 r0 = (com.gunes.tv.LiveChannelCacheDao.AnonymousClass1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r7 = r0.label
            int r7 = r7 - r2
            r0.label = r7
            goto L19
        L14:
            com.gunes.tv.LiveChannelCacheDao$deleteCache$1 r0 = new com.gunes.tv.LiveChannelCacheDao$deleteCache$1
            r0.<init>(r7)
        L19:
            java.lang.Object r7 = r0.result
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 2
            r4 = 1
            if (r2 == 0) goto L4a
            if (r2 == r4) goto L3d
            if (r2 != r3) goto L35
            java.lang.Object r5 = r0.L$1
            java.lang.String r5 = (java.lang.String) r5
            java.lang.Object r5 = r0.L$0
            com.gunes.tv.LiveChannelCacheDao r5 = (com.gunes.tv.LiveChannelCacheDao) r5
            kotlin.ResultKt.throwOnFailure(r7)
            goto L6f
        L35:
            java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
            java.lang.String r6 = "call to 'resume' before 'invoke' with coroutine"
            r5.<init>(r6)
            throw r5
        L3d:
            java.lang.Object r5 = r0.L$1
            r6 = r5
            java.lang.String r6 = (java.lang.String) r6
            java.lang.Object r5 = r0.L$0
            com.gunes.tv.LiveChannelCacheDao r5 = (com.gunes.tv.LiveChannelCacheDao) r5
            kotlin.ResultKt.throwOnFailure(r7)
            goto L5a
        L4a:
            kotlin.ResultKt.throwOnFailure(r7)
            r0.L$0 = r5
            r0.L$1 = r6
            r0.label = r4
            java.lang.Object r7 = r5.deleteItems(r6, r0)
            if (r7 != r1) goto L5a
            goto L6e
        L5a:
            java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r5)
            r0.L$0 = r7
            java.lang.Object r7 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
            r0.L$1 = r7
            r0.label = r3
            java.lang.Object r5 = r5.deleteMeta(r6, r0)
            if (r5 != r1) goto L6f
        L6e:
            return r1
        L6f:
            kotlin.Unit r5 = kotlin.Unit.INSTANCE
            return r5
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.LiveChannelCacheDao.deleteCache$suspendImpl(com.gunes.tv.LiveChannelCacheDao, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
