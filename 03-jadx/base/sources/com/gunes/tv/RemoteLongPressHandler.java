package com.gunes.tv;

import android.view.KeyEvent;
import android.view.View;
import android.view.ViewConfiguration;
import androidx.core.app.NotificationCompat;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.SetsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RemoteLongPressHandler.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0001\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB;\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\b\u0012\b\b\u0002\u0010\n\u001a\u00020\u000b¢\u0006\u0004\b\f\u0010\rJ\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0018J\u000e\u0010\u0019\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0006J\u0006\u0010\u001a\u001a\u00020\tJ\u0018\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0016\u001a\u00020\u0006H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\t0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0010\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001f"}, d2 = {"Lcom/gunes/tv/RemoteLongPressHandler;", "", "hostView", "Landroid/view/View;", "supportedKeys", "", "", "onLongPress", "Lkotlin/Function1;", "", "timeoutMs", "", "<init>", "(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;J)V", "stateMachine", "Lcom/gunes/tv/RemoteLongPressStateMachine;", "scheduledKeyCode", "Ljava/lang/Integer;", "timeoutRunnable", "Ljava/lang/Runnable;", "handle", "", "keyCode", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "forceLongPress", "cancel", "applyDecision", "decision", "Lcom/gunes/tv/RemoteLongPressDecision;", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RemoteLongPressHandler {
    private final View hostView;
    private final Function1<Integer, Unit> onLongPress;
    private Integer scheduledKeyCode;
    private final RemoteLongPressStateMachine stateMachine;
    private final Set<Integer> supportedKeys;
    private final Runnable timeoutRunnable;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;
    private static final Set<Integer> CENTER_KEYS = SetsKt.setOf((Object[]) new Integer[]{23, 66});
    private static final Set<Integer> DPAD_KEYS = SetsKt.setOf((Object[]) new Integer[]{21, 22, 19, 20, 23, 66});

    /* JADX WARN: Multi-variable type inference failed */
    public RemoteLongPressHandler(View hostView, Set<Integer> supportedKeys, Function1<? super Integer, Unit> onLongPress, long j) {
        Intrinsics.checkNotNullParameter(hostView, "hostView");
        Intrinsics.checkNotNullParameter(supportedKeys, "supportedKeys");
        Intrinsics.checkNotNullParameter(onLongPress, "onLongPress");
        this.hostView = hostView;
        this.supportedKeys = supportedKeys;
        this.onLongPress = onLongPress;
        this.stateMachine = new RemoteLongPressStateMachine(j);
        this.timeoutRunnable = new Runnable() { // from class: com.gunes.tv.RemoteLongPressHandler$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                RemoteLongPressHandler.timeoutRunnable$lambda$0(this.f$0);
            }
        };
    }

    public /* synthetic */ RemoteLongPressHandler(View view, Set set, Function1 function1, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(view, set, function1, (i & 8) != 0 ? ViewConfiguration.getLongPressTimeout() : j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void timeoutRunnable$lambda$0(RemoteLongPressHandler remoteLongPressHandler) {
        Integer num = remoteLongPressHandler.scheduledKeyCode;
        if (num != null) {
            int iIntValue = num.intValue();
            remoteLongPressHandler.scheduledKeyCode = null;
            remoteLongPressHandler.applyDecision(remoteLongPressHandler.stateMachine.onTimeout(iIntValue), iIntValue);
        }
    }

    public final boolean handle(int keyCode, KeyEvent event) {
        RemoteLongPressDecision remoteLongPressDecisionOnKeyDown;
        Intrinsics.checkNotNullParameter(event, "event");
        if (!this.supportedKeys.contains(Integer.valueOf(keyCode))) {
            return false;
        }
        int action = event.getAction();
        if (action == 0) {
            ConsistentLongClickState.INSTANCE.onRemoteKeyDown(keyCode, event.getRepeatCount());
        } else if (action == 1) {
            ConsistentLongClickState.INSTANCE.onRemoteKeyUp(keyCode);
        }
        int action2 = event.getAction();
        if (action2 == 0) {
            remoteLongPressDecisionOnKeyDown = this.stateMachine.onKeyDown(keyCode, event.getRepeatCount(), event.isLongPress());
        } else {
            if (action2 != 1) {
                return false;
            }
            remoteLongPressDecisionOnKeyDown = this.stateMachine.onKeyUp(keyCode);
        }
        return applyDecision(remoteLongPressDecisionOnKeyDown, keyCode);
    }

    public final boolean forceLongPress(int keyCode) {
        if (!this.supportedKeys.contains(Integer.valueOf(keyCode))) {
            return false;
        }
        ConsistentLongClickState.INSTANCE.onRemoteKeyDown(keyCode, 0);
        return applyDecision(this.stateMachine.forceLongPress(keyCode), keyCode);
    }

    public final void cancel() {
        if (this.scheduledKeyCode != null) {
            this.hostView.removeCallbacks(this.timeoutRunnable);
            this.scheduledKeyCode = null;
        }
        this.stateMachine.cancel();
    }

    private final boolean applyDecision(RemoteLongPressDecision decision, int keyCode) {
        if (decision.getCancelPending() && this.scheduledKeyCode != null) {
            this.hostView.removeCallbacks(this.timeoutRunnable);
            this.scheduledKeyCode = null;
        }
        Long scheduleDelayMs = decision.getScheduleDelayMs();
        if (scheduleDelayMs != null) {
            long jLongValue = scheduleDelayMs.longValue();
            if (this.scheduledKeyCode != null) {
                this.hostView.removeCallbacks(this.timeoutRunnable);
            }
            this.scheduledKeyCode = Integer.valueOf(keyCode);
            this.hostView.postDelayed(this.timeoutRunnable, jLongValue);
        }
        if (decision.getTriggerLongPress() && ConsistentLongClickState.INSTANCE.claimForRemoteLongClick(keyCode)) {
            this.onLongPress.invoke(Integer.valueOf(keyCode));
        }
        return decision.getConsume();
    }

    /* JADX INFO: compiled from: RemoteLongPressHandler.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\"\n\u0002\u0010\b\n\u0002\b\u0005\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u000b"}, d2 = {"Lcom/gunes/tv/RemoteLongPressHandler$Companion;", "", "<init>", "()V", "CENTER_KEYS", "", "", "getCENTER_KEYS", "()Ljava/util/Set;", "DPAD_KEYS", "getDPAD_KEYS", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final Set<Integer> getCENTER_KEYS() {
            return RemoteLongPressHandler.CENTER_KEYS;
        }

        public final Set<Integer> getDPAD_KEYS() {
            return RemoteLongPressHandler.DPAD_KEYS;
        }
    }
}
