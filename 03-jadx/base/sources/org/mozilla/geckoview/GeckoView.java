package org.mozilla.geckoview;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Handler;
import android.print.PrintManager;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.DisplayCutout;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.SurfaceControl;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.view.autofill.AutofillManager;
import android.view.autofill.AutofillValue;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.FrameLayout;
import androidx.compose.material3.internal.Listener$$ExternalSyntheticApiModelOutline0;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import java.io.InputStream;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Objects;
import org.mozilla.gecko.AndroidGamepadManager;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.InputMethods;
import org.mozilla.gecko.SurfaceViewWrapper;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoView extends FrameLayout implements GeckoDisplay.NewSurfaceProvider {
    public static final int BACKEND_SURFACE_VIEW = 1;
    public static final int BACKEND_TEXTURE_VIEW = 2;
    private static final boolean DEBUG = false;
    static final int DEFAULT_DARK_COLOR = -14013906;
    private static final String KEYBOARD_WINDOW_INSETS_LISTENER = "KEYBOARD_WINDOW_INSETS_LISTENER";
    private static final String LOGTAG = "GeckoView";
    private ActivityContextDelegate mActivityDelegate;
    private Autofill.Delegate mAutofillDelegate;
    private boolean mAutofillEnabled;
    WeakReference<Autofill.Session> mAutofillSession;
    protected final Display mDisplay;
    private boolean mIsResettingFocus;
    private boolean mIsSessionPoisoned;
    private Integer mLastCoverColor;
    private GeckoSession.PrintDelegate mPrintDelegate;
    private GeckoSession.SelectionActionDelegate mSelectionActionDelegate;
    protected GeckoSession mSession;
    private final GeckoSession.Owner mSessionOwner;
    private boolean mStateSaved;
    private SurfaceViewWrapper mSurfaceWrapper;
    private final HashMap<String, OnApplyWindowInsetsListener> mWindowInsetsListeners;

    public interface ActivityContextDelegate {
        Context getActivityContext();
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface ViewBackend {
    }

    @Override // android.view.View
    public boolean isVisibleToUserForAutofill(int i) {
        return true;
    }

    private class Display implements SurfaceViewWrapper.Listener, OnApplyWindowInsetsListener {
        private int mClippingHeight;
        private GeckoDisplay mDisplay;
        private int mDynamicToolbarMaxHeight;
        private final int[] mOrigin;
        private boolean mValid;

        private Display() {
            this.mOrigin = new int[2];
        }

        public void acquire(GeckoDisplay geckoDisplay) throws Throwable {
            this.mDisplay = geckoDisplay;
            if (this.mValid) {
                setVerticalClipping(this.mClippingHeight);
                onGlobalLayout();
                if (GeckoView.this.mSurfaceWrapper != null) {
                    SurfaceViewWrapper surfaceViewWrapper = GeckoView.this.mSurfaceWrapper;
                    this.mDisplay.surfaceChanged(new GeckoDisplay.SurfaceInfo.Builder(surfaceViewWrapper.getSurface()).surfaceControl(surfaceViewWrapper.getSurfaceControl()).newSurfaceProvider(GeckoView.this).size(surfaceViewWrapper.getWidth(), surfaceViewWrapper.getHeight()).build());
                    this.mDisplay.setDynamicToolbarMaxHeight(this.mDynamicToolbarMaxHeight);
                    GeckoView.this.setActive(true);
                }
            }
        }

        public GeckoDisplay release() throws Throwable {
            if (this.mValid) {
                GeckoDisplay geckoDisplay = this.mDisplay;
                if (geckoDisplay != null) {
                    geckoDisplay.surfaceDestroyed();
                }
                GeckoView.this.setActive(false);
            }
            GeckoDisplay geckoDisplay2 = this.mDisplay;
            this.mDisplay = null;
            return geckoDisplay2;
        }

        @Override // org.mozilla.gecko.SurfaceViewWrapper.Listener
        public void onSurfaceChanged(Surface surface, SurfaceControl surfaceControl, int i, int i2) throws Throwable {
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay != null) {
                geckoDisplay.surfaceChanged(new GeckoDisplay.SurfaceInfo.Builder(surface).surfaceControl(surfaceControl).newSurfaceProvider(GeckoView.this).size(i, i2).build());
                this.mDisplay.setDynamicToolbarMaxHeight(this.mDynamicToolbarMaxHeight);
                if (!this.mValid) {
                    GeckoView.this.setActive(true);
                }
            }
            this.mValid = true;
        }

        @Override // org.mozilla.gecko.SurfaceViewWrapper.Listener
        public void onSurfaceDestroyed() throws Throwable {
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay != null) {
                geckoDisplay.surfaceDestroyed();
                GeckoView.this.setActive(false);
            }
            this.mValid = false;
        }

        public void onGlobalLayout() {
            DisplayCutout displayCutout;
            if (this.mDisplay == null || GeckoView.this.mSurfaceWrapper == null) {
                return;
            }
            GeckoView.this.mSurfaceWrapper.getView().getLocationOnScreen(this.mOrigin);
            GeckoDisplay geckoDisplay = this.mDisplay;
            int[] iArr = this.mOrigin;
            geckoDisplay.screenOriginChanged(iArr[0], iArr[1]);
            if (Build.VERSION.SDK_INT < 28 || (displayCutout = GeckoView.this.mSurfaceWrapper.getView().getRootWindowInsets().getDisplayCutout()) == null) {
                return;
            }
            this.mDisplay.safeAreaInsetsChanged(displayCutout.getSafeInsetTop(), displayCutout.getSafeInsetRight(), displayCutout.getSafeInsetBottom(), displayCutout.getSafeInsetLeft());
        }

        @Override // androidx.core.view.OnApplyWindowInsetsListener
        public WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay != null) {
                geckoDisplay.windowInsetsChanged(windowInsetsCompat);
            }
            return windowInsetsCompat;
        }

        public boolean shouldPinOnScreen() {
            GeckoDisplay geckoDisplay = this.mDisplay;
            return geckoDisplay != null && geckoDisplay.shouldPinOnScreen();
        }

        public void setVerticalClipping(int i) {
            this.mClippingHeight = i;
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay != null) {
                geckoDisplay.setVerticalClipping(i);
            }
        }

        public void setDynamicToolbarMaxHeight(int i) {
            this.mDynamicToolbarMaxHeight = i;
            setVerticalClipping(0);
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay != null) {
                geckoDisplay.setDynamicToolbarMaxHeight(i);
            }
        }

        GeckoResult<Bitmap> capturePixels() {
            GeckoDisplay geckoDisplay = this.mDisplay;
            if (geckoDisplay == null) {
                return GeckoResult.fromException(new IllegalStateException("Display must be created before pixels can be captured"));
            }
            return geckoDisplay.capturePixels();
        }
    }

    public GeckoView(Context context) {
        super(context);
        this.mWindowInsetsListeners = new HashMap<>();
        this.mDisplay = new Display();
        this.mAutofillSession = new WeakReference<>(null);
        this.mIsSessionPoisoned = false;
        this.mAutofillEnabled = true;
        this.mSessionOwner = new GeckoSession.Owner() { // from class: org.mozilla.geckoview.GeckoView.2
            @Override // org.mozilla.geckoview.GeckoSession.Owner
            public void onRelease() {
                GeckoView.this.releaseSession();
                GeckoView.this.mIsSessionPoisoned = true;
            }
        };
        init();
    }

    public GeckoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mWindowInsetsListeners = new HashMap<>();
        this.mDisplay = new Display();
        this.mAutofillSession = new WeakReference<>(null);
        this.mIsSessionPoisoned = false;
        this.mAutofillEnabled = true;
        this.mSessionOwner = new GeckoSession.Owner() { // from class: org.mozilla.geckoview.GeckoView.2
            @Override // org.mozilla.geckoview.GeckoSession.Owner
            public void onRelease() {
                GeckoView.this.releaseSession();
                GeckoView.this.mIsSessionPoisoned = true;
            }
        };
        init();
    }

    private static Activity getActivityFromContext(Context context) {
        while (context instanceof ContextWrapper) {
            if (context instanceof Activity) {
                return (Activity) context;
            }
            context = ((ContextWrapper) context).getBaseContext();
        }
        return null;
    }

    private void init() {
        setFocusable(true);
        setFocusableInTouchMode(true);
        setImportantForAccessibility(1);
        setDescendantFocusability(393216);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_focused, -16842908}, new ColorDrawable(-1));
        setBackground(stateListDrawable);
        setWillNotCacheDrawing(false);
        SurfaceViewWrapper surfaceViewWrapper = new SurfaceViewWrapper(getContext());
        this.mSurfaceWrapper = surfaceViewWrapper;
        surfaceViewWrapper.setBackgroundColor(-1);
        addView(this.mSurfaceWrapper.getView(), new ViewGroup.LayoutParams(-1, -1));
        this.mSurfaceWrapper.setListener(this.mDisplay);
        Activity activityFromContext = getActivityFromContext(getContext());
        if (activityFromContext != null) {
            this.mSelectionActionDelegate = new BasicSelectionActionDelegate(activityFromContext);
        }
        if (Build.VERSION.SDK_INT >= 26) {
            this.mAutofillDelegate = new AndroidAutofillDelegate();
        } else {
            this.mAutofillDelegate = new Autofill.Delegate() { // from class: org.mozilla.geckoview.GeckoView.1
            };
        }
        this.mPrintDelegate = new GeckoViewPrintDelegate();
    }

    public void coverUntilFirstPaint(int i) {
        this.mLastCoverColor = Integer.valueOf(i);
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.getCompositorController().setClearColor(i);
        }
        coverUntilFirstPaintInternal(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void uncover() {
        coverUntilFirstPaintInternal(0);
    }

    private void coverUntilFirstPaintInternal(int i) {
        ThreadUtils.assertOnUiThread();
        SurfaceViewWrapper surfaceViewWrapper = this.mSurfaceWrapper;
        if (surfaceViewWrapper != null) {
            surfaceViewWrapper.setBackgroundColor(i);
        }
    }

    public void setViewBackend(int i) {
        removeView(this.mSurfaceWrapper.getView());
        if (i == 1) {
            this.mSurfaceWrapper.useSurfaceView(getContext());
        } else if (i == 2) {
            this.mSurfaceWrapper.useTextureView(getContext());
        }
        addView(this.mSurfaceWrapper.getView());
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.getMagnifier().setView(this.mSurfaceWrapper.getView());
        }
    }

    public boolean shouldPinOnScreen() {
        ThreadUtils.assertOnUiThread();
        return this.mDisplay.shouldPinOnScreen();
    }

    public void setVerticalClipping(int i) {
        ThreadUtils.assertOnUiThread();
        this.mDisplay.setVerticalClipping(i);
    }

    public void setDynamicToolbarMaxHeight(int i) {
        this.mDisplay.setDynamicToolbarMaxHeight(i);
    }

    void setActive(boolean z) throws Throwable {
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.setActive(z);
        }
    }

    private int defaultColor() {
        Integer num = this.mLastCoverColor;
        if (num != null) {
            return num.intValue();
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null && geckoSession.isOpen() && this.mSession.getRuntime().usesDarkTheme()) {
            return DEFAULT_DARK_COLOR;
        }
        return -1;
    }

    public GeckoSession releaseSession() {
        ThreadUtils.assertOnUiThread();
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return null;
        }
        geckoSession.releaseDisplay(this.mDisplay.release());
        this.mSession.getOverscrollEdgeEffect().setInvalidationCallback(null);
        this.mSession.getOverscrollEdgeEffect().setSession(null);
        this.mSession.getCompositorController().setFirstPaintCallback(null);
        if (this.mSession.getAccessibility().getView() == this) {
            this.mSession.getAccessibility().setView(null);
        }
        if (this.mSession.getTextInput().getView() == this) {
            this.mSession.getTextInput().setView(null);
        }
        if (this.mSession.getSelectionActionDelegate() == this.mSelectionActionDelegate) {
            this.mSession.setSelectionActionDelegate(null);
        }
        if (this.mSession.getAutofillDelegate() == this.mAutofillDelegate) {
            this.mSession.setAutofillDelegate(null);
        }
        if (this.mSession.getPrintDelegate() == this.mPrintDelegate) {
            geckoSession.setPrintDelegate(null);
        }
        if (this.mSession.getMagnifier().getView() == this.mSurfaceWrapper.getView()) {
            geckoSession.getMagnifier().setView(null);
        }
        if (isFocused()) {
            this.mSession.setFocused(false);
        }
        this.mSession = null;
        this.mIsSessionPoisoned = false;
        geckoSession.releaseOwner();
        return geckoSession;
    }

    public void setSession(GeckoSession geckoSession) {
        GeckoSession.PrintDelegate printDelegate;
        GeckoSession.SelectionActionDelegate selectionActionDelegate;
        ThreadUtils.assertOnUiThread();
        if (geckoSession == this.mSession) {
            return;
        }
        releaseSession();
        geckoSession.setOwner(this.mSessionOwner);
        this.mSession = geckoSession;
        this.mIsSessionPoisoned = false;
        geckoSession.getCompositorController().setClearColor(defaultColor());
        if (ViewCompat.isAttachedToWindow(this)) {
            this.mDisplay.acquire(geckoSession.acquireDisplay());
        }
        Context context = getContext();
        geckoSession.getOverscrollEdgeEffect().setTheme(context);
        geckoSession.getOverscrollEdgeEffect().setSession(geckoSession);
        geckoSession.getOverscrollEdgeEffect().setInvalidationCallback(new Runnable() { // from class: org.mozilla.geckoview.GeckoView.3
            @Override // java.lang.Runnable
            public void run() {
                GeckoView.this.postInvalidateOnAnimation();
            }
        });
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        TypedValue typedValue = new TypedValue();
        if (context.getTheme().resolveAttribute(android.R.attr.listPreferredItemHeight, typedValue, true)) {
            geckoSession.getPanZoomController().setScrollFactor(typedValue.getDimension(displayMetrics));
        } else {
            geckoSession.getPanZoomController().setScrollFactor(displayMetrics.densityDpi * 0.075f);
        }
        geckoSession.getCompositorController().setFirstPaintCallback(new Runnable() { // from class: org.mozilla.geckoview.GeckoView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.uncover();
            }
        });
        if (geckoSession.getTextInput().getView() == null) {
            geckoSession.getTextInput().setView(this);
        }
        if (geckoSession.getAccessibility().getView() == null) {
            geckoSession.getAccessibility().setView(this);
        }
        if (geckoSession.getSelectionActionDelegate() == null && (selectionActionDelegate = this.mSelectionActionDelegate) != null) {
            geckoSession.setSelectionActionDelegate(selectionActionDelegate);
        }
        if (this.mAutofillEnabled) {
            geckoSession.setAutofillDelegate(this.mAutofillDelegate);
        }
        if (geckoSession.getMagnifier().getView() == null) {
            geckoSession.getMagnifier().setView(this.mSurfaceWrapper.getView());
        }
        if (geckoSession.getPrintDelegate() == null && (printDelegate = this.mPrintDelegate) != null) {
            geckoSession.setPrintDelegate(printDelegate);
        }
        if (isFocused()) {
            geckoSession.setFocused(true);
        }
    }

    public GeckoSession getSession() {
        return this.mSession;
    }

    EventDispatcher getEventDispatcher() {
        return this.mSession.getEventDispatcher();
    }

    public PanZoomController getPanZoomController() {
        ThreadUtils.assertOnUiThread();
        return this.mSession.getPanZoomController();
    }

    private void attachWindowInsetsListener(Activity activity) {
        try {
            ViewCompat.setOnApplyWindowInsetsListener(activity.getWindow().getDecorView().getRootView(), new OnApplyWindowInsetsListener() { // from class: org.mozilla.geckoview.GeckoView$$ExternalSyntheticLambda1
                @Override // androidx.core.view.OnApplyWindowInsetsListener
                public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                    return this.f$0.lambda$attachWindowInsetsListener$0(view, windowInsetsCompat);
                }
            });
        } catch (Exception e) {
            Log.e(LOGTAG, "Failed to attach WindowInsetsListener: ", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ WindowInsetsCompat lambda$attachWindowInsetsListener$0(View view, WindowInsetsCompat windowInsetsCompat) {
        WindowInsetsCompat windowInsetsCompat2 = WindowInsetsCompat.toWindowInsetsCompat(view.onApplyWindowInsets(windowInsetsCompat.toWindowInsets()));
        Iterator<OnApplyWindowInsetsListener> it = this.mWindowInsetsListeners.values().iterator();
        while (it.hasNext()) {
            windowInsetsCompat2 = it.next().onApplyWindowInsets(view, windowInsetsCompat2);
        }
        return windowInsetsCompat2;
    }

    private void detachWindowInsetsListener(Activity activity) {
        try {
            ViewCompat.setOnApplyWindowInsetsListener(activity.getWindow().getDecorView().getRootView(), null);
        } catch (Exception e) {
            Log.e(LOGTAG, "Failed to detach WindowInsetsListener: ", e);
        }
    }

    public void addWindowInsetsListener(String str, OnApplyWindowInsetsListener onApplyWindowInsetsListener) {
        ThreadUtils.assertOnUiThread();
        this.mWindowInsetsListeners.put(str, onApplyWindowInsetsListener);
    }

    public void removeWindowInsetsListener(String str) {
        ThreadUtils.assertOnUiThread();
        this.mWindowInsetsListeners.remove(str);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() throws Throwable {
        GeckoRuntime runtime;
        if (this.mIsSessionPoisoned) {
            throw new IllegalStateException("Trying to display a view with invalid session.");
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null && (runtime = geckoSession.getRuntime()) != null) {
            runtime.orientationChanged();
        }
        GeckoSession geckoSession2 = this.mSession;
        if (geckoSession2 != null) {
            this.mDisplay.acquire(geckoSession2.acquireDisplay());
        }
        super.onAttachedToWindow();
        addWindowInsetsListener(KEYBOARD_WINDOW_INSETS_LISTENER, this.mDisplay);
        attachWindowInsetsListener(getActivityFromContext(getContext()));
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeWindowInsetsListener(KEYBOARD_WINDOW_INSETS_LISTENER);
        if (this.mWindowInsetsListeners.isEmpty()) {
            detachWindowInsetsListener(getActivityFromContext(getContext()));
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return;
        }
        geckoSession.releaseDisplay(this.mDisplay.release());
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        GeckoRuntime runtime;
        super.onConfigurationChanged(configuration);
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null || (runtime = geckoSession.getRuntime()) == null) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 31) {
            runtime.orientationChanged();
        }
        runtime.configurationChanged(configuration);
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean gatherTransparentRegion(Region region) {
        if (this.mSurfaceWrapper != null) {
            this.mDisplay.onGlobalLayout();
        }
        return super.gatherTransparentRegion(region);
    }

    @Override // android.view.View
    public void onWindowFocusChanged(boolean z) throws Throwable {
        super.onWindowFocusChanged(z);
        if (this.mSession != null && z && isFocused()) {
            this.mSession.setFocused(true);
        }
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) throws Throwable {
        super.onWindowVisibilityChanged(i);
        if (this.mSession == null || i == 0 || hasWindowFocus()) {
            return;
        }
        this.mSession.setFocused(false);
    }

    @Override // android.view.View
    protected void onFocusChanged(boolean z, int i, Rect rect) throws Throwable {
        super.onFocusChanged(z, i, rect);
        if (this.mIsResettingFocus) {
            return;
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.setFocused(z);
        }
        if (z) {
            post(new Runnable() { // from class: org.mozilla.geckoview.GeckoView.4
                @Override // java.lang.Runnable
                public void run() {
                    if (GeckoView.this.isFocused() && !InputMethods.getInputMethodManager(GeckoView.this.getContext()).isActive(GeckoView.this)) {
                        GeckoView.this.mIsResettingFocus = true;
                        GeckoView.this.clearFocus();
                        GeckoView.this.requestFocus();
                        GeckoView.this.mIsResettingFocus = false;
                    }
                }
            });
        }
    }

    @Override // android.view.View
    public Handler getHandler() {
        return super.getHandler();
    }

    @Override // android.view.View
    public InputConnection onCreateInputConnection(EditorInfo editorInfo) {
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return null;
        }
        return geckoSession.getTextInput().onCreateInputConnection(editorInfo);
    }

    @Override // android.view.View
    public boolean onKeyPreIme(int i, KeyEvent keyEvent) {
        if (super.onKeyPreIme(i, keyEvent)) {
            return true;
        }
        GeckoSession geckoSession = this.mSession;
        return geckoSession != null && geckoSession.getTextInput().onKeyPreIme(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (super.onKeyUp(i, keyEvent) || AndroidGamepadManager.handleKeyEvent(keyEvent)) {
            return true;
        }
        GeckoSession geckoSession = this.mSession;
        return geckoSession != null && geckoSession.getTextInput().onKeyUp(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (super.onKeyDown(i, keyEvent) || AndroidGamepadManager.handleKeyEvent(keyEvent)) {
            return true;
        }
        GeckoSession geckoSession = this.mSession;
        return geckoSession != null && geckoSession.getTextInput().onKeyDown(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i, KeyEvent keyEvent) {
        if (super.onKeyLongPress(i, keyEvent)) {
            return true;
        }
        GeckoSession geckoSession = this.mSession;
        return geckoSession != null && geckoSession.getTextInput().onKeyLongPress(i, keyEvent);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyMultiple(int i, int i2, KeyEvent keyEvent) {
        if (super.onKeyMultiple(i, i2, keyEvent)) {
            return true;
        }
        GeckoSession geckoSession = this.mSession;
        return geckoSession != null && geckoSession.getTextInput().onKeyMultiple(i, i2, keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            geckoSession.getOverscrollEdgeEffect().draw(canvas);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            requestFocus();
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return false;
        }
        geckoSession.getPanZoomController().onTouchEvent(motionEvent);
        return true;
    }

    public GeckoResult<PanZoomController.InputResultDetail> onTouchEventForDetailResult(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            requestFocus();
        }
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return GeckoResult.fromValue(new PanZoomController.InputResultDetail(0, 0, 0));
        }
        return geckoSession.getPanZoomController().onTouchEventForDetailResult(motionEvent);
    }

    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent motionEvent) {
        GeckoSession geckoSession;
        if (AndroidGamepadManager.handleMotionEvent(motionEvent) || (geckoSession = this.mSession) == null || geckoSession.getAccessibility().onMotionEvent(motionEvent)) {
            return true;
        }
        this.mSession.getPanZoomController().onMotionEvent(motionEvent);
        return true;
    }

    @Override // android.view.View
    public void onProvideAutofillVirtualStructure(ViewStructure viewStructure, int i) {
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return;
        }
        Autofill.Session autofillSession = geckoSession.getAutofillSession();
        this.mAutofillSession = new WeakReference<>(autofillSession);
        autofillSession.fillViewStructure(this, viewStructure, i);
    }

    @Override // android.view.View
    public void autofill(SparseArray<AutofillValue> sparseArray) {
        Autofill.Session session = this.mAutofillSession.get();
        if (session == null) {
            return;
        }
        SparseArray<CharSequence> sparseArray2 = new SparseArray<>(sparseArray.size());
        for (int i = 0; i < sparseArray.size(); i++) {
            AutofillValue autofillValueM4109m = Listener$$ExternalSyntheticApiModelOutline0.m4109m((Object) sparseArray.valueAt(i));
            if (autofillValueM4109m.isText()) {
                sparseArray2.put(sparseArray.keyAt(i), autofillValueM4109m.getTextValue());
            }
        }
        session.autofill(sparseArray2);
    }

    public GeckoResult<Bitmap> capturePixels() {
        return this.mDisplay.capturePixels();
    }

    public void setAutofillEnabled(boolean z) {
        this.mAutofillEnabled = z;
        GeckoSession geckoSession = this.mSession;
        if (geckoSession != null) {
            if (!z && geckoSession.getAutofillDelegate() == this.mAutofillDelegate) {
                this.mSession.setAutofillDelegate(null);
            } else if (z) {
                this.mSession.setAutofillDelegate(this.mAutofillDelegate);
            }
        }
    }

    public boolean getAutofillEnabled() {
        return this.mAutofillEnabled;
    }

    private class AndroidAutofillDelegate implements Autofill.Delegate {
        AutofillManager mAutofillManager;
        boolean mDisabled;

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onNodeRemove(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
        }

        private AndroidAutofillDelegate() {
            this.mDisabled = false;
        }

        private void ensureAutofillManager() {
            if (this.mDisabled || this.mAutofillManager != null) {
                return;
            }
            AutofillManager autofillManagerM4108m = Listener$$ExternalSyntheticApiModelOutline0.m4108m(GeckoView.this.getContext().getSystemService(Listener$$ExternalSyntheticApiModelOutline0.m$8()));
            this.mAutofillManager = autofillManagerM4108m;
            if (autofillManagerM4108m == null) {
                this.mDisabled = true;
            }
        }

        private Rect displayRectForId(GeckoSession geckoSession, Autofill.Node node) {
            if (node == null) {
                return new Rect(0, 0, 0, 0);
            }
            if (!node.getScreenRect().isEmpty()) {
                return node.getScreenRect();
            }
            Matrix matrix = new Matrix();
            RectF rectF = new RectF(node.getDimensions());
            geckoSession.getPageToScreenMatrix(matrix);
            matrix.mapRect(rectF);
            Rect rect = new Rect();
            rectF.roundOut(rect);
            return rect;
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onNodeBlur(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.notifyViewExited(GeckoView.this, nodeData.getId());
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.notifyViewExited: ", e);
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onNodeAdd(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
            if (GeckoView.this.mSession.getAutofillSession().isVisible(node)) {
                Autofill.Node focused = GeckoView.this.mSession.getAutofillSession().getFocused();
                Objects.requireNonNull(focused);
                Autofill.NodeData nodeDataDataFor = GeckoView.this.mSession.getAutofillSession().dataFor(focused);
                Objects.requireNonNull(nodeDataDataFor);
                ensureAutofillManager();
                AutofillManager autofillManager = this.mAutofillManager;
                if (autofillManager == null) {
                    return;
                }
                try {
                    autofillManager.notifyViewExited(GeckoView.this, nodeDataDataFor.getId());
                    this.mAutofillManager.notifyViewEntered(GeckoView.this, nodeDataDataFor.getId(), displayRectForId(geckoSession, focused));
                } catch (SecurityException e) {
                    Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.notifyViewExited or AutofillManager.notifyViewEntered: ", e);
                }
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onNodeFocus(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.notifyViewEntered(GeckoView.this, nodeData.getId(), displayRectForId(geckoSession, node));
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.notifyViewEntered: ", e);
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onNodeUpdate(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.notifyValueChanged(GeckoView.this, nodeData.getId(), AutofillValue.forText(nodeData.getValue()));
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.notifyValueChanged: ", e);
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onSessionCancel(GeckoSession geckoSession) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.cancel();
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.cancel: ", e);
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onSessionCommit(GeckoSession geckoSession, Autofill.Node node, Autofill.NodeData nodeData) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.commit();
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.commit: ", e);
            }
        }

        @Override // org.mozilla.geckoview.Autofill.Delegate
        public void onSessionStart(GeckoSession geckoSession) {
            ensureAutofillManager();
            AutofillManager autofillManager = this.mAutofillManager;
            if (autofillManager == null) {
                return;
            }
            try {
                autofillManager.cancel();
            } catch (SecurityException e) {
                Log.e(GeckoView.LOGTAG, "Failed to call AutofillManager.cancel: ", e);
            }
        }
    }

    public void setActivityContextDelegate(ActivityContextDelegate activityContextDelegate) {
        this.mActivityDelegate = activityContextDelegate;
    }

    public ActivityContextDelegate getActivityContextDelegate() {
        return this.mActivityDelegate;
    }

    public GeckoSession.PrintDelegate getPrintDelegate() {
        return this.mPrintDelegate;
    }

    public void getPrintDelegate(GeckoSession.PrintDelegate printDelegate) {
        this.mPrintDelegate = printDelegate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    class GeckoViewPrintDelegate implements GeckoSession.PrintDelegate {
        private GeckoViewPrintDelegate() {
        }

        @Override // org.mozilla.geckoview.GeckoSession.PrintDelegate
        public void onPrint(GeckoSession geckoSession) {
            geckoSession.saveAsPdf().accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda0
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    this.f$0.lambda$onPrint$0((InputStream) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoView$GeckoViewPrintDelegate$$ExternalSyntheticLambda1
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    Log.e(GeckoView.LOGTAG, "Could not create a content PDF to print.", (Throwable) obj);
                }
            });
        }

        @Override // org.mozilla.geckoview.GeckoSession.PrintDelegate
        /* JADX INFO: renamed from: onPrint, reason: merged with bridge method [inline-methods] */
        public void lambda$onPrint$0(InputStream inputStream) {
            onPrintWithStatus(inputStream);
        }

        @Override // org.mozilla.geckoview.GeckoSession.PrintDelegate
        public GeckoResult<Boolean> onPrintWithStatus(InputStream inputStream) {
            GeckoResult<Boolean> geckoResult = new GeckoResult<>();
            if (GeckoView.this.mActivityDelegate == null) {
                Log.w(GeckoView.LOGTAG, "Missing an activity context delegate, which is required for printing.");
                geckoResult.completeExceptionally(new GeckoSession.GeckoPrintException(-4));
                return geckoResult;
            }
            if (GeckoView.this.mActivityDelegate.getActivityContext() == null) {
                Log.w(GeckoView.LOGTAG, "An activity context is required for printing.");
                geckoResult.completeExceptionally(new GeckoSession.GeckoPrintException(-5));
                return geckoResult;
            }
            ((PrintManager) GeckoView.this.mActivityDelegate.getActivityContext().getSystemService("print")).print(BuildConfig.MOZ_APP_UA_NAME, new GeckoViewPrintDocumentAdapter(inputStream, GeckoView.this.getContext(), geckoResult), null);
            return geckoResult;
        }
    }

    @Override // org.mozilla.geckoview.GeckoDisplay.NewSurfaceProvider
    public void requestNewSurface() {
        post(new Runnable() { // from class: org.mozilla.geckoview.GeckoView.5
            @Override // java.lang.Runnable
            public void run() {
                GeckoView.this.mSurfaceWrapper.getView().setVisibility(4);
                GeckoView.this.mSurfaceWrapper.getView().setVisibility(0);
            }
        });
    }

    @Override // android.view.View
    public boolean onDragEvent(DragEvent dragEvent) {
        GeckoSession geckoSession = this.mSession;
        if (geckoSession == null) {
            return false;
        }
        return geckoSession.getPanZoomController().onDragEvent(dragEvent);
    }
}
