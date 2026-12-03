package com.gunes.tv;

import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: compiled from: HlsVideoDownloader.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1", f = "HlsVideoDownloader.kt", i = {0, 0}, l = {746}, m = "invokeSuspend", n = {"$this$async", FirebaseAnalytics.Param.INDEX}, s = {"L$0", "I$0"}, v = 1)
final class HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ ConcurrentHashMap<Integer, byte[]> $bufferMap;
    final /* synthetic */ AtomicLong $bytesCounter;
    final /* synthetic */ HlsVideoDownloader.HlsEncryption $encryptionInfo;
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ AtomicInteger $nextFetchIndex;
    final /* synthetic */ AtomicInteger $nextWriteIndex;
    final /* synthetic */ List<HlsVideoDownloader.HlsSegment> $segments;
    final /* synthetic */ String $title;
    final /* synthetic */ int $total;
    int I$0;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1(String str, AtomicInteger atomicInteger, int i, AtomicInteger atomicInteger2, List<HlsVideoDownloader.HlsSegment> list, Map<String, String> map, HlsVideoDownloader.HlsEncryption hlsEncryption, AtomicLong atomicLong, ConcurrentHashMap<Integer, byte[]> concurrentHashMap, Continuation<? super HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1> continuation) {
        super(2, continuation);
        this.$title = str;
        this.$nextFetchIndex = atomicInteger;
        this.$total = i;
        this.$nextWriteIndex = atomicInteger2;
        this.$segments = list;
        this.$headers = map;
        this.$encryptionInfo = hlsEncryption;
        this.$bytesCounter = atomicLong;
        this.$bufferMap = concurrentHashMap;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1 hlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1 = new HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1(this.$title, this.$nextFetchIndex, this.$total, this.$nextWriteIndex, this.$segments, this.$headers, this.$encryptionInfo, this.$bytesCounter, this.$bufferMap, continuation);
        hlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1.L$0 = obj;
        return hlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:15:0x0044 -> B:16:0x0045). Please report as a decompilation issue!!! */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        int andIncrement;
        int i;
        byte[] bArrTryDecryptMediaSegment;
        CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i2 = this.label;
        if (i2 == 0) {
            ResultKt.throwOnFailure(obj);
            if (CoroutineScopeKt.isActive(coroutineScope) || Intrinsics.areEqual(HlsVideoDownloader.cancellationFlags.get(this.$title), Boxing.boxBoolean(true)) || (andIncrement = this.$nextFetchIndex.getAndIncrement()) >= this.$total) {
                return Unit.INSTANCE;
            }
            i = andIncrement;
        } else {
            if (i2 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i = this.I$0;
            ResultKt.throwOnFailure(obj);
        }
        while (i - this.$nextWriteIndex.get() >= 24) {
            if (Intrinsics.areEqual(HlsVideoDownloader.cancellationFlags.get(this.$title), Boxing.boxBoolean(true)) || !CoroutineScopeKt.isActive(coroutineScope)) {
                return Unit.INSTANCE;
            }
            this.L$0 = coroutineScope;
            this.I$0 = i;
            this.label = 1;
            if (DelayKt.delay(15L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        HlsVideoDownloader.HlsSegment hlsSegment = this.$segments.get(i);
        byte[] bArrFetchBytes$default = HlsVideoDownloader.fetchBytes$default(HlsVideoDownloader.INSTANCE, hlsSegment.getUrl(), this.$headers, 0, 4, null);
        if (this.$encryptionInfo != null) {
            if (!(bArrFetchBytes$default.length == 0)) {
                bArrFetchBytes$default = HlsVideoDownloader.INSTANCE.decryptSegment(bArrFetchBytes$default, this.$encryptionInfo, hlsSegment.getSequenceNumber());
            }
        }
        if (!(bArrFetchBytes$default.length == 0) && (bArrTryDecryptMediaSegment = ObfuscatedPngHlsDecryptor.INSTANCE.tryDecryptMediaSegment(bArrFetchBytes$default)) != null) {
            bArrFetchBytes$default = bArrTryDecryptMediaSegment;
        }
        this.$bytesCounter.addAndGet(bArrFetchBytes$default.length);
        this.$bufferMap.put(Boxing.boxInt(i), bArrFetchBytes$default);
        if (CoroutineScopeKt.isActive(coroutineScope)) {
        }
        return Unit.INSTANCE;
    }
}
