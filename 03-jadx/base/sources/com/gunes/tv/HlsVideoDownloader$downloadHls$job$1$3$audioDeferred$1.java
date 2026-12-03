package com.gunes.tv;

import java.io.File;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: HlsVideoDownloader.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1", f = "HlsVideoDownloader.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {420}, m = "invokeSuspend", n = {"$this$async", "results", "audioTrack", "audioFile", "fos", "bufferedAudioOut", "idx", "$i$a$-use-HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$1", "$i$a$-use-HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1$1$1"}, s = {"L$0", "L$1", "L$3", "L$4", "L$6", "L$8", "I$1", "I$2", "I$3"}, v = 1)
final class HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<HlsVideoDownloader.DownloadedAudioTrackResult>>, Object> {
    final /* synthetic */ List<HlsVideoDownloader.AudioTrackOption> $audioTracksToDownload;
    final /* synthetic */ AtomicInteger $completedAudioTracks;
    final /* synthetic */ AtomicInteger $currentAudioSegs;
    final /* synthetic */ AtomicInteger $currentAudioTotalSegs;
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ File $offlineDir;
    final /* synthetic */ Function0<Unit> $reportCombinedProgress;
    final /* synthetic */ String $title;
    final /* synthetic */ AtomicLong $totalDownloadedBytes;
    int I$0;
    int I$1;
    int I$2;
    int I$3;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1(List<HlsVideoDownloader.AudioTrackOption> list, String str, File file, AtomicInteger atomicInteger, AtomicInteger atomicInteger2, AtomicInteger atomicInteger3, Function0<Unit> function0, Map<String, String> map, AtomicLong atomicLong, Continuation<? super HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1> continuation) {
        super(2, continuation);
        this.$audioTracksToDownload = list;
        this.$title = str;
        this.$offlineDir = file;
        this.$currentAudioSegs = atomicInteger;
        this.$currentAudioTotalSegs = atomicInteger2;
        this.$completedAudioTracks = atomicInteger3;
        this.$reportCombinedProgress = function0;
        this.$headers = map;
        this.$totalDownloadedBytes = atomicLong;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1 hlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1 = new HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1(this.$audioTracksToDownload, this.$title, this.$offlineDir, this.$currentAudioSegs, this.$currentAudioTotalSegs, this.$completedAudioTracks, this.$reportCombinedProgress, this.$headers, this.$totalDownloadedBytes, continuation);
        hlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1.L$0 = obj;
        return hlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<HlsVideoDownloader.DownloadedAudioTrackResult>> continuation) {
        return ((HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0069  */
    /* JADX WARN: Code duplicated, block: B:17:0x0085  */
    /* JADX WARN: Code duplicated, block: B:22:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:29:0x0178 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x0179  */
    /* JADX WARN: Code duplicated, block: B:33:0x0189 A[Catch: all -> 0x003f, TryCatch #7 {all -> 0x003f, blocks: (B:6:0x0035, B:31:0x0181, B:33:0x0189, B:35:0x0193, B:37:0x019f, B:38:0x01a7), top: B:76:0x0035 }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r12v0 */
    /* JADX WARN: Type inference failed for: r12v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r12v6 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x0179 -> B:31:0x0181). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final java.lang.Object invokeSuspend(java.lang.Object r25) {
        /*
            Method dump skipped, instruction units count: 483
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.HlsVideoDownloader$downloadHls$job$1$3$audioDeferred$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0$0$0(AtomicInteger atomicInteger, AtomicInteger atomicInteger2, Function0 function0, int i, int i2) {
        atomicInteger.set(i2);
        atomicInteger2.set(i);
        function0.invoke();
        return Unit.INSTANCE;
    }
}
