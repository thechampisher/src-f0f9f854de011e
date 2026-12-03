package com.gunes.tv;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Matrix;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.ViewParent;
import android.view.animation.DecelerateInterpolator;
import android.widget.ImageView;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.core.app.NotificationCompat;
import androidx.media3.exoplayer.upstream.CmcdData;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: ZoomableImageView.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u000b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\b\b\u0007\u0018\u00002\u00020\u0001B'\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\u0012\u0010*\u001a\u00020!2\b\u0010+\u001a\u0004\u0018\u00010,H\u0016J(\u0010-\u001a\u00020!2\u0006\u0010.\u001a\u00020\u00072\u0006\u0010/\u001a\u00020\u00072\u0006\u00100\u001a\u00020\u00072\u0006\u00101\u001a\u00020\u0007H\u0014J\u0006\u00102\u001a\u00020!J\u0010\u00103\u001a\u00020\u001b2\u0006\u00104\u001a\u000205H\u0016J\b\u00106\u001a\u00020!H\u0002J \u00107\u001a\u00020!2\u0006\u00108\u001a\u00020\u000f2\u0006\u00109\u001a\u00020\u000f2\u0006\u0010:\u001a\u00020\u000fH\u0002J\u0010\u0010;\u001a\u00020!2\b\b\u0002\u0010<\u001a\u00020\u001bR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0013R\u0014\u0010\u0016\u001a\u00020\u000fX\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0013R\u000e\u0010\u0018\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020!\u0018\u00010 X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R\u000e\u0010&\u001a\u00020'X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006="}, d2 = {"Lcom/gunes/tv/ZoomableImageView;", "Landroidx/appcompat/widget/AppCompatImageView;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "<init>", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "currentMatrix", "Landroid/graphics/Matrix;", "matrixValues", "", "baseScale", "", "value", "currentScale", "getCurrentScale", "()F", "minScale", "getMinScale", "maxScale", "getMaxScale", "lastTouchX", "lastTouchY", "isDragging", "", "activePointerId", "zoomAnimator", "Landroid/animation/ValueAnimator;", "onSingleTapListener", "Lkotlin/Function0;", "", "getOnSingleTapListener", "()Lkotlin/jvm/functions/Function0;", "setOnSingleTapListener", "(Lkotlin/jvm/functions/Function0;)V", "scaleGestureDetector", "Landroid/view/ScaleGestureDetector;", "gestureDetector", "Landroid/view/GestureDetector;", "setImageDrawable", "drawable", "Landroid/graphics/drawable/Drawable;", "onSizeChanged", "w", CmcdData.STREAMING_FORMAT_HLS, "oldw", "oldh", "initBaseMatrix", "onTouchEvent", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "checkAndApplyMatrix", "animateZoom", "targetScale", "focusX", "focusY", "resetZoom", "animate", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ZoomableImageView extends AppCompatImageView {
    public static final int $stable = 8;
    private int activePointerId;
    private float baseScale;
    private final Matrix currentMatrix;
    private float currentScale;
    private final GestureDetector gestureDetector;
    private boolean isDragging;
    private float lastTouchX;
    private float lastTouchY;
    private final float[] matrixValues;
    private final float maxScale;
    private final float minScale;
    private Function0<Unit> onSingleTapListener;
    private final ScaleGestureDetector scaleGestureDetector;
    private ValueAnimator zoomAnimator;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ZoomableImageView(Context context) {
        this(context, null, 0, 6, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public ZoomableImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ZoomableImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.currentMatrix = new Matrix();
        this.matrixValues = new float[9];
        this.baseScale = 1.0f;
        this.currentScale = 1.0f;
        this.minScale = 1.0f;
        this.maxScale = 6.0f;
        this.activePointerId = -1;
        this.scaleGestureDetector = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() { // from class: com.gunes.tv.ZoomableImageView$scaleGestureDetector$1
            @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
            public boolean onScale(ScaleGestureDetector detector) {
                Intrinsics.checkNotNullParameter(detector, "detector");
                float fCoerceIn = RangesKt.coerceIn(this.this$0.getCurrentScale() * detector.getScaleFactor(), this.this$0.getMinScale(), this.this$0.getMaxScale());
                float currentScale = fCoerceIn / this.this$0.getCurrentScale();
                if (currentScale == 1.0f) {
                    return true;
                }
                this.this$0.currentMatrix.postScale(currentScale, currentScale, detector.getFocusX(), detector.getFocusY());
                this.this$0.currentScale = fCoerceIn;
                this.this$0.checkAndApplyMatrix();
                return true;
            }
        });
        this.gestureDetector = new GestureDetector(context, new GestureDetector.SimpleOnGestureListener() { // from class: com.gunes.tv.ZoomableImageView$gestureDetector$1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                Function0<Unit> onSingleTapListener = this.this$0.getOnSingleTapListener();
                if (onSingleTapListener == null) {
                    return true;
                }
                onSingleTapListener.invoke();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                this.this$0.animateZoom(this.this$0.getCurrentScale() > 1.5f ? this.this$0.getMinScale() : 3.0f, e.getX(), e.getY());
                return true;
            }
        });
        setScaleType(ImageView.ScaleType.MATRIX);
    }

    public /* synthetic */ ZoomableImageView(Context context, AttributeSet attributeSet, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i2 & 2) != 0 ? null : attributeSet, (i2 & 4) != 0 ? 0 : i);
    }

    public final float getCurrentScale() {
        return this.currentScale;
    }

    public final float getMinScale() {
        return this.minScale;
    }

    public final float getMaxScale() {
        return this.maxScale;
    }

    public final Function0<Unit> getOnSingleTapListener() {
        return this.onSingleTapListener;
    }

    public final void setOnSingleTapListener(Function0<Unit> function0) {
        this.onSingleTapListener = function0;
    }

    @Override // androidx.appcompat.widget.AppCompatImageView, android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        super.setImageDrawable(drawable);
        post(new Runnable() { // from class: com.gunes.tv.ZoomableImageView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.initBaseMatrix();
            }
        });
    }

    @Override // android.view.View
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        initBaseMatrix();
    }

    public final void initBaseMatrix() {
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        float intrinsicWidth = drawable.getIntrinsicWidth();
        float intrinsicHeight = drawable.getIntrinsicHeight();
        float width = getWidth();
        float height = getHeight();
        if (intrinsicWidth <= 0.0f || intrinsicHeight <= 0.0f || width <= 0.0f || height <= 0.0f) {
            return;
        }
        ValueAnimator valueAnimator = this.zoomAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        float fCoerceAtMost = RangesKt.coerceAtMost(width / intrinsicWidth, height / intrinsicHeight);
        this.baseScale = fCoerceAtMost;
        this.currentScale = 1.0f;
        float f = (width - (intrinsicWidth * fCoerceAtMost)) / 2.0f;
        float f2 = (height - (intrinsicHeight * fCoerceAtMost)) / 2.0f;
        this.currentMatrix.reset();
        Matrix matrix = this.currentMatrix;
        float f3 = this.baseScale;
        matrix.postScale(f3, f3);
        this.currentMatrix.postTranslate(f, f2);
        setImageMatrix(this.currentMatrix);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ad  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        ViewParent parent;
        Intrinsics.checkNotNullParameter(event, "event");
        this.scaleGestureDetector.onTouchEvent(event);
        this.gestureDetector.onTouchEvent(event);
        int actionMasked = event.getActionMasked();
        if (actionMasked == 0) {
            this.activePointerId = event.getPointerId(0);
            this.lastTouchX = event.getX();
            this.lastTouchY = event.getY();
            this.isDragging = false;
            ViewParent parent2 = getParent();
            if (parent2 != null) {
                parent2.requestDisallowInterceptTouchEvent(this.currentScale > 1.05f);
            }
        } else if (actionMasked == 1) {
            this.activePointerId = -1;
            this.isDragging = false;
            parent = getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(false);
            }
        } else if (actionMasked == 2) {
            int iFindPointerIndex = event.findPointerIndex(this.activePointerId);
            if (iFindPointerIndex != -1) {
                float x = event.getX(iFindPointerIndex);
                float y = event.getY(iFindPointerIndex);
                if (this.currentScale > 1.01f && !this.scaleGestureDetector.isInProgress()) {
                    float f = x - this.lastTouchX;
                    float f2 = y - this.lastTouchY;
                    if (!this.isDragging && Math.hypot(f, f2) > 10.0d) {
                        this.isDragging = true;
                    }
                    if (this.isDragging) {
                        this.currentMatrix.postTranslate(f, f2);
                        checkAndApplyMatrix();
                        ViewParent parent3 = getParent();
                        if (parent3 != null) {
                            parent3.requestDisallowInterceptTouchEvent(true);
                        }
                    }
                }
                this.lastTouchX = x;
                this.lastTouchY = y;
            }
        } else if (actionMasked == 3) {
            this.activePointerId = -1;
            this.isDragging = false;
            parent = getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(false);
            }
        } else if (actionMasked == 6) {
            int actionIndex = event.getActionIndex();
            if (event.getPointerId(actionIndex) == this.activePointerId) {
                int i = actionIndex == 0 ? 1 : 0;
                if (i < event.getPointerCount()) {
                    this.lastTouchX = event.getX(i);
                    this.lastTouchY = event.getY(i);
                    this.activePointerId = event.getPointerId(i);
                }
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void checkAndApplyMatrix() {
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        float intrinsicWidth = drawable.getIntrinsicWidth();
        float intrinsicHeight = drawable.getIntrinsicHeight();
        float width = getWidth();
        float height = getHeight();
        if (intrinsicWidth <= 0.0f || intrinsicHeight <= 0.0f || width <= 0.0f || height <= 0.0f) {
            return;
        }
        this.currentMatrix.getValues(this.matrixValues);
        float[] fArr = this.matrixValues;
        float f = fArr[0];
        float f2 = fArr[4];
        float f3 = fArr[2];
        float f4 = fArr[5];
        float f5 = intrinsicWidth * f;
        float f6 = intrinsicHeight * f2;
        float fCoerceIn = f5 <= width ? (width - f5) / 2.0f : RangesKt.coerceIn(f3, width - f5, 0.0f);
        float fCoerceIn2 = f6 <= height ? (height - f6) / 2.0f : RangesKt.coerceIn(f4, height - f6, 0.0f);
        float[] fArr2 = this.matrixValues;
        fArr2[2] = fCoerceIn;
        fArr2[5] = fCoerceIn2;
        this.currentMatrix.setValues(fArr2);
        setImageMatrix(this.currentMatrix);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void animateZoom(float targetScale, final float focusX, final float focusY) {
        ValueAnimator valueAnimator = this.zoomAnimator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.currentScale, targetScale);
        valueAnimatorOfFloat.setDuration(250L);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.gunes.tv.ZoomableImageView$$ExternalSyntheticLambda1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                ZoomableImageView.animateZoom$lambda$0$0(this.f$0, focusX, focusY, valueAnimator2);
            }
        });
        valueAnimatorOfFloat.start();
        this.zoomAnimator = valueAnimatorOfFloat;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void animateZoom$lambda$0$0(ZoomableImageView zoomableImageView, float f, float f2, ValueAnimator animator) {
        Intrinsics.checkNotNullParameter(animator, "animator");
        Object animatedValue = animator.getAnimatedValue();
        Intrinsics.checkNotNull(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        float f3 = fFloatValue / zoomableImageView.currentScale;
        zoomableImageView.currentMatrix.postScale(f3, f3, f, f2);
        zoomableImageView.currentScale = fFloatValue;
        zoomableImageView.checkAndApplyMatrix();
    }

    public static /* synthetic */ void resetZoom$default(ZoomableImageView zoomableImageView, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        zoomableImageView.resetZoom(z);
    }

    public final void resetZoom(boolean animate) {
        float f = this.currentScale;
        float f2 = this.minScale;
        if (f == f2) {
            return;
        }
        if (animate) {
            animateZoom(f2, getWidth() / 2.0f, getHeight() / 2.0f);
        } else {
            initBaseMatrix();
        }
    }
}
