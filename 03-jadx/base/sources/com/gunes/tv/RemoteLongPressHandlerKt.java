package com.gunes.tv;

import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RemoteLongPressHandler.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a4\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\u0016\b\u0002\u0010\b\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n\u0018\u00010\tH\u0000\u001a \u0010\u000b\u001a\u00020\n*\u00020\u00042\u0012\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\r0\tH\u0000\u001a\f\u0010\u000e\u001a\u00020\n*\u00020\u0004H\u0000\u001a.\u0010\u000f\u001a\u00020\u0003*\u00020\u00042\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\u0010\b\u0002\u0010\b\u001a\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u0010H\u0000\u001a\f\u0010\u0011\u001a\u00020\r*\u00020\u0004H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"DEFAULT_LONG_PRESS_TIMEOUT_MS", "", "createRemoteLongPressHandler", "Lcom/gunes/tv/RemoteLongPressHandler;", "Landroid/view/View;", "supportedKeys", "", "", "onLongPress", "Lkotlin/Function1;", "", "setConsistentLongClickListener", "onLongClick", "", "clearConsistentLongClickListener", "enableRemoteLongClickFallback", "Lkotlin/Function0;", "dispatchConsistentLongClick", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class RemoteLongPressHandlerKt {
    private static final long DEFAULT_LONG_PRESS_TIMEOUT_MS = 500;

    public static /* synthetic */ RemoteLongPressHandler createRemoteLongPressHandler$default(View view, Set set, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            set = RemoteLongPressHandler.INSTANCE.getCENTER_KEYS();
        }
        if ((i & 2) != 0) {
            function1 = null;
        }
        return createRemoteLongPressHandler(view, set, function1);
    }

    public static final RemoteLongPressHandler createRemoteLongPressHandler(final View view, Set<Integer> supportedKeys, final Function1<? super Integer, Unit> function1) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Intrinsics.checkNotNullParameter(supportedKeys, "supportedKeys");
        return new RemoteLongPressHandler(view, supportedKeys, new Function1() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return RemoteLongPressHandlerKt.createRemoteLongPressHandler$lambda$0(function1, view, ((Integer) obj).intValue());
            }
        }, 0L, 8, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit createRemoteLongPressHandler$lambda$0(Function1 function1, View view, int i) {
        if (function1 != null) {
            function1.invoke(Integer.valueOf(i));
        } else {
            dispatchConsistentLongClick(view);
        }
        return Unit.INSTANCE;
    }

    public static final void setConsistentLongClickListener(View view, final Function1<? super View, Boolean> onLongClick) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Intrinsics.checkNotNullParameter(onLongClick, "onLongClick");
        clearConsistentLongClickListener(view);
        final TouchLongPressHandler touchLongPressHandler = new TouchLongPressHandler(view, 0L, 2, null);
        final View.OnLongClickListener onLongClickListener = new View.OnLongClickListener() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda2
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return RemoteLongPressHandlerKt.setConsistentLongClickListener$lambda$0(onLongClick, view2);
            }
        };
        view.setTag(R.id.tag_touch_long_press_handler, touchLongPressHandler);
        view.setTag(R.id.tag_consistent_long_click_callback, onLongClickListener);
        view.setLongClickable(true);
        view.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda3
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view2) {
                return RemoteLongPressHandlerKt.setConsistentLongClickListener$lambda$1(touchLongPressHandler, onLongClickListener, view2);
            }
        });
        view.setOnTouchListener(new View.OnTouchListener() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda4
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return RemoteLongPressHandlerKt.setConsistentLongClickListener$lambda$2(touchLongPressHandler, view2, motionEvent);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setConsistentLongClickListener$lambda$0(Function1 function1, View view) {
        Intrinsics.checkNotNull(view);
        return ((Boolean) function1.invoke(view)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setConsistentLongClickListener$lambda$1(TouchLongPressHandler touchLongPressHandler, final View.OnLongClickListener onLongClickListener, final View view) {
        return touchLongPressHandler.handleFrameworkLongClick(new Function0() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(onLongClickListener.onLongClick(view));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setConsistentLongClickListener$lambda$2(TouchLongPressHandler touchLongPressHandler, View view, MotionEvent motionEvent) {
        Intrinsics.checkNotNull(motionEvent);
        return touchLongPressHandler.handleTouch(motionEvent);
    }

    public static final void clearConsistentLongClickListener(View view) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Object tag = view.getTag(R.id.tag_touch_long_press_handler);
        TouchLongPressHandler touchLongPressHandler = tag instanceof TouchLongPressHandler ? (TouchLongPressHandler) tag : null;
        if (touchLongPressHandler != null) {
            touchLongPressHandler.dispose();
        }
        view.setTag(R.id.tag_touch_long_press_handler, null);
        view.setTag(R.id.tag_consistent_long_click_callback, null);
        view.setOnLongClickListener(null);
        view.setOnTouchListener(null);
    }

    public static /* synthetic */ RemoteLongPressHandler enableRemoteLongClickFallback$default(View view, Set set, Function0 function0, int i, Object obj) {
        if ((i & 1) != 0) {
            set = RemoteLongPressHandler.INSTANCE.getCENTER_KEYS();
        }
        if ((i & 2) != 0) {
            function0 = null;
        }
        return enableRemoteLongClickFallback(view, set, function0);
    }

    public static final RemoteLongPressHandler enableRemoteLongClickFallback(View view, Set<Integer> supportedKeys, final Function0<Unit> function0) {
        Intrinsics.checkNotNullParameter(view, "<this>");
        Intrinsics.checkNotNullParameter(supportedKeys, "supportedKeys");
        final RemoteLongPressHandler remoteLongPressHandlerCreateRemoteLongPressHandler = createRemoteLongPressHandler(view, supportedKeys, function0 != null ? new Function1() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda5
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return RemoteLongPressHandlerKt.enableRemoteLongClickFallback$lambda$0$0(function0, ((Integer) obj).intValue());
            }
        } : null);
        view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.RemoteLongPressHandlerKt$$ExternalSyntheticLambda6
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return RemoteLongPressHandlerKt.enableRemoteLongClickFallback$lambda$1(remoteLongPressHandlerCreateRemoteLongPressHandler, view2, i, keyEvent);
            }
        });
        return remoteLongPressHandlerCreateRemoteLongPressHandler;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit enableRemoteLongClickFallback$lambda$0$0(Function0 function0, int i) {
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean enableRemoteLongClickFallback$lambda$1(RemoteLongPressHandler remoteLongPressHandler, View view, int i, KeyEvent keyEvent) {
        Intrinsics.checkNotNull(keyEvent);
        return remoteLongPressHandler.handle(i, keyEvent);
    }

    private static final boolean dispatchConsistentLongClick(View view) {
        Object tag = view.getTag(R.id.tag_consistent_long_click_callback);
        View.OnLongClickListener onLongClickListener = tag instanceof View.OnLongClickListener ? (View.OnLongClickListener) tag : null;
        if (onLongClickListener != null) {
            return onLongClickListener.onLongClick(view);
        }
        return view.performLongClick();
    }
}
