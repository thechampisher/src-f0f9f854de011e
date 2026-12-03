package androidx.media3.effect;

import android.content.Context;
import android.hardware.HardwareBuffer;
import android.hardware.SyncFence;
import android.opengl.EGL14;
import android.opengl.EGL15;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSurface;
import android.opengl.EGLSync;
import android.opengl.GLES20;
import android.opengl.Matrix;
import android.os.Build;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.OverlaySettings;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.GlProgram;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Size;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.collect.ImmutableList;
import j$.time.Duration;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CompletableDeferred;
import kotlinx.coroutines.CompletableDeferredKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.TimeoutKt;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000ª\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0007\u0018\u0000 C2\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u0002\u0012\u0004\u0012\u00020\u00040\u0001:\u0002BCB-\b\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\u0004\b\f\u0010\rJ\u0012\u0010(\u001a\u00020)2\b\u0010*\u001a\u0004\u0018\u00010\u0004H\u0016J\u001a\u0010+\u001a\u00020)2\u0010\u0010,\u001a\f\u0012\b\u0012\u00060.j\u0002`/0-H\u0016J\"\u00100\u001a\u00020)2\u0012\u00101\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u000202H\u0096@¢\u0006\u0002\u00103J\u000e\u00104\u001a\u00020)H\u0096@¢\u0006\u0002\u00105J\b\u00106\u001a\u00020)H\u0002J$\u00107\u001a\u0002082\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00030\u00022\u0006\u0010:\u001a\u00020\u0003H\u0082@¢\u0006\u0002\u0010;J\u0016\u0010<\u001a\u00020\u00032\u0006\u0010=\u001a\u00020%H\u0082@¢\u0006\u0002\u0010>J\u0012\u0010?\u001a\u00020)2\b\u0010@\u001a\u0004\u0018\u00010AH\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \u0010*\u0004\u0018\u00010\u000f0\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010%X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006D"}, d2 = {"Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;", "Landroidx/media3/effect/RenderingPacketConsumer;", "Lcom/google/common/collect/ImmutableList;", "Landroidx/media3/effect/HardwareBufferFrame;", "Landroidx/media3/effect/HardwareBufferFrameQueue;", "context", "Landroid/content/Context;", "hardwareBufferJniWrapper", "Landroidx/media3/effect/HardwareBufferJniWrapper;", "overlaySettingsProvider", "Lkotlin/Function1;", "Landroidx/media3/common/OverlaySettings;", "<init>", "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V", "internalExecutor", "Ljava/util/concurrent/ExecutorService;", "kotlin.jvm.PlatformType", "internalDispatcher", "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;", "isReleased", "Ljava/util/concurrent/atomic/AtomicBoolean;", "glObjectsProvider", "Landroidx/media3/common/GlObjectsProvider;", "eglDisplay", "Landroid/opengl/EGLDisplay;", "eglContext", "Landroid/opengl/EGLContext;", "eglSurface", "Landroid/opengl/EGLSurface;", "compositorGlProgram", "Landroidx/media3/effect/DefaultCompositorGlProgram;", "externalCopyGlProgram", "Landroidx/media3/common/util/GlProgram;", "outputBufferQueue", "overlayMatrixProvider", "Landroidx/media3/effect/OverlayMatrixProvider;", "targetFormat", "Landroidx/media3/common/Format;", "presentationEffect", "Landroidx/media3/effect/Presentation;", "setRenderOutput", "", "output", "setErrorConsumer", "errorConsumer", "Landroidx/media3/common/util/Consumer;", "Ljava/lang/Exception;", "Lkotlin/Exception;", "queuePacket", "packet", "Landroidx/media3/effect/PacketConsumer$Packet;", "(Landroidx/media3/effect/PacketConsumer$Packet;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "release", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "maybeSetupGl", "processFrames", "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;", "inputFrames", "outputFrame", "(Lcom/google/common/collect/ImmutableList;Landroidx/media3/effect/HardwareBufferFrame;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "getOutputFrame", "format", "(Landroidx/media3/common/Format;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "waitAndClose", "fence", "Landroidx/media3/common/video/SyncFenceWrapper;", "ProcessedFrameResult", "Companion", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DefaultHardwareBufferEffectsPipeline implements RenderingPacketConsumer<ImmutableList<HardwareBufferFrame>, HardwareBufferFrameQueue> {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final Duration FENCE_TIMEOUT = Duration.ofMillis(500);
    private static final long TIMEOUT_MS = 10000;
    private DefaultCompositorGlProgram compositorGlProgram;
    private final Context context;
    private EGLContext eglContext;
    private EGLDisplay eglDisplay;
    private EGLSurface eglSurface;
    private GlProgram externalCopyGlProgram;
    private final GlObjectsProvider glObjectsProvider;
    private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
    private final ExecutorCoroutineDispatcher internalDispatcher;
    private final ExecutorService internalExecutor;
    private final AtomicBoolean isReleased;
    private HardwareBufferFrameQueue outputBufferQueue;
    private final OverlayMatrixProvider overlayMatrixProvider;
    private final Function1<HardwareBufferFrame, OverlaySettings> overlaySettingsProvider;
    private Presentation presentationEffect;
    private Format targetFormat;

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$getOutputFrame$1, reason: invalid class name */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {0, 0, 0, 0, 0, 0}, l = {473}, m = "getOutputFrame", n = {"format", "bufferFormat", "capacityAvailable", "outputFrame", "width", "height"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "I$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DefaultHardwareBufferEffectsPipeline.this.getOutputFrame(null, this);
        }
    }

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$queuePacket$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {0, 1, 1, 1}, l = {111, WebRequestError.ERROR_OFFLINE}, m = "queuePacket", n = {"packet", "packet", "outputFrame", "inputReleaseFences"}, s = {"L$0", "L$0", "L$1", "L$2"})
    static final class C04711 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C04711(Continuation<? super C04711> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DefaultHardwareBufferEffectsPipeline.this.queuePacket(null, this);
        }
    }

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$release$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {}, l = {ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA}, m = "release", n = {}, s = {})
    static final class C04721 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;

        C04721(Continuation<? super C04721> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DefaultHardwareBufferEffectsPipeline.this.release(this);
        }
    }

    public /* synthetic */ DefaultHardwareBufferEffectsPipeline(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1 function1, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, hardwareBufferJniWrapper, function1);
    }

    @JvmStatic
    public static final DefaultHardwareBufferEffectsPipeline create(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper) {
        return INSTANCE.create(context, hardwareBufferJniWrapper);
    }

    @JvmStatic
    public static final DefaultHardwareBufferEffectsPipeline create(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1<? super HardwareBufferFrame, ? extends OverlaySettings> function1) {
        return INSTANCE.create(context, hardwareBufferJniWrapper, function1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getOutputFrame$lambda$1() {
    }

    @Override // androidx.media3.effect.RenderingPacketConsumer
    public void setErrorConsumer(Consumer<Exception> errorConsumer) {
        Intrinsics.checkNotNullParameter(errorConsumer, "errorConsumer");
    }

    /* JADX WARN: Multi-variable type inference failed */
    private DefaultHardwareBufferEffectsPipeline(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1<? super HardwareBufferFrame, ? extends OverlaySettings> function1) {
        this.context = context;
        this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
        this.overlaySettingsProvider = function1;
        ExecutorService internalExecutor = Executors.newSingleThreadExecutor();
        this.internalExecutor = internalExecutor;
        Intrinsics.checkNotNullExpressionValue(internalExecutor, "internalExecutor");
        this.internalDispatcher = ExecutorsKt.from(internalExecutor);
        this.isReleased = new AtomicBoolean(false);
        this.glObjectsProvider = new DefaultGlObjectsProvider();
        this.overlayMatrixProvider = new OverlayMatrixProvider();
    }

    @Override // androidx.media3.effect.RenderingPacketConsumer
    public void setRenderOutput(HardwareBufferFrameQueue output) {
        this.outputBufferQueue = output;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:47:0x0108  */
    /* JADX WARN: Code duplicated, block: B:48:0x010f  */
    /* JADX WARN: Code duplicated, block: B:58:0x0131  */
    /* JADX WARN: Code duplicated, block: B:60:0x0143  */
    /* JADX WARN: Code duplicated, block: B:61:0x014a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.media3.effect.PacketConsumer
    public Object queuePacket(PacketConsumer.Packet<? extends ImmutableList<HardwareBufferFrame>> packet, Continuation<? super Unit> continuation) throws Throwable {
        C04711 c04711;
        HardwareBufferFrame hardwareBufferFrame;
        List<SyncFenceWrapper> listEmptyList;
        PacketConsumer.Packet<? extends ImmutableList<HardwareBufferFrame>> packet2;
        List<SyncFenceWrapper> inputReleaseFences;
        HardwareBufferFrame hardwareBufferFrame2;
        Exception e;
        PacketConsumer.Packet.Payload payload;
        int size;
        SyncFenceWrapper syncFenceWrapper;
        PacketConsumer.Packet.Payload payload2;
        int size2;
        SyncFenceWrapper syncFenceWrapper2;
        if (continuation instanceof C04711) {
            c04711 = (C04711) continuation;
            if ((c04711.label & Integer.MIN_VALUE) != 0) {
                c04711.label -= Integer.MIN_VALUE;
            } else {
                c04711 = new C04711(continuation);
            }
        } else {
            c04711 = new C04711(continuation);
        }
        Object outputFrame = c04711.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c04711.label;
        int i2 = 0;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(outputFrame);
                if (this.isReleased.get()) {
                    throw new IllegalStateException("Check failed.");
                }
                if (packet instanceof PacketConsumer.Packet.EndOfStream) {
                    HardwareBufferFrameQueue hardwareBufferFrameQueue = this.outputBufferQueue;
                    Intrinsics.checkNotNull(hardwareBufferFrameQueue);
                    hardwareBufferFrameQueue.signalEndOfStream();
                } else {
                    if (!(packet instanceof PacketConsumer.Packet.Payload)) {
                        throw new NoWhenBranchMatchedException();
                    }
                    PacketConsumer.Packet.Payload payload3 = (PacketConsumer.Packet.Payload) packet;
                    if (!((Collection) payload3.getPayload()).isEmpty()) {
                        if (this.targetFormat == null) {
                            Format format = ((HardwareBufferFrame) ((ImmutableList) payload3.getPayload()).get(0)).format;
                            this.targetFormat = format;
                            Intrinsics.checkNotNull(format);
                            int i3 = format.width;
                            Format format2 = this.targetFormat;
                            Intrinsics.checkNotNull(format2);
                            this.presentationEffect = Presentation.createForWidthAndHeight(i3, format2.height, 0);
                        }
                        Format format3 = this.targetFormat;
                        Intrinsics.checkNotNull(format3);
                        c04711.L$0 = packet;
                        c04711.label = 1;
                        outputFrame = getOutputFrame(format3, c04711);
                        if (outputFrame != coroutine_suspended) {
                        }
                        return coroutine_suspended;
                    }
                }
                return Unit.INSTANCE;
            }
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                inputReleaseFences = (List) c04711.L$2;
                hardwareBufferFrame2 = (HardwareBufferFrame) c04711.L$1;
                packet2 = (PacketConsumer.Packet) c04711.L$0;
                try {
                    try {
                        ResultKt.throwOnFailure(outputFrame);
                        ProcessedFrameResult processedFrameResult = (ProcessedFrameResult) outputFrame;
                        HardwareBufferFrame outputFrame2 = processedFrameResult.getOutputFrame();
                        inputReleaseFences = processedFrameResult.getInputReleaseFences();
                        HardwareBufferFrameQueue hardwareBufferFrameQueue2 = this.outputBufferQueue;
                        Intrinsics.checkNotNull(hardwareBufferFrameQueue2);
                        hardwareBufferFrameQueue2.queue(outputFrame2);
                        payload2 = (PacketConsumer.Packet.Payload) packet2;
                        size2 = ((Collection) payload2.getPayload()).size();
                        while (i2 < size2) {
                            HardwareBufferFrame hardwareBufferFrame3 = (HardwareBufferFrame) ((ImmutableList) payload2.getPayload()).get(i2);
                            if (i2 < inputReleaseFences.size()) {
                                syncFenceWrapper2 = inputReleaseFences.get(i2);
                            } else {
                                syncFenceWrapper2 = null;
                            }
                            hardwareBufferFrame3.release(syncFenceWrapper2);
                            i2++;
                        }
                        return Unit.INSTANCE;
                    } catch (Exception e2) {
                        e = e2;
                        hardwareBufferFrame2.release(null);
                        throw e;
                    }
                } catch (Throwable th) {
                    th = th;
                    payload = (PacketConsumer.Packet.Payload) packet2;
                    size = ((Collection) payload.getPayload()).size();
                    while (i2 < size) {
                        HardwareBufferFrame hardwareBufferFrame4 = (HardwareBufferFrame) ((ImmutableList) payload.getPayload()).get(i2);
                        if (i2 < inputReleaseFences.size()) {
                            syncFenceWrapper = inputReleaseFences.get(i2);
                        } else {
                            syncFenceWrapper = null;
                        }
                        hardwareBufferFrame4.release(syncFenceWrapper);
                        i2++;
                    }
                    throw th;
                }
            }
            packet = (PacketConsumer.Packet) c04711.L$0;
            ResultKt.throwOnFailure(outputFrame);
            ImmutableList<HardwareBufferFrame> immutableList = (ImmutableList) ((PacketConsumer.Packet.Payload) packet).getPayload();
            c04711.L$0 = packet;
            c04711.L$1 = hardwareBufferFrame;
            c04711.L$2 = listEmptyList;
            c04711.label = 2;
            Object objProcessFrames = processFrames(immutableList, hardwareBufferFrame, c04711);
            if (objProcessFrames != coroutine_suspended) {
                hardwareBufferFrame2 = hardwareBufferFrame;
                outputFrame = objProcessFrames;
                packet2 = packet;
                ProcessedFrameResult processedFrameResult2 = (ProcessedFrameResult) outputFrame;
                HardwareBufferFrame outputFrame3 = processedFrameResult2.getOutputFrame();
                inputReleaseFences = processedFrameResult2.getInputReleaseFences();
                HardwareBufferFrameQueue hardwareBufferFrameQueue3 = this.outputBufferQueue;
                Intrinsics.checkNotNull(hardwareBufferFrameQueue3);
                hardwareBufferFrameQueue3.queue(outputFrame3);
                payload2 = (PacketConsumer.Packet.Payload) packet2;
                size2 = ((Collection) payload2.getPayload()).size();
                while (i2 < size2) {
                    HardwareBufferFrame hardwareBufferFrame5 = (HardwareBufferFrame) ((ImmutableList) payload2.getPayload()).get(i2);
                    if (i2 < inputReleaseFences.size()) {
                        syncFenceWrapper2 = inputReleaseFences.get(i2);
                    } else {
                        syncFenceWrapper2 = null;
                    }
                    hardwareBufferFrame5.release(syncFenceWrapper2);
                    i2++;
                }
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        } catch (Exception e3) {
            hardwareBufferFrame2 = hardwareBufferFrame;
            e = e3;
            packet2 = packet;
            inputReleaseFences = listEmptyList;
            hardwareBufferFrame2.release(null);
            throw e;
        } catch (Throwable th2) {
            th = th2;
            packet2 = packet;
            inputReleaseFences = listEmptyList;
            payload = (PacketConsumer.Packet.Payload) packet2;
            size = ((Collection) payload.getPayload()).size();
            while (i2 < size) {
                HardwareBufferFrame hardwareBufferFrame6 = (HardwareBufferFrame) ((ImmutableList) payload.getPayload()).get(i2);
                if (i2 < inputReleaseFences.size()) {
                    syncFenceWrapper = inputReleaseFences.get(i2);
                } else {
                    syncFenceWrapper = null;
                }
                hardwareBufferFrame6.release(syncFenceWrapper);
                i2++;
            }
            throw th;
        }
        hardwareBufferFrame = (HardwareBufferFrame) outputFrame;
        listEmptyList = CollectionsKt.emptyList();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    @Override // androidx.media3.effect.PacketConsumer
    public Object release(Continuation<? super Unit> continuation) {
        C04721 c04721;
        if (continuation instanceof C04721) {
            c04721 = (C04721) continuation;
            if ((c04721.label & Integer.MIN_VALUE) != 0) {
                c04721.label -= Integer.MIN_VALUE;
            } else {
                c04721 = new C04721(continuation);
            }
        } else {
            c04721 = new C04721(continuation);
        }
        Object obj = c04721.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c04721.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            if (!this.isReleased.getAndSet(true)) {
                ExecutorCoroutineDispatcher executorCoroutineDispatcher = this.internalDispatcher;
                C04732 c04732 = new C04732(null);
                c04721.label = 1;
                if (BuildersKt.withContext(executorCoroutineDispatcher, c04732, c04721) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return Unit.INSTANCE;
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        this.internalExecutor.shutdown();
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$release$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$release$2", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C04732 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C04732(Continuation<? super C04732> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return DefaultHardwareBufferEffectsPipeline.this.new C04732(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C04732) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws GlUtil.GlException {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label == 0) {
                ResultKt.throwOnFailure(obj);
                DefaultCompositorGlProgram defaultCompositorGlProgram = DefaultHardwareBufferEffectsPipeline.this.compositorGlProgram;
                if (defaultCompositorGlProgram != null) {
                    defaultCompositorGlProgram.release();
                }
                DefaultHardwareBufferEffectsPipeline.this.compositorGlProgram = null;
                GlProgram glProgram = DefaultHardwareBufferEffectsPipeline.this.externalCopyGlProgram;
                if (glProgram != null) {
                    glProgram.delete();
                }
                DefaultHardwareBufferEffectsPipeline.this.externalCopyGlProgram = null;
                EGLSurface eGLSurface = DefaultHardwareBufferEffectsPipeline.this.eglSurface;
                if (eGLSurface != null) {
                    EGLDisplay eGLDisplay = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                    if (eGLDisplay == null) {
                        throw new IllegalStateException("Required value was null.".toString());
                    }
                    GlUtil.destroyEglSurface(eGLDisplay, eGLSurface);
                }
                DefaultHardwareBufferEffectsPipeline.this.eglSurface = null;
                EGLDisplay eGLDisplay2 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                if (eGLDisplay2 != null) {
                    DefaultHardwareBufferEffectsPipeline.this.glObjectsProvider.release(eGLDisplay2);
                }
                DefaultHardwareBufferEffectsPipeline.this.eglDisplay = null;
                DefaultHardwareBufferEffectsPipeline.this.eglContext = null;
                return Unit.INSTANCE;
            }
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void maybeSetupGl() throws GlUtil.GlException {
        if (this.eglContext != null) {
            return;
        }
        EGLDisplay defaultEglDisplay = GlUtil.getDefaultEglDisplay();
        Intrinsics.checkNotNullExpressionValue(defaultEglDisplay, "getDefaultEglDisplay(...)");
        this.eglDisplay = defaultEglDisplay;
        EGLContext eGLContextCreateEglContext = this.glObjectsProvider.createEglContext(defaultEglDisplay, 3, GlUtil.EGL_CONFIG_ATTRIBUTES_RGBA_8888);
        Intrinsics.checkNotNullExpressionValue(eGLContextCreateEglContext, "createEglContext(...)");
        this.eglContext = eGLContextCreateEglContext;
        this.eglSurface = this.glObjectsProvider.createFocusedPlaceholderEglSurface(eGLContextCreateEglContext, defaultEglDisplay);
        this.compositorGlProgram = new DefaultCompositorGlProgram(this.context);
        GlProgram glProgram = new GlProgram(this.context, R.raw.vertex_shader_transformation_es2, R.raw.fragment_shader_transformation_sdr_external_es2);
        glProgram.setBufferAttribute("aFramePosition", GlUtil.getNormalizedCoordinateBounds(), 4);
        glProgram.setFloatsUniform("uTexTransformationMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setFloatsUniform("uTransformationMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setFloatsUniform("uRgbMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setIntUniform("uSdrWorkingColorSpace", 1);
        glProgram.setIntUniform("uOutputColorTransfer", 3);
        this.externalCopyGlProgram = glProgram;
    }

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$processFrames$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$processFrames$2", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C04702 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ProcessedFrameResult>, Object> {
        final /* synthetic */ ImmutableList<HardwareBufferFrame> $inputFrames;
        final /* synthetic */ HardwareBufferFrame $outputFrame;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C04702(HardwareBufferFrame hardwareBufferFrame, ImmutableList<HardwareBufferFrame> immutableList, Continuation<? super C04702> continuation) {
            super(2, continuation);
            this.$outputFrame = hardwareBufferFrame;
            this.$inputFrames = immutableList;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return DefaultHardwareBufferEffectsPipeline.this.new C04702(this.$outputFrame, this.$inputFrames, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ProcessedFrameResult> continuation) {
            return ((C04702) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:180:0x04d8 A[LOOP:1: B:178:0x04d2->B:180:0x04d8, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:182:0x04e8  */
        /* JADX WARN: Code duplicated, block: B:184:0x04ed  */
        /* JADX WARN: Code duplicated, block: B:187:0x04f4  */
        /* JADX WARN: Code duplicated, block: B:189:0x0502  */
        /* JADX WARN: Code duplicated, block: B:192:0x050d  */
        /* JADX WARN: Code duplicated, block: B:194:0x0513  */
        /* JADX WARN: Code duplicated, block: B:199:0x0527 A[LOOP:2: B:197:0x0521->B:199:0x0527, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:203:0x053f  */
        /* JADX WARN: Code duplicated, block: B:205:0x0557  */
        /* JADX WARN: Code duplicated, block: B:249:0x0568 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:250:0x0562 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:251:? A[LOOP:3: B:201:0x0539->B:251:?, LOOP_END, SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r12v0 */
        /* JADX WARN: Type inference failed for: r12v1, types: [int] */
        /* JADX WARN: Type inference failed for: r12v2 */
        /* JADX WARN: Type inference failed for: r12v20 */
        /* JADX WARN: Type inference failed for: r12v26 */
        /* JADX WARN: Type inference failed for: r12v27 */
        /* JADX WARN: Type inference failed for: r12v3 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            String str;
            ArrayList arrayList;
            long j;
            int i;
            long jNativeCreateEglImageFromHardwareBuffer;
            ?? r12;
            Iterator it;
            Iterator it2;
            Iterator it3;
            long jLongValue;
            HardwareBufferJniWrapper hardwareBufferJniWrapper;
            EGLDisplay eGLDisplay;
            HardwareBufferJniWrapper hardwareBufferJniWrapper2;
            EGLDisplay eGLDisplay2;
            boolean z;
            boolean z2;
            int i2;
            String str2 = "eglDestroySync failed";
            String str3 = "Required value was null.";
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList2 = new ArrayList();
            ArrayList arrayList3 = new ArrayList();
            ArrayList arrayList4 = new ArrayList();
            ArrayList arrayList5 = new ArrayList();
            try {
                DefaultHardwareBufferEffectsPipeline.this.maybeSetupGl();
                HardwareBuffer hardwareBuffer = this.$outputFrame.hardwareBuffer;
                try {
                    if (hardwareBuffer == null) {
                        throw new IllegalStateException("Required value was null.".toString());
                    }
                    int width = hardwareBuffer.getWidth();
                    int height = hardwareBuffer.getHeight();
                    if (width <= 0 || height <= 0) {
                        throw new VideoFrameProcessingException("Invalid output dimensions: " + width + 'x' + height + ". Format: " + this.$outputFrame.format.width + 'x' + this.$outputFrame.format.height + ". HardwareBuffer: " + hardwareBuffer.getWidth() + 'x' + hardwareBuffer.getHeight() + '.');
                    }
                    Format format = DefaultHardwareBufferEffectsPipeline.this.targetFormat;
                    Intrinsics.checkNotNull(format);
                    int i3 = format.width;
                    Format format2 = DefaultHardwareBufferEffectsPipeline.this.targetFormat;
                    Intrinsics.checkNotNull(format2);
                    int i4 = format2.height;
                    j = 0;
                    try {
                        DefaultHardwareBufferEffectsPipeline.this.overlayMatrixProvider.configure(new Size(i3, i4));
                        int size = this.$inputFrames.size();
                        int i5 = 0;
                        while (i5 < size) {
                            try {
                                HardwareBufferFrame hardwareBufferFrame = this.$inputFrames.get(i5);
                                HardwareBuffer hardwareBuffer2 = hardwareBufferFrame.hardwareBuffer;
                                if (hardwareBuffer2 == null) {
                                    throw new IllegalStateException(str3.toString());
                                }
                                String str4 = str2;
                                str = str3;
                                try {
                                    DefaultHardwareBufferEffectsPipeline.this.waitAndClose(hardwareBufferFrame.acquireFence);
                                    HardwareBufferJniWrapper hardwareBufferJniWrapper3 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                    EGLDisplay eGLDisplay3 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                    if (eGLDisplay3 == null) {
                                        throw new IllegalStateException(str.toString());
                                    }
                                    int i6 = size;
                                    int i7 = i5;
                                    long jNativeCreateEglImageFromHardwareBuffer2 = hardwareBufferJniWrapper3.nativeCreateEglImageFromHardwareBuffer(eGLDisplay3.getNativeHandle(), hardwareBuffer2);
                                    if (jNativeCreateEglImageFromHardwareBuffer2 == 0) {
                                        throw new GlUtil.GlException("Failed to create input EGLImage");
                                    }
                                    arrayList3.add(Boxing.boxLong(jNativeCreateEglImageFromHardwareBuffer2));
                                    boolean z3 = true;
                                    if (hardwareBuffer2.getFormat() != 1) {
                                        z3 = false;
                                    }
                                    int i8 = z3 ? 3553 : 36197;
                                    boolean z4 = z3;
                                    int iGenerateTexture = GlUtil.generateTexture();
                                    GLES20.glBindTexture(i8, iGenerateTexture);
                                    arrayList = arrayList3;
                                    try {
                                        if (!DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper.nativeBindEGLImage(i8, jNativeCreateEglImageFromHardwareBuffer2)) {
                                            throw new IllegalStateException("Check failed.");
                                        }
                                        arrayList4.add(Boxing.boxInt(iGenerateTexture));
                                        if (z4) {
                                            i2 = iGenerateTexture;
                                        } else {
                                            int iCreateTexture = GlUtil.createTexture(hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight(), false);
                                            arrayList4.add(Boxing.boxInt(iCreateTexture));
                                            int iCreateFboForTexture = GlUtil.createFboForTexture(iCreateTexture);
                                            arrayList5.add(Boxing.boxInt(iCreateFboForTexture));
                                            GlUtil.focusFramebufferUsingCurrentContext(iCreateFboForTexture, hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                            GlProgram glProgram = DefaultHardwareBufferEffectsPipeline.this.externalCopyGlProgram;
                                            if (glProgram == null) {
                                                throw new IllegalStateException(str.toString());
                                            }
                                            glProgram.use();
                                            glProgram.setSamplerTexIdUniform("uTexSampler", iGenerateTexture, 0);
                                            glProgram.bindAttributesAndUniforms();
                                            GLES20.glDrawArrays(5, 0, 4);
                                            GlUtil.checkGlError();
                                            i2 = iCreateTexture;
                                        }
                                        GlTextureInfo glTextureInfo = new GlTextureInfo(i2, -1, -1, hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                        Function1 function1 = DefaultHardwareBufferEffectsPipeline.this.overlaySettingsProvider;
                                        Intrinsics.checkNotNull(hardwareBufferFrame);
                                        OverlaySettings overlaySettings = (OverlaySettings) function1.invoke(hardwareBufferFrame);
                                        Presentation presentation = DefaultHardwareBufferEffectsPipeline.this.presentationEffect;
                                        Intrinsics.checkNotNull(presentation);
                                        presentation.configure(hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                        Presentation presentation2 = DefaultHardwareBufferEffectsPipeline.this.presentationEffect;
                                        Intrinsics.checkNotNull(presentation2);
                                        float[] glMatrixArray = presentation2.getGlMatrixArray(hardwareBufferFrame.presentationTimeUs);
                                        float[] fArr = new float[16];
                                        Matrix.multiplyMM(fArr, 0, DefaultHardwareBufferEffectsPipeline.this.overlayMatrixProvider.getTransformationMatrix(new Size(i3, i4), overlaySettings), 0, glMatrixArray, 0);
                                        arrayList2.add(new GlCompositionFrame(glTextureInfo, overlaySettings, fArr));
                                        i5 = i7 + 1;
                                        size = i6;
                                        str2 = str4;
                                        str3 = str;
                                        arrayList3 = arrayList;
                                    } catch (Throwable th) {
                                        th = th;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    arrayList = arrayList3;
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                str = str3;
                            }
                            arrayList = arrayList3;
                            jNativeCreateEglImageFromHardwareBuffer = 0;
                            r12 = 0;
                            i = 0;
                            it = arrayList5.iterator();
                            while (it.hasNext()) {
                                GlUtil.deleteFbo(((Number) it.next()).intValue());
                            }
                            if (r12 != 0) {
                                GlUtil.deleteFbo(r12);
                            }
                            if (i != 0) {
                                GlUtil.deleteTexture(i);
                            }
                            if (jNativeCreateEglImageFromHardwareBuffer != j) {
                                hardwareBufferJniWrapper2 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                eGLDisplay2 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                if (eGLDisplay2 != null) {
                                    throw new IllegalStateException(str.toString());
                                }
                                if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                    throw new IllegalStateException("Check failed.");
                                }
                            }
                            it2 = arrayList4.iterator();
                            while (it2.hasNext()) {
                                GlUtil.deleteTexture(((Number) it2.next()).intValue());
                            }
                            it3 = arrayList.iterator();
                            while (it3.hasNext()) {
                                jLongValue = ((Number) it3.next()).longValue();
                                hardwareBufferJniWrapper = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                eGLDisplay = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                if (eGLDisplay != null) {
                                    throw new IllegalStateException(str.toString());
                                }
                                if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                    throw new IllegalStateException("Check failed.");
                                }
                            }
                            throw th;
                        }
                        String str5 = str2;
                        str = str3;
                        arrayList = arrayList3;
                        try {
                            DefaultHardwareBufferEffectsPipeline.this.waitAndClose(this.$outputFrame.acquireFence);
                            HardwareBufferJniWrapper hardwareBufferJniWrapper4 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                            EGLDisplay eGLDisplay4 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                            if (eGLDisplay4 == null) {
                                throw new IllegalStateException(str.toString());
                            }
                            jNativeCreateEglImageFromHardwareBuffer = hardwareBufferJniWrapper4.nativeCreateEglImageFromHardwareBuffer(eGLDisplay4.getNativeHandle(), hardwareBuffer);
                            if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                try {
                                    int iGenerateTexture2 = GlUtil.generateTexture();
                                    try {
                                        GLES20.glBindTexture(3553, iGenerateTexture2);
                                        if (DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper.nativeBindEGLImage(3553, jNativeCreateEglImageFromHardwareBuffer)) {
                                            int iCreateFboForTexture2 = GlUtil.createFboForTexture(iGenerateTexture2);
                                            try {
                                                GlTextureInfo glTextureInfo2 = new GlTextureInfo(iGenerateTexture2, iCreateFboForTexture2, -1, width, height);
                                                DefaultCompositorGlProgram defaultCompositorGlProgram = DefaultHardwareBufferEffectsPipeline.this.compositorGlProgram;
                                                if (defaultCompositorGlProgram == null) {
                                                    throw new IllegalStateException(str.toString());
                                                }
                                                defaultCompositorGlProgram.drawFrame(arrayList2, glTextureInfo2);
                                                ArrayList arrayList6 = new ArrayList(this.$inputFrames.size());
                                                EGLDisplay eGLDisplay5 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                                if (eGLDisplay5 == null) {
                                                    throw new IllegalStateException(str.toString());
                                                }
                                                String strEglQueryString = EGL14.eglQueryString(eGLDisplay5, 12373);
                                                if (strEglQueryString == null) {
                                                    strEglQueryString = "";
                                                }
                                                SyncFenceWrapper syncFenceWrapper = null;
                                                if (Build.VERSION.SDK_INT >= 33 && StringsKt.contains$default((CharSequence) strEglQueryString, (CharSequence) "EGL_ANDROID_native_fence_sync", false, 2, (Object) null)) {
                                                    EGLSync eGLSyncEglCreateSync = EGL15.eglCreateSync(eGLDisplay5, 12612, new long[]{12344}, 0);
                                                    GlUtil.checkEglException("eglCreateSync failed");
                                                    if (!Intrinsics.areEqual(eGLSyncEglCreateSync, EGL15.EGL_NO_SYNC)) {
                                                        try {
                                                            SyncFence syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay5, eGLSyncEglCreateSync);
                                                            Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID, "eglDupNativeFenceFDANDROID(...)");
                                                            GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed");
                                                            if (!syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                                                                GLES20.glFlush();
                                                                syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay5, eGLSyncEglCreateSync);
                                                                Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID, "eglDupNativeFenceFDANDROID(...)");
                                                                GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed after glFlush");
                                                            }
                                                            if (syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                                                                SyncFenceWrapper syncFenceWrapperOf = SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID);
                                                                int size2 = this.$inputFrames.size();
                                                                for (int i9 = 0; i9 < size2; i9++) {
                                                                    SyncFence syncFenceEglDupNativeFenceFDANDROID2 = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay5, eGLSyncEglCreateSync);
                                                                    Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID2, "eglDupNativeFenceFDANDROID(...)");
                                                                    GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed for input frame");
                                                                    if (!syncFenceEglDupNativeFenceFDANDROID2.isValid()) {
                                                                        throw new IllegalStateException("Check failed.");
                                                                    }
                                                                    arrayList6.add(SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID2));
                                                                }
                                                                syncFenceWrapper = syncFenceWrapperOf;
                                                            }
                                                            EGL15.eglDestroySync(eGLDisplay5, eGLSyncEglCreateSync);
                                                            GlUtil.checkEglException(str5);
                                                        } catch (Throwable th4) {
                                                            EGL15.eglDestroySync(eGLDisplay5, eGLSyncEglCreateSync);
                                                            GlUtil.checkEglException(str5);
                                                            throw th4;
                                                        }
                                                    }
                                                }
                                                if (syncFenceWrapper == null) {
                                                    GLES20.glFinish();
                                                }
                                                HardwareBufferFrame hardwareBufferFrameBuild = this.$outputFrame.buildUpon().setPresentationTimeUs(this.$inputFrames.get(0).presentationTimeUs).setSequencePresentationTimeUs(this.$inputFrames.get(0).sequencePresentationTimeUs).setReleaseTimeNs(this.$inputFrames.get(0).releaseTimeNs).setFormat(this.$inputFrames.get(0).format).setMetadata(this.$inputFrames.get(0).getMetadata()).setAcquireFence(syncFenceWrapper).build();
                                                Intrinsics.checkNotNull(hardwareBufferFrameBuild);
                                                ProcessedFrameResult processedFrameResult = new ProcessedFrameResult(hardwareBufferFrameBuild, arrayList6);
                                                Iterator it4 = arrayList5.iterator();
                                                while (it4.hasNext()) {
                                                    GlUtil.deleteFbo(((Number) it4.next()).intValue());
                                                }
                                                if (iCreateFboForTexture2 != 0) {
                                                    GlUtil.deleteFbo(iCreateFboForTexture2);
                                                }
                                                if (iGenerateTexture2 != 0) {
                                                    GlUtil.deleteTexture(iGenerateTexture2);
                                                }
                                                if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                                    HardwareBufferJniWrapper hardwareBufferJniWrapper5 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                                    EGLDisplay eGLDisplay6 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                                    if (eGLDisplay6 == null) {
                                                        throw new IllegalStateException(str.toString());
                                                    }
                                                    if (!hardwareBufferJniWrapper5.nativeDestroyEGLImage(eGLDisplay6.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                        throw new IllegalStateException("Check failed.");
                                                    }
                                                }
                                                Iterator it5 = arrayList4.iterator();
                                                while (it5.hasNext()) {
                                                    GlUtil.deleteTexture(((Number) it5.next()).intValue());
                                                }
                                                Iterator it6 = arrayList.iterator();
                                                while (it6.hasNext()) {
                                                    long jLongValue2 = ((Number) it6.next()).longValue();
                                                    HardwareBufferJniWrapper hardwareBufferJniWrapper6 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                                    EGLDisplay eGLDisplay7 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                                    if (eGLDisplay7 == null) {
                                                        throw new IllegalStateException(str.toString());
                                                    }
                                                    if (!hardwareBufferJniWrapper6.nativeDestroyEGLImage(eGLDisplay7.getNativeHandle(), jLongValue2)) {
                                                        throw new IllegalStateException("Check failed.");
                                                    }
                                                }
                                                return processedFrameResult;
                                            } catch (Throwable th5) {
                                                th = th5;
                                                i = iGenerateTexture2;
                                                r12 = iCreateFboForTexture2;
                                            }
                                        } else {
                                            z2 = false;
                                            try {
                                                throw new IllegalStateException("Check failed.");
                                            } catch (Throwable th6) {
                                                th = th6;
                                            }
                                        }
                                    } catch (Throwable th7) {
                                        th = th7;
                                        z2 = false;
                                    }
                                    r12 = z2;
                                    i = iGenerateTexture2;
                                } catch (Throwable th8) {
                                    th = th8;
                                    z = false;
                                    boolean z5 = z;
                                    i = z5 ? 1 : 0;
                                    r12 = z5;
                                }
                                it = arrayList5.iterator();
                                while (it.hasNext()) {
                                    GlUtil.deleteFbo(((Number) it.next()).intValue());
                                }
                                if (r12 != 0) {
                                    GlUtil.deleteFbo(r12);
                                }
                                if (i != 0) {
                                    GlUtil.deleteTexture(i);
                                }
                                if (jNativeCreateEglImageFromHardwareBuffer != j) {
                                    hardwareBufferJniWrapper2 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                    eGLDisplay2 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                    if (eGLDisplay2 != null) {
                                        throw new IllegalStateException(str.toString());
                                    }
                                    if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                        throw new IllegalStateException("Check failed.");
                                    }
                                }
                                it2 = arrayList4.iterator();
                                while (it2.hasNext()) {
                                    GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                }
                                it3 = arrayList.iterator();
                                while (it3.hasNext()) {
                                    jLongValue = ((Number) it3.next()).longValue();
                                    hardwareBufferJniWrapper = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                    eGLDisplay = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                    if (eGLDisplay != null) {
                                        throw new IllegalStateException(str.toString());
                                    }
                                    if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                        throw new IllegalStateException("Check failed.");
                                    }
                                }
                                throw th;
                            }
                            z = false;
                            try {
                                throw new GlUtil.GlException("Failed to create output EGLImage");
                            } catch (Throwable th9) {
                                th = th9;
                            }
                            boolean z6 = z;
                            i = z6 ? 1 : 0;
                            r12 = z6;
                            it = arrayList5.iterator();
                            while (it.hasNext()) {
                                GlUtil.deleteFbo(((Number) it.next()).intValue());
                            }
                            if (r12 != 0) {
                                GlUtil.deleteFbo(r12);
                            }
                            if (i != 0) {
                                GlUtil.deleteTexture(i);
                            }
                            if (jNativeCreateEglImageFromHardwareBuffer != j) {
                                hardwareBufferJniWrapper2 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                eGLDisplay2 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                if (eGLDisplay2 != null) {
                                    throw new IllegalStateException(str.toString());
                                }
                                if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                    throw new IllegalStateException("Check failed.");
                                }
                            }
                            it2 = arrayList4.iterator();
                            while (it2.hasNext()) {
                                GlUtil.deleteTexture(((Number) it2.next()).intValue());
                            }
                            it3 = arrayList.iterator();
                            while (it3.hasNext()) {
                                jLongValue = ((Number) it3.next()).longValue();
                                hardwareBufferJniWrapper = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                                eGLDisplay = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                                if (eGLDisplay != null) {
                                    throw new IllegalStateException(str.toString());
                                }
                                if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                    throw new IllegalStateException("Check failed.");
                                }
                            }
                            throw th;
                        } catch (Throwable th10) {
                            th = th10;
                            arrayList2 = null;
                            ?? r13 = arrayList2;
                            i = r13 == true ? 1 : 0;
                            jNativeCreateEglImageFromHardwareBuffer = j;
                            r12 = r13;
                        }
                    } catch (Throwable th11) {
                        th = th11;
                        str = "Required value was null.";
                        arrayList = arrayList3;
                    }
                } catch (Throwable th12) {
                    th = th12;
                }
            } catch (Throwable th13) {
                th = th13;
                str = "Required value was null.";
                arrayList = arrayList3;
                arrayList2 = null;
                j = 0;
            }
            ?? r14 = arrayList2;
            i = r14 == true ? 1 : 0;
            jNativeCreateEglImageFromHardwareBuffer = j;
            r12 = r14;
            it = arrayList5.iterator();
            while (it.hasNext()) {
                GlUtil.deleteFbo(((Number) it.next()).intValue());
            }
            if (r12 != 0) {
                GlUtil.deleteFbo(r12);
            }
            if (i != 0) {
                GlUtil.deleteTexture(i);
            }
            if (jNativeCreateEglImageFromHardwareBuffer != j) {
                hardwareBufferJniWrapper2 = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                eGLDisplay2 = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                if (eGLDisplay2 != null) {
                    throw new IllegalStateException(str.toString());
                }
                if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                    throw new IllegalStateException("Check failed.");
                }
            }
            it2 = arrayList4.iterator();
            while (it2.hasNext()) {
                GlUtil.deleteTexture(((Number) it2.next()).intValue());
            }
            it3 = arrayList.iterator();
            while (it3.hasNext()) {
                jLongValue = ((Number) it3.next()).longValue();
                hardwareBufferJniWrapper = DefaultHardwareBufferEffectsPipeline.this.hardwareBufferJniWrapper;
                eGLDisplay = DefaultHardwareBufferEffectsPipeline.this.eglDisplay;
                if (eGLDisplay != null) {
                    throw new IllegalStateException(str.toString());
                }
                if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                    throw new IllegalStateException("Check failed.");
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object processFrames(ImmutableList<HardwareBufferFrame> immutableList, HardwareBufferFrame hardwareBufferFrame, Continuation<? super ProcessedFrameResult> continuation) {
        return BuildersKt.withContext(this.internalDispatcher, new C04702(hardwareBufferFrame, immutableList, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object getOutputFrame(Format format, Continuation<? super HardwareBufferFrame> continuation) {
        AnonymousClass1 anonymousClass1;
        HardwareBufferFrameQueue.FrameFormat frameFormat;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            int i2 = format.width;
            int i3 = format.height;
            HardwareBufferFrameQueue.FrameFormat.Builder usageFlags = new HardwareBufferFrameQueue.FrameFormat.Builder().setWidth(i2).setHeight(i3).setRotationDegrees(format.rotationDegrees).setPixelFormat(ColorInfo.isTransferHdr(format.colorInfo) ? 43 : 1).setUsageFlags(768L);
            ColorInfo SDR_BT709_LIMITED = format.colorInfo;
            if (SDR_BT709_LIMITED == null) {
                SDR_BT709_LIMITED = ColorInfo.SDR_BT709_LIMITED;
                Intrinsics.checkNotNullExpressionValue(SDR_BT709_LIMITED, "SDR_BT709_LIMITED");
            }
            HardwareBufferFrameQueue.FrameFormat frameFormatBuild = usageFlags.setColorInfo(SDR_BT709_LIMITED).build();
            final CompletableDeferred completableDeferredCompletableDeferred$default = CompletableDeferredKt.CompletableDeferred$default(null, 1, null);
            HardwareBufferFrameQueue hardwareBufferFrameQueue = this.outputBufferQueue;
            Intrinsics.checkNotNull(hardwareBufferFrameQueue);
            HardwareBufferFrame hardwareBufferFrameDequeue = hardwareBufferFrameQueue.dequeue(frameFormatBuild, new Runnable() { // from class: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    DefaultHardwareBufferEffectsPipeline.getOutputFrame$lambda$0(completableDeferredCompletableDeferred$default);
                }
            });
            if (hardwareBufferFrameDequeue != null) {
                return hardwareBufferFrameDequeue;
            }
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(completableDeferredCompletableDeferred$default, null);
            anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(format);
            anonymousClass1.L$1 = frameFormatBuild;
            anonymousClass1.L$2 = SpillingKt.nullOutSpilledVariable(completableDeferredCompletableDeferred$default);
            anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(hardwareBufferFrameDequeue);
            anonymousClass1.I$0 = i2;
            anonymousClass1.I$1 = i3;
            anonymousClass1.label = 1;
            if (TimeoutKt.withTimeout(10000L, anonymousClass2, anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
            frameFormat = frameFormatBuild;
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i4 = anonymousClass1.I$1;
            int i5 = anonymousClass1.I$0;
            frameFormat = (HardwareBufferFrameQueue.FrameFormat) anonymousClass1.L$1;
            ResultKt.throwOnFailure(obj);
        }
        HardwareBufferFrameQueue hardwareBufferFrameQueue2 = this.outputBufferQueue;
        Intrinsics.checkNotNull(hardwareBufferFrameQueue2);
        HardwareBufferFrame hardwareBufferFrameDequeue2 = hardwareBufferFrameQueue2.dequeue(frameFormat, new Runnable() { // from class: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                DefaultHardwareBufferEffectsPipeline.getOutputFrame$lambda$1();
            }
        });
        if (hardwareBufferFrameDequeue2 != null) {
            return hardwareBufferFrameDequeue2;
        }
        throw new IllegalStateException("Check failed.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getOutputFrame$lambda$0(CompletableDeferred completableDeferred) {
        completableDeferred.complete(Unit.INSTANCE);
    }

    /* JADX INFO: renamed from: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$getOutputFrame$2, reason: invalid class name */
    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$getOutputFrame$2", f = "DefaultHardwareBufferEffectsPipeline.kt", i = {}, l = {473}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ CompletableDeferred<Unit> $capacityAvailable;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(CompletableDeferred<Unit> completableDeferred, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$capacityAvailable = completableDeferred;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$capacityAvailable, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (this.$capacityAvailable.await(this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void waitAndClose(SyncFenceWrapper fence) {
        if (fence != null) {
            if (!fence.await(FENCE_TIMEOUT)) {
                throw new IllegalStateException("Check failed.");
            }
            fence.close();
        }
    }

    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\u0011\u0010\u000e\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005HÆ\u0003J%\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0010\b\u0002\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0019\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$ProcessedFrameResult;", "", "outputFrame", "Landroidx/media3/effect/HardwareBufferFrame;", "inputReleaseFences", "", "Landroidx/media3/common/video/SyncFenceWrapper;", "<init>", "(Landroidx/media3/effect/HardwareBufferFrame;Ljava/util/List;)V", "getOutputFrame", "()Landroidx/media3/effect/HardwareBufferFrame;", "getInputReleaseFences", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class ProcessedFrameResult {
        private final List<SyncFenceWrapper> inputReleaseFences;
        private final HardwareBufferFrame outputFrame;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ProcessedFrameResult copy$default(ProcessedFrameResult processedFrameResult, HardwareBufferFrame hardwareBufferFrame, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                hardwareBufferFrame = processedFrameResult.outputFrame;
            }
            if ((i & 2) != 0) {
                list = processedFrameResult.inputReleaseFences;
            }
            return processedFrameResult.copy(hardwareBufferFrame, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final HardwareBufferFrame getOutputFrame() {
            return this.outputFrame;
        }

        public final List<SyncFenceWrapper> component2() {
            return this.inputReleaseFences;
        }

        public final ProcessedFrameResult copy(HardwareBufferFrame outputFrame, List<SyncFenceWrapper> inputReleaseFences) {
            Intrinsics.checkNotNullParameter(outputFrame, "outputFrame");
            Intrinsics.checkNotNullParameter(inputReleaseFences, "inputReleaseFences");
            return new ProcessedFrameResult(outputFrame, inputReleaseFences);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ProcessedFrameResult)) {
                return false;
            }
            ProcessedFrameResult processedFrameResult = (ProcessedFrameResult) other;
            return Intrinsics.areEqual(this.outputFrame, processedFrameResult.outputFrame) && Intrinsics.areEqual(this.inputReleaseFences, processedFrameResult.inputReleaseFences);
        }

        public int hashCode() {
            return (this.outputFrame.hashCode() * 31) + this.inputReleaseFences.hashCode();
        }

        public String toString() {
            return "ProcessedFrameResult(outputFrame=" + this.outputFrame + ", inputReleaseFences=" + this.inputReleaseFences + ')';
        }

        public ProcessedFrameResult(HardwareBufferFrame outputFrame, List<SyncFenceWrapper> inputReleaseFences) {
            Intrinsics.checkNotNullParameter(outputFrame, "outputFrame");
            Intrinsics.checkNotNullParameter(inputReleaseFences, "inputReleaseFences");
            this.outputFrame = outputFrame;
            this.inputReleaseFences = inputReleaseFences;
        }

        public final HardwareBufferFrame getOutputFrame() {
            return this.outputFrame;
        }

        public final List<SyncFenceWrapper> getInputReleaseFences() {
            return this.inputReleaseFences;
        }
    }

    /* JADX INFO: compiled from: DefaultHardwareBufferEffectsPipeline.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001f\u0010\t\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0007¢\u0006\u0004\b\t\u0010\nJ3\u0010\t\u001a\u00020\b2\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00062\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bH\u0007¢\u0006\u0004\b\t\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u00108\u0002X\u0082T¢\u0006\u0006\n\u0004\b\u0011\u0010\u0012R\u001c\u0010\u0015\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138\u0002X\u0082\u0004¢\u0006\u0006\n\u0004\b\u0015\u0010\u0016¨\u0006\u0017"}, d2 = {"Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline$Companion;", "", "<init>", "()V", "Landroid/content/Context;", "context", "Landroidx/media3/effect/HardwareBufferJniWrapper;", "hardwareBufferJniWrapper", "Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;", "create", "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;", "Lkotlin/Function1;", "Landroidx/media3/effect/HardwareBufferFrame;", "Landroidx/media3/common/OverlaySettings;", "overlaySettingsProvider", "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)Landroidx/media3/effect/DefaultHardwareBufferEffectsPipeline;", "", "TIMEOUT_MS", "J", "j$/time/Duration", "kotlin.jvm.PlatformType", "FENCE_TIMEOUT", "Lj$/time/Duration;", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final StaticOverlaySettings create$lambda$0(HardwareBufferFrame hardwareBufferFrame) {
            Intrinsics.checkNotNullParameter(hardwareBufferFrame, "<unused var>");
            return new StaticOverlaySettings.Builder().build();
        }

        @JvmStatic
        public final DefaultHardwareBufferEffectsPipeline create(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(hardwareBufferJniWrapper, "hardwareBufferJniWrapper");
            return create(context, hardwareBufferJniWrapper, new Function1() { // from class: androidx.media3.effect.DefaultHardwareBufferEffectsPipeline$Companion$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return DefaultHardwareBufferEffectsPipeline.Companion.create$lambda$0((HardwareBufferFrame) obj);
                }
            });
        }

        @JvmStatic
        public final DefaultHardwareBufferEffectsPipeline create(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1<? super HardwareBufferFrame, ? extends OverlaySettings> overlaySettingsProvider) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(hardwareBufferJniWrapper, "hardwareBufferJniWrapper");
            Intrinsics.checkNotNullParameter(overlaySettingsProvider, "overlaySettingsProvider");
            return new DefaultHardwareBufferEffectsPipeline(context, hardwareBufferJniWrapper, overlaySettingsProvider, null);
        }
    }
}
