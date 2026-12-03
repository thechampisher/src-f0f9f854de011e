package com.gunes.tv;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import androidx.core.app.NotificationCompat;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RemoteLongPressHandler.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000S\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0004*\u0001\u0013\b\u0002\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u000e\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0018\u001a\u00020\u0019J\u0014\u0010\u001a\u001a\u00020\u000f2\f\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u000f0\u001cJ\u0006\u0010\u001d\u001a\u00020\u001eJ\u0006\u0010\u001f\u001a\u00020\u001eJ\b\u0010 \u001a\u00020\u001eH\u0002J\b\u0010!\u001a\u00020\u001eH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\""}, d2 = {"Lcom/gunes/tv/TouchLongPressHandler;", "", "hostView", "Landroid/view/View;", "timeoutMs", "", "<init>", "(Landroid/view/View;J)V", "touchSlop", "", "activePointerId", "", "downX", "downY", "longPressTriggered", "", "dispatchingFallback", "isTimeoutScheduled", "detachListener", "com/gunes/tv/TouchLongPressHandler$detachListener$1", "Lcom/gunes/tv/TouchLongPressHandler$detachListener$1;", "timeoutRunnable", "Ljava/lang/Runnable;", "handleTouch", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "handleFrameworkLongClick", "onLongClick", "Lkotlin/Function0;", "cancel", "", "dispose", "scheduleTimeout", "cancelPendingTimeout", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final class TouchLongPressHandler {
    private int activePointerId;
    private final TouchLongPressHandler$detachListener$1 detachListener;
    private boolean dispatchingFallback;
    private float downX;
    private float downY;
    private final View hostView;
    private boolean isTimeoutScheduled;
    private boolean longPressTriggered;
    private final long timeoutMs;
    private final Runnable timeoutRunnable;
    private final float touchSlop;

    /* JADX WARN: Type inference failed for: r3v6, types: [com.gunes.tv.TouchLongPressHandler$detachListener$1] */
    public TouchLongPressHandler(View hostView, long j) {
        Intrinsics.checkNotNullParameter(hostView, "hostView");
        this.hostView = hostView;
        this.timeoutMs = j;
        this.touchSlop = ViewConfiguration.get(hostView.getContext()).getScaledTouchSlop();
        this.activePointerId = -1;
        ?? r3 = new View.OnAttachStateChangeListener() { // from class: com.gunes.tv.TouchLongPressHandler$detachListener$1
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View v) {
                Intrinsics.checkNotNullParameter(v, "v");
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View v) {
                Intrinsics.checkNotNullParameter(v, "v");
                this.this$0.cancel();
            }
        };
        this.detachListener = r3;
        this.timeoutRunnable = new Runnable() { // from class: com.gunes.tv.TouchLongPressHandler$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                TouchLongPressHandler.timeoutRunnable$lambda$0(this.f$0);
            }
        };
        hostView.addOnAttachStateChangeListener((View.OnAttachStateChangeListener) r3);
    }

    public /* synthetic */ TouchLongPressHandler(View view, long j, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(view, (i & 2) != 0 ? ViewConfiguration.getLongPressTimeout() : j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void timeoutRunnable$lambda$0(TouchLongPressHandler touchLongPressHandler) {
        touchLongPressHandler.isTimeoutScheduled = false;
        if (touchLongPressHandler.activePointerId == -1 || touchLongPressHandler.longPressTriggered) {
            return;
        }
        touchLongPressHandler.dispatchingFallback = true;
        touchLongPressHandler.hostView.performHapticFeedback(0);
        touchLongPressHandler.hostView.performLongClick();
        touchLongPressHandler.dispatchingFallback = false;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x005f  */
    public final boolean handleTouch(MotionEvent event) {
        int actionIndex;
        Intrinsics.checkNotNullParameter(event, "event");
        int actionMasked = event.getActionMasked();
        if (actionMasked == 0) {
            this.activePointerId = event.getPointerId(0);
            this.downX = event.getX();
            this.downY = event.getY();
            this.longPressTriggered = false;
            scheduleTimeout();
        } else if (actionMasked == 1) {
            cancel();
        } else if (actionMasked == 2) {
            int i = this.activePointerId;
            if (i == -1) {
                return false;
            }
            int iFindPointerIndex = event.findPointerIndex(i);
            if (iFindPointerIndex == -1) {
                cancel();
                return false;
            }
            float fAbs = Math.abs(event.getX(iFindPointerIndex) - this.downX);
            float fAbs2 = Math.abs(event.getY(iFindPointerIndex) - this.downY);
            float f = this.touchSlop;
            if (fAbs > f || fAbs2 > f) {
                cancelPendingTimeout();
            }
        } else if (actionMasked != 3) {
            if (actionMasked == 6 && (actionIndex = event.getActionIndex()) >= 0 && event.getPointerId(actionIndex) == this.activePointerId) {
                cancel();
            }
        } else {
            cancel();
        }
        return false;
    }

    public final boolean handleFrameworkLongClick(Function0<Boolean> onLongClick) {
        Intrinsics.checkNotNullParameter(onLongClick, "onLongClick");
        if (!ConsistentLongClickState.INSTANCE.claimForFrameworkLongClick()) {
            return true;
        }
        boolean z = this.activePointerId != -1;
        if (z && this.longPressTriggered && !this.dispatchingFallback) {
            cancelPendingTimeout();
            return true;
        }
        if (z) {
            this.longPressTriggered = true;
            cancelPendingTimeout();
        }
        return onLongClick.invoke().booleanValue();
    }

    public final void cancel() {
        cancelPendingTimeout();
        this.activePointerId = -1;
        this.longPressTriggered = false;
        this.dispatchingFallback = false;
    }

    public final void dispose() {
        cancel();
        this.hostView.removeOnAttachStateChangeListener(this.detachListener);
    }

    private final void scheduleTimeout() {
        cancelPendingTimeout();
        this.isTimeoutScheduled = true;
        this.hostView.postDelayed(this.timeoutRunnable, this.timeoutMs);
    }

    private final void cancelPendingTimeout() {
        if (this.isTimeoutScheduled) {
            this.hostView.removeCallbacks(this.timeoutRunnable);
            this.isTimeoutScheduled = false;
        }
    }
}
