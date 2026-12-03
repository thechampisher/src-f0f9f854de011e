package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ String $label;
    final /* synthetic */ long $speed;
    int label;
    final /* synthetic */ WifiTransferManager this$0;
    final /* synthetic */ WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1 this$1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1(WifiTransferManager wifiTransferManager, String str, WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1 wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1, long j, Continuation<? super WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1> continuation) {
        super(2, continuation);
        this.this$0 = wifiTransferManager;
        this.$label = str;
        this.this$1 = wifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1;
        this.$speed = j;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1(this.this$0, this.$label, this.this$1, this.$speed, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((WifiTransferManager$sendRemoteFileWithCode$1$countingBody$1$writeTo$countingSink$1$write$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        WifiTransferListener listener = this.this$0.getListener();
        if (listener != null) {
            listener.onTransferProgress(new TransferProgress(this.$label, this.this$1.getBytesWritten(), this.this$1.getTotal(), this.$speed));
        }
        return Unit.INSTANCE;
    }
}
