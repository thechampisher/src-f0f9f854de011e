package com.gunes.tv;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 1, 1, 1}, l = {134, 134}, m = "invokeSuspend", n = {"$this$coroutineScope", "movieDeferred", "seriesDeferred", "$this$coroutineScope", "movieDeferred", "seriesDeferred"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"}, v = 1)
final class MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
    final /* synthetic */ Map<String, String> $categoryNameMap;
    final /* synthetic */ VodDao $dao;
    final /* synthetic */ ConcurrentHashMap.KeySetView<String, Boolean> $seenStreamIds;
    final /* synthetic */ String $seriesUrl;
    final /* synthetic */ VodSource $source;
    final /* synthetic */ String $vodUrl;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1(String str, VodSource vodSource, Map<String, String> map, VodDao vodDao, ConcurrentHashMap.KeySetView<String, Boolean> keySetView, String str2, Continuation<? super MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1> continuation) {
        super(2, continuation);
        this.$vodUrl = str;
        this.$source = vodSource;
        this.$categoryNameMap = map;
        this.$dao = vodDao;
        this.$seenStreamIds = keySetView;
        this.$seriesUrl = str2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1 mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1 = new MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1(this.$vodUrl, this.$source, this.$categoryNameMap, this.$dao, this.$seenStreamIds, this.$seriesUrl, continuation);
        mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1.L$0 = obj;
        return mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
        return ((MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x00bd, code lost:
    
        if (r2 == r1) goto L17;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r19) {
        /*
            Method dump skipped, instruction units count: 207
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
