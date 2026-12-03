package androidx.media3.effect;

import androidx.media3.common.util.Consumer;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.MoreExecutors;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutorService;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ClosedSendChannelException;
import kotlinx.coroutines.channels.SendChannel;
import kotlinx.coroutines.guava.ListenableFutureKt;

/* JADX INFO: compiled from: PacketConsumerCaller.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0001\n\u0002\b\u0004\b\u0007\u0018\u0000 \u001b*\u0004\b\u0000\u0010\u00012\u00020\u0002:\u0001\u001bB-\b\u0002\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\b¢\u0006\u0004\b\n\u0010\u000bJ\u0006\u0010\u0011\u001a\u00020\u0012J\u0014\u0010\u0013\u001a\u00020\u00142\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00028\u00000\u000eJ\u001e\u0010\u0016\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00180\u00172\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00028\u00000\u000eH\u0007J\u0010\u0010\u0019\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00180\u0017H\u0007J\u0006\u0010\u001a\u001a\u00020\u0012R\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\f\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00028\u00000\u000e0\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Landroidx/media3/effect/PacketConsumerCaller;", "T", "", "packetConsumer", "Landroidx/media3/effect/PacketConsumer;", "scope", "Lkotlinx/coroutines/CoroutineScope;", "errorConsumer", "Landroidx/media3/common/util/Consumer;", "Ljava/lang/Exception;", "<init>", "(Landroidx/media3/effect/PacketConsumer;Lkotlinx/coroutines/CoroutineScope;Landroidx/media3/common/util/Consumer;)V", "packetChannel", "Lkotlinx/coroutines/channels/Channel;", "Landroidx/media3/effect/PacketConsumer$Packet;", "consumerJob", "Lkotlinx/coroutines/Job;", "run", "", "tryQueuePacket", "", "packet", "queuePacket", "Lcom/google/common/util/concurrent/ListenableFuture;", "", "queueEndOfStream", "release", "Companion", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PacketConsumerCaller<T> {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private Job consumerJob;
    private final Consumer<Exception> errorConsumer;
    private final Channel<PacketConsumer.Packet<T>> packetChannel;
    private final PacketConsumer<T> packetConsumer;
    private final CoroutineScope scope;

    public /* synthetic */ PacketConsumerCaller(PacketConsumer packetConsumer, CoroutineScope coroutineScope, Consumer consumer, DefaultConstructorMarker defaultConstructorMarker) {
        this(packetConsumer, coroutineScope, consumer);
    }

    @JvmStatic
    public static final <T> PacketConsumerCaller<T> create(PacketConsumer<T> packetConsumer, ExecutorService executorService, Consumer<Exception> consumer) {
        return INSTANCE.create(packetConsumer, executorService, consumer);
    }

    private PacketConsumerCaller(PacketConsumer<T> packetConsumer, CoroutineScope coroutineScope, Consumer<Exception> consumer) {
        this.packetConsumer = packetConsumer;
        this.scope = coroutineScope;
        this.errorConsumer = consumer;
        this.packetChannel = ChannelKt.Channel$default(0, null, null, 6, null);
    }

    public final void run() {
        if (this.consumerJob != null) {
            return;
        }
        this.consumerJob = BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C04751(this, null), 3, null);
    }

    /* JADX INFO: renamed from: androidx.media3.effect.PacketConsumerCaller$run$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PacketConsumerCaller.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.PacketConsumerCaller$run$1", f = "PacketConsumerCaller.kt", i = {1}, l = {64, 66}, m = "invokeSuspend", n = {"packet"}, s = {"L$1"})
    static final class C04751 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ PacketConsumerCaller<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04751(PacketConsumerCaller<T> packetConsumerCaller, Continuation<? super C04751> continuation) {
            super(2, continuation);
            this.this$0 = packetConsumerCaller;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C04751(this.this$0, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C04751) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:18:0x004a  */
        /* JADX WARN: Code duplicated, block: B:21:0x0055  */
        /* JADX WARN: Code duplicated, block: B:27:0x0080  */
        /* JADX WARN: Code restructure failed: missing block: B:23:0x0072, code lost:
        
            if (((androidx.media3.effect.PacketConsumerCaller) r8.this$0).packetConsumer.queuePacket(r9, r8) == r0) goto L24;
         */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:23:0x0072 -> B:26:0x007e). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:25:0x0075 -> B:26:0x007e). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                r8 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r8.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L2c
                if (r1 == r3) goto L24
                if (r1 != r2) goto L1c
                java.lang.Object r1 = r8.L$1
                androidx.media3.effect.PacketConsumer$Packet r1 = (androidx.media3.effect.PacketConsumer.Packet) r1
                java.lang.Object r1 = r8.L$0
                kotlinx.coroutines.channels.ChannelIterator r1 = (kotlinx.coroutines.channels.ChannelIterator) r1
                kotlin.ResultKt.throwOnFailure(r9)     // Catch: java.lang.Exception -> L1a
                goto L7e
            L1a:
                r9 = move-exception
                goto L75
            L1c:
                java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r9.<init>(r0)
                throw r9
            L24:
                java.lang.Object r1 = r8.L$0
                kotlinx.coroutines.channels.ChannelIterator r1 = (kotlinx.coroutines.channels.ChannelIterator) r1
                kotlin.ResultKt.throwOnFailure(r9)
                goto L4d
            L2c:
                kotlin.ResultKt.throwOnFailure(r9)
                androidx.media3.effect.PacketConsumerCaller<T> r9 = r8.this$0
                kotlinx.coroutines.channels.Channel r9 = androidx.media3.effect.PacketConsumerCaller.access$getPacketChannel$p(r9)
                kotlinx.coroutines.channels.ChannelIterator r9 = r9.iterator()
            L39:
                r1 = r8
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r8.L$0 = r9
                r4 = 0
                r8.L$1 = r4
                r8.label = r3
                java.lang.Object r1 = r9.hasNext(r1)
                if (r1 != r0) goto L4a
                goto L74
            L4a:
                r7 = r1
                r1 = r9
                r9 = r7
            L4d:
                java.lang.Boolean r9 = (java.lang.Boolean) r9
                boolean r9 = r9.booleanValue()
                if (r9 == 0) goto L80
                java.lang.Object r9 = r1.next()
                androidx.media3.effect.PacketConsumer$Packet r9 = (androidx.media3.effect.PacketConsumer.Packet) r9
                androidx.media3.effect.PacketConsumerCaller<T> r4 = r8.this$0     // Catch: java.lang.Exception -> L1a
                androidx.media3.effect.PacketConsumer r4 = androidx.media3.effect.PacketConsumerCaller.access$getPacketConsumer$p(r4)     // Catch: java.lang.Exception -> L1a
                r5 = r8
                kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5     // Catch: java.lang.Exception -> L1a
                r8.L$0 = r1     // Catch: java.lang.Exception -> L1a
                java.lang.Object r6 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r9)     // Catch: java.lang.Exception -> L1a
                r8.L$1 = r6     // Catch: java.lang.Exception -> L1a
                r8.label = r2     // Catch: java.lang.Exception -> L1a
                java.lang.Object r9 = r4.queuePacket(r9, r5)     // Catch: java.lang.Exception -> L1a
                if (r9 != r0) goto L7e
            L74:
                return r0
            L75:
                androidx.media3.effect.PacketConsumerCaller<T> r4 = r8.this$0
                androidx.media3.common.util.Consumer r4 = androidx.media3.effect.PacketConsumerCaller.access$getErrorConsumer$p(r4)
                r4.accept(r9)
            L7e:
                r9 = r1
                goto L39
            L80:
                kotlin.Unit r9 = kotlin.Unit.INSTANCE
                return r9
            */
            throw new UnsupportedOperationException("Method not decompiled: androidx.media3.effect.PacketConsumerCaller.C04751.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public final boolean tryQueuePacket(PacketConsumer.Packet<? extends T> packet) throws Throwable {
        Intrinsics.checkNotNullParameter(packet, "packet");
        Object obj = this.packetChannel.mo10130trySendJP2dKIU(packet);
        if (!(obj instanceof ChannelResult.Closed)) {
            return ChannelResult.m12986isSuccessimpl(obj);
        }
        Throwable thM12980exceptionOrNullimpl = ChannelResult.m12980exceptionOrNullimpl(obj);
        if (thM12980exceptionOrNullimpl == null) {
            throw new ClosedSendChannelException("Channel is closed");
        }
        throw thM12980exceptionOrNullimpl;
    }

    public final ListenableFuture queuePacket(PacketConsumer.Packet<? extends T> packet) {
        Intrinsics.checkNotNullParameter(packet, "packet");
        ListenableFuture listenableFutureFuture$default = ListenableFutureKt.future$default(this.scope, null, null, new PacketConsumerCaller$queuePacket$future$1(this, packet, null), 3, null);
        Futures.addCallback(listenableFutureFuture$default, new FutureCallback(this) { // from class: androidx.media3.effect.PacketConsumerCaller.queuePacket.1
            final /* synthetic */ PacketConsumerCaller<T> this$0;

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onSuccess(Void result) {
            }

            {
                this.this$0 = this;
            }

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onFailure(Throwable t) {
                Intrinsics.checkNotNullParameter(t, "t");
                ((PacketConsumerCaller) this.this$0).errorConsumer.accept(new Exception(t));
            }
        }, MoreExecutors.directExecutor());
        return listenableFutureFuture$default;
    }

    public final ListenableFuture queueEndOfStream() {
        ListenableFuture listenableFutureFuture$default = ListenableFutureKt.future$default(this.scope, null, null, new PacketConsumerCaller$queueEndOfStream$future$1(this, null), 3, null);
        Futures.addCallback(listenableFutureFuture$default, new FutureCallback(this) { // from class: androidx.media3.effect.PacketConsumerCaller.queueEndOfStream.1
            final /* synthetic */ PacketConsumerCaller<T> this$0;

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onSuccess(Void result) {
            }

            {
                this.this$0 = this;
            }

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onFailure(Throwable t) {
                Intrinsics.checkNotNullParameter(t, "t");
                ((PacketConsumerCaller) this.this$0).errorConsumer.accept(new Exception(t));
            }
        }, MoreExecutors.directExecutor());
        return listenableFutureFuture$default;
    }

    public final void release() {
        SendChannel.DefaultImpls.close$default(this.packetChannel, null, 1, null);
        Job job = this.consumerJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.consumerJob = null;
        CoroutineScopeKt.cancel$default(this.scope, null, 1, null);
    }

    /* JADX INFO: compiled from: PacketConsumerCaller.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J8\u0010\u0004\u001a\b\u0012\u0004\u0012\u0002H\u00060\u0005\"\u0004\b\u0001\u0010\u00062\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u0002H\u00060\b2\u0006\u0010\t\u001a\u00020\n2\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\fH\u0007¨\u0006\u000e"}, d2 = {"Landroidx/media3/effect/PacketConsumerCaller$Companion;", "", "<init>", "()V", "create", "Landroidx/media3/effect/PacketConsumerCaller;", "T", "packetConsumer", "Landroidx/media3/effect/PacketConsumer;", "executorService", "Ljava/util/concurrent/ExecutorService;", "errorConsumer", "Landroidx/media3/common/util/Consumer;", "Ljava/lang/Exception;", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final <T> PacketConsumerCaller<T> create(PacketConsumer<T> packetConsumer, ExecutorService executorService, Consumer<Exception> errorConsumer) {
            Intrinsics.checkNotNullParameter(packetConsumer, "packetConsumer");
            Intrinsics.checkNotNullParameter(executorService, "executorService");
            Intrinsics.checkNotNullParameter(errorConsumer, "errorConsumer");
            return new PacketConsumerCaller<>(packetConsumer, CoroutineScopeKt.CoroutineScope(ExecutorsKt.from(executorService)), errorConsumer, null);
        }
    }
}
