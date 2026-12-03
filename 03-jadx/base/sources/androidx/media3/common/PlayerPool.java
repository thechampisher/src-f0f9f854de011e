package androidx.media3.common;

import android.os.Looper;
import androidx.media3.common.Player;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CancellationException;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ReceiveChannel;

/* JADX INFO: compiled from: PlayerPool.kt */
/* JADX INFO: loaded from: classes6.dex */
@kotlin.Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u0000*\b\b\u0000\u0010\u0001*\u00020\u00022\u00020\u0003B\u001d\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00028\u00000\u0007¢\u0006\u0004\b\b\u0010\tJ\b\u0010\u0012\u001a\u00020\u0013H\u0002J\u000e\u0010\u0014\u001a\u00028\u0000H\u0086@¢\u0006\u0002\u0010\u0015J!\u0010\u0016\u001a\u00020\u00132\u0017\u0010\u0017\u001a\u0013\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00130\u0018¢\u0006\u0002\b\u0019H\u0007J!\u0010\u001a\u001a\u00020\u00132\u0017\u0010\u0017\u001a\u0013\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00130\u0018¢\u0006\u0002\b\u0019H\u0007J\u0013\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00028\u0000¢\u0006\u0002\u0010\u001dJ\u0006\u0010\u001e\u001a\u00020\u0013R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\b\u0012\u0004\u0012\u00028\u00000\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00028\u00000\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\f\u001a\b\u0012\u0004\u0012\u00028\u00000\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\b\u0012\u0004\u0012\u00028\u00000\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Landroidx/media3/common/PlayerPool;", "T", "Landroidx/media3/common/Player;", "", "poolCapacity", "", "playerFactory", "Lkotlin/Function0;", "<init>", "(ILkotlin/jvm/functions/Function0;)V", "availablePlayers", "Lkotlinx/coroutines/channels/Channel;", "allPlayers", "", "activePlayers", "", "isReleased", "", "verifyMainThread", "", "acquire", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "executeForAll", "action", "Lkotlin/Function1;", "Lkotlin/ExtensionFunctionType;", "executeForAcquired", "yield", "player", "(Landroidx/media3/common/Player;)V", "release", "lib-common-ktx"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlayerPool<T extends Player> {
    private final Set<T> activePlayers;
    private final List<T> allPlayers;
    private final Channel<T> availablePlayers;
    private boolean isReleased;
    private final Function0<T> playerFactory;
    private final int poolCapacity;

    /* JADX INFO: renamed from: androidx.media3.common.PlayerPool$acquire$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerPool.kt */
    @kotlin.Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "androidx.media3.common.PlayerPool", f = "PlayerPool.kt", i = {}, l = {76}, m = "acquire", n = {}, s = {})
    static final class AnonymousClass1 extends ContinuationImpl {
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ PlayerPool<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(PlayerPool<T> playerPool, Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
            this.this$0 = playerPool;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.acquire(this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PlayerPool(int i, Function0<? extends T> playerFactory) {
        Intrinsics.checkNotNullParameter(playerFactory, "playerFactory");
        this.poolCapacity = i;
        this.playerFactory = playerFactory;
        if (i <= 0) {
            throw new IllegalArgumentException("poolCapacity must be greater than 0".toString());
        }
        this.availablePlayers = ChannelKt.Channel$default(Integer.MAX_VALUE, null, null, 6, null);
        this.allPlayers = new ArrayList();
        this.activePlayers = new LinkedHashSet();
    }

    private final void verifyMainThread() {
        if (!Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            throw new IllegalStateException("PlayerPool methods must be called from the main thread".toString());
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public final Object acquire(Continuation<? super T> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(this, continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(this, continuation);
        }
        Object objReceive = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(objReceive);
            verifyMainThread();
            if (this.isReleased) {
                throw new IllegalStateException("PlayerPool is already released".toString());
            }
            Player player = (Player) ChannelResult.m12981getOrNullimpl(this.availablePlayers.mo12969tryReceivePtdJZtk());
            if (player != null) {
                this.activePlayers.add((T) player);
                return player;
            }
            if (this.allPlayers.size() < this.poolCapacity) {
                T tInvoke = this.playerFactory.invoke();
                this.allPlayers.add(tInvoke);
                this.activePlayers.add(tInvoke);
                return tInvoke;
            }
            Channel<T> channel = this.availablePlayers;
            anonymousClass1.label = 1;
            objReceive = channel.receive(anonymousClass1);
            if (objReceive == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(objReceive);
        }
        Player player2 = (Player) objReceive;
        this.activePlayers.add((T) player2);
        return player2;
    }

    public final void executeForAll(Function1<? super T, Unit> action) {
        Intrinsics.checkNotNullParameter(action, "action");
        verifyMainThread();
        Iterator<T> it = this.allPlayers.iterator();
        while (it.hasNext()) {
            action.invoke((Player) it.next());
        }
    }

    public final void executeForAcquired(Function1<? super T, Unit> action) {
        Intrinsics.checkNotNullParameter(action, "action");
        verifyMainThread();
        Iterator<T> it = this.activePlayers.iterator();
        while (it.hasNext()) {
            action.invoke((Player) it.next());
        }
    }

    public final void yield(T player) {
        Intrinsics.checkNotNullParameter(player, "player");
        verifyMainThread();
        if (this.activePlayers.remove(player)) {
            player.setPlayWhenReady(false);
            player.stop();
            player.clearMediaItems();
            this.availablePlayers.mo10130trySendJP2dKIU(player);
        }
    }

    public final void release() {
        verifyMainThread();
        this.isReleased = true;
        Iterator<T> it = this.allPlayers.iterator();
        while (it.hasNext()) {
            ((Player) it.next()).release();
        }
        this.allPlayers.clear();
        this.activePlayers.clear();
        ReceiveChannel.DefaultImpls.cancel$default((ReceiveChannel) this.availablePlayers, (CancellationException) null, 1, (Object) null);
    }
}
