package com.gunes.tv;

import androidx.media3.common.MimeTypes;
import java.io.IOException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "segResp", "Lokhttp3/Response;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1 extends SuspendLambda implements Function2<Response, Continuation<? super Unit>, Object> {
    final /* synthetic */ long $remaining;
    final /* synthetic */ String $segUrl;
    /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1(long j, String str, Continuation<? super ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1> continuation) {
        super(2, continuation);
        this.$remaining = j;
        this.$segUrl = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1 channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1 = new ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1(this.$remaining, this.$segUrl, continuation);
        channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1.L$0 = obj;
        return channelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(Response response, Continuation<? super Unit> continuation) {
        return ((ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1) create(response, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IOException {
        Response response = (Response) this.L$0;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        if (response.getIsSuccessful()) {
            ResponseBody responseBodyBody = response.body();
            if ((responseBodyBody != null ? responseBodyBody.getContentLength() : -1L) <= 14680064) {
                ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                ResponseBody responseBodyBody2 = response.body();
                byte[] boundedBytesWithTimeBudget = channelStreamHealthManager.readBoundedBytesWithTimeBudget(responseBodyBody2 != null ? responseBodyBody2.byteStream() : null, SharedPlaybackSegmentCache.MAX_SINGLE_ENTRY_BYTES, RangesKt.coerceAtLeast(this.$remaining, 250L));
                if (boundedBytesWithTimeBudget != null) {
                    if (!(boundedBytesWithTimeBudget.length == 0)) {
                        SharedPlaybackSegmentCache sharedPlaybackSegmentCache = SharedPlaybackSegmentCache.INSTANCE;
                        String str = this.$segUrl;
                        String strHeader$default = Response.header$default(response, "Content-Type", null, 2, null);
                        if (strHeader$default == null) {
                            strHeader$default = MimeTypes.VIDEO_MP2T;
                        }
                        sharedPlaybackSegmentCache.putSegment(str, boundedBytesWithTimeBudget, strHeader$default);
                    }
                }
            }
        }
        return Unit.INSTANCE;
    }
}
