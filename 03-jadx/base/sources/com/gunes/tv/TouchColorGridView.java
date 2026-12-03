package com.gunes.tv;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.app.NotificationCompat;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: TouchColorGridView.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u0007\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0011\b\u0007\u0018\u0000 E2\u00020\u0001:\u0001EB\u001d\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J(\u0010\"\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\u00192\u0006\u0010$\u001a\u00020\u00192\u0006\u0010%\u001a\u00020\u00192\u0006\u0010&\u001a\u00020\u0019H\u0014J\u0010\u0010'\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020)H\u0014J\u0010\u0010*\u001a\u00020\u001f2\u0006\u0010+\u001a\u00020,H\u0016J\u0018\u0010-\u001a\u00020\u001f2\u0006\u0010.\u001a\u00020\u00192\u0006\u0010+\u001a\u00020/H\u0016J\b\u00100\u001a\u00020\u001fH\u0016J\"\u00101\u001a\u00020\u001a2\u0006\u00102\u001a\u00020\u001f2\u0006\u00103\u001a\u00020\u00192\b\u00104\u001a\u0004\u0018\u000105H\u0014J\u0018\u00106\u001a\u00020\u001a2\u0006\u00107\u001a\u00020\u00102\b\b\u0002\u00108\u001a\u00020\u001fJ\u001a\u00109\u001a\u00020\u001a2\b\b\u0001\u0010:\u001a\u00020\u00192\b\b\u0002\u00108\u001a\u00020\u001fJ\u0012\u0010;\u001a\u00020\u00192\b\b\u0002\u0010<\u001a\u00020\u0019H\u0007J\b\u0010=\u001a\u00020\u001aH\u0002J\u0010\u0010>\u001a\u00020\u00102\u0006\u0010?\u001a\u00020\u0010H\u0002J\u001c\u0010@\u001a\u00020\u001f2\b\b\u0002\u0010A\u001a\u00020\u00102\b\b\u0002\u0010B\u001a\u00020\u0010H\u0002J\u0010\u0010C\u001a\u00020\u001a2\u0006\u0010D\u001a\u00020\u001fH\u0002R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u0010@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u001e\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u0010@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u000f\u001a\u00020\u0010@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0013R(\u0010\u0017\u001a\u0010\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u001a\u0018\u00010\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001b\u0010\u001c\"\u0004\b\u001d\u0010\u001eR\u001e\u0010 \u001a\u00020\u001f2\u0006\u0010\u000f\u001a\u00020\u001f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b \u0010!¨\u0006F"}, d2 = {"Lcom/gunes/tv/TouchColorGridView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "<init>", "(Landroid/content/Context;Landroid/util/AttributeSet;)V", "satPaint", "Landroid/graphics/Paint;", "valuePaint", "selectorFill", "selectorStroke", "focusStroke", "activeStroke", "value", "", "hue", "getHue", "()F", "saturation", "getSaturation", "getValue", "onColorChanged", "Lkotlin/Function1;", "", "", "getOnColorChanged", "()Lkotlin/jvm/functions/Function1;", "setOnColorChanged", "(Lkotlin/jvm/functions/Function1;)V", "", "isEditingSelection", "()Z", "onSizeChanged", "w", CmcdData.STREAMING_FORMAT_HLS, "oldw", "oldh", "onDraw", "canvas", "Landroid/graphics/Canvas;", "onTouchEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "onKeyDown", "keyCode", "Landroid/view/KeyEvent;", "performClick", "onFocusChanged", "gainFocus", "direction", "previouslyFocusedRect", "Landroid/graphics/Rect;", "setHue", "newHue", "emitChange", "setColor", "color", "getSelectedColor", "alpha", "updateShaders", "normalizeHue", TvContractCompat.PARAM_INPUT, "adjustSelection", "deltaSaturation", "deltaValue", "setEditingSelection", "enabled", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class TouchColorGridView extends View {
    private static final float DPAD_STEP = 0.05f;
    private final Paint activeStroke;
    private final Paint focusStroke;
    private float hue;
    private boolean isEditingSelection;
    private Function1<? super Integer, Unit> onColorChanged;
    private final Paint satPaint;
    private float saturation;
    private final Paint selectorFill;
    private final Paint selectorStroke;
    private float value;
    private final Paint valuePaint;
    public static final int $stable = 8;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public TouchColorGridView(Context context) {
        this(context, null, 2, 0 == true ? 1 : 0);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    private final float normalizeHue(float input) {
        float f = input % 360.0f;
        return f < 0.0f ? f + 360.0f : f;
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TouchColorGridView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Intrinsics.checkNotNullParameter(context, "context");
        this.satPaint = new Paint(1);
        this.valuePaint = new Paint(1);
        Paint paint = new Paint(1);
        paint.setStyle(Paint.Style.FILL);
        this.selectorFill = paint;
        Paint paint2 = new Paint(1);
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setStrokeWidth(context.getResources().getDisplayMetrics().density * 2.0f);
        paint2.setColor(-1);
        this.selectorStroke = paint2;
        Paint paint3 = new Paint(1);
        paint3.setStyle(Paint.Style.STROKE);
        paint3.setStrokeWidth(context.getResources().getDisplayMetrics().density * 2.0f);
        paint3.setColor(AppColors.INSTANCE.focus(context));
        this.focusStroke = paint3;
        Paint paint4 = new Paint(1);
        paint4.setStyle(Paint.Style.STROKE);
        paint4.setStrokeWidth(context.getResources().getDisplayMetrics().density * 4.0f);
        paint4.setColor(AppColors.INSTANCE.accent(context));
        this.activeStroke = paint4;
        this.saturation = 1.0f;
        this.value = 1.0f;
        setClickable(true);
        setFocusable(true);
        setFocusableInTouchMode(true);
    }

    public /* synthetic */ TouchColorGridView(Context context, AttributeSet attributeSet, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i & 2) != 0 ? null : attributeSet);
    }

    public final float getHue() {
        return this.hue;
    }

    public final float getSaturation() {
        return this.saturation;
    }

    public final float getValue() {
        return this.value;
    }

    public final Function1<Integer, Unit> getOnColorChanged() {
        return this.onColorChanged;
    }

    public final void setOnColorChanged(Function1<? super Integer, Unit> function1) {
        this.onColorChanged = function1;
    }

    /* JADX INFO: renamed from: isEditingSelection, reason: from getter */
    public final boolean getIsEditingSelection() {
        return this.isEditingSelection;
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        updateShaders();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Intrinsics.checkNotNullParameter(canvas, "canvas");
        super.onDraw(canvas);
        float width = getWidth();
        float height = getHeight();
        canvas.drawRect(0.0f, 0.0f, width, height, this.satPaint);
        canvas.drawRect(0.0f, 0.0f, width, height, this.valuePaint);
        float f = this.saturation * width;
        float f2 = (1.0f - this.value) * height;
        float f3 = getContext().getResources().getDisplayMetrics().density * 10.0f;
        this.selectorFill.setColor(getSelectedColor$default(this, 0, 1, null));
        canvas.drawCircle(f, f2, f3, this.selectorFill);
        canvas.drawCircle(f, f2, f3, this.selectorStroke);
        if (isFocused()) {
            float f4 = getContext().getResources().getDisplayMetrics().density * 2.0f;
            float f5 = 12.0f * getContext().getResources().getDisplayMetrics().density;
            canvas.drawRoundRect(f4, f4, width - f4, height - f4, f5, f5, this.isEditingSelection ? this.activeStroke : this.focusStroke);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        int actionMasked = event.getActionMasked();
        if (actionMasked == 0 || actionMasked == 2) {
            if (getWidth() <= 0 || getHeight() <= 0) {
                return false;
            }
            this.saturation = RangesKt.coerceIn(event.getX() / getWidth(), 0.0f, 1.0f);
            this.value = RangesKt.coerceIn(1.0f - (event.getY() / getHeight()), 0.0f, 1.0f);
            invalidate();
            Function1<? super Integer, Unit> function1 = this.onColorChanged;
            if (function1 != null) {
                function1.invoke(Integer.valueOf(getSelectedColor$default(this, 0, 1, null)));
            }
            return true;
        }
        return super.onTouchEvent(event);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        Intrinsics.checkNotNullParameter(event, "event");
        if (keyCode != 4) {
            if (keyCode != 66) {
                if (keyCode != 111) {
                    switch (keyCode) {
                        case 19:
                            if (this.isEditingSelection) {
                                return adjustSelection$default(this, 0.0f, DPAD_STEP, 1, null);
                            }
                            return super.onKeyDown(keyCode, event);
                        case 20:
                            if (this.isEditingSelection) {
                                return adjustSelection$default(this, 0.0f, -0.05f, 1, null);
                            }
                            return super.onKeyDown(keyCode, event);
                        case 21:
                            if (this.isEditingSelection) {
                                return adjustSelection$default(this, -0.05f, 0.0f, 2, null);
                            }
                            return super.onKeyDown(keyCode, event);
                        case 22:
                            if (this.isEditingSelection) {
                                return adjustSelection$default(this, DPAD_STEP, 0.0f, 2, null);
                            }
                            return super.onKeyDown(keyCode, event);
                        case 23:
                            break;
                        default:
                            return super.onKeyDown(keyCode, event);
                    }
                }
            }
            setEditingSelection(!this.isEditingSelection);
            return true;
        }
        if (this.isEditingSelection) {
            setEditingSelection(false);
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override // android.view.View
    public boolean performClick() {
        super.performClick();
        setEditingSelection(!this.isEditingSelection);
        return true;
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean gainFocus, int direction, Rect previouslyFocusedRect) {
        super.onFocusChanged(gainFocus, direction, previouslyFocusedRect);
        if (!gainFocus) {
            this.isEditingSelection = false;
        }
        invalidate();
    }

    public static /* synthetic */ void setHue$default(TouchColorGridView touchColorGridView, float f, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        touchColorGridView.setHue(f, z);
    }

    public final void setHue(float newHue, boolean emitChange) {
        Function1<? super Integer, Unit> function1;
        this.hue = normalizeHue(newHue);
        updateShaders();
        invalidate();
        if (!emitChange || (function1 = this.onColorChanged) == null) {
            return;
        }
        function1.invoke(Integer.valueOf(getSelectedColor$default(this, 0, 1, null)));
    }

    public static /* synthetic */ void setColor$default(TouchColorGridView touchColorGridView, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = false;
        }
        touchColorGridView.setColor(i, z);
    }

    public final void setColor(int color, boolean emitChange) {
        Function1<? super Integer, Unit> function1;
        float[] fArr = new float[3];
        Color.colorToHSV(color, fArr);
        this.hue = normalizeHue(fArr[0]);
        this.saturation = RangesKt.coerceIn(fArr[1], 0.0f, 1.0f);
        this.value = RangesKt.coerceIn(fArr[2], 0.0f, 1.0f);
        updateShaders();
        invalidate();
        if (!emitChange || (function1 = this.onColorChanged) == null) {
            return;
        }
        function1.invoke(Integer.valueOf(getSelectedColor$default(this, 0, 1, null)));
    }

    public static /* synthetic */ int getSelectedColor$default(TouchColorGridView touchColorGridView, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 255;
        }
        return touchColorGridView.getSelectedColor(i);
    }

    public final int getSelectedColor(int alpha) {
        return Color.HSVToColor(RangesKt.coerceIn(alpha, 0, 255), new float[]{this.hue, this.saturation, this.value});
    }

    private final void updateShaders() {
        if (getWidth() <= 0 || getHeight() <= 0) {
            return;
        }
        this.satPaint.setShader(new LinearGradient(0.0f, 0.0f, getWidth(), 0.0f, -1, Color.HSVToColor(new float[]{this.hue, 1.0f, 1.0f}), Shader.TileMode.CLAMP));
        this.valuePaint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, getHeight(), 0, -16777216, Shader.TileMode.CLAMP));
    }

    static /* synthetic */ boolean adjustSelection$default(TouchColorGridView touchColorGridView, float f, float f2, int i, Object obj) {
        if ((i & 1) != 0) {
            f = 0.0f;
        }
        if ((i & 2) != 0) {
            f2 = 0.0f;
        }
        return touchColorGridView.adjustSelection(f, f2);
    }

    private final boolean adjustSelection(float deltaSaturation, float deltaValue) {
        float fCoerceIn = RangesKt.coerceIn(this.saturation + deltaSaturation, 0.0f, 1.0f);
        float fCoerceIn2 = RangesKt.coerceIn(this.value + deltaValue, 0.0f, 1.0f);
        if (fCoerceIn == this.saturation && fCoerceIn2 == this.value) {
            return true;
        }
        this.saturation = fCoerceIn;
        this.value = fCoerceIn2;
        invalidate();
        Function1<? super Integer, Unit> function1 = this.onColorChanged;
        if (function1 != null) {
            function1.invoke(Integer.valueOf(getSelectedColor$default(this, 0, 1, null)));
        }
        return true;
    }

    private final void setEditingSelection(boolean enabled) {
        if (this.isEditingSelection == enabled) {
            return;
        }
        this.isEditingSelection = enabled;
        invalidate();
    }
}
