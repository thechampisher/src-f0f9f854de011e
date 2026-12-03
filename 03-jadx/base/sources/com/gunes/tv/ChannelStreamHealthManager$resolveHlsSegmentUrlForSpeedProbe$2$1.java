package com.gunes.tv;

import java.io.IOException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.text.Charsets;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "resp", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1 extends SuspendLambda implements Function2<Response, Continuation<? super String>, Object> {
    final /* synthetic */ ChannelStreamHealthManager $this_runCatching;
    /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1(ChannelStreamHealthManager channelStreamHealthManager, Continuation<? super ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1> continuation) {
        super(2, continuation);
        this.$this_runCatching = channelStreamHealthManager;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1 channelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1 = new ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1(this.$this_runCatching, continuation);
        channelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1.L$0 = obj;
        return channelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Response response, Continuation<? super String> continuation) {
        return ((ChannelStreamHealthManager$resolveHlsSegmentUrlForSpeedProbe$2$1) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IOException {
        Response response = (Response) this.L$0;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (!response.getIsSuccessful()) {
            return null;
        }
        ChannelStreamHealthManager channelStreamHealthManager = this.$this_runCatching;
        ResponseBody responseBodyBody = response.body();
        byte[] boundedBytes = channelStreamHealthManager.readBoundedBytes(responseBodyBody != null ? responseBodyBody.byteStream() : null, 32768);
        if (boundedBytes.length == 0) {
            return null;
        }
        return this.$this_runCatching.extractLastMediaSegmentUrl(new String(boundedBytes, Charsets.UTF_8), response.request().url().getUrl());
    }
}
