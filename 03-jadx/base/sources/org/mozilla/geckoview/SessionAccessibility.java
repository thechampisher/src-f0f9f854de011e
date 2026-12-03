package org.mozilla.geckoview;

import android.graphics.Matrix;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import androidx.compose.ui.platform.AndroidComposeViewAccessibilityDelegateCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import java.util.Arrays;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.GeckoThread;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.mozglue.JNIObject;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class SessionAccessibility {
    private static final String ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE = "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE";
    private static final int BRAILLE_CLICK_BASE_INDEX = -275000000;

    @WrapForJNI
    static final int CLASSNAME_BUTTON = 1;

    @WrapForJNI
    static final int CLASSNAME_CHECKBOX = 2;

    @WrapForJNI
    static final int CLASSNAME_DIALOG = 3;

    @WrapForJNI
    static final int CLASSNAME_EDITTEXT = 4;

    @WrapForJNI
    static final int CLASSNAME_GRIDVIEW = 5;

    @WrapForJNI
    static final int CLASSNAME_IMAGE = 6;

    @WrapForJNI
    static final int CLASSNAME_LISTVIEW = 7;

    @WrapForJNI
    static final int CLASSNAME_MENUITEM = 8;

    @WrapForJNI
    static final int CLASSNAME_PROGRESSBAR = 9;

    @WrapForJNI
    static final int CLASSNAME_RADIOBUTTON = 10;

    @WrapForJNI
    static final int CLASSNAME_SEEKBAR = 11;

    @WrapForJNI
    static final int CLASSNAME_SPINNER = 12;

    @WrapForJNI
    static final int CLASSNAME_TABWIDGET = 13;

    @WrapForJNI
    static final int CLASSNAME_TOGGLEBUTTON = 14;
    static final int CLASSNAME_UNKNOWN = -1;

    @WrapForJNI
    static final int CLASSNAME_VIEW = 0;

    @WrapForJNI
    static final int CLASSNAME_WEBVIEW = 15;

    @WrapForJNI
    static final int FLAG_ACCESSIBILITY_FOCUSED = 0;

    @WrapForJNI
    static final int FLAG_CHECKABLE = 2;

    @WrapForJNI
    static final int FLAG_CHECKED = 4;

    @WrapForJNI
    static final int FLAG_CLICKABLE = 8;

    @WrapForJNI
    static final int FLAG_CONTENT_INVALID = 16;

    @WrapForJNI
    static final int FLAG_CONTEXT_CLICKABLE = 32;

    @WrapForJNI
    static final int FLAG_EDITABLE = 64;

    @WrapForJNI
    static final int FLAG_ENABLED = 128;

    @WrapForJNI
    static final int FLAG_EXPANDABLE = 131072;

    @WrapForJNI
    static final int FLAG_EXPANDED = 262144;

    @WrapForJNI
    static final int FLAG_FOCUSABLE = 256;

    @WrapForJNI
    static final int FLAG_FOCUSED = 512;

    @WrapForJNI
    static final int FLAG_LONG_CLICKABLE = 1024;

    @WrapForJNI
    static final int FLAG_MULTI_LINE = 2048;

    @WrapForJNI
    static final int FLAG_PASSWORD = 4096;

    @WrapForJNI
    static final int FLAG_SCROLLABLE = 8192;

    @WrapForJNI
    static final int FLAG_SELECTABLE = 65536;

    @WrapForJNI
    static final int FLAG_SELECTED = 16384;

    @WrapForJNI
    static final int FLAG_VISIBLE_TO_USER = 32768;

    @WrapForJNI
    static final int HTML_GRANULARITY_ARTICLE = 0;

    @WrapForJNI
    static final int HTML_GRANULARITY_BUTTON = 1;

    @WrapForJNI
    static final int HTML_GRANULARITY_CHECKBOX = 2;

    @WrapForJNI
    static final int HTML_GRANULARITY_COMBOBOX = 3;

    @WrapForJNI
    static final int HTML_GRANULARITY_CONTROL = 4;

    @WrapForJNI
    static final int HTML_GRANULARITY_DEFAULT = -1;

    @WrapForJNI
    static final int HTML_GRANULARITY_FOCUSABLE = 5;

    @WrapForJNI
    static final int HTML_GRANULARITY_FRAME = 6;

    @WrapForJNI
    static final int HTML_GRANULARITY_GRAPHIC = 7;

    @WrapForJNI
    static final int HTML_GRANULARITY_H1 = 8;

    @WrapForJNI
    static final int HTML_GRANULARITY_H2 = 9;

    @WrapForJNI
    static final int HTML_GRANULARITY_H3 = 10;

    @WrapForJNI
    static final int HTML_GRANULARITY_H4 = 11;

    @WrapForJNI
    static final int HTML_GRANULARITY_H5 = 12;

    @WrapForJNI
    static final int HTML_GRANULARITY_H6 = 13;

    @WrapForJNI
    static final int HTML_GRANULARITY_HEADING = 14;

    @WrapForJNI
    static final int HTML_GRANULARITY_LANDMARK = 15;

    @WrapForJNI
    static final int HTML_GRANULARITY_LINK = 16;

    @WrapForJNI
    static final int HTML_GRANULARITY_LIST = 17;

    @WrapForJNI
    static final int HTML_GRANULARITY_LIST_ITEM = 18;

    @WrapForJNI
    static final int HTML_GRANULARITY_MAIN = 19;

    @WrapForJNI
    static final int HTML_GRANULARITY_MEDIA = 20;

    @WrapForJNI
    static final int HTML_GRANULARITY_RADIO = 21;

    @WrapForJNI
    static final int HTML_GRANULARITY_SECTION = 22;

    @WrapForJNI
    static final int HTML_GRANULARITY_TABLE = 23;

    @WrapForJNI
    static final int HTML_GRANULARITY_TEXT_FIELD = 24;

    @WrapForJNI
    static final int HTML_GRANULARITY_UNVISITED_LINK = 25;

    @WrapForJNI
    static final int HTML_GRANULARITY_VISITED_LINK = 26;
    private static final String LOGTAG = "GeckoAccessibility";
    final GeckoSession mSession;
    private View mView;
    private static final String[] CLASSNAMES = {AndroidComposeViewAccessibilityDelegateCompat.ClassName, "android.widget.Button", "android.widget.CheckBox", "android.app.Dialog", AndroidComposeViewAccessibilityDelegateCompat.TextFieldClassName, "android.widget.GridView", "android.widget.Image", "android.widget.ListView", "android.view.MenuItem", "android.widget.ProgressBar", "android.widget.RadioButton", "android.widget.SeekBar", "android.widget.Spinner", "android.widget.TabWidget", "android.widget.ToggleButton", "android.webkit.WebView"};
    private static String[] sHtmlGranularities = {"ARTICLE", "BUTTON", "CHECKBOX", "COMBOBOX", "CONTROL", "FOCUSABLE", "FRAME", "GRAPHIC", "H1", "H2", "H3", "H4", "H5", "H6", "HEADING", "LANDMARK", "LINK", "LIST", "LIST_ITEM", GeckoRuntime.CRASHED_PROCESS_TYPE_MAIN, "MEDIA", "RADIO", "SECTION", "TABLE", "TEXT_FIELD", "UNVISITED_LINK", "VISITED_LINK"};
    final NativeProvider nativeProvider = new NativeProvider();
    private boolean mAttached = false;
    private int mAccessibilityFocusedNode = 0;
    private int mFocusedNode = 0;
    private int mStartOffset = -1;
    private int mEndOffset = -1;
    private boolean mViewFocusRequested = false;

    /* JADX INFO: Access modifiers changed from: private */
    public static String getClassName(int i) {
        if (i >= 0) {
            String[] strArr = CLASSNAMES;
            if (i < strArr.length) {
                return strArr[i];
            }
        }
        Log.e(LOGTAG, "Index " + i + " our of CLASSNAME bounds.");
        return AndroidComposeViewAccessibilityDelegateCompat.ClassName;
    }

    final class NodeProvider extends AccessibilityNodeProvider {
        NodeProvider() {
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public AccessibilityNodeInfo createAccessibilityNodeInfo(int i) {
            AccessibilityNodeInfo nodeFromGecko = SessionAccessibility.this.mAttached ? getNodeFromGecko(i) : null;
            if (nodeFromGecko != null) {
                return nodeFromGecko;
            }
            Log.w(SessionAccessibility.LOGTAG, "Failed to retrieve accessible node virtualDescendantId=" + i + " mAttached=" + SessionAccessibility.this.mAttached);
            AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain(SessionAccessibility.this.mView, -1);
            if (SessionAccessibility.this.mView.getDisplay() != null) {
                SessionAccessibility.this.mView.onInitializeAccessibilityNodeInfo(accessibilityNodeInfoObtain);
            }
            accessibilityNodeInfoObtain.setClassName("android.webkit.WebView");
            return accessibilityNodeInfoObtain;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public boolean performAction(int i, int i2, Bundle bundle) {
            switch (i2) {
                case 4:
                    SessionAccessibility.this.nativeProvider.click(i);
                    return true;
                case 16:
                case 262144:
                case 524288:
                    SessionAccessibility.this.nativeProvider.click(i);
                    return true;
                case 64:
                    SessionAccessibility.this.sendEvent(32768, i, i == -1 ? 15 : -1, null);
                case 32:
                    return true;
                case 128:
                    SessionAccessibility.this.sendEvent(65536, i, -1, null);
                    return true;
                case 256:
                case 512:
                    if (bundle == null) {
                        return false;
                    }
                    int i3 = bundle.getInt(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT);
                    if (i3 <= SessionAccessibility.BRAILLE_CLICK_BASE_INDEX) {
                        SessionAccessibility.this.nativeProvider.click(i);
                    } else if (i3 > 0) {
                        return SessionAccessibility.this.nativeProvider.navigateText(i, i3, SessionAccessibility.this.mStartOffset, SessionAccessibility.this.mEndOffset, i2 == 256, bundle.getBoolean(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN));
                    }
                    return true;
                case 1024:
                    SessionAccessibility.this.requestViewFocus();
                    return SessionAccessibility.this.pivot(i, bundle != null ? bundle.getString(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_HTML_ELEMENT_STRING) : "", true, false);
                case 2048:
                    SessionAccessibility.this.requestViewFocus();
                    return SessionAccessibility.this.pivot(i, bundle != null ? bundle.getString(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_HTML_ELEMENT_STRING) : "", false, false);
                case 4096:
                    if (i == -1) {
                        SessionAccessibility.this.mSession.getPanZoomController().scrollBy(ScreenLength.zero(), ScreenLength.fromVisualViewportHeight(0.8d), 1);
                    }
                    return true;
                case 8192:
                    if (i == -1) {
                        SessionAccessibility.this.mSession.getPanZoomController().scrollBy(ScreenLength.zero(), ScreenLength.fromVisualViewportHeight(-0.8d), 1);
                    }
                    return true;
                case 16384:
                    SessionAccessibility.this.nativeProvider.copy(i);
                    return true;
                case 32768:
                    SessionAccessibility.this.nativeProvider.paste(i);
                    return true;
                case 65536:
                    SessionAccessibility.this.nativeProvider.cut(i);
                    return true;
                case 131072:
                    if (bundle == null) {
                        return false;
                    }
                    SessionAccessibility.this.nativeProvider.setSelection(i, bundle.getInt(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_SELECTION_START_INT), bundle.getInt(AccessibilityNodeInfoCompat.ACTION_ARGUMENT_SELECTION_END_INT));
                    return true;
                case 2097152:
                    if (bundle == null) {
                        return false;
                    }
                    String string = bundle.getString("ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE");
                    if (SessionAccessibility.this.mAttached) {
                        SessionAccessibility.this.nativeProvider.setText(i, string);
                    }
                    return true;
                default:
                    return SessionAccessibility.this.mView.performAccessibilityAction(i2, bundle);
            }
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public AccessibilityNodeInfo findFocus(int i) {
            if (i != 1) {
                if (i == 2 && SessionAccessibility.this.mAccessibilityFocusedNode != 0) {
                    return createAccessibilityNodeInfo(SessionAccessibility.this.mAccessibilityFocusedNode);
                }
            } else if (SessionAccessibility.this.mFocusedNode != 0) {
                return createAccessibilityNodeInfo(SessionAccessibility.this.mFocusedNode);
            }
            return super.findFocus(i);
        }

        private AccessibilityNodeInfo getNodeFromGecko(int i) {
            ThreadUtils.assertOnUiThread();
            AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain(SessionAccessibility.this.mView, i);
            SessionAccessibility.this.nativeProvider.getNodeInfo(i, accessibilityNodeInfoObtain);
            Rect rect = new Rect();
            accessibilityNodeInfoObtain.getBoundsInParent(rect);
            Matrix matrix = new Matrix();
            SessionAccessibility.this.mSession.getClientToScreenMatrix(matrix);
            float[] fArr = new float[2];
            matrix.mapPoints(fArr);
            rect.offset((int) fArr[0], (int) fArr[1]);
            accessibilityNodeInfoObtain.setBoundsInScreen(rect);
            return accessibilityNodeInfoObtain;
        }
    }

    SessionAccessibility(GeckoSession geckoSession) {
        this.mSession = geckoSession;
        Settings.updateAccessibilitySettings();
    }

    static void setForceEnabled(boolean z) {
        Settings.setForceEnabled(z);
    }

    public View getView() {
        ThreadUtils.assertOnUiThread();
        return this.mView;
    }

    public void setView(View view) {
        ThreadUtils.assertOnUiThread();
        View view2 = this.mView;
        if (view2 != null) {
            view2.setAccessibilityDelegate(null);
        }
        this.mView = view;
        if (view == null) {
            return;
        }
        view.setAccessibilityDelegate(new View.AccessibilityDelegate() { // from class: org.mozilla.geckoview.SessionAccessibility.1
            private NodeProvider mProvider;

            @Override // android.view.View.AccessibilityDelegate
            public AccessibilityNodeProvider getAccessibilityNodeProvider(View view3) {
                if (view3 != SessionAccessibility.this.mView) {
                    return null;
                }
                if (this.mProvider == null) {
                    this.mProvider = SessionAccessibility.this.new NodeProvider();
                }
                return this.mProvider;
            }

            @Override // android.view.View.AccessibilityDelegate
            public void sendAccessibilityEvent(View view3, int i) {
                if (i == 8) {
                    return;
                }
                super.sendAccessibilityEvent(view3, i);
            }
        });
    }

    private boolean isInTest() {
        View view = this.mView;
        return view != null && view.getDisplay() == null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestViewFocus() {
        if (this.mView.isFocused() || isInTest()) {
            return;
        }
        this.mViewFocusRequested = true;
        this.mView.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class Settings {
        private static volatile boolean sEnabled;
        private static volatile boolean sForceEnabled;
        private static volatile boolean sTouchExplorationEnabled;

        @WrapForJNI(dispatchTo = "gecko")
        private static native void toggleNativeAccessibility(boolean z);

        private Settings() {
        }

        public static void setForceEnabled(boolean z) {
            sForceEnabled = z;
            dispatch();
        }

        static {
            AccessibilityManager accessibilityManager = (AccessibilityManager) GeckoAppShell.getApplicationContext().getSystemService("accessibility");
            accessibilityManager.addAccessibilityStateChangeListener(new AccessibilityManager.AccessibilityStateChangeListener() { // from class: org.mozilla.geckoview.SessionAccessibility$Settings$$ExternalSyntheticLambda0
                @Override // android.view.accessibility.AccessibilityManager.AccessibilityStateChangeListener
                public final void onAccessibilityStateChanged(boolean z) {
                    SessionAccessibility.Settings.updateAccessibilitySettings();
                }
            });
            accessibilityManager.addTouchExplorationStateChangeListener(new AccessibilityManager.TouchExplorationStateChangeListener() { // from class: org.mozilla.geckoview.SessionAccessibility$Settings$$ExternalSyntheticLambda1
                @Override // android.view.accessibility.AccessibilityManager.TouchExplorationStateChangeListener
                public final void onTouchExplorationStateChanged(boolean z) {
                    SessionAccessibility.Settings.updateAccessibilitySettings();
                }
            });
        }

        public static boolean isEnabled() {
            return sEnabled || sForceEnabled;
        }

        public static boolean isTouchExplorationEnabled() {
            return sTouchExplorationEnabled || sForceEnabled;
        }

        public static void updateAccessibilitySettings() {
            AccessibilityManager accessibilityManager = (AccessibilityManager) GeckoAppShell.getApplicationContext().getSystemService("accessibility");
            sEnabled = accessibilityManager.isEnabled();
            sTouchExplorationEnabled = sEnabled && accessibilityManager.isTouchExplorationEnabled();
            dispatch();
        }

        static void dispatch() {
            if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
                toggleNativeAccessibility(isEnabled());
            } else {
                GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, (Class<?>) Settings.class, "toggleNativeAccessibility", Boolean.valueOf(isEnabled()));
            }
        }
    }

    public boolean onMotionEvent(MotionEvent motionEvent) {
        ThreadUtils.assertOnUiThread();
        if (!Settings.isTouchExplorationEnabled() || motionEvent.getSource() != 4098) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 7 && actionMasked != 9 && actionMasked != 10) {
            return false;
        }
        requestViewFocus();
        NativeProvider nativeProvider = this.nativeProvider;
        int i = this.mAccessibilityFocusedNode;
        if (i == 0) {
            i = -1;
        }
        nativeProvider.exploreByTouch(i, motionEvent.getX(), motionEvent.getY());
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void sendEvent(int i, int i2, int i3, GeckoBundle geckoBundle) {
        ThreadUtils.assertOnUiThread();
        if (this.mView == null || !this.mAttached) {
            return;
        }
        if (this.mViewFocusRequested && i3 == 15) {
            this.mViewFocusRequested = false;
            return;
        }
        AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i);
        accessibilityEventObtain.setPackageName(GeckoAppShell.getApplicationContext().getPackageName());
        accessibilityEventObtain.setSource(this.mView, i2);
        accessibilityEventObtain.setEnabled(true);
        if (i3 == -1) {
            i3 = this.nativeProvider.getNodeClassName(i2);
        }
        accessibilityEventObtain.setClassName(getClassName(i3));
        if (geckoBundle != null) {
            if (geckoBundle.containsKey("text")) {
                accessibilityEventObtain.getText().add(geckoBundle.getString("text"));
            }
            accessibilityEventObtain.setContentDescription(geckoBundle.getString("description", ""));
            accessibilityEventObtain.setAddedCount(geckoBundle.getInt("addedCount", -1));
            accessibilityEventObtain.setRemovedCount(geckoBundle.getInt("removedCount", -1));
            accessibilityEventObtain.setFromIndex(geckoBundle.getInt("fromIndex", -1));
            accessibilityEventObtain.setItemCount(geckoBundle.getInt("itemCount", -1));
            accessibilityEventObtain.setCurrentItemIndex(geckoBundle.getInt("currentItemIndex", -1));
            accessibilityEventObtain.setBeforeText(geckoBundle.getString("beforeText", ""));
            accessibilityEventObtain.setToIndex(geckoBundle.getInt("toIndex", -1));
            accessibilityEventObtain.setScrollX(geckoBundle.getInt("scrollX", -1));
            accessibilityEventObtain.setScrollY(geckoBundle.getInt("scrollY", -1));
            accessibilityEventObtain.setMaxScrollX(geckoBundle.getInt("maxScrollX", -1));
            accessibilityEventObtain.setMaxScrollY(geckoBundle.getInt("maxScrollY", -1));
            accessibilityEventObtain.setChecked((geckoBundle.getInt("flags") & 4) != 0);
        }
        if (i == 8) {
            this.mFocusedNode = i2;
            if (!this.mView.isFocused() && !isInTest()) {
                return;
            }
        } else if (i == 32768) {
            this.mStartOffset = -1;
            this.mEndOffset = -1;
            this.mAccessibilityFocusedNode = i2;
        } else if (i != 65536) {
            if (i == 131072) {
                this.mStartOffset = accessibilityEventObtain.getFromIndex();
                this.mEndOffset = accessibilityEventObtain.getToIndex();
            }
        } else if (this.mAccessibilityFocusedNode == i2) {
            this.mAccessibilityFocusedNode = 0;
        }
        try {
            View view = this.mView;
            ((ViewParent) view).requestSendAccessibilityEvent(view, accessibilityEventObtain);
        } catch (IllegalStateException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean pivot(int i, String str, boolean z, boolean z2) {
        if (!z && i == -1) {
            return false;
        }
        boolean zPivotNative = this.nativeProvider.pivotNative(i, Arrays.asList(sHtmlGranularities).indexOf(str), z, z2);
        if (zPivotNative || z) {
            return zPivotNative;
        }
        sendEvent(32768, -1, 15, null);
        return true;
    }

    final class NativeProvider extends JNIObject {
        @WrapForJNI(dispatchTo = "gecko")
        public native void click(int i);

        @WrapForJNI(dispatchTo = "gecko")
        public native void copy(int i);

        @WrapForJNI(dispatchTo = "gecko")
        public native void cut(int i);

        @WrapForJNI(dispatchTo = "gecko")
        public native void exploreByTouch(int i, float f, float f2);

        @WrapForJNI(dispatchTo = "current")
        public native int getNodeClassName(int i);

        @WrapForJNI(dispatchTo = "current")
        public native void getNodeInfo(int i, AccessibilityNodeInfo accessibilityNodeInfo);

        @WrapForJNI(dispatchTo = "current")
        public native boolean navigateText(int i, int i2, int i3, int i4, boolean z, boolean z2);

        @WrapForJNI(dispatchTo = "gecko")
        public native void paste(int i);

        @WrapForJNI(dispatchTo = "current", stubName = "Pivot")
        public native boolean pivotNative(int i, int i2, boolean z, boolean z2);

        @WrapForJNI(dispatchTo = "gecko")
        public native void setSelection(int i, int i2, int i3);

        @WrapForJNI(dispatchTo = "gecko")
        public native void setText(int i, String str);

        NativeProvider() {
        }

        @WrapForJNI(calledFrom = "ui")
        private void setAttached(boolean z) {
            SessionAccessibility.this.mAttached = z;
        }

        @Override // org.mozilla.gecko.mozglue.JNIObject
        protected void disposeNative() {
            throw new UnsupportedOperationException();
        }

        @WrapForJNI(calledFrom = "gecko", stubName = "SendEvent")
        private void sendEventNative(final int i, final int i2, final int i3, final GeckoBundle geckoBundle) {
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.SessionAccessibility.NativeProvider.1
                @Override // java.lang.Runnable
                public void run() {
                    SessionAccessibility.this.sendEvent(i, i2, i3, geckoBundle);
                }
            });
        }

        @WrapForJNI
        private void populateNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo, int i, int i2, int[] iArr, int i3, int i4, int[] iArr2, String str, String str2, String str3, String str4, String str5, String str6, int i5) {
            if (SessionAccessibility.this.mView == null) {
                return;
            }
            boolean z = i == -1;
            if (z) {
                if (SessionAccessibility.this.mView.getDisplay() != null) {
                    SessionAccessibility.this.mView.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
                }
                accessibilityNodeInfo.addAction(8192);
                accessibilityNodeInfo.addAction(4096);
            } else {
                accessibilityNodeInfo.setParent(SessionAccessibility.this.mView, i2);
            }
            accessibilityNodeInfo.setPackageName(GeckoAppShell.getApplicationContext().getPackageName());
            accessibilityNodeInfo.setClassName(SessionAccessibility.getClassName(i4));
            if (str != null) {
                accessibilityNodeInfo.setText(str);
            }
            if (str2 != null) {
                accessibilityNodeInfo.setContentDescription(str2);
            }
            accessibilityNodeInfo.addAction(1024);
            accessibilityNodeInfo.addAction(2048);
            accessibilityNodeInfo.addAction(512);
            accessibilityNodeInfo.addAction(256);
            accessibilityNodeInfo.setMovementGranularities(15);
            int i6 = i3 & 8;
            if (i6 != 0) {
                accessibilityNodeInfo.addAction(16);
            }
            accessibilityNodeInfo.setCheckable((i3 & 2) != 0);
            accessibilityNodeInfo.setChecked((i3 & 4) != 0);
            accessibilityNodeInfo.setClickable(i6 != 0);
            accessibilityNodeInfo.setEnabled((i3 & 128) != 0);
            accessibilityNodeInfo.setFocusable((i3 & 256) != 0);
            accessibilityNodeInfo.setLongClickable((i3 & 1024) != 0);
            accessibilityNodeInfo.setPassword((i3 & 4096) != 0);
            accessibilityNodeInfo.setScrollable((i3 & 8192) != 0);
            accessibilityNodeInfo.setSelected((i3 & 16384) != 0);
            accessibilityNodeInfo.setVisibleToUser((i3 & 32768) != 0);
            if (SessionAccessibility.this.mAccessibilityFocusedNode == i) {
                accessibilityNodeInfo.addAction(128);
                accessibilityNodeInfo.setAccessibilityFocused(true);
            } else {
                accessibilityNodeInfo.addAction(64);
            }
            accessibilityNodeInfo.setFocused(SessionAccessibility.this.mFocusedNode == i);
            accessibilityNodeInfo.setBoundsInParent(new Rect(iArr2[0], iArr2[1], iArr2[2], iArr2[3]));
            for (int i7 : iArr) {
                accessibilityNodeInfo.addChild(SessionAccessibility.this.mView, i7);
            }
            accessibilityNodeInfo.setViewIdResourceName(str6);
            if ((i3 & 64) != 0) {
                accessibilityNodeInfo.addAction(131072);
                accessibilityNodeInfo.addAction(65536);
                accessibilityNodeInfo.addAction(16384);
                accessibilityNodeInfo.addAction(32768);
                accessibilityNodeInfo.setEditable(true);
            }
            accessibilityNodeInfo.setMultiLine((i3 & 2048) != 0);
            accessibilityNodeInfo.setContentInvalid((i3 & 16) != 0);
            Bundle extras = accessibilityNodeInfo.getExtras();
            if (str3 != null) {
                extras.putCharSequence("AccessibilityNodeInfo.hint", str3);
                if (Build.VERSION.SDK_INT >= 26) {
                    accessibilityNodeInfo.setHintText(str3);
                }
            }
            if (str4 != null) {
                extras.putCharSequence("AccessibilityNodeInfo.geckoRole", str4);
            }
            if (str5 != null) {
                extras.putCharSequence("AccessibilityNodeInfo.roleDescription", str5);
            }
            if (z) {
                extras.putCharSequence("ACTION_ARGUMENT_HTML_ELEMENT_STRING_VALUES", TextUtils.join(",", SessionAccessibility.sHtmlGranularities));
            }
            if (i5 != 0) {
                accessibilityNodeInfo.setInputType(i5);
            }
            if ((i3 & 131072) != 0) {
                if ((262144 & i3) != 0) {
                    accessibilityNodeInfo.removeAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND);
                    accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE);
                } else {
                    accessibilityNodeInfo.removeAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE);
                    accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND);
                }
            }
            accessibilityNodeInfo.setContextClickable((i3 & 32) != 0);
        }

        @WrapForJNI
        private void populateNodeCollectionItemInfo(AccessibilityNodeInfo accessibilityNodeInfo, int i, int i2, int i3, int i4) {
            accessibilityNodeInfo.setCollectionItemInfo(AccessibilityNodeInfo.CollectionItemInfo.obtain(i, i2, i3, i4, false));
        }

        @WrapForJNI
        private void populateNodeCollectionInfo(AccessibilityNodeInfo accessibilityNodeInfo, int i, int i2, int i3, boolean z) {
            accessibilityNodeInfo.setCollectionInfo(AccessibilityNodeInfo.CollectionInfo.obtain(i, i2, z, i3));
        }

        @WrapForJNI
        private void populateNodeRangeInfo(AccessibilityNodeInfo accessibilityNodeInfo, int i, float f, float f2, float f3) {
            accessibilityNodeInfo.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(i, f, f2, f3));
        }
    }
}
