package com.gunes.tv;

import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.internal.ws.WebSocketProtocol;

/* JADX INFO: compiled from: MediaHubClient.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MediaHubClient$fetchV1Channels$2$groupJobs$1$1", f = "MediaHubClient.kt", i = {}, l = {WebSocketProtocol.PAYLOAD_SHORT}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class MediaHubClient$fetchV1Channels$2$groupJobs$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
    final /* synthetic */ String $catalogApiUrl;
    final /* synthetic */ Map<String, String> $extraHeaders;
    final /* synthetic */ String $groupName;
    final /* synthetic */ String $signature;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MediaHubClient$fetchV1Channels$2$groupJobs$1$1(String str, String str2, String str3, Map<String, String> map, Continuation<? super MediaHubClient$fetchV1Channels$2$groupJobs$1$1> continuation) {
        super(2, continuation);
        this.$catalogApiUrl = str;
        this.$groupName = str2;
        this.$signature = str3;
        this.$extraHeaders = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MediaHubClient$fetchV1Channels$2$groupJobs$1$1(this.$catalogApiUrl, this.$groupName, this.$signature, this.$extraHeaders, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
        return ((MediaHubClient$fetchV1Channels$2$groupJobs$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i != 0) {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            return obj;
        }
        ResultKt.throwOnFailure(obj);
        this.label = 1;
        Object objFetchV1ChannelsForGroup = MediaHubClient.INSTANCE.fetchV1ChannelsForGroup(this.$catalogApiUrl, this.$groupName, this.$signature, this.$extraHeaders, this);
        return objFetchV1ChannelsForGroup == coroutine_suspended ? coroutine_suspended : objFetchV1ChannelsForGroup;
    }
}
