package com.gunes.tv;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import androidx.core.view.ViewCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: UiColorDrawables.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0007\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J@\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0001\u0010\b\u001a\u00020\t2\b\b\u0001\u0010\n\u001a\u00020\t2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\t2\b\b\u0002\u0010\u000e\u001a\u00020\tJ6\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0001\u0010\n\u001a\u00020\t2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\t2\b\b\u0002\u0010\u000e\u001a\u00020\tJ\"\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0006\u001a\u00020\u00072\b\b\u0001\u0010\u0012\u001a\u00020\t2\b\b\u0002\u0010\u000b\u001a\u00020\fJ\u001a\u0010\u0013\u001a\u00020\t2\b\b\u0001\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\fH\u0003J\u0014\u0010\u0015\u001a\u00020\f*\u00020\u00072\u0006\u0010\u0016\u001a\u00020\fH\u0002J\u0014\u0010\u0017\u001a\u00020\t*\u00020\u00072\u0006\u0010\u0016\u001a\u00020\fH\u0002¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/UiColorDrawables;", "", "<init>", "()V", "buildCardBackgroundSelector", "Landroid/graphics/drawable/StateListDrawable;", "context", "Landroid/content/Context;", "backgroundColor", "", "borderColor", "cornerRadiusDp", "", "normalStrokeDp", "focusedStrokeDp", "buildCardOverlaySelector", "buildRoundedRect", "Landroid/graphics/drawable/GradientDrawable;", "color", "withAlpha", "alphaFraction", "dp", "value", "dpInt", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UiColorDrawables {
    public static final int $stable = 0;
    public static final UiColorDrawables INSTANCE = new UiColorDrawables();

    private UiColorDrawables() {
    }

    public static /* synthetic */ StateListDrawable buildCardBackgroundSelector$default(UiColorDrawables uiColorDrawables, Context context, int i, int i2, float f, int i3, int i4, int i5, Object obj) {
        if ((i5 & 8) != 0) {
            f = 8.0f;
        }
        float f2 = f;
        if ((i5 & 16) != 0) {
            i3 = 1;
        }
        int i6 = i3;
        if ((i5 & 32) != 0) {
            i4 = 3;
        }
        return uiColorDrawables.buildCardBackgroundSelector(context, i, i2, f2, i6, i4);
    }

    public final StateListDrawable buildCardBackgroundSelector(Context context, int backgroundColor, int borderColor, float cornerRadiusDp, int normalStrokeDp, int focusedStrokeDp) {
        Intrinsics.checkNotNullParameter(context, "context");
        float fDp = dp(context, cornerRadiusDp);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(fDp);
        gradientDrawable.setColor(backgroundColor);
        UiColorDrawables uiColorDrawables = INSTANCE;
        gradientDrawable.setStroke(uiColorDrawables.dpInt(context, normalStrokeDp), borderColor);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(0);
        gradientDrawable2.setCornerRadius(fDp);
        gradientDrawable2.setColor(uiColorDrawables.withAlpha(backgroundColor, 0.95f));
        gradientDrawable2.setStroke(uiColorDrawables.dpInt(context, focusedStrokeDp), borderColor);
        StateListDrawable stateListDrawable = new StateListDrawable();
        GradientDrawable gradientDrawable3 = gradientDrawable2;
        stateListDrawable.addState(new int[]{android.R.attr.state_focused}, gradientDrawable3);
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, gradientDrawable3);
        stateListDrawable.addState(new int[0], gradientDrawable);
        return stateListDrawable;
    }

    public static /* synthetic */ StateListDrawable buildCardOverlaySelector$default(UiColorDrawables uiColorDrawables, Context context, int i, float f, int i2, int i3, int i4, Object obj) {
        if ((i4 & 4) != 0) {
            f = 8.0f;
        }
        float f2 = f;
        if ((i4 & 8) != 0) {
            i2 = 1;
        }
        int i5 = i2;
        if ((i4 & 16) != 0) {
            i3 = 4;
        }
        return uiColorDrawables.buildCardOverlaySelector(context, i, f2, i5, i3);
    }

    public final StateListDrawable buildCardOverlaySelector(Context context, int borderColor, float cornerRadiusDp, int normalStrokeDp, int focusedStrokeDp) {
        Intrinsics.checkNotNullParameter(context, "context");
        float fDp = dp(context, cornerRadiusDp);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(fDp);
        gradientDrawable.setColor(0);
        UiColorDrawables uiColorDrawables = INSTANCE;
        gradientDrawable.setStroke(uiColorDrawables.dpInt(context, normalStrokeDp), borderColor);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(0);
        gradientDrawable2.setCornerRadius(fDp);
        gradientDrawable2.setColor(uiColorDrawables.withAlpha(borderColor, 0.1f));
        gradientDrawable2.setStroke(uiColorDrawables.dpInt(context, focusedStrokeDp), borderColor);
        StateListDrawable stateListDrawable = new StateListDrawable();
        GradientDrawable gradientDrawable3 = gradientDrawable2;
        stateListDrawable.addState(new int[]{android.R.attr.state_focused}, gradientDrawable3);
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, gradientDrawable3);
        stateListDrawable.addState(new int[0], gradientDrawable);
        return stateListDrawable;
    }

    public static /* synthetic */ GradientDrawable buildRoundedRect$default(UiColorDrawables uiColorDrawables, Context context, int i, float f, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            f = 6.0f;
        }
        return uiColorDrawables.buildRoundedRect(context, i, f);
    }

    public final GradientDrawable buildRoundedRect(Context context, int color, float cornerRadiusDp) {
        Intrinsics.checkNotNullParameter(context, "context");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(INSTANCE.dp(context, cornerRadiusDp));
        gradientDrawable.setColor(color);
        return gradientDrawable;
    }

    private final int withAlpha(int color, float alphaFraction) {
        return (color & ViewCompat.MEASURED_SIZE_MASK) | (((int) (RangesKt.coerceIn(alphaFraction, 0.0f, 1.0f) * 255)) << 24);
    }

    private final float dp(Context context, float f) {
        return f * context.getResources().getDisplayMetrics().density;
    }

    private final int dpInt(Context context, float f) {
        return RangesKt.coerceAtLeast((int) dp(context, f), 1);
    }
}
