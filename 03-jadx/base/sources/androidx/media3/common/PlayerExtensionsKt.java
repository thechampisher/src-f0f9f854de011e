package androidx.media3.common;

import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import kotlin.KotlinNothingValueException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CancellableContinuationImpl;
import kotlinx.coroutines.CoroutineScope;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: PlayerExtensions.kt */
/* JADX INFO: loaded from: classes6.dex */
@kotlin.Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0010\u0001\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0005\u001a1\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u001d\u0010\u0003\u001a\u0019\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0002\b\u0007H\u0087@¢\u0006\u0002\u0010\b\u001aE\u0010\t\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\n\u001a\u00020\u000b2\n\u0010\f\u001a\u00020\r\"\u00020\u000b2\u001d\u0010\u0003\u001a\u0019\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0002\b\u0007H\u0087@¢\u0006\u0002\u0010\u000e\u001a;\u0010\u000f\u001a\u00020\u0001*\u00020\u00022\b\u0010\u0010\u001a\u0004\u0018\u00010\u00052\u001d\u0010\u0003\u001a\u0019\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004¢\u0006\u0002\b\u0007H\u0082@¢\u0006\u0002\u0010\u0011¨\u0006\u0012"}, d2 = {"listen", "", "Landroidx/media3/common/Player;", "onEvents", "Lkotlin/Function2;", "Landroidx/media3/common/Player$Events;", "", "Lkotlin/ExtensionFunctionType;", "(Landroidx/media3/common/Player;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "listenTo", "firstEvent", "", "otherEvents", "", "(Landroidx/media3/common/Player;I[ILkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "listenImpl", "events", "(Landroidx/media3/common/Player;Landroidx/media3/common/Player$Events;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "lib-common-ktx"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerExtensionsKt {

    /* JADX INFO: renamed from: androidx.media3.common.PlayerExtensionsKt$listen$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerExtensions.kt */
    @kotlin.Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerExtensionsKt", f = "PlayerExtensions.kt", i = {0, 0, 1, 1}, l = {47, 49}, m = "listen", n = {"$this$listen", "onEvents", "$this$listen", "onEvents"}, s = {"L$0", "L$1", "L$0", "L$1"})
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PlayerExtensionsKt.listen(null, null, this);
        }
    }

    /* JADX INFO: renamed from: androidx.media3.common.PlayerExtensionsKt$listenImpl$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerExtensions.kt */
    @kotlin.Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerExtensionsKt", f = "PlayerExtensions.kt", i = {0, 0, 0, 0, 0}, l = {ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_RSA_WITH_AES_256_GCM_SHA384}, m = "listenImpl", n = {"$this$listenImpl", "events", "onEvents", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "$i$f$suspendCancellableCoroutine"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0"})
    static final class C04671 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C04671(Continuation<? super C04671> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PlayerExtensionsKt.listenImpl(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: androidx.media3.common.PlayerExtensionsKt$listenTo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerExtensions.kt */
    @kotlin.Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerExtensionsKt", f = "PlayerExtensions.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1}, l = {WebRequestError.ERROR_FILE_NOT_FOUND, WebRequestError.ERROR_SAFEBROWSING_PHISHING_URI}, m = "listenTo", n = {"$this$listenTo", "otherEvents", "onEvents", "playerEvents", "firstEvent", "$this$listenTo", "otherEvents", "onEvents", "playerEvents", "firstEvent"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "I$0"})
    static final class C04681 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C04681(Continuation<? super C04681> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return PlayerExtensionsKt.listenTo(null, 0, null, null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x006d, code lost:
    
        if (listenImpl(r6, null, r7, r0) == r1) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x00a2, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(r8, r4, r0) == r1) goto L25;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object listen(androidx.media3.common.Player r6, kotlin.jvm.functions.Function2<? super androidx.media3.common.Player, ? super androidx.media3.common.Player.Events, kotlin.Unit> r7, kotlin.coroutines.Continuation<?> r8) {
        /*
            boolean r0 = r8 instanceof androidx.media3.common.PlayerExtensionsKt.AnonymousClass1
            if (r0 == 0) goto L14
            r0 = r8
            androidx.media3.common.PlayerExtensionsKt$listen$1 r0 = (androidx.media3.common.PlayerExtensionsKt.AnonymousClass1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r8 = r0.label
            int r8 = r8 - r2
            r0.label = r8
            goto L19
        L14:
            androidx.media3.common.PlayerExtensionsKt$listen$1 r0 = new androidx.media3.common.PlayerExtensionsKt$listen$1
            r0.<init>(r8)
        L19:
            java.lang.Object r8 = r0.result
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 2
            r4 = 1
            if (r2 == 0) goto L49
            if (r2 == r4) goto L3d
            if (r2 == r3) goto L31
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r7 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r7)
            throw r6
        L31:
            java.lang.Object r6 = r0.L$1
            kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6
            java.lang.Object r6 = r0.L$0
            androidx.media3.common.Player r6 = (androidx.media3.common.Player) r6
            kotlin.ResultKt.throwOnFailure(r8)
            goto La5
        L3d:
            java.lang.Object r6 = r0.L$1
            kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6
            java.lang.Object r6 = r0.L$0
            androidx.media3.common.Player r6 = (androidx.media3.common.Player) r6
            kotlin.ResultKt.throwOnFailure(r8)
            goto L70
        L49:
            kotlin.ResultKt.throwOnFailure(r8)
            android.os.Looper r8 = android.os.Looper.myLooper()
            android.os.Looper r2 = r6.getApplicationLooper()
            boolean r8 = kotlin.jvm.internal.Intrinsics.areEqual(r8, r2)
            r2 = 0
            if (r8 == 0) goto L76
            java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
            r0.L$0 = r8
            java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
            r0.L$1 = r8
            r0.label = r4
            java.lang.Object r6 = listenImpl(r6, r2, r7, r0)
            if (r6 != r1) goto L70
            goto La4
        L70:
            kotlin.KotlinNothingValueException r6 = new kotlin.KotlinNothingValueException
            r6.<init>()
            throw r6
        L76:
            android.os.Looper r8 = r6.getApplicationLooper()
            android.os.Handler r8 = androidx.core.os.HandlerCompat.createAsync(r8)
            java.lang.String r5 = "createAsync(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r8, r5)
            kotlinx.coroutines.android.HandlerDispatcher r8 = kotlinx.coroutines.android.HandlerDispatcherKt.from$default(r8, r2, r4, r2)
            kotlin.coroutines.CoroutineContext r8 = (kotlin.coroutines.CoroutineContext) r8
            androidx.media3.common.PlayerExtensionsKt$listen$2 r4 = new androidx.media3.common.PlayerExtensionsKt$listen$2
            r4.<init>(r6, r7, r2)
            kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
            java.lang.Object r6 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
            r0.L$0 = r6
            java.lang.Object r6 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
            r0.L$1 = r6
            r0.label = r3
            java.lang.Object r6 = kotlinx.coroutines.BuildersKt.withContext(r8, r4, r0)
            if (r6 != r1) goto La5
        La4:
            return r1
        La5:
            kotlin.KotlinNothingValueException r6 = new kotlin.KotlinNothingValueException
            r6.<init>()
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.media3.common.PlayerExtensionsKt.listen(androidx.media3.common.Player, kotlin.jvm.functions.Function2, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: androidx.media3.common.PlayerExtensionsKt$listen$2, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerExtensions.kt */
    @kotlin.Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0001\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerExtensionsKt$listen$2", f = "PlayerExtensions.kt", i = {}, l = {50}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<?>, Object> {
        final /* synthetic */ Function2<Player, Player.Events, Unit> $onEvents;
        final /* synthetic */ Player $this_listen;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(Player player, Function2<? super Player, ? super Player.Events, Unit> function2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$this_listen = player;
            this.$onEvents = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$this_listen, this.$onEvents, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<?> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (PlayerExtensionsKt.listenImpl(this.$this_listen, null, this.$onEvents, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            throw new KotlinNothingValueException();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x00aa, code lost:
    
        if (listenImpl(r6, r10, r9, r0) == r1) goto L25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x00ee, code lost:
    
        if (kotlinx.coroutines.BuildersKt.withContext(r2, r4, r0) == r1) goto L25;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object listenTo(androidx.media3.common.Player r6, int r7, int[] r8, kotlin.jvm.functions.Function2<? super androidx.media3.common.Player, ? super androidx.media3.common.Player.Events, kotlin.Unit> r9, kotlin.coroutines.Continuation<?> r10) {
        /*
            Method dump skipped, instruction units count: 247
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.media3.common.PlayerExtensionsKt.listenTo(androidx.media3.common.Player, int, int[], kotlin.jvm.functions.Function2, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: androidx.media3.common.PlayerExtensionsKt$listenTo$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerExtensions.kt */
    @kotlin.Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0001\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerExtensionsKt$listenTo$2", f = "PlayerExtensions.kt", i = {}, l = {88}, m = "invokeSuspend", n = {}, s = {})
    static final class C04692 extends SuspendLambda implements Function2<CoroutineScope, Continuation<?>, Object> {
        final /* synthetic */ Function2<Player, Player.Events, Unit> $onEvents;
        final /* synthetic */ Player.Events $playerEvents;
        final /* synthetic */ Player $this_listenTo;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C04692(Player player, Player.Events events, Function2<? super Player, ? super Player.Events, Unit> function2, Continuation<? super C04692> continuation) {
            super(2, continuation);
            this.$this_listenTo = player;
            this.$playerEvents = events;
            this.$onEvents = function2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C04692(this.$this_listenTo, this.$playerEvents, this.$onEvents, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<?> continuation) {
            return ((C04692) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (PlayerExtensionsKt.listenImpl(this.$this_listenTo, this.$playerEvents, this.$onEvents, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            throw new KotlinNothingValueException();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:33:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v1, types: [T, androidx.media3.common.PlayerListener] */
    public static final Object listenImpl(Player player, Player.Events events, Function2<? super Player, ? super Player.Events, Unit> function2, Continuation<?> continuation) throws Throwable {
        C04671 c04671;
        final Ref.ObjectRef objectRef;
        PlayerListener playerListener;
        Throwable th;
        if (continuation instanceof C04671) {
            c04671 = (C04671) continuation;
            if ((c04671.label & Integer.MIN_VALUE) != 0) {
                c04671.label -= Integer.MIN_VALUE;
            } else {
                c04671 = new C04671(continuation);
            }
        } else {
            c04671 = new C04671(continuation);
        }
        Object obj = c04671.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c04671.label;
        PlayerListener playerListener2 = null;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            objectRef = new Ref.ObjectRef();
            try {
                c04671.L$0 = player;
                c04671.L$1 = events;
                c04671.L$2 = function2;
                c04671.L$3 = objectRef;
                c04671.I$0 = 0;
                c04671.label = 1;
                CancellableContinuationImpl cancellableContinuationImpl = new CancellableContinuationImpl(IntrinsicsKt.intercepted(c04671), 1);
                cancellableContinuationImpl.initCancellability();
                CancellableContinuationImpl cancellableContinuationImpl2 = cancellableContinuationImpl;
                objectRef.element = new PlayerListener(events, function2, cancellableContinuationImpl2);
                cancellableContinuationImpl2.invokeOnCancellation(new Function1<Throwable, Unit>() { // from class: androidx.media3.common.PlayerExtensionsKt$listenImpl$2$1
                    @Override // kotlin.jvm.functions.Function1
                    public /* bridge */ /* synthetic */ Unit invoke(Throwable th2) {
                        invoke2(th2);
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                    public final void invoke2(Throwable th2) {
                        PlayerListener playerListener3;
                        if (objectRef.element == null) {
                            Intrinsics.throwUninitializedPropertyAccessException(ServiceSpecificExtraArgs.CastExtraArgs.LISTENER);
                            playerListener3 = null;
                        } else {
                            playerListener3 = objectRef.element;
                        }
                        playerListener3.getIsCancelled().set(true);
                    }
                });
                if (objectRef.element == 0) {
                    Intrinsics.throwUninitializedPropertyAccessException(ServiceSpecificExtraArgs.CastExtraArgs.LISTENER);
                    playerListener = null;
                } else {
                    playerListener = (PlayerListener) objectRef.element;
                }
                player.addListener(playerListener);
                Object result = cancellableContinuationImpl.getResult();
                if (result == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    DebugProbesKt.probeCoroutineSuspended(c04671);
                }
                if (result == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } catch (Throwable th2) {
                th = th2;
                if (objectRef.element == 0) {
                    Intrinsics.throwUninitializedPropertyAccessException(ServiceSpecificExtraArgs.CastExtraArgs.LISTENER);
                } else {
                    playerListener2 = (PlayerListener) objectRef.element;
                }
                player.removeListener(playerListener2);
                throw th;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i2 = c04671.I$0;
            Ref.ObjectRef objectRef2 = (Ref.ObjectRef) c04671.L$3;
            Player player2 = (Player) c04671.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                objectRef = objectRef2;
                player = player2;
            } catch (Throwable th3) {
                th = th3;
                objectRef = objectRef2;
                player = player2;
                if (objectRef.element == 0) {
                    Intrinsics.throwUninitializedPropertyAccessException(ServiceSpecificExtraArgs.CastExtraArgs.LISTENER);
                } else {
                    playerListener2 = (PlayerListener) objectRef.element;
                }
                player.removeListener(playerListener2);
                throw th;
            }
        }
        throw new KotlinNothingValueException();
    }
}
