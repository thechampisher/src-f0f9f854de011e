package com.gunes.tv;

import android.util.Log;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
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
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivityMacVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$5$seriesJob$1", f = "MainActivityMacVod.kt", i = {}, l = {82}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class MainActivityMacVodKt$fetchMacVod$5$seriesJob$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
    final /* synthetic */ Map<String, String> $authedHeaders;
    final /* synthetic */ VodDao $dao;
    final /* synthetic */ ConcurrentHashMap.KeySetView<String, Boolean> $existingIds;
    final /* synthetic */ String $portal;
    final /* synthetic */ Ref.ObjectRef<Map<String, String>> $seriesGenreMap;
    final /* synthetic */ VodSource $source;
    final /* synthetic */ MainActivity $this_fetchMacVod;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityMacVodKt$fetchMacVod$5$seriesJob$1(MainActivity mainActivity, String str, Ref.ObjectRef<Map<String, String>> objectRef, VodSource vodSource, Map<String, String> map, VodDao vodDao, ConcurrentHashMap.KeySetView<String, Boolean> keySetView, Continuation<? super MainActivityMacVodKt$fetchMacVod$5$seriesJob$1> continuation) {
        super(2, continuation);
        this.$this_fetchMacVod = mainActivity;
        this.$portal = str;
        this.$seriesGenreMap = objectRef;
        this.$source = vodSource;
        this.$authedHeaders = map;
        this.$dao = vodDao;
        this.$existingIds = keySetView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityMacVodKt$fetchMacVod$5$seriesJob$1(this.$this_fetchMacVod, this.$portal, this.$seriesGenreMap, this.$source, this.$authedHeaders, this.$dao, this.$existingIds, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
        return ((MainActivityMacVodKt$fetchMacVod$5$seriesJob$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean zBooleanValue;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                MainActivity mainActivity = this.$this_fetchMacVod;
                String str = this.$portal;
                Map<String, String> map = this.$seriesGenreMap.element;
                VodSource vodSource = this.$source;
                Map<String, String> map2 = this.$authedHeaders;
                VodDao vodDao = this.$dao;
                ConcurrentHashMap.KeySetView<String, Boolean> keySetView = this.$existingIds;
                Intrinsics.checkNotNull(keySetView);
                this.label = 1;
                obj = MainActivityMacVodKt.streamParseMacVodItems(mainActivity, str, "series", "series", map, vodSource, map2, vodDao, keySetView, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            zBooleanValue = ((Boolean) obj).booleanValue();
        } catch (Exception e) {
            Log.e("MAC_VOD", "Dizi çekme hatası: " + e.getMessage(), e);
            zBooleanValue = false;
        }
        return Boxing.boxBoolean(zBooleanValue);
    }
}
