package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2", f = "WifiTransferManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Ref.LongRef $bytesRead;
    final /* synthetic */ String $fileNameToSend;
    final /* synthetic */ long $speed;
    final /* synthetic */ long $totalLength;
    int label;
    final /* synthetic */ WifiTransferManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2(WifiTransferManager wifiTransferManager, String str, Ref.LongRef longRef, long j, long j2, Continuation<? super WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2> continuation) {
        super(2, continuation);
        this.this$0 = wifiTransferManager;
        this.$fileNameToSend = str;
        this.$bytesRead = longRef;
        this.$totalLength = j;
        this.$speed = j2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2(this.this$0, this.$fileNameToSend, this.$bytesRead, this.$totalLength, this.$speed, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((WifiTransferManager$sendFileToDevice$1$requestBody$1$writeTo$1$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
            String str = this.$fileNameToSend;
            Intrinsics.checkNotNull(str);
            listener.onTransferProgress(new TransferProgress(str, this.$bytesRead.element, this.$totalLength, this.$speed));
        }
        return Unit.INSTANCE;
    }
}
