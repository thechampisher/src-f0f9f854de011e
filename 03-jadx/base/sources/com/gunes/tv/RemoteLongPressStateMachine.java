package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: RemoteLongPressHandler.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\b\u0001\u0018\u00002\u00020\u0001B\u0011\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u001e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\nJ\u000e\u0010\u0010\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u0007J\u000e\u0010\u0011\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u0007J\u000e\u0010\u0012\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u0007J\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\bR\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lcom/gunes/tv/RemoteLongPressStateMachine;", "", "timeoutMs", "", "<init>", "(J)V", "activeKeyCode", "", "Ljava/lang/Integer;", "longPressTriggered", "", "onKeyDown", "Lcom/gunes/tv/RemoteLongPressDecision;", "keyCode", "repeatCount", "isLongPress", "onKeyUp", "onTimeout", "forceLongPress", "cancel", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class RemoteLongPressStateMachine {
    public static final int $stable = 8;
    private Integer activeKeyCode;
    private boolean longPressTriggered;
    private final long timeoutMs;

    public RemoteLongPressStateMachine() {
        this(0L, 1, null);
    }

    public RemoteLongPressStateMachine(long j) {
        this.timeoutMs = j;
    }

    public /* synthetic */ RemoteLongPressStateMachine(long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? 500L : j);
    }

    public final RemoteLongPressDecision onKeyDown(int keyCode, int repeatCount, boolean isLongPress) {
        Integer num = this.activeKeyCode;
        boolean z = num != null && (num == null || num.intValue() != keyCode);
        if (z) {
            this.activeKeyCode = null;
            this.longPressTriggered = false;
        }
        Integer num2 = this.activeKeyCode;
        if (num2 == null || num2.intValue() != keyCode) {
            this.activeKeyCode = Integer.valueOf(keyCode);
            this.longPressTriggered = false;
            return new RemoteLongPressDecision(false, z, Long.valueOf(this.timeoutMs), false, 9, null);
        }
        boolean z2 = this.longPressTriggered;
        if (!z2 && (isLongPress || repeatCount > 0)) {
            this.longPressTriggered = true;
            return new RemoteLongPressDecision(true, true, null, true, 4, null);
        }
        if (z2 || repeatCount > 0) {
            return new RemoteLongPressDecision(true, false, null, false, 14, null);
        }
        return new RemoteLongPressDecision(false, false, null, false, 15, null);
    }

    public final RemoteLongPressDecision onKeyUp(int keyCode) {
        Integer num = this.activeKeyCode;
        if (num == null || num.intValue() != keyCode) {
            return new RemoteLongPressDecision(false, false, null, false, 15, null);
        }
        boolean z = this.longPressTriggered;
        this.activeKeyCode = null;
        this.longPressTriggered = false;
        return new RemoteLongPressDecision(z, true, null, false, 12, null);
    }

    public final RemoteLongPressDecision onTimeout(int keyCode) {
        Integer num = this.activeKeyCode;
        if (num == null || num.intValue() != keyCode || this.longPressTriggered) {
            return new RemoteLongPressDecision(false, false, null, false, 15, null);
        }
        this.longPressTriggered = true;
        return new RemoteLongPressDecision(true, false, null, true, 6, null);
    }

    public final RemoteLongPressDecision forceLongPress(int keyCode) {
        Integer num = this.activeKeyCode;
        if (num == null || num.intValue() != keyCode) {
            this.activeKeyCode = Integer.valueOf(keyCode);
        }
        if (this.longPressTriggered) {
            return new RemoteLongPressDecision(true, true, null, false, 12, null);
        }
        this.longPressTriggered = true;
        return new RemoteLongPressDecision(true, true, null, true, 4, null);
    }

    public final void cancel() {
        this.activeKeyCode = null;
        this.longPressTriggered = false;
    }
}
