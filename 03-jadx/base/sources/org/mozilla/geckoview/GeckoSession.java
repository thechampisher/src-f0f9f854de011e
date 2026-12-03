package org.mozilla.geckoview;

import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.view.PointerIcon;
import android.view.Surface;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.CursorAnchorInfo;
import android.view.inputmethod.ExtractedText;
import android.view.inputmethod.ExtractedTextRequest;
import android.widget.Magnifier;
import androidx.autofill.HintConstants;
import androidx.core.app.NotificationCompat;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.android.gms.measurement.api.AppMeasurementSdk;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.AbstractSequentialList;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;
import org.jsoup.Jsoup$$ExternalSyntheticApiModelOutline0;
import org.mozilla.gecko.EventDispatcher;
import org.mozilla.gecko.GeckoAppShell;
import org.mozilla.gecko.GeckoDragAndDrop;
import org.mozilla.gecko.GeckoThread;
import org.mozilla.gecko.IGeckoEditableParent;
import org.mozilla.gecko.MagnifiableSurfaceView;
import org.mozilla.gecko.NativeQueue;
import org.mozilla.gecko.annotation.WrapForJNI;
import org.mozilla.gecko.mozglue.JNIObject;
import org.mozilla.gecko.util.BundleEventListener;
import org.mozilla.gecko.util.EventCallback;
import org.mozilla.gecko.util.GeckoBundle;
import org.mozilla.gecko.util.IntentUtils;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class GeckoSession {
    static final int COMPOSITOR_CONTROLLER_OPEN = 2;
    private static final int DATA_URI_MAX_LENGTH = 2097152;
    private static final boolean DEBUG = false;
    public static final int FINDER_DISPLAY_DIM_PAGE = 2;
    public static final int FINDER_DISPLAY_DRAW_LINK_OUTLINE = 4;
    public static final int FINDER_DISPLAY_HIGHLIGHT_ALL = 1;
    public static final int FINDER_FIND_BACKWARDS = 1;
    public static final int FINDER_FIND_FORWARD = 0;
    public static final int FINDER_FIND_LINKS_ONLY = 8;
    public static final int FINDER_FIND_MATCH_CASE = 2;
    public static final int FINDER_FIND_WHOLE_WORD = 4;
    static final int FIRST_PAINT = 0;
    public static final int HEADER_FILTER_CORS_SAFELISTED = 1;
    public static final int HEADER_FILTER_UNRESTRICTED_UNSAFE = 2;
    static final int IS_COMPOSITOR_CONTROLLER_OPEN = 3;
    static final int LAYERS_UPDATED = 1;
    public static final int LOAD_FLAGS_ALLOW_POPUPS = 8;
    public static final int LOAD_FLAGS_BYPASS_CACHE = 1;
    public static final int LOAD_FLAGS_BYPASS_CLASSIFIER = 16;
    public static final int LOAD_FLAGS_BYPASS_LOAD_URI_DELEGATE = 128;
    public static final int LOAD_FLAGS_BYPASS_PROXY = 2;
    public static final int LOAD_FLAGS_EXTERNAL = 4;
    public static final int LOAD_FLAGS_FORCE_ALLOW_DATA_URI = 32;
    public static final int LOAD_FLAGS_NONE = 0;
    public static final int LOAD_FLAGS_REPLACE_HISTORY = 64;
    private static final String LOGTAG = "GeckoSession";
    private static final int NOTIFY_MEMORY_PRESSURE_DELAY_MS = 10000;
    private static final WeakReference<Owner> NO_OWNER = new WeakReference<>(null);
    public static final int PRIORITY_DEFAULT = 0;
    public static final int PRIORITY_HIGH = 1;
    private static final int WINDOW_CLOSE = 0;
    private static final int WINDOW_OPEN = 1;
    private static final int WINDOW_TRANSFER_IN = 3;
    private static final int WINDOW_TRANSFER_OUT = 2;
    int handlersCount;
    private SessionAccessibility mAccessibility;
    private boolean mAttachedCompositor;
    private Autofill.Support mAutofillSupport;
    private int mClientHeight;
    private int mClientTop;
    final Compositor mCompositor;
    private boolean mCompositorReady;
    private CompositorScrollDelegate mCompositorScrollDelegate;
    private final GeckoSessionHandler<ContentBlocking.Delegate> mContentBlockingHandler;
    private final GeckoSessionHandler<ContentDelegate> mContentHandler;
    private CompositorController mController;
    private GeckoDisplay mDisplay;
    private int mDynamicToolbarMaxHeight;
    private final EventDispatcher mEventDispatcher;
    private final GeckoSessionHandler<ExperimentDelegate> mExperimentHandler;
    private SessionFinder mFinder;
    private int mFixedBottomOffset;
    private int mHeight;
    private final GeckoSessionHandler<HistoryDelegate> mHistoryHandler;
    private String mId;
    private int mKeyboardHeight;
    private int mLeft;
    private final Listener mListener;
    private SessionMagnifier mMagnifier;
    private final GeckoSessionHandler<MediaDelegate> mMediaHandler;
    private final MediaSession.Handler mMediaSessionHandler;
    private final NativeQueue mNativeQueue;
    private final GeckoSessionHandler<NavigationDelegate> mNavigationHandler;
    private GeckoDisplay.NewSurfaceProvider mNewSurfaceProvider;
    private final Runnable mNotifyMemoryPressure;
    private OverscrollEdgeEffect mOverscroll;
    private WeakReference<Owner> mOwner;
    private PanZoomController mPanZoomController;
    private SessionPdfFileSaver mPdfFileSaver;
    private final GeckoSessionHandler<PermissionDelegate> mPermissionHandler;
    private final GeckoSessionHandler<PrintDelegate> mPrintHandler;
    private final GeckoSessionHandler<ContentDelegate> mProcessHangHandler;
    private final GeckoSessionHandler<ProgressDelegate> mProgressHandler;
    private final PromptController mPromptController;
    private PromptDelegate mPromptDelegate;
    private final GeckoSessionHandler<ScrollDelegate> mScrollHandler;
    private final GeckoSessionHandler<SelectionActionDelegate> mSelectionActionDelegate;
    private final GeckoSessionHandler<?>[] mSessionHandlers;
    private GeckoSessionSettings mSettings;
    private boolean mShouldPinOnScreen;
    private SessionState mStateCache;
    private GeckoDisplay.SurfaceInfo mSurfaceInfo;
    private final SessionTextInput mTextInput;
    private int mTop;
    private TranslationsController.SessionTranslation mTranslations;
    private final TranslationsController.SessionTranslation.Handler mTranslationsHandler;
    private float mViewportLeft;
    private float mViewportTop;
    private float mViewportZoom;
    private final WebExtension.SessionController mWebExtensionController;
    private int mWidth;
    protected Window mWindow;

    @Retention(RetentionPolicy.SOURCE)
    public @interface ClipboardPermissionType {
    }

    public interface CompositorScrollDelegate {
        default void onScrollChanged(GeckoSession geckoSession, ScrollPositionUpdate scrollPositionUpdate) {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface FinderDisplayFlags {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface FinderFindFlags {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface HeaderFilter {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface LoadFlags {
    }

    interface Owner {
        void onRelease();
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface Permission {
    }

    public interface PrintDelegate {
        default void onPrint(InputStream inputStream) {
        }

        default void onPrint(GeckoSession geckoSession) {
        }

        default GeckoResult<Boolean> onPrintWithStatus(InputStream inputStream) {
            return null;
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface Priority {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface RestartReason {
    }

    public interface ScrollDelegate {
        default void onScrollChanged(GeckoSession geckoSession, int i, int i2) {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface SelectionActionDelegateAction {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface SelectionActionDelegateFlag {
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface SelectionActionDelegateHideReason {
    }

    interface SessionMagnifier {
        default void dismiss() {
        }

        default View getView() {
            return null;
        }

        default void setView(View view) {
        }

        default void show(PointF pointF) {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface TargetWindow {
    }

    public interface TextInputDelegate {
        public static final int RESTART_REASON_BLUR = 1;
        public static final int RESTART_REASON_CONTENT_CHANGE = 2;
        public static final int RESTART_REASON_FOCUS = 0;

        default void hideSoftInput(GeckoSession geckoSession) {
        }

        default void restartInput(GeckoSession geckoSession, int i) {
        }

        default void showSoftInput(GeckoSession geckoSession) {
        }

        default void updateCursorAnchorInfo(GeckoSession geckoSession, CursorAnchorInfo cursorAnchorInfo) {
        }

        default void updateExtractedText(GeckoSession geckoSession, ExtractedTextRequest extractedTextRequest, ExtractedText extractedText) {
        }

        default void updateSelection(GeckoSession geckoSession, int i, int i2, int i3, int i4) {
        }
    }

    @Retention(RetentionPolicy.SOURCE)
    public @interface VisitFlags {
    }

    private enum State implements NativeQueue.State {
        INITIAL(0),
        READY(1);

        private final int mRank;

        @Override // org.mozilla.gecko.NativeQueue.State
        public boolean is(NativeQueue.State state) {
            return this == state;
        }

        State(int i) {
            this.mRank = i;
        }

        @Override // org.mozilla.gecko.NativeQueue.State
        public boolean isAtLeast(NativeQueue.State state) {
            return (state instanceof State) && this.mRank >= ((State) state).mRank;
        }
    }

    private class SessionMagnifierP implements SessionMagnifier {
        private final Compositor mCompositor;
        private Magnifier mMagnifier;
        private View mView;

        private SessionMagnifierP(Compositor compositor) {
            this.mCompositor = compositor;
        }

        @Override // org.mozilla.geckoview.GeckoSession.SessionMagnifier
        public View getView() {
            ThreadUtils.assertOnUiThread();
            return this.mView;
        }

        @Override // org.mozilla.geckoview.GeckoSession.SessionMagnifier
        public void setView(View view) {
            ThreadUtils.assertOnUiThread();
            Magnifier magnifier = this.mMagnifier;
            if (magnifier != null) {
                magnifier.dismiss();
                this.mMagnifier = null;
            }
            this.mView = view;
        }

        @Override // org.mozilla.geckoview.GeckoSession.SessionMagnifier
        public void show(PointF pointF) {
            ThreadUtils.assertOnUiThread();
            if (this.mView == null) {
                return;
            }
            if (this.mMagnifier == null) {
                Jsoup$$ExternalSyntheticApiModelOutline0.m$3();
                this.mMagnifier = Jsoup$$ExternalSyntheticApiModelOutline0.m13294m(this.mView);
            }
            View view = this.mView;
            if (view instanceof MagnifiableSurfaceView) {
                ((MagnifiableSurfaceView) view).setMagnifierSurface(this.mCompositor.getMagnifiableSurface());
            }
            this.mMagnifier.show(pointF.x, pointF.y);
            View view2 = this.mView;
            if (view2 instanceof MagnifiableSurfaceView) {
                ((MagnifiableSurfaceView) view2).setMagnifierSurface(null);
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.SessionMagnifier
        public void dismiss() {
            ThreadUtils.assertOnUiThread();
            Magnifier magnifier = this.mMagnifier;
            if (magnifier == null) {
                return;
            }
            magnifier.dismiss();
            this.mMagnifier = null;
        }
    }

    String getId() {
        return this.mId;
    }

    class Compositor extends JNIObject {
        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void attachNPZC(PanZoomController.NativeProvider nativeProvider);

        @Override // org.mozilla.gecko.mozglue.JNIObject
        @WrapForJNI(dispatchTo = "gecko")
        protected native void disposeNative();

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void enableLayerUpdateNotifications(boolean z);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native Surface getMagnifiableSurface();

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void notifyMemoryPressure();

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void onBoundsChanged(int i, int i2, int i3, int i4);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void onKeyboardHeightChanged(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void onSafeAreaInsetsChanged(int i, int i2, int i3, int i4);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        native void requestScreenPixels(GeckoResult<Bitmap> geckoResult, Bitmap bitmap, int i, int i2, int i3, int i4, int i5, int i6);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void sendToolbarAnimatorMessage(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void setDefaultClearColor(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void setDynamicToolbarMaxHeight(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
        public native void setFixedBottomOffset(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void setMaxToolbarHeight(int i);

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void syncPauseCompositor();

        @WrapForJNI(calledFrom = "ui", dispatchTo = "current")
        public native void syncResumeResizeCompositor(int i, int i2, int i3, int i4, Object obj, Object obj2);

        Compositor() {
        }

        public boolean isReady() {
            return GeckoSession.this.isCompositorReady();
        }

        @WrapForJNI(calledFrom = "ui")
        private void onCompositorAttached() {
            GeckoSession.this.onCompositorAttached();
        }

        @WrapForJNI(calledFrom = "ui")
        private void onCompositorDetached() {
            GeckoSession.this.onCompositorDetached();
        }

        @WrapForJNI(calledFrom = "ui")
        private void recvToolbarAnimatorMessage(int i) {
            GeckoSession.this.handleCompositorMessage(i);
        }

        @WrapForJNI(calledFrom = "ui")
        private void requestNewSurface() {
            GeckoDisplay.NewSurfaceProvider newSurfaceProvider = GeckoSession.this.mNewSurfaceProvider;
            if (newSurfaceProvider != null) {
                newSurfaceProvider.requestNewSurface();
            } else {
                Log.w(GeckoSession.LOGTAG, "Cannot request new Surface: No NewSurfaceProvider set.");
            }
        }

        @WrapForJNI(calledFrom = "ui")
        private void updateRootFrameMetrics(float f, float f2, float f3) {
            GeckoSession.this.onMetricsChanged(f, f2, f3);
        }

        @WrapForJNI(calledFrom = "ui")
        private void updateOverscrollVelocity(float f, float f2) {
            GeckoSession.this.updateOverscrollVelocity(f, f2);
        }

        @WrapForJNI(calledFrom = "ui")
        private void updateOverscrollOffset(float f, float f2) {
            GeckoSession.this.updateOverscrollOffset(f, f2);
        }

        @WrapForJNI(calledFrom = "ui")
        public void setPointerIcon(int i, Bitmap bitmap, float f, float f2) {
            GeckoSession.this.setPointerIcon(i, bitmap, f, f2);
        }

        @WrapForJNI(calledFrom = "ui")
        private void startDragAndDrop(Bitmap bitmap) {
            GeckoSession.this.startDragAndDrop(bitmap);
        }

        @WrapForJNI(calledFrom = "ui")
        private void updateDragImage(Bitmap bitmap) {
            GeckoSession.this.updateDragImage(bitmap);
        }

        protected void finalize() throws Throwable {
            disposeNative();
        }
    }

    @WrapForJNI(calledFrom = "ui", stubName = "GetCompositor")
    private Object getCompositorFromNative() {
        if (this.mCompositorReady) {
            return this.mCompositor;
        }
        return null;
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$2, reason: invalid class name */
    class AnonymousClass2 extends GeckoSessionHandler<HistoryDelegate> {
        AnonymousClass2(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(HistoryDelegate historyDelegate, String str, GeckoBundle geckoBundle, final EventCallback eventCallback) {
            GeckoBundle bundle;
            if ("GeckoView:OnVisited".equals(str)) {
                GeckoResult<Boolean> geckoResultOnVisited = historyDelegate.onVisited(GeckoSession.this, geckoBundle.getString(ImagesContract.URL), geckoBundle.getString("lastVisitedURL"), geckoBundle.getInt("flags"));
                if (geckoResultOnVisited == null) {
                    eventCallback.sendSuccess(false);
                    return;
                } else {
                    geckoResultOnVisited.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$2$$ExternalSyntheticLambda0
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            GeckoSession.AnonymousClass2.lambda$handleMessage$0(eventCallback, (Boolean) obj);
                        }
                    }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$2$$ExternalSyntheticLambda1
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            eventCallback.sendSuccess(false);
                        }
                    });
                    return;
                }
            }
            if ("GeckoView:GetVisited".equals(str)) {
                GeckoResult<boolean[]> visited = historyDelegate.getVisited(GeckoSession.this, geckoBundle.getStringArray("urls"));
                if (visited == null) {
                    eventCallback.sendSuccess(null);
                    return;
                } else {
                    visited.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$2$$ExternalSyntheticLambda2
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            eventCallback.sendSuccess((boolean[]) obj);
                        }
                    }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$2$$ExternalSyntheticLambda3
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            eventCallback.sendError("Failed to fetch visited statuses for URIs");
                        }
                    });
                    return;
                }
            }
            if (!"GeckoView:StateUpdated".equals(str) || (bundle = geckoBundle.getBundle("data")) == null) {
                return;
            }
            int size = GeckoSession.this.mStateCache.size();
            GeckoSession.this.mStateCache.updateSessionState(bundle);
            ProgressDelegate progressDelegate = GeckoSession.this.getProgressDelegate();
            if (progressDelegate != null) {
                SessionState sessionState = new SessionState(GeckoSession.this.mStateCache);
                if (!sessionState.isEmpty()) {
                    progressDelegate.onSessionStateChange(GeckoSession.this, sessionState);
                }
            }
            if (bundle.getBundle("historychange") != null) {
                SessionState sessionState2 = new SessionState(GeckoSession.this.mStateCache);
                historyDelegate.onHistoryStateChange(GeckoSession.this, sessionState2);
                if (size <= 1 || sessionState2.size() != 1 || GeckoSession.this.mNavigationHandler.getDelegate() == null) {
                    return;
                }
                ((NavigationDelegate) GeckoSession.this.mNavigationHandler.getDelegate()).onCanGoForward(GeckoSession.this, false);
                ((NavigationDelegate) GeckoSession.this.mNavigationHandler.getDelegate()).onCanGoBack(GeckoSession.this, false);
            }
        }

        static /* synthetic */ void lambda$handleMessage$0(EventCallback eventCallback, Boolean bool) {
            bool.booleanValue();
            eventCallback.sendSuccess(bool);
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$3, reason: invalid class name */
    class AnonymousClass3 extends GeckoSessionHandler<ContentDelegate> {
        AnonymousClass3(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(final ContentDelegate contentDelegate, String str, GeckoBundle geckoBundle, final EventCallback eventCallback) throws Throwable {
            if ("GeckoView:ContentCrash".equals(str)) {
                GeckoSession.this.close();
                contentDelegate.onCrash(GeckoSession.this);
                return;
            }
            if ("GeckoView:ContentKill".equals(str)) {
                GeckoSession.this.close();
                contentDelegate.onKill(GeckoSession.this);
                return;
            }
            if ("GeckoView:ContextMenu".equals(str)) {
                contentDelegate.onContextMenu(GeckoSession.this, geckoBundle.getInt("screenX"), geckoBundle.getInt("screenY"), new ContentDelegate.ContextElement(geckoBundle.getString("baseUri"), geckoBundle.getString("uri"), geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE), geckoBundle.getString("alt"), geckoBundle.getString("elementType"), geckoBundle.getString("elementSrc"), geckoBundle.getString("textContent")));
                return;
            }
            if ("GeckoView:DOMMetaViewportFit".equals(str)) {
                contentDelegate.onMetaViewportFitChange(GeckoSession.this, geckoBundle.getString("viewportfit"));
                return;
            }
            if ("GeckoView:PageTitleChanged".equals(str)) {
                contentDelegate.onTitleChange(GeckoSession.this, geckoBundle.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE));
                return;
            }
            if ("GeckoView:FocusRequest".equals(str)) {
                contentDelegate.onFocusRequest(GeckoSession.this);
                return;
            }
            if ("GeckoView:DOMWindowClose".equals(str)) {
                if (GeckoSession.this.getSelectionActionDelegate() != null) {
                    GeckoSession.this.getSelectionActionDelegate().onDismissClipboardPermissionRequest(GeckoSession.this);
                }
                contentDelegate.onCloseRequest(GeckoSession.this);
                return;
            }
            if ("GeckoView:FullScreenEnter".equals(str)) {
                contentDelegate.onFullScreen(GeckoSession.this, true);
                return;
            }
            if ("GeckoView:FullScreenExit".equals(str)) {
                contentDelegate.onFullScreen(GeckoSession.this, false);
                return;
            }
            if ("GeckoView:WebAppManifest".equals(str)) {
                GeckoBundle bundle = geckoBundle.getBundle("manifest");
                if (bundle == null) {
                    return;
                }
                try {
                    contentDelegate.onWebAppManifest(GeckoSession.this, GeckoSession.fixupWebAppManifest(bundle.toJSONObject()));
                    return;
                } catch (JSONException e) {
                    Log.e(GeckoSession.LOGTAG, "Failed to convert web app manifest to JSON", e);
                    return;
                }
            }
            if ("GeckoView:FirstContentfulPaint".equals(str)) {
                contentDelegate.onFirstContentfulPaint(GeckoSession.this);
                return;
            }
            if ("GeckoView:PaintStatusReset".equals(str)) {
                contentDelegate.onPaintStatusReset(GeckoSession.this);
                return;
            }
            if ("GeckoView:PreviewImage".equals(str)) {
                contentDelegate.onPreviewImage(GeckoSession.this, geckoBundle.getString("previewImageUrl"));
                return;
            }
            if ("GeckoView:CookieBannerEvent:Detected".equals(str)) {
                contentDelegate.onCookieBannerDetected(GeckoSession.this);
                return;
            }
            if ("GeckoView:CookieBannerEvent:Handled".equals(str)) {
                contentDelegate.onCookieBannerHandled(GeckoSession.this);
                return;
            }
            if ("GeckoView:SavePdf".equals(str)) {
                GeckoResult<WebResponse> geckoResultCreateResponse = SessionPdfFileSaver.createResponse(GeckoSession.this, geckoBundle.getString(ImagesContract.URL), geckoBundle.getString("filename"), geckoBundle.getString("originalUrl"), geckoBundle.getBoolean("skipConfirmation"), geckoBundle.getBoolean("requestExternalApp"));
                if (geckoResultCreateResponse != null) {
                    geckoResultCreateResponse.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$3$$ExternalSyntheticLambda0
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            this.f$0.lambda$handleMessage$1(contentDelegate, (WebResponse) obj);
                        }
                    }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$3$$ExternalSyntheticLambda1
                        @Override // org.mozilla.geckoview.GeckoResult.Consumer
                        public final void accept(Object obj) {
                            GeckoSession.AnonymousClass3.lambda$handleMessage$2(eventCallback, (Throwable) obj);
                        }
                    });
                } else if (eventCallback != null) {
                    eventCallback.sendError("Failed to create response");
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$handleMessage$1(final ContentDelegate contentDelegate, final WebResponse webResponse) {
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$3$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$handleMessage$0(contentDelegate, webResponse);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$handleMessage$0(ContentDelegate contentDelegate, WebResponse webResponse) {
            contentDelegate.onExternalResponse(GeckoSession.this, webResponse);
        }

        static /* synthetic */ void lambda$handleMessage$2(EventCallback eventCallback, Throwable th) {
            if (eventCallback != null) {
                eventCallback.sendError("Failed to create response");
            }
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$4, reason: invalid class name */
    class AnonymousClass4 extends GeckoSessionHandler<NavigationDelegate> {
        private int convertGeckoTarget(int i) {
            return (i == 0 || i == 1) ? 1 : 2;
        }

        AnonymousClass4(String str, GeckoSession geckoSession, String[] strArr, String[] strArr2) {
            super(str, geckoSession, strArr, strArr2);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleDefaultMessage(String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            if ("GeckoView:OnLoadRequest".equals(str)) {
                eventCallback.sendSuccess(false);
            } else if ("GeckoView:OnLoadError".equals(str)) {
                eventCallback.sendSuccess(null);
            } else {
                super.handleDefaultMessage(str, geckoBundle, eventCallback);
            }
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(NavigationDelegate navigationDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            Log.d(GeckoSession.LOGTAG, "handleMessage " + str + " uri=" + geckoBundle.getString("uri"));
            if ("GeckoView:LocationChange".equals(str)) {
                if (geckoBundle.getBoolean("isTopLevel")) {
                    navigationDelegate.onLocationChange(GeckoSession.this, geckoBundle.getString("uri"), PermissionDelegate.ContentPermission.fromBundleArray(geckoBundle.getBundleArray("permissions")), Boolean.valueOf(geckoBundle.getBoolean("hasUserGesture")));
                }
                navigationDelegate.onCanGoBack(GeckoSession.this, geckoBundle.getBoolean("canGoBack"));
                navigationDelegate.onCanGoForward(GeckoSession.this, geckoBundle.getBoolean("canGoForward"));
                return;
            }
            if ("GeckoView:OnLoadRequest".equals(str)) {
                NavigationDelegate.LoadRequest loadRequest = new NavigationDelegate.LoadRequest(geckoBundle.getString("uri"), geckoBundle.getString("triggerUri"), geckoBundle.getInt("where"), geckoBundle.getInt("flags"), geckoBundle.getBoolean("hasUserGesture"), false);
                if (!IntentUtils.isUriSafeForScheme(loadRequest.uri)) {
                    eventCallback.sendError("Blocked unsafe intent URI");
                    navigationDelegate.onLoadError(GeckoSession.this, loadRequest.uri, new WebRequestError(53, 5, null));
                    return;
                }
                GeckoResult<AllowOrDeny> geckoResultOnLoadRequest = navigationDelegate.onLoadRequest(GeckoSession.this, loadRequest);
                if (geckoResultOnLoadRequest == null) {
                    eventCallback.sendSuccess(null);
                    return;
                } else {
                    eventCallback.resolveTo(geckoResultOnLoadRequest.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$4$$ExternalSyntheticLambda0
                        @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                        public final Object onValue(Object obj) {
                            return GeckoSession.AnonymousClass4.lambda$handleMessage$0((AllowOrDeny) obj);
                        }
                    }));
                    return;
                }
            }
            if ("GeckoView:OnLoadError".equals(str)) {
                GeckoResult<String> geckoResultOnLoadError = navigationDelegate.onLoadError(GeckoSession.this, geckoBundle.getString("uri"), WebRequestError.fromGeckoError(geckoBundle.getLong("error"), geckoBundle.getInt("errorModule"), geckoBundle.getInt("errorClass"), null));
                if (geckoResultOnLoadError == null) {
                    eventCallback.sendError("abort");
                    return;
                } else {
                    eventCallback.resolveTo(geckoResultOnLoadError.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$4$$ExternalSyntheticLambda1
                        @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                        public final Object onValue(Object obj) {
                            return GeckoSession.AnonymousClass4.lambda$handleMessage$1((String) obj);
                        }
                    }));
                    return;
                }
            }
            if ("GeckoView:OnNewSession".equals(str)) {
                GeckoResult<GeckoSession> geckoResultOnNewSession = navigationDelegate.onNewSession(GeckoSession.this, geckoBundle.getString("uri"));
                if (geckoResultOnNewSession == null) {
                    eventCallback.sendSuccess(false);
                } else {
                    final String string = geckoBundle.getString("newSessionId");
                    eventCallback.resolveTo(geckoResultOnNewSession.map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$4$$ExternalSyntheticLambda2
                        @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                        public final Object onValue(Object obj) {
                            return this.f$0.lambda$handleMessage$2(string, (GeckoSession) obj);
                        }
                    }));
                }
            }
        }

        static /* synthetic */ Boolean lambda$handleMessage$0(AllowOrDeny allowOrDeny) throws Throwable {
            ThreadUtils.assertOnUiThread();
            if (allowOrDeny == AllowOrDeny.ALLOW) {
                return false;
            }
            if (allowOrDeny == AllowOrDeny.DENY) {
                return true;
            }
            throw new IllegalArgumentException("Invalid response");
        }

        static /* synthetic */ String lambda$handleMessage$1(String str) throws Throwable {
            if (str == null) {
                throw new IllegalArgumentException("abort");
            }
            String lowerCase = str.toLowerCase(Locale.ROOT);
            if (lowerCase.startsWith(ProxyConfig.MATCH_HTTP) || lowerCase.startsWith(ProxyConfig.MATCH_HTTPS)) {
                throw new IllegalArgumentException("Unsupported URI scheme for an error page");
            }
            return str;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ Boolean lambda$handleMessage$2(String str, GeckoSession geckoSession) throws Throwable {
            ThreadUtils.assertOnUiThread();
            if (geckoSession == null) {
                return false;
            }
            if (geckoSession.isOpen()) {
                throw new AssertionError("Must use an unopened GeckoSession instance");
            }
            if (GeckoSession.this.mWindow == null) {
                throw new IllegalArgumentException("Session is not attached to a window");
            }
            geckoSession.open(GeckoSession.this.mWindow.runtime, str);
            return true;
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$5, reason: invalid class name */
    class AnonymousClass5 extends GeckoSessionHandler<PrintDelegate> {
        AnonymousClass5(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(final PrintDelegate printDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) throws Throwable {
            if ("GeckoView:DotPrintRequest".equals(str)) {
                GeckoResult geckoResultSaveAsPdfByBrowsingContext = GeckoSession.this.saveAsPdfByBrowsingContext(Long.valueOf(geckoBundle.getLong("canonicalBrowsingContextId")));
                final GeckoBundle geckoBundle2 = new GeckoBundle();
                geckoResultSaveAsPdfByBrowsingContext.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$5$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) throws Throwable {
                        this.f$0.lambda$handleMessage$2(printDelegate, geckoBundle2, (InputStream) obj);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$5$$ExternalSyntheticLambda1
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return this.f$0.lambda$handleMessage$3(geckoBundle2, th);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$handleMessage$2(PrintDelegate printDelegate, final GeckoBundle geckoBundle, InputStream inputStream) throws Throwable {
            try {
                printDelegate.onPrintWithStatus(inputStream).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$5$$ExternalSyntheticLambda2
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) throws Throwable {
                        this.f$0.lambda$handleMessage$0(geckoBundle, (Boolean) obj);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$5$$ExternalSyntheticLambda3
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return this.f$0.lambda$handleMessage$1(geckoBundle, th);
                    }
                });
            } catch (Exception e) {
                geckoBundle.putBoolean("isPdfSuccessful", false);
                GeckoSession.this.mEventDispatcher.dispatch("GeckoView:DotPrintFinish", geckoBundle);
                Log.e(GeckoSession.LOGTAG, "Print delegate needs to be fully implemented to print.", e);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$handleMessage$0(GeckoBundle geckoBundle, Boolean bool) throws Throwable {
            geckoBundle.putBoolean("isPdfSuccessful", true);
            GeckoSession.this.mEventDispatcher.dispatch("GeckoView:DotPrintFinish", geckoBundle);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ GeckoResult lambda$handleMessage$1(GeckoBundle geckoBundle, Throwable th) throws Throwable {
            geckoBundle.putBoolean("isPdfSuccessful", false);
            if (th instanceof GeckoPrintException) {
                geckoBundle.putInt("errorReason", ((GeckoPrintException) th).code);
            }
            GeckoSession.this.mEventDispatcher.dispatch("GeckoView:DotPrintFinish", geckoBundle);
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ GeckoResult lambda$handleMessage$3(GeckoBundle geckoBundle, Throwable th) throws Throwable {
            geckoBundle.putBoolean("isPdfSuccessful", false);
            if (th instanceof GeckoPrintException) {
                geckoBundle.putInt("errorReason", ((GeckoPrintException) th).code);
            }
            GeckoSession.this.mEventDispatcher.dispatch("GeckoView:DotPrintFinish", geckoBundle);
            Log.e(GeckoSession.LOGTAG, "Could not complete DotPrintRequest.", th);
            return null;
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$6, reason: invalid class name */
    class AnonymousClass6 extends GeckoSessionHandler<ExperimentDelegate> {
        AnonymousClass6(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(ExperimentDelegate experimentDelegate, String str, GeckoBundle geckoBundle, final EventCallback eventCallback) {
            if (experimentDelegate == null) {
                if (eventCallback != null) {
                    eventCallback.sendError("No experiment delegate registered.");
                }
                Log.w(GeckoSession.LOGTAG, "No experiment delegate registered.");
                return;
            }
            String string = geckoBundle.getString("feature", "");
            if ("GeckoView:GetExperimentFeature".equals(str) && eventCallback != null) {
                experimentDelegate.onGetExperimentFeature(string).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        GeckoSession.AnonymousClass6.lambda$handleMessage$0(eventCallback, (JSONObject) obj);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda1
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoSession.AnonymousClass6.lambda$handleMessage$1(eventCallback, th);
                    }
                });
                return;
            }
            if ("GeckoView:RecordExposure".equals(str) && eventCallback != null) {
                experimentDelegate.onRecordExposureEvent(string).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda2
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        eventCallback.sendSuccess(true);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda3
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoSession.AnonymousClass6.lambda$handleMessage$3(eventCallback, th);
                    }
                });
                return;
            }
            if ("GeckoView:RecordExperimentExposure".equals(str) && eventCallback != null) {
                experimentDelegate.onRecordExperimentExposureEvent(string, geckoBundle.getString("slug", "")).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda4
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        eventCallback.sendSuccess(true);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda5
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoSession.AnonymousClass6.lambda$handleMessage$5(eventCallback, th);
                    }
                });
            } else {
                if (!"GeckoView:RecordMalformedConfig".equals(str) || eventCallback == null) {
                    return;
                }
                experimentDelegate.onRecordMalformedConfigurationEvent(string, geckoBundle.getString("part", "")).accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda6
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        eventCallback.sendSuccess(true);
                    }
                }).exceptionally(new GeckoResult.OnExceptionListener() { // from class: org.mozilla.geckoview.GeckoSession$6$$ExternalSyntheticLambda7
                    @Override // org.mozilla.geckoview.GeckoResult.OnExceptionListener
                    public final GeckoResult onException(Throwable th) {
                        return GeckoSession.AnonymousClass6.lambda$handleMessage$7(eventCallback, th);
                    }
                });
            }
        }

        static /* synthetic */ void lambda$handleMessage$0(EventCallback eventCallback, JSONObject jSONObject) {
            try {
                eventCallback.sendSuccess(GeckoBundle.fromJSONObject(jSONObject));
            } catch (JSONException unused) {
                eventCallback.sendError("An error occured when serializing the feature data.");
            }
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$1(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError("An error occurred while retrieving feature data.");
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$3(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError("An error occurred while recording feature.");
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$5(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError("An error occurred while recording experiment feature.");
            return null;
        }

        static /* synthetic */ GeckoResult lambda$handleMessage$7(EventCallback eventCallback, Throwable th) throws Throwable {
            eventCallback.sendError("An error occurred while recording malformed feature config.");
            return null;
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$7, reason: invalid class name */
    class AnonymousClass7 extends GeckoSessionHandler<ContentDelegate> {
        AnonymousClass7(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(ContentDelegate contentDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) throws Throwable {
            Log.d(GeckoSession.LOGTAG, "handleMessage " + str + " uri=" + geckoBundle.getString("uri"));
            GeckoResult<SlowScriptResponse> geckoResultOnSlowScript = contentDelegate.onSlowScript(GeckoSession.this, geckoBundle.getString("scriptFileName"));
            if (geckoResultOnSlowScript != null) {
                final int i = geckoBundle.getInt("hangId");
                geckoResultOnSlowScript.accept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$7$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) throws Throwable {
                        this.f$0.lambda$handleMessage$0(i, (SlowScriptResponse) obj);
                    }
                });
            } else {
                GeckoBundle geckoBundle2 = new GeckoBundle();
                geckoBundle2.putInt("hangId", geckoBundle.getInt("hangId"));
                GeckoSession.this.mEventDispatcher.dispatch("GeckoView:HangReportStop", geckoBundle2);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$handleMessage$0(int i, SlowScriptResponse slowScriptResponse) throws Throwable {
            if (slowScriptResponse != null) {
                GeckoBundle geckoBundle = new GeckoBundle();
                geckoBundle.putInt("hangId", i);
                int i2 = AnonymousClass15.$SwitchMap$org$mozilla$geckoview$SlowScriptResponse[slowScriptResponse.ordinal()];
                if (i2 == 1) {
                    GeckoSession.this.mEventDispatcher.dispatch("GeckoView:HangReportStop", geckoBundle);
                } else {
                    if (i2 != 2) {
                        return;
                    }
                    GeckoSession.this.mEventDispatcher.dispatch("GeckoView:HangReportWait", geckoBundle);
                }
            }
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$15, reason: invalid class name */
    static /* synthetic */ class AnonymousClass15 {
        static final /* synthetic */ int[] $SwitchMap$org$mozilla$geckoview$SlowScriptResponse;

        static {
            int[] iArr = new int[SlowScriptResponse.values().length];
            $SwitchMap$org$mozilla$geckoview$SlowScriptResponse = iArr;
            try {
                iArr[SlowScriptResponse.STOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$org$mozilla$geckoview$SlowScriptResponse[SlowScriptResponse.CONTINUE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$12, reason: invalid class name */
    class AnonymousClass12 extends GeckoSessionHandler<SelectionActionDelegate> {
        AnonymousClass12(String str, GeckoSession geckoSession, String[] strArr) {
            super(str, geckoSession, strArr);
        }

        @Override // org.mozilla.geckoview.GeckoSessionHandler
        public void handleMessage(SelectionActionDelegate selectionActionDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            int i;
            Log.d(GeckoSession.LOGTAG, "handleMessage: " + str);
            if ("GeckoView:ShowSelectionAction".equals(str)) {
                selectionActionDelegate.onShowActionRequest(GeckoSession.this, new SelectionActionDelegate.Selection(geckoBundle, new HashSet(Arrays.asList(geckoBundle.getStringArray("actions"))), GeckoSession.this.mEventDispatcher));
                return;
            }
            if ("GeckoView:HideSelectionAction".equals(str)) {
                String string = geckoBundle.getString("reason");
                if ("invisibleselection".equals(string)) {
                    i = 1;
                } else if ("presscaret".equals(string)) {
                    i = 2;
                } else if ("scroll".equals(string)) {
                    i = 3;
                } else {
                    if (!"visibilitychange".equals(string)) {
                        throw new IllegalArgumentException();
                    }
                    i = 0;
                }
                selectionActionDelegate.onHideAction(GeckoSession.this, i);
                return;
            }
            if ("GeckoView:ShowMagnifier".equals(str)) {
                PointF pointF = geckoBundle.getPointF("screenPoint");
                if (pointF == null) {
                    throw new IllegalArgumentException("Invalid argument");
                }
                pointF.x -= GeckoSession.this.mLeft;
                pointF.y -= GeckoSession.this.mClientTop;
                GeckoSession.this.getMagnifier().show(pointF);
                return;
            }
            if ("GeckoView:HideMagnifier".equals(str)) {
                GeckoSession.this.getMagnifier().dismiss();
                return;
            }
            if ("GeckoView:ClipboardPermissionRequest".equals(str)) {
                eventCallback.resolveTo(selectionActionDelegate.onShowClipboardPermissionRequest(GeckoSession.this, new SelectionActionDelegate.ClipboardPermission(geckoBundle)).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$12$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
                    public final Object onValue(Object obj) {
                        return GeckoSession.AnonymousClass12.lambda$handleMessage$0((AllowOrDeny) obj);
                    }
                }));
            } else if ("GeckoView:DismissClipboardPermissionRequest".equals(str)) {
                selectionActionDelegate.onDismissClipboardPermissionRequest(GeckoSession.this);
            }
        }

        static /* synthetic */ Boolean lambda$handleMessage$0(AllowOrDeny allowOrDeny) throws Throwable {
            if (allowOrDeny == AllowOrDeny.ALLOW) {
                return true;
            }
            if (allowOrDeny == AllowOrDeny.DENY) {
                return false;
            }
            throw new IllegalArgumentException("Invalid response");
        }
    }

    private static class PermissionCallback implements PermissionDelegate.Callback, PermissionDelegate.MediaCallback {
        private EventCallback mCallback;
        private final String mType;

        public PermissionCallback(String str, EventCallback eventCallback) {
            this.mType = str;
            this.mCallback = eventCallback;
        }

        private void submit(Object obj) {
            EventCallback eventCallback = this.mCallback;
            if (eventCallback != null) {
                eventCallback.sendSuccess(obj);
                this.mCallback = null;
            }
        }

        @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate.Callback
        public void grant() {
            if ("media".equals(this.mType)) {
                throw new UnsupportedOperationException();
            }
            submit(true);
        }

        @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate.Callback, org.mozilla.geckoview.GeckoSession.PermissionDelegate.MediaCallback
        public void reject() {
            submit(false);
        }

        @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate.MediaCallback
        public void grant(String str, String str2) {
            if (!"media".equals(this.mType)) {
                throw new UnsupportedOperationException();
            }
            GeckoBundle geckoBundle = new GeckoBundle(2);
            geckoBundle.putString("video", str);
            geckoBundle.putString("audio", str2);
            submit(geckoBundle);
        }

        @Override // org.mozilla.geckoview.GeckoSession.PermissionDelegate.MediaCallback
        public void grant(PermissionDelegate.MediaSource mediaSource, PermissionDelegate.MediaSource mediaSource2) {
            grant(mediaSource != null ? mediaSource.id : null, mediaSource2 != null ? mediaSource2.id : null);
        }
    }

    public GeckoResult<String> getUserAgent() {
        return this.mEventDispatcher.queryString("GeckoView:GetUserAgent");
    }

    public static String getDefaultUserAgent() {
        if (Build.VERSION.SDK_INT < 29) {
            return BuildConfig.USER_AGENT_GECKOVIEW_MOBILE_ANDROID_10;
        }
        return BuildConfig.USER_AGENT_GECKOVIEW_MOBILE;
    }

    public PermissionDelegate getPermissionDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mPermissionHandler.getDelegate();
    }

    public void setPermissionDelegate(PermissionDelegate permissionDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mPermissionHandler.setDelegate(permissionDelegate, this);
    }

    static final class Window extends JNIObject implements IInterface {
        private Binder mBinder;
        private NativeQueue mNativeQueue;
        private WeakReference<GeckoSession> mOwner;
        public final GeckoRuntime runtime;

        @WrapForJNI(dispatchTo = "proxy", stubName = "Close")
        private native void nativeClose();

        @WrapForJNI(dispatchTo = "proxy", stubName = "DisposeNative")
        private native void nativeDisposeNative();

        @WrapForJNI(dispatchTo = "proxy", stubName = "Transfer")
        private native void nativeTransfer(NativeQueue nativeQueue, Compositor compositor, EventDispatcher eventDispatcher, SessionAccessibility.NativeProvider nativeProvider, GeckoBundle geckoBundle);

        @WrapForJNI(dispatchTo = "proxy")
        public static native void open(Window window, NativeQueue nativeQueue, Compositor compositor, EventDispatcher eventDispatcher, SessionAccessibility.NativeProvider nativeProvider, GeckoBundle geckoBundle, String str, String str2, boolean z);

        /* JADX INFO: Access modifiers changed from: private */
        @WrapForJNI(dispatchTo = "proxy")
        public native void printToPdf(GeckoResult<InputStream> geckoResult, long j);

        @WrapForJNI(dispatchTo = "proxy")
        public native void attachAccessibility(SessionAccessibility.NativeProvider nativeProvider);

        @WrapForJNI(dispatchTo = "proxy")
        public native void attachEditable(IGeckoEditableParent iGeckoEditableParent);

        @WrapForJNI(dispatchTo = "proxy")
        public native void printToPdf(GeckoResult<InputStream> geckoResult);

        public Window(GeckoRuntime geckoRuntime, GeckoSession geckoSession, NativeQueue nativeQueue) {
            this.runtime = geckoRuntime;
            this.mOwner = new WeakReference<>(geckoSession);
            this.mNativeQueue = nativeQueue;
        }

        @Override // android.os.IInterface
        public Binder asBinder() {
            if (this.mBinder == null) {
                Binder binder = new Binder();
                this.mBinder = binder;
                binder.attachInterface(this, Window.class.getName());
            }
            return this.mBinder;
        }

        @Override // org.mozilla.gecko.mozglue.JNIObject
        public void disposeNative() throws Throwable {
            if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
                nativeDisposeNative();
            } else {
                GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, this, "nativeDisposeNative", new Object[0]);
            }
        }

        public void close() throws Throwable {
            synchronized (this) {
                NativeQueue nativeQueue = this.mNativeQueue;
                if (nativeQueue == null) {
                    return;
                }
                nativeQueue.reset(State.INITIAL);
                this.mNativeQueue = null;
                this.mOwner = new WeakReference<>(null);
                asBinder().attachInterface(null, Window.class.getName());
                if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
                    nativeClose();
                } else {
                    GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, this, "nativeClose", new Object[0]);
                }
            }
        }

        @WrapForJNI(calledFrom = "gecko")
        private synchronized void onReady(NativeQueue nativeQueue) {
            if (nativeQueue == null) {
                try {
                    if (this.mNativeQueue != null) {
                        if (nativeQueue != null || this.mNativeQueue == nativeQueue) {
                            if (this.mNativeQueue.checkAndSetState(State.INITIAL, State.READY) && nativeQueue == null) {
                                Log.i(GeckoSession.LOGTAG, "zerdatime " + SystemClock.elapsedRealtime() + " - chrome startup finished");
                            }
                        }
                    }
                } catch (Throwable th) {
                    throw th;
                }
            } else {
                if (nativeQueue != null) {
                }
                if (this.mNativeQueue.checkAndSetState(State.INITIAL, State.READY)) {
                    Log.i(GeckoSession.LOGTAG, "zerdatime " + SystemClock.elapsedRealtime() + " - chrome startup finished");
                }
            }
        }

        protected void finalize() throws Throwable {
            close();
            disposeNative();
        }

        @WrapForJNI(calledFrom = "gecko")
        private GeckoResult<Boolean> onLoadRequest(String str, int i, int i2, String str2, boolean z, boolean z2) {
            final ProfilerController profilerController = this.runtime.getProfilerController();
            final Double profilerTime = profilerController.getProfilerTime();
            Runnable runnable = new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$Window$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    profilerController.addMarker("GeckoSession.onLoadRequest", profilerTime);
                }
            };
            GeckoSession geckoSession = this.mOwner.get();
            if (geckoSession == null) {
                return GeckoResult.fromValue(false);
            }
            GeckoResult<Boolean> geckoResult = new GeckoResult<>();
            ThreadUtils.postToUiThread(new AnonymousClass1(geckoSession, geckoResult, runnable, str, str2, i, i2, z, z2));
            return geckoResult;
        }

        /* JADX INFO: renamed from: org.mozilla.geckoview.GeckoSession$Window$1, reason: invalid class name */
        class AnonymousClass1 implements Runnable {
            final /* synthetic */ Runnable val$addMarker;
            final /* synthetic */ int val$flags;
            final /* synthetic */ boolean val$hasUserGesture;
            final /* synthetic */ boolean val$isTopLevel;
            final /* synthetic */ GeckoResult val$res;
            final /* synthetic */ GeckoSession val$session;
            final /* synthetic */ String val$triggeringUri;
            final /* synthetic */ String val$uri;
            final /* synthetic */ int val$windowType;

            AnonymousClass1(GeckoSession geckoSession, GeckoResult geckoResult, Runnable runnable, String str, String str2, int i, int i2, boolean z, boolean z2) {
                this.val$session = geckoSession;
                this.val$res = geckoResult;
                this.val$addMarker = runnable;
                this.val$uri = str;
                this.val$triggeringUri = str2;
                this.val$windowType = i;
                this.val$flags = i2;
                this.val$hasUserGesture = z;
                this.val$isTopLevel = z2;
            }

            @Override // java.lang.Runnable
            public void run() {
                GeckoResult<AllowOrDeny> geckoResultOnSubframeLoadRequest;
                NavigationDelegate navigationDelegate = this.val$session.getNavigationDelegate();
                if (navigationDelegate == null) {
                    this.val$res.complete(false);
                    this.val$addMarker.run();
                    return;
                }
                if (!IntentUtils.isUriSafeForScheme(this.val$uri)) {
                    navigationDelegate.onLoadError(this.val$session, this.val$uri, new WebRequestError(53, 5, null));
                    this.val$res.complete(true);
                    this.val$addMarker.run();
                    return;
                }
                NavigationDelegate.LoadRequest loadRequest = new NavigationDelegate.LoadRequest(this.val$uri, TextUtils.isEmpty(this.val$triggeringUri) ? null : this.val$triggeringUri, this.val$windowType, this.val$flags, this.val$hasUserGesture, false);
                if (this.val$isTopLevel) {
                    geckoResultOnSubframeLoadRequest = navigationDelegate.onLoadRequest(this.val$session, loadRequest);
                } else {
                    geckoResultOnSubframeLoadRequest = navigationDelegate.onSubframeLoadRequest(this.val$session, loadRequest);
                }
                if (geckoResultOnSubframeLoadRequest == null) {
                    this.val$res.complete(false);
                    this.val$addMarker.run();
                    return;
                }
                final GeckoResult geckoResult = this.val$res;
                final Runnable runnable = this.val$addMarker;
                GeckoResult.Consumer<AllowOrDeny> consumer = new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$Window$1$$ExternalSyntheticLambda0
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        GeckoSession.Window.AnonymousClass1.lambda$run$0(geckoResult, runnable, (AllowOrDeny) obj);
                    }
                };
                final GeckoResult geckoResult2 = this.val$res;
                final Runnable runnable2 = this.val$addMarker;
                geckoResultOnSubframeLoadRequest.accept(consumer, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$Window$1$$ExternalSyntheticLambda1
                    @Override // org.mozilla.geckoview.GeckoResult.Consumer
                    public final void accept(Object obj) {
                        GeckoSession.Window.AnonymousClass1.lambda$run$1(geckoResult2, runnable2, (Throwable) obj);
                    }
                });
            }

            static /* synthetic */ void lambda$run$0(GeckoResult geckoResult, Runnable runnable, AllowOrDeny allowOrDeny) {
                if (allowOrDeny == AllowOrDeny.DENY) {
                    geckoResult.complete(true);
                } else {
                    geckoResult.complete(false);
                }
                runnable.run();
            }

            static /* synthetic */ void lambda$run$1(GeckoResult geckoResult, Runnable runnable, Throwable th) {
                geckoResult.complete(false);
                runnable.run();
            }
        }

        @WrapForJNI(calledFrom = "ui")
        private void passExternalWebResponse(WebResponse webResponse) {
            ContentDelegate contentDelegate;
            GeckoSession geckoSession = this.mOwner.get();
            if (geckoSession == null || (contentDelegate = geckoSession.getContentDelegate()) == null) {
                return;
            }
            contentDelegate.onExternalResponse(geckoSession, webResponse);
        }

        @WrapForJNI(calledFrom = "gecko")
        private void onShowDynamicToolbar() {
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$Window$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    GeckoSession.Window.lambda$onShowDynamicToolbar$1(this.f$0);
                }
            });
        }

        static /* synthetic */ void lambda$onShowDynamicToolbar$1(Window window) {
            ContentDelegate contentDelegate;
            GeckoSession geckoSession = window.mOwner.get();
            if (geckoSession == null || (contentDelegate = geckoSession.getContentDelegate()) == null) {
                return;
            }
            contentDelegate.onShowDynamicToolbar(geckoSession);
        }

        @WrapForJNI(calledFrom = "gecko")
        private void onHideDynamicToolbar() {
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$Window$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    GeckoSession.Window.lambda$onHideDynamicToolbar$2(this.f$0);
                }
            });
        }

        static /* synthetic */ void lambda$onHideDynamicToolbar$2(Window window) {
            ContentDelegate contentDelegate;
            GeckoSession geckoSession = window.mOwner.get();
            if (geckoSession == null || (contentDelegate = geckoSession.getContentDelegate()) == null) {
                return;
            }
            contentDelegate.onHideDynamicToolbar(geckoSession);
        }
    }

    private class Listener implements BundleEventListener {
        private Listener() {
        }

        void registerListeners() {
            GeckoSession.this.getEventDispatcher().registerUiThreadListener(this, "GeckoView:PinOnScreen", "GeckoView:Prompt", "GeckoView:Prompt:Dismiss", "GeckoView:Prompt:Update", null);
        }

        @Override // org.mozilla.gecko.util.BundleEventListener
        public void handleMessage(String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
            Log.d(GeckoSession.LOGTAG, "handleMessage " + str);
            if ("GeckoView:PinOnScreen".equals(str)) {
                GeckoSession.this.setShouldPinOnScreen(geckoBundle.getBoolean("pinned"));
                return;
            }
            if ("GeckoView:Prompt".equals(str)) {
                GeckoSession.this.mPromptController.handleEvent(GeckoSession.this, geckoBundle.getBundle("prompt"), eventCallback);
            } else if ("GeckoView:Prompt:Dismiss".equals(str)) {
                GeckoSession.this.mPromptController.dismissPrompt(geckoBundle.getString("id"));
            } else if ("GeckoView:Prompt:Update".equals(str)) {
                GeckoSession.this.mPromptController.updatePrompt(geckoBundle.getBundle("prompt"));
            }
        }
    }

    public GeckoSession() {
        this(null);
    }

    public GeckoSession(GeckoSessionSettings geckoSessionSettings) {
        this.mNotifyMemoryPressure = new Runnable() { // from class: org.mozilla.geckoview.GeckoSession.1
            @Override // java.lang.Runnable
            public void run() {
                if (GeckoSession.this.mCompositorReady) {
                    GeckoSession.this.mCompositor.notifyMemoryPressure();
                }
            }
        };
        NativeQueue nativeQueue = new NativeQueue(State.INITIAL, State.READY);
        this.mNativeQueue = nativeQueue;
        this.mEventDispatcher = new EventDispatcher(nativeQueue);
        this.mTextInput = new SessionTextInput(this, nativeQueue);
        this.mTranslations = new TranslationsController.SessionTranslation(this);
        this.mPanZoomController = new PanZoomController(this);
        this.mFixedBottomOffset = 0;
        this.mDynamicToolbarMaxHeight = 0;
        this.mViewportZoom = 1.0f;
        this.mKeyboardHeight = 0;
        this.mCompositor = new Compositor();
        AnonymousClass2 anonymousClass2 = new AnonymousClass2("GeckoViewHistory", this, new String[]{"GeckoView:OnVisited", "GeckoView:GetVisited", "GeckoView:StateUpdated"});
        this.mHistoryHandler = anonymousClass2;
        AnonymousClass3 anonymousClass3 = new AnonymousClass3("GeckoViewContent", this, new String[]{"GeckoView:ContentCrash", "GeckoView:ContentKill", "GeckoView:ContextMenu", "GeckoView:DOMMetaViewportFit", "GeckoView:PageTitleChanged", "GeckoView:DOMWindowClose", "GeckoView:ExternalResponse", "GeckoView:FocusRequest", "GeckoView:FullScreenEnter", "GeckoView:FullScreenExit", "GeckoView:WebAppManifest", "GeckoView:FirstContentfulPaint", "GeckoView:PaintStatusReset", "GeckoView:PreviewImage", "GeckoView:CookieBannerEvent:Detected", "GeckoView:CookieBannerEvent:Handled", "GeckoView:SavePdf", "GeckoView:GetNimbusFeature"});
        this.mContentHandler = anonymousClass3;
        AnonymousClass4 anonymousClass4 = new AnonymousClass4("GeckoViewNavigation", this, new String[]{"GeckoView:LocationChange", "GeckoView:OnNewSession"}, new String[]{"GeckoView:OnLoadError", "GeckoView:OnLoadRequest"});
        this.mNavigationHandler = anonymousClass4;
        AnonymousClass5 anonymousClass5 = new AnonymousClass5("GeckoViewPrint", this, new String[]{"GeckoView:DotPrintRequest"});
        this.mPrintHandler = anonymousClass5;
        AnonymousClass6 anonymousClass6 = new AnonymousClass6("GeckoViewExperiment", this, new String[]{"GeckoView:GetExperimentFeature", "GeckoView:RecordExposure", "GeckoView:RecordExperimentExposure", "GeckoView:RecordMalformedConfig"});
        this.mExperimentHandler = anonymousClass6;
        AnonymousClass7 anonymousClass7 = new AnonymousClass7("GeckoViewProcessHangMonitor", this, new String[]{"GeckoView:HangReport"});
        this.mProcessHangHandler = anonymousClass7;
        GeckoSessionHandler<ProgressDelegate> geckoSessionHandler = new GeckoSessionHandler<ProgressDelegate>("GeckoViewProgress", this, new String[]{"GeckoView:PageStart", "GeckoView:PageStop", "GeckoView:ProgressChanged", "GeckoView:SecurityChanged", "GeckoView:StateUpdated"}) { // from class: org.mozilla.geckoview.GeckoSession.8
            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(ProgressDelegate progressDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                GeckoBundle bundle;
                Log.d(GeckoSession.LOGTAG, "handleMessage " + str + " uri=" + geckoBundle.getString("uri"));
                if ("GeckoView:PageStart".equals(str)) {
                    if (GeckoSession.this.getSelectionActionDelegate() != null) {
                        GeckoSession.this.getSelectionActionDelegate().onDismissClipboardPermissionRequest(GeckoSession.this);
                    }
                    progressDelegate.onPageStart(GeckoSession.this, geckoBundle.getString("uri"));
                    return;
                }
                if ("GeckoView:PageStop".equals(str)) {
                    progressDelegate.onPageStop(GeckoSession.this, geckoBundle.getBoolean(FirebaseAnalytics.Param.SUCCESS));
                    return;
                }
                if ("GeckoView:ProgressChanged".equals(str)) {
                    progressDelegate.onProgressChange(GeckoSession.this, geckoBundle.getInt("progress"));
                    return;
                }
                if ("GeckoView:SecurityChanged".equals(str)) {
                    progressDelegate.onSecurityChange(GeckoSession.this, new ProgressDelegate.SecurityInformation(geckoBundle.getBundle("identity")));
                    return;
                }
                if ("GeckoView:StateUpdated".equals(str) && (bundle = geckoBundle.getBundle("data")) != null && GeckoSession.this.getHistoryDelegate() == null) {
                    GeckoSession.this.mStateCache.updateSessionState(bundle);
                    SessionState sessionState = new SessionState(GeckoSession.this.mStateCache);
                    if (sessionState.isEmpty()) {
                        return;
                    }
                    progressDelegate.onSessionStateChange(GeckoSession.this, sessionState);
                }
            }
        };
        this.mProgressHandler = geckoSessionHandler;
        GeckoSessionHandler<ScrollDelegate> geckoSessionHandler2 = new GeckoSessionHandler<ScrollDelegate>("GeckoViewScroll", this, new String[]{"GeckoView:ScrollChanged"}) { // from class: org.mozilla.geckoview.GeckoSession.9
            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(ScrollDelegate scrollDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                if ("GeckoView:ScrollChanged".equals(str)) {
                    scrollDelegate.onScrollChanged(GeckoSession.this, geckoBundle.getInt("scrollX"), geckoBundle.getInt("scrollY"));
                }
            }
        };
        this.mScrollHandler = geckoSessionHandler2;
        this.mCompositorScrollDelegate = null;
        GeckoSessionHandler<ContentBlocking.Delegate> geckoSessionHandler3 = new GeckoSessionHandler<ContentBlocking.Delegate>("GeckoViewContentBlocking", this, new String[]{"GeckoView:ContentBlockingEvent"}) { // from class: org.mozilla.geckoview.GeckoSession.10
            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(ContentBlocking.Delegate delegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                if ("GeckoView:ContentBlockingEvent".equals(str)) {
                    ContentBlocking.BlockEvent blockEventFromBundle = ContentBlocking.BlockEvent.fromBundle(geckoBundle);
                    if (blockEventFromBundle.isBlocking()) {
                        delegate.onContentBlocked(GeckoSession.this, blockEventFromBundle);
                    } else {
                        delegate.onContentLoaded(GeckoSession.this, blockEventFromBundle);
                    }
                }
            }
        };
        this.mContentBlockingHandler = geckoSessionHandler3;
        GeckoSessionHandler<PermissionDelegate> geckoSessionHandler4 = new GeckoSessionHandler<PermissionDelegate>("GeckoViewPermission", this, new String[]{"GeckoView:AndroidPermission", "GeckoView:ContentPermission", "GeckoView:MediaPermission"}) { // from class: org.mozilla.geckoview.GeckoSession.11
            /* JADX WARN: Multi-variable type inference failed */
            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(PermissionDelegate permissionDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                PermissionDelegate.MediaSource[] mediaSourceArr;
                Log.d(GeckoSession.LOGTAG, "handleMessage: " + str);
                if (permissionDelegate == null) {
                    eventCallback.sendSuccess(false);
                    return;
                }
                if ("GeckoView:AndroidPermission".equals(str)) {
                    List listAsList = Arrays.asList(geckoBundle.getStringArray("perms"));
                    if (Build.VERSION.SDK_INT >= 31 && listAsList.contains("android.permission.ACCESS_FINE_LOCATION") && !listAsList.contains("android.permission.ACCESS_COARSE_LOCATION")) {
                        ArrayList arrayList = new ArrayList(listAsList);
                        arrayList.add("android.permission.ACCESS_COARSE_LOCATION");
                        listAsList = arrayList;
                    }
                    permissionDelegate.onAndroidPermissionsRequest(GeckoSession.this, (String[]) listAsList.toArray(new String[0]), new PermissionCallback("android", eventCallback));
                    return;
                }
                PermissionDelegate.MediaSource[] mediaSourceArr2 = null;
                if ("GeckoView:ContentPermission".equals(str)) {
                    GeckoResult<Integer> geckoResultOnContentPermissionRequest = permissionDelegate.onContentPermissionRequest(GeckoSession.this, new PermissionDelegate.ContentPermission(geckoBundle));
                    if (geckoResultOnContentPermissionRequest == null) {
                        eventCallback.sendSuccess(3);
                        return;
                    } else {
                        eventCallback.resolveTo(geckoResultOnContentPermissionRequest);
                        return;
                    }
                }
                if ("GeckoView:MediaPermission".equals(str)) {
                    GeckoBundle[] bundleArray = geckoBundle.getBundleArray("video");
                    GeckoBundle[] bundleArray2 = geckoBundle.getBundleArray("audio");
                    if (bundleArray != null) {
                        PermissionDelegate.MediaSource[] mediaSourceArr3 = new PermissionDelegate.MediaSource[bundleArray.length];
                        for (int i = 0; i < bundleArray.length; i++) {
                            mediaSourceArr3[i] = new PermissionDelegate.MediaSource(bundleArray[i]);
                        }
                        mediaSourceArr = mediaSourceArr3;
                    } else {
                        mediaSourceArr = null;
                    }
                    if (bundleArray2 != null) {
                        mediaSourceArr2 = new PermissionDelegate.MediaSource[bundleArray2.length];
                        for (int i2 = 0; i2 < bundleArray2.length; i2++) {
                            mediaSourceArr2[i2] = new PermissionDelegate.MediaSource(bundleArray2[i2]);
                        }
                    }
                    permissionDelegate.onMediaPermissionRequest(GeckoSession.this, geckoBundle.getString("uri"), mediaSourceArr, mediaSourceArr2, new PermissionCallback("media", eventCallback));
                }
            }
        };
        this.mPermissionHandler = geckoSessionHandler4;
        AnonymousClass12 anonymousClass12 = new AnonymousClass12("GeckoViewSelectionAction", this, new String[]{"GeckoView:HideSelectionAction", "GeckoView:ShowSelectionAction", "GeckoView:HideMagnifier", "GeckoView:ShowMagnifier", "GeckoView:ClipboardPermissionRequest", "GeckoView:DismissClipboardPermissionRequest"});
        this.mSelectionActionDelegate = anonymousClass12;
        GeckoSessionHandler<MediaDelegate> geckoSessionHandler5 = new GeckoSessionHandler<MediaDelegate>("GeckoViewMedia", this, new String[]{"GeckoView:MediaRecordingStatusChanged"}) { // from class: org.mozilla.geckoview.GeckoSession.13
            @Override // org.mozilla.geckoview.GeckoSessionHandler
            public void handleMessage(MediaDelegate mediaDelegate, String str, GeckoBundle geckoBundle, EventCallback eventCallback) {
                if ("GeckoView:MediaRecordingStatusChanged".equals(str)) {
                    GeckoBundle[] bundleArray = geckoBundle.getBundleArray("devices");
                    MediaDelegate.RecordingDevice[] recordingDeviceArr = new MediaDelegate.RecordingDevice[bundleArray.length];
                    for (int i = 0; i < bundleArray.length; i++) {
                        recordingDeviceArr[i] = new MediaDelegate.RecordingDevice(bundleArray[i]);
                    }
                    mediaDelegate.onRecordingStatusChanged(GeckoSession.this, recordingDeviceArr);
                }
            }
        };
        this.mMediaHandler = geckoSessionHandler5;
        MediaSession.Handler handler = new MediaSession.Handler(this);
        this.mMediaSessionHandler = handler;
        TranslationsController.SessionTranslation.Handler handler2 = this.mTranslations.getHandler();
        this.mTranslationsHandler = handler2;
        this.mSessionHandlers = new GeckoSessionHandler[]{anonymousClass3, anonymousClass2, geckoSessionHandler5, anonymousClass4, geckoSessionHandler4, anonymousClass5, anonymousClass7, geckoSessionHandler, geckoSessionHandler2, anonymousClass12, handler2, geckoSessionHandler3, handler, anonymousClass6};
        Listener listener = new Listener();
        this.mListener = listener;
        this.mStateCache = new SessionState();
        this.mOwner = NO_OWNER;
        this.mSettings = new GeckoSessionSettings(geckoSessionSettings, this);
        listener.registerListeners();
        this.mWebExtensionController = new WebExtension.SessionController(this);
        this.mPromptController = new PromptController();
        Autofill.Support support = new Autofill.Support(this);
        this.mAutofillSupport = support;
        support.registerListeners();
    }

    GeckoRuntime getRuntime() {
        Window window = this.mWindow;
        if (window == null) {
            return null;
        }
        return window.runtime;
    }

    synchronized void abandonWindow() {
        if (this.mWindow == null) {
            return;
        }
        onWindowChanged(2, true);
        this.mWindow = null;
        onWindowChanged(2, false);
    }

    public boolean isOpen() {
        ThreadUtils.assertOnUiThread();
        return this.mWindow != null;
    }

    boolean isReady() {
        return this.mNativeQueue.isReady();
    }

    private GeckoBundle createInitData() {
        GeckoBundle geckoBundle = new GeckoBundle(2);
        geckoBundle.putBundle("settings", this.mSettings.toBundle());
        GeckoBundle geckoBundle2 = new GeckoBundle(this.mSessionHandlers.length);
        for (GeckoSessionHandler<?> geckoSessionHandler : this.mSessionHandlers) {
            geckoBundle2.putBoolean(geckoSessionHandler.getName(), geckoSessionHandler.isEnabled());
        }
        geckoBundle.putBundle("modules", geckoBundle2);
        return geckoBundle;
    }

    public void open(GeckoRuntime geckoRuntime) {
        open(geckoRuntime, UUID.randomUUID().toString().replace("-", ""));
    }

    void open(GeckoRuntime geckoRuntime, String str) {
        ThreadUtils.assertOnUiThread();
        if (isOpen()) {
            throw new IllegalStateException("Session is open");
        }
        String chromeUri = this.mSettings.getChromeUri();
        boolean usePrivateMode = this.mSettings.getUsePrivateMode();
        this.mId = str;
        this.mWindow = new Window(geckoRuntime, this, this.mNativeQueue);
        this.mWebExtensionController.setRuntime(geckoRuntime);
        this.mExperimentHandler.setDelegate(getRuntimeExperimentDelegate(), this);
        onWindowChanged(1, true);
        if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
            SessionAccessibility.NativeProvider nativeProvider = null;
            Window window = this.mWindow;
            NativeQueue nativeQueue = this.mNativeQueue;
            Compositor compositor = this.mCompositor;
            EventDispatcher eventDispatcher = this.mEventDispatcher;
            SessionAccessibility sessionAccessibility = this.mAccessibility;
            if (sessionAccessibility != null) {
                nativeProvider = sessionAccessibility.nativeProvider;
            }
            Window.open(window, nativeQueue, compositor, eventDispatcher, nativeProvider, createInitData(), this.mId, chromeUri, usePrivateMode);
        } else {
            SessionAccessibility.NativeProvider nativeProvider2 = null;
            GeckoThread.State state = GeckoThread.State.PROFILE_READY;
            Window window2 = this.mWindow;
            NativeQueue nativeQueue2 = this.mNativeQueue;
            Compositor compositor2 = this.mCompositor;
            EventDispatcher eventDispatcher2 = this.mEventDispatcher;
            SessionAccessibility sessionAccessibility2 = this.mAccessibility;
            if (sessionAccessibility2 != null) {
                nativeProvider2 = sessionAccessibility2.nativeProvider;
            }
            GeckoThread.queueNativeCallUntil(state, (Class<?>) Window.class, TtmlNode.TEXT_EMPHASIS_MARK_OPEN, Window.class, window2, NativeQueue.class, nativeQueue2, Compositor.class, compositor2, EventDispatcher.class, eventDispatcher2, SessionAccessibility.NativeProvider.class, nativeProvider2, GeckoBundle.class, createInitData(), String.class, this.mId, String.class, chromeUri, Boolean.valueOf(usePrivateMode));
        }
        onWindowChanged(1, false);
    }

    public void close() throws Throwable {
        ThreadUtils.assertOnUiThread();
        if (!isOpen()) {
            Log.w(LOGTAG, "Attempted to close a GeckoSession that was already closed.");
            return;
        }
        onWindowChanged(0, true);
        onSurfaceDestroyed();
        this.mWindow.close();
        this.mWindow.disposeNative();
        this.mCompositorReady = false;
        this.mWindow = null;
        onWindowChanged(0, false);
    }

    private void onWindowChanged(int i, boolean z) {
        if ((i == 1 || i == 3) && !z) {
            this.mTextInput.onWindowChanged(this.mWindow);
        }
        if ((i == 0 || i == 2) && !z) {
            getAutofillSupport().clear();
        }
    }

    public SessionTextInput getTextInput() {
        return this.mTextInput;
    }

    public SessionAccessibility getAccessibility() throws Throwable {
        ThreadUtils.assertOnUiThread();
        SessionAccessibility sessionAccessibility = this.mAccessibility;
        if (sessionAccessibility != null) {
            return sessionAccessibility;
        }
        this.mAccessibility = new SessionAccessibility(this);
        if (this.mWindow != null) {
            if (GeckoThread.isStateAtLeast(GeckoThread.State.PROFILE_READY)) {
                this.mWindow.attachAccessibility(this.mAccessibility.nativeProvider);
            } else {
                GeckoThread.queueNativeCallUntil(GeckoThread.State.PROFILE_READY, this.mWindow, "attachAccessibility", SessionAccessibility.NativeProvider.class, this.mAccessibility.nativeProvider);
            }
        }
        return this.mAccessibility;
    }

    SessionMagnifier getMagnifier() {
        ThreadUtils.assertOnUiThread();
        if (this.mMagnifier == null) {
            if (Build.VERSION.SDK_INT >= 28) {
                this.mMagnifier = new SessionMagnifierP(this.mCompositor);
            } else {
                this.mMagnifier = new SessionMagnifier() { // from class: org.mozilla.geckoview.GeckoSession.14
                };
            }
        }
        return this.mMagnifier;
    }

    public static class Loader {
        private GeckoBundle mHeaders;
        private boolean mIsDataUri;
        private String mOriginalInput;
        private GeckoSession mReferrerSession;
        private String mReferrerUri;
        private String mUri;
        private int mLoadFlags = 0;
        private int mHeaderFilter = 1;

        private static String createDataUri(byte[] bArr, String str) {
            if (str == null) {
                str = "";
            }
            return String.format("data:%s;base64,%s", str, Base64.encodeToString(bArr, 2));
        }

        private static String createDataUri(String str, String str2) {
            if (str2 == null) {
                str2 = "";
            }
            return String.format("data:%s,%s", str2, str);
        }

        public int hashCode() {
            return Arrays.hashCode(new Object[]{this.mUri, this.mReferrerSession, this.mReferrerUri, this.mHeaders, Integer.valueOf(this.mLoadFlags), Boolean.valueOf(this.mIsDataUri), Integer.valueOf(this.mHeaderFilter)});
        }

        private static boolean equals(Object obj, Object obj2) {
            return Objects.equals(obj, obj2);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof Loader)) {
                return false;
            }
            Loader loader = (Loader) obj;
            return equals(this.mUri, loader.mUri) && equals(this.mReferrerSession, loader.mReferrerSession) && equals(this.mReferrerUri, loader.mReferrerUri) && equals(this.mHeaders, loader.mHeaders) && equals(Integer.valueOf(this.mLoadFlags), Integer.valueOf(loader.mLoadFlags)) && equals(Boolean.valueOf(this.mIsDataUri), Boolean.valueOf(loader.mIsDataUri)) && equals(Integer.valueOf(this.mHeaderFilter), Integer.valueOf(loader.mHeaderFilter));
        }

        public Loader uri(String str) {
            this.mUri = str;
            this.mIsDataUri = false;
            return this;
        }

        public Loader uri(Uri uri) {
            this.mUri = uri.toString();
            this.mIsDataUri = false;
            return this;
        }

        public Loader data(byte[] bArr, String str) {
            this.mUri = createDataUri(bArr, str);
            this.mIsDataUri = true;
            return this;
        }

        public Loader data(String str, String str2) {
            this.mUri = createDataUri(str, str2);
            this.mIsDataUri = true;
            return this;
        }

        public Loader referrer(GeckoSession geckoSession) {
            this.mReferrerSession = geckoSession;
            return this;
        }

        public Loader referrer(Uri uri) {
            this.mReferrerUri = uri != null ? uri.toString() : null;
            return this;
        }

        public Loader referrer(String str) {
            this.mReferrerUri = str;
            return this;
        }

        public Loader additionalHeaders(Map<String, String> map) {
            GeckoBundle geckoBundle = new GeckoBundle(map.size());
            for (Map.Entry<String, String> entry : map.entrySet()) {
                if (entry.getKey() != null) {
                    geckoBundle.putString(entry.getKey(), entry.getValue());
                }
            }
            this.mHeaders = geckoBundle;
            return this;
        }

        public Loader headerFilter(int i) {
            this.mHeaderFilter = i;
            return this;
        }

        public Loader flags(int i) {
            this.mLoadFlags = i;
            return this;
        }

        public Loader originalInput(String str) {
            this.mOriginalInput = str;
            return this;
        }
    }

    public void load(final Loader loader) {
        int i;
        if (loader.mUri == null) {
            throw new IllegalArgumentException("You need to specify at least one between `uri` and `data`.");
        }
        if (loader.mReferrerUri != null && loader.mReferrerSession != null) {
            throw new IllegalArgumentException("Cannot specify both a referrer session and a referrer URI.");
        }
        final NavigationDelegate delegate = this.mNavigationHandler.getDelegate();
        boolean zMaybeCheckDataUriLength = maybeCheckDataUriLength(loader);
        final boolean z = !zMaybeCheckDataUriLength;
        if (delegate == null && !zMaybeCheckDataUriLength) {
            throw new IllegalArgumentException("data URI is too long");
        }
        if (loader.mIsDataUri) {
            i = loader.mLoadFlags | 32;
        } else {
            i = loader.mLoadFlags;
        }
        final int i2 = i;
        shouldLoadUri(new NavigationDelegate.LoadRequest(loader.mUri, null, 1, 0, false, true), i2).getOrAccept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda4
            @Override // org.mozilla.geckoview.GeckoResult.Consumer
            public final void accept(Object obj) throws Throwable {
                this.f$0.lambda$load$1(z, delegate, loader, i2, (AllowOrDeny) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$1(boolean z, final NavigationDelegate navigationDelegate, final Loader loader, int i, AllowOrDeny allowOrDeny) throws Throwable {
        if (allowOrDeny == AllowOrDeny.DENY) {
            return;
        }
        if (z) {
            ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.lambda$load$0(navigationDelegate, loader);
                }
            });
            return;
        }
        GeckoBundle geckoBundle = new GeckoBundle();
        geckoBundle.putString("uri", loader.mUri);
        geckoBundle.putInt("flags", i);
        geckoBundle.putInt("headerFilter", loader.mHeaderFilter);
        if (loader.mReferrerUri != null) {
            geckoBundle.putString("referrerUri", loader.mReferrerUri);
        }
        if (loader.mReferrerSession != null) {
            geckoBundle.putString("referrerSessionId", loader.mReferrerSession.mId);
        }
        if (loader.mHeaders != null) {
            geckoBundle.putBundle("headers", loader.mHeaders);
        }
        if (loader.mOriginalInput != null) {
            geckoBundle.putString("originalInput", loader.mOriginalInput);
        }
        this.mEventDispatcher.dispatch("GeckoView:LoadUri", geckoBundle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$load$0(NavigationDelegate navigationDelegate, Loader loader) {
        navigationDelegate.onLoadError(this, loader.mUri, new WebRequestError(WebRequestError.ERROR_DATA_URI_TOO_LONG, 5, null));
    }

    public void loadUri(String str) {
        load(new Loader().uri(str));
    }

    private GeckoResult<AllowOrDeny> shouldLoadUri(final NavigationDelegate.LoadRequest loadRequest, int i) {
        final NavigationDelegate delegate = this.mNavigationHandler.getDelegate();
        if (delegate == null || (i & 128) != 0) {
            return GeckoResult.allow();
        }
        final GeckoResult<AllowOrDeny> geckoResult = new GeckoResult<>(ThreadUtils.getUiHandler());
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$shouldLoadUri$4(delegate, loadRequest, geckoResult);
            }
        });
        return geckoResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$shouldLoadUri$4(NavigationDelegate navigationDelegate, NavigationDelegate.LoadRequest loadRequest, final GeckoResult geckoResult) {
        GeckoResult<AllowOrDeny> geckoResultOnLoadRequest = navigationDelegate.onLoadRequest(this, loadRequest);
        if (geckoResultOnLoadRequest == null) {
            geckoResult.complete(AllowOrDeny.ALLOW);
        } else {
            geckoResultOnLoadRequest.getOrAccept(new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda10
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.complete((AllowOrDeny) obj);
                }
            }, new GeckoResult.Consumer() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda11
                @Override // org.mozilla.geckoview.GeckoResult.Consumer
                public final void accept(Object obj) {
                    geckoResult.completeExceptionally((Throwable) obj);
                }
            });
        }
    }

    public void reload() throws Throwable {
        reload(0);
    }

    public void reload(int i) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle();
        geckoBundle.putInt("flags", i);
        this.mEventDispatcher.dispatch("GeckoView:Reload", geckoBundle);
    }

    public void stop() throws Throwable {
        this.mEventDispatcher.dispatch("GeckoView:Stop", null);
    }

    public void goBack() throws Throwable {
        goBack(true);
    }

    public void goBack(boolean z) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("userInteraction", z);
        this.mEventDispatcher.dispatch("GeckoView:GoBack", geckoBundle);
    }

    public void goForward() throws Throwable {
        goForward(true);
    }

    public void goForward(boolean z) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("userInteraction", z);
        this.mEventDispatcher.dispatch("GeckoView:GoForward", geckoBundle);
    }

    public void gotoHistoryIndex(int i) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putInt(FirebaseAnalytics.Param.INDEX, i);
        this.mEventDispatcher.dispatch("GeckoView:GotoHistoryIndex", geckoBundle);
    }

    public WebExtension.SessionController getWebExtensionController() {
        return this.mWebExtensionController;
    }

    public void purgeHistory() throws Throwable {
        this.mEventDispatcher.dispatch("GeckoView:PurgeHistory", null);
    }

    public static class FinderResult {
        public final RectF clientRect;
        public final int current;
        public final int flags;
        public final boolean found;
        public final String linkUri;
        public final String searchString;
        public final int total;
        public final boolean wrapped;

        FinderResult(GeckoBundle geckoBundle) {
            this.found = geckoBundle.getBoolean("found");
            this.wrapped = geckoBundle.getBoolean("wrapped");
            this.current = geckoBundle.getInt("current", 0);
            this.total = geckoBundle.getInt("total", -1);
            this.searchString = geckoBundle.getString("searchString");
            this.flags = SessionFinder.getFlagsFromBundle(geckoBundle.getBundle("flags"));
            this.linkUri = geckoBundle.getString("linkURL");
            this.clientRect = geckoBundle.getRectF("clientRect");
        }

        protected FinderResult() {
            this.found = false;
            this.wrapped = false;
            this.current = 0;
            this.total = 0;
            this.flags = 0;
            this.searchString = "";
            this.linkUri = "";
            this.clientRect = null;
        }
    }

    public SessionFinder getFinder() {
        if (this.mFinder == null) {
            this.mFinder = new SessionFinder(getEventDispatcher());
        }
        return this.mFinder;
    }

    public GeckoResult<Boolean> hasCookieBannerRuleForBrowsingContextTree() {
        return this.mEventDispatcher.queryBoolean("GeckoView:HasCookieBannerRuleForBrowsingContextTree");
    }

    public SessionPdfFileSaver getPdfFileSaver() {
        if (this.mPdfFileSaver == null) {
            this.mPdfFileSaver = new SessionPdfFileSaver(this);
        }
        return this.mPdfFileSaver;
    }

    public static class PdfSaveResult {
        public final byte[] bytes;
        public final String filename;
        public final boolean isPrivate;

        PdfSaveResult(GeckoBundle geckoBundle) {
            this.filename = geckoBundle.getString("filename");
            this.isPrivate = geckoBundle.getBoolean("isPrivate");
            this.bytes = geckoBundle.getByteArray("bytes");
        }

        protected PdfSaveResult() {
            this.filename = "";
            this.isPrivate = false;
            this.bytes = new byte[0];
        }
    }

    public GeckoResult<Boolean> isPdfJs() {
        return this.mEventDispatcher.queryBoolean("GeckoView:IsPdfJs");
    }

    public void setActive(final boolean z) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean(AppMeasurementSdk.ConditionalUserProperty.ACTIVE, z);
        this.mEventDispatcher.dispatch("GeckoView:SetActive", geckoBundle);
        if (!z) {
            this.mEventDispatcher.dispatch("GeckoView:FlushSessionState", null);
            ThreadUtils.postToUiThreadDelayed(this.mNotifyMemoryPressure, 10000L);
        } else {
            ThreadUtils.removeUiThreadCallbacks(this.mNotifyMemoryPressure);
            if (this.mAttachedCompositor) {
                this.mCompositor.onKeyboardHeightChanged(this.mKeyboardHeight);
            }
        }
        ThreadUtils.runOnUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$setActive$5(z);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setActive$5(boolean z) {
        getAutofillSupport().onActiveChanged(z);
    }

    public void setFocused(boolean z) throws Throwable {
        this.mEventDispatcher.dispatch("GeckoView:DismissClipboardPermissionRequest", null);
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putBoolean("focused", z);
        this.mEventDispatcher.dispatch("GeckoView:SetFocused", geckoBundle);
    }

    public void setPriorityHint(int i) throws Throwable {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putInt("priorityHint", i);
        this.mEventDispatcher.dispatch("GeckoView:SetPriorityHint", geckoBundle);
    }

    public static class SessionState extends AbstractSequentialList<HistoryDelegate.HistoryItem> implements HistoryDelegate.HistoryList, Parcelable {
        public static final Parcelable.Creator<SessionState> CREATOR = new Parcelable.Creator<SessionState>() { // from class: org.mozilla.geckoview.GeckoSession.SessionState.1
            @Override // android.os.Parcelable.Creator
            public SessionState createFromParcel(Parcel parcel) {
                GeckoBundle geckoBundleFromJSONObject;
                if (parcel.readString() == null) {
                    Log.w(GeckoSession.LOGTAG, "Can't create session state from Parcel");
                }
                try {
                    geckoBundleFromJSONObject = GeckoBundle.fromJSONObject(new JSONObject(parcel.readString()));
                } catch (JSONException unused) {
                    Log.e(GeckoSession.LOGTAG, "Could not convert parcel to session state.");
                    geckoBundleFromJSONObject = null;
                }
                return new SessionState(geckoBundleFromJSONObject);
            }

            @Override // android.os.Parcelable.Creator
            public SessionState[] newArray(int i) {
                return new SessionState[i];
            }
        };
        private GeckoBundle mState;

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        private class SessionStateItem implements HistoryDelegate.HistoryItem {
            private final GeckoBundle mItem;

            private SessionStateItem(GeckoBundle geckoBundle) {
                this.mItem = geckoBundle;
            }

            @Override // org.mozilla.geckoview.GeckoSession.HistoryDelegate.HistoryItem
            public String getUri() {
                return this.mItem.getString(ImagesContract.URL);
            }

            @Override // org.mozilla.geckoview.GeckoSession.HistoryDelegate.HistoryItem
            public String getTitle() {
                return this.mItem.getString(TvContractCompat.ProgramColumns.COLUMN_TITLE);
            }
        }

        private class SessionStateIterator implements ListIterator<HistoryDelegate.HistoryItem> {
            private int mIndex;
            private final SessionState mState;

            private SessionStateIterator(SessionState sessionState, SessionState sessionState2) {
                this(sessionState2, 0);
            }

            private SessionStateIterator(SessionState sessionState, int i) {
                this.mIndex = i;
                this.mState = sessionState;
            }

            @Override // java.util.ListIterator
            public void add(HistoryDelegate.HistoryItem historyItem) {
                throw new UnsupportedOperationException();
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public boolean hasNext() {
                if (this.mState.getHistoryEntries() != null) {
                    return this.mIndex < this.mState.getHistoryEntries().length;
                }
                Log.w(GeckoSession.LOGTAG, "No history entries found.");
                return false;
            }

            @Override // java.util.ListIterator
            public boolean hasPrevious() {
                return this.mIndex > 0;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public HistoryDelegate.HistoryItem next() {
                if (hasNext()) {
                    this.mIndex++;
                    return new SessionStateItem(this.mState.getHistoryEntries()[this.mIndex - 1]);
                }
                throw new NoSuchElementException();
            }

            @Override // java.util.ListIterator
            public int nextIndex() {
                return this.mIndex;
            }

            @Override // java.util.ListIterator
            public HistoryDelegate.HistoryItem previous() {
                if (hasPrevious()) {
                    this.mIndex--;
                    return new SessionStateItem(this.mState.getHistoryEntries()[this.mIndex]);
                }
                throw new NoSuchElementException();
            }

            @Override // java.util.ListIterator
            public int previousIndex() {
                return this.mIndex - 1;
            }

            @Override // java.util.ListIterator, java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }

            @Override // java.util.ListIterator
            public void set(HistoryDelegate.HistoryItem historyItem) {
                throw new UnsupportedOperationException();
            }
        }

        private SessionState() {
            this.mState = new GeckoBundle(3);
        }

        private SessionState(GeckoBundle geckoBundle) {
            this.mState = new GeckoBundle(geckoBundle);
        }

        public SessionState(SessionState sessionState) {
            this.mState = new GeckoBundle(sessionState.mState);
        }

        void updateSessionState(GeckoBundle geckoBundle) {
            if (geckoBundle == null) {
                Log.w(GeckoSession.LOGTAG, "Session state update has no data field.");
                return;
            }
            GeckoBundle bundle = geckoBundle.getBundle("historychange");
            GeckoBundle bundle2 = geckoBundle.getBundle("scroll");
            GeckoBundle bundle3 = geckoBundle.getBundle("formdata");
            if (bundle != null) {
                if (bundle.getInt("fromIdx") == -1) {
                    this.mState.putBundle("history", bundle);
                } else {
                    this.mState.putBundle("history", getPartiallyUpdatedHistoryChange(bundle).getBundle("history"));
                }
            }
            if (bundle2 != null) {
                this.mState.putBundle("scrolldata", bundle2);
            }
            if (bundle3 != null) {
                this.mState.putBundle("formdata", bundle3);
            }
        }

        private GeckoBundle getPartiallyUpdatedHistoryChange(GeckoBundle geckoBundle) {
            GeckoBundle geckoBundle2 = new GeckoBundle();
            GeckoBundle[] bundleArray = geckoBundle.getBundleArray(RemoteConfigConstants.ResponseFieldKey.ENTRIES);
            int i = geckoBundle.getInt("fromIdx");
            geckoBundle.putBundleArray(RemoteConfigConstants.ResponseFieldKey.ENTRIES, new GeckoBundle[0]);
            geckoBundle.remove("fromIdx");
            geckoBundle2.putBundle("history", geckoBundle);
            if (i != 2147483646) {
                geckoBundle2.getBundle("history").putBundleArray(RemoteConfigConstants.ResponseFieldKey.ENTRIES, spliceSessionHistory(i + 1, bundleArray));
            }
            return geckoBundle2;
        }

        private GeckoBundle[] spliceSessionHistory(int i, GeckoBundle[] geckoBundleArr) {
            GeckoBundle[] historyEntries = getHistoryEntries();
            if (historyEntries != null) {
                GeckoBundle[] geckoBundleArr2 = new GeckoBundle[geckoBundleArr.length + i];
                System.arraycopy(historyEntries, 0, geckoBundleArr2, 0, i);
                System.arraycopy(geckoBundleArr, 0, geckoBundleArr2, i, geckoBundleArr.length);
                return geckoBundleArr2;
            }
            return new GeckoBundle[0];
        }

        @Override // java.util.AbstractList, java.util.Collection, java.util.List
        public int hashCode() {
            return this.mState.hashCode();
        }

        @Override // java.util.AbstractList, java.util.Collection, java.util.List
        public boolean equals(Object obj) {
            if (obj instanceof SessionState) {
                return this.mState.equals(((SessionState) obj).mState);
            }
            return false;
        }

        public static SessionState fromString(String str) {
            try {
                GeckoBundle geckoBundleFromJSONObject = GeckoBundle.fromJSONObject(new JSONObject(str));
                if (geckoBundleFromJSONObject == null) {
                    return null;
                }
                return new SessionState(geckoBundleFromJSONObject);
            } catch (Exception unused) {
                Log.e(GeckoSession.LOGTAG, "String does not represent valid session state.");
                return null;
            }
        }

        @Override // java.util.AbstractCollection
        public String toString() {
            GeckoBundle geckoBundle = this.mState;
            if (geckoBundle == null) {
                Log.w(GeckoSession.LOGTAG, "Can't convert SessionState with null state to string");
                return null;
            }
            try {
                return geckoBundle.toJSONObject().toString();
            } catch (JSONException unused) {
                Log.e(GeckoSession.LOGTAG, "Could not convert session state to string.");
                return null;
            }
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            parcel.writeString(toString());
        }

        public void readFromParcel(Parcel parcel) {
            if (parcel.readString() == null) {
                Log.w(GeckoSession.LOGTAG, "Can't reproduce session state from Parcel");
            }
            try {
                this.mState = GeckoBundle.fromJSONObject(new JSONObject(parcel.readString()));
            } catch (JSONException unused) {
                Log.e(GeckoSession.LOGTAG, "Could not convert string to session state.");
                this.mState = null;
            }
        }

        @Override // java.util.AbstractSequentialList, java.util.AbstractList, java.util.List
        public HistoryDelegate.HistoryItem get(int i) {
            GeckoBundle[] historyEntries = getHistoryEntries();
            if (historyEntries == null || i < 0 || i >= historyEntries.length) {
                throw new NoSuchElementException();
            }
            return new SessionStateItem(historyEntries[i]);
        }

        @Override // java.util.AbstractSequentialList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
        public Iterator<HistoryDelegate.HistoryItem> iterator() {
            return listIterator(0);
        }

        @Override // java.util.AbstractSequentialList, java.util.AbstractList, java.util.List
        public ListIterator<HistoryDelegate.HistoryItem> listIterator(int i) {
            return new SessionStateIterator(this, i);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public int size() {
            GeckoBundle[] historyEntries = getHistoryEntries();
            if (historyEntries == null) {
                Log.w(GeckoSession.LOGTAG, "No history entries found.");
                return 0;
            }
            return historyEntries.length;
        }

        @Override // org.mozilla.geckoview.GeckoSession.HistoryDelegate.HistoryList
        public int getCurrentIndex() {
            GeckoBundle history = getHistory();
            if (history == null) {
                throw new IllegalStateException("No history state exists.");
            }
            return history.getInt(FirebaseAnalytics.Param.INDEX) - 1;
        }

        private GeckoBundle getHistory() {
            GeckoBundle geckoBundle = this.mState;
            if (geckoBundle == null) {
                return null;
            }
            return geckoBundle.getBundle("history");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public GeckoBundle[] getHistoryEntries() {
            GeckoBundle history = getHistory();
            if (history == null) {
                return null;
            }
            return history.getBundleArray(RemoteConfigConstants.ResponseFieldKey.ENTRIES);
        }
    }

    public void restoreState(SessionState sessionState) throws Throwable {
        this.mEventDispatcher.dispatch("GeckoView:RestoreState", sessionState.mState);
    }

    public GeckoResult<Boolean> containsFormData() {
        return this.mEventDispatcher.queryBoolean("GeckoView:ContainsFormData");
    }

    public GeckoResult<ReviewAnalysis> requestAnalysis(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryBundle("GeckoView:RequestAnalysis", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda6
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.lambda$requestAnalysis$6((GeckoBundle) obj);
            }
        });
    }

    static /* synthetic */ ReviewAnalysis lambda$requestAnalysis$6(GeckoBundle geckoBundle) throws Throwable {
        return new ReviewAnalysis(geckoBundle.getBundle("analysis"));
    }

    public GeckoResult<String> requestCreateAnalysis(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryString("GeckoView:RequestCreateAnalysis", geckoBundle);
    }

    public GeckoResult<AnalysisStatusResponse> requestAnalysisStatus(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryBundle("GeckoView:RequestAnalysisStatus", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda2
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.lambda$requestAnalysisStatus$7((GeckoBundle) obj);
            }
        });
    }

    static /* synthetic */ AnalysisStatusResponse lambda$requestAnalysisStatus$7(GeckoBundle geckoBundle) throws Throwable {
        return new AnalysisStatusResponse(geckoBundle.getBundle(NotificationCompat.CATEGORY_STATUS));
    }

    public GeckoResult<String> pollForAnalysisCompleted(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryString("GeckoView:PollForAnalysisCompleted", geckoBundle);
    }

    public GeckoResult<Boolean> sendClickAttributionEvent(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("aid", str);
        return this.mEventDispatcher.queryBoolean("GeckoView:SendClickAttributionEvent", geckoBundle);
    }

    public GeckoResult<Boolean> sendImpressionAttributionEvent(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("aid", str);
        return this.mEventDispatcher.queryBoolean("GeckoView:SendImpressionAttributionEvent", geckoBundle);
    }

    public GeckoResult<Boolean> sendPlacementAttributionEvent(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString("aid", str);
        return this.mEventDispatcher.queryBoolean("GeckoView:SendPlacementAttributionEvent", geckoBundle);
    }

    public GeckoResult<List<Recommendation>> requestRecommendations(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryBundle("GeckoView:RequestRecommendations", geckoBundle).map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda3
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.lambda$requestRecommendations$8((GeckoBundle) obj);
            }
        });
    }

    static /* synthetic */ List lambda$requestRecommendations$8(GeckoBundle geckoBundle) throws Throwable {
        GeckoBundle[] bundleArray = geckoBundle.getBundleArray("recommendations");
        ArrayList arrayList = new ArrayList(bundleArray.length);
        for (GeckoBundle geckoBundle2 : bundleArray) {
            arrayList.add(new Recommendation(geckoBundle2));
        }
        return arrayList;
    }

    public GeckoResult<String> reportBackInStock(String str) {
        GeckoBundle geckoBundle = new GeckoBundle(1);
        geckoBundle.putString(ImagesContract.URL, str);
        return this.mEventDispatcher.queryString("GeckoView:ReportBackInStock", geckoBundle);
    }

    public GeckoResult<JSONObject> getWebCompatInfo() {
        return this.mEventDispatcher.queryString("GeckoView:GetWebCompatInfo").map(new GeckoResult.OnValueMapper() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda5
            @Override // org.mozilla.geckoview.GeckoResult.OnValueMapper
            public final Object onValue(Object obj) {
                return GeckoSession.lambda$getWebCompatInfo$9((String) obj);
            }
        });
    }

    static /* synthetic */ JSONObject lambda$getWebCompatInfo$9(String str) throws Throwable {
        if (str == null) {
            throw new IllegalStateException("Unable to get web compat info");
        }
        return new JSONObject(str);
    }

    void releaseOwner() {
        ThreadUtils.assertOnUiThread();
        this.mOwner = NO_OWNER;
    }

    void setOwner(Owner owner) {
        ThreadUtils.assertOnUiThread();
        Owner owner2 = this.mOwner.get();
        if (owner2 != null && owner != owner2) {
            owner2.onRelease();
        }
        this.mOwner = new WeakReference<>(owner);
    }

    GeckoDisplay getDisplay() {
        return this.mDisplay;
    }

    public GeckoDisplay acquireDisplay() {
        ThreadUtils.assertOnUiThread();
        if (this.mDisplay != null) {
            throw new IllegalStateException("Display already acquired");
        }
        GeckoDisplay geckoDisplay = new GeckoDisplay(this);
        this.mDisplay = geckoDisplay;
        return geckoDisplay;
    }

    public void releaseDisplay(GeckoDisplay geckoDisplay) {
        ThreadUtils.assertOnUiThread();
        if (geckoDisplay != this.mDisplay) {
            throw new IllegalArgumentException("Display not attached");
        }
        this.mDisplay = null;
    }

    public GeckoSessionSettings getSettings() {
        return this.mSettings;
    }

    public void exitFullScreen() throws Throwable {
        this.mEventDispatcher.dispatch("GeckoViewContent:ExitFullScreen", null);
    }

    public void setContentDelegate(ContentDelegate contentDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mContentHandler.setDelegate(contentDelegate, this);
        this.mProcessHangHandler.setDelegate(contentDelegate, this);
    }

    public ContentDelegate getContentDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mContentHandler.getDelegate();
    }

    public void setProgressDelegate(ProgressDelegate progressDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mProgressHandler.setDelegate(progressDelegate, this);
    }

    public ProgressDelegate getProgressDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mProgressHandler.getDelegate();
    }

    public void setNavigationDelegate(NavigationDelegate navigationDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mNavigationHandler.setDelegate(navigationDelegate, this);
    }

    public NavigationDelegate getNavigationDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mNavigationHandler.getDelegate();
    }

    public void setScrollDelegate(ScrollDelegate scrollDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mScrollHandler.setDelegate(scrollDelegate, this);
    }

    public ScrollDelegate getScrollDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mScrollHandler.getDelegate();
    }

    public void setCompositorScrollDelegate(CompositorScrollDelegate compositorScrollDelegate) {
        ThreadUtils.assertOnUiThread();
        this.mCompositorScrollDelegate = compositorScrollDelegate;
    }

    public CompositorScrollDelegate getCompositorScrollDelegate() {
        ThreadUtils.assertOnUiThread();
        return this.mCompositorScrollDelegate;
    }

    public void setHistoryDelegate(HistoryDelegate historyDelegate) {
        this.mHistoryHandler.setDelegate(historyDelegate, this);
    }

    public HistoryDelegate getHistoryDelegate() {
        return this.mHistoryHandler.getDelegate();
    }

    public void setContentBlockingDelegate(ContentBlocking.Delegate delegate) {
        this.mContentBlockingHandler.setDelegate(delegate, this);
    }

    public ContentBlocking.Delegate getContentBlockingDelegate() {
        return this.mContentBlockingHandler.getDelegate();
    }

    public void setPromptDelegate(PromptDelegate promptDelegate) {
        this.mPromptDelegate = promptDelegate;
    }

    public PromptDelegate getPromptDelegate() {
        return this.mPromptDelegate;
    }

    public void setSelectionActionDelegate(SelectionActionDelegate selectionActionDelegate) {
        ThreadUtils.assertOnUiThread();
        if (getSelectionActionDelegate() != null) {
            getSelectionActionDelegate().onHideAction(this, 0);
        }
        this.mSelectionActionDelegate.setDelegate(selectionActionDelegate, this);
    }

    public void setMediaDelegate(MediaDelegate mediaDelegate) {
        this.mMediaHandler.setDelegate(mediaDelegate, this);
    }

    public MediaDelegate getMediaDelegate() {
        return this.mMediaHandler.getDelegate();
    }

    public void setMediaSessionDelegate(MediaSession.Delegate delegate) {
        this.mMediaSessionHandler.setDelegate(delegate, this);
    }

    public MediaSession.Delegate getMediaSessionDelegate() {
        return this.mMediaSessionHandler.getDelegate();
    }

    public TranslationsController.SessionTranslation getSessionTranslation() {
        return this.mTranslations;
    }

    public void setTranslationsSessionDelegate(TranslationsController.SessionTranslation.Delegate delegate) {
        this.mTranslationsHandler.setDelegate(delegate, this);
    }

    public TranslationsController.SessionTranslation.Delegate getTranslationsSessionDelegate() {
        return this.mTranslationsHandler.getDelegate();
    }

    public SelectionActionDelegate getSelectionActionDelegate() {
        return this.mSelectionActionDelegate.getDelegate();
    }

    protected void setShouldPinOnScreen(boolean z) {
        this.mShouldPinOnScreen = z;
    }

    boolean shouldPinOnScreen() {
        ThreadUtils.assertOnUiThread();
        return this.mShouldPinOnScreen;
    }

    EventDispatcher getEventDispatcher() {
        return this.mEventDispatcher;
    }

    public interface ProgressDelegate {
        default void onPageStart(GeckoSession geckoSession, String str) {
        }

        default void onPageStop(GeckoSession geckoSession, boolean z) {
        }

        default void onProgressChange(GeckoSession geckoSession, int i) {
        }

        default void onSecurityChange(GeckoSession geckoSession, SecurityInformation securityInformation) {
        }

        default void onSessionStateChange(GeckoSession geckoSession, SessionState sessionState) {
        }

        public static class SecurityInformation {
            public static final int CONTENT_BLOCKED = 1;
            public static final int CONTENT_LOADED = 2;
            public static final int CONTENT_UNKNOWN = 0;
            public static final int SECURITY_MODE_IDENTIFIED = 1;
            public static final int SECURITY_MODE_UNKNOWN = 0;
            public static final int SECURITY_MODE_VERIFIED = 2;
            public final X509Certificate certificate;
            public final String host;
            public final boolean isException;
            public final boolean isSecure;
            public final int mixedModeActive;
            public final int mixedModePassive;
            public final String origin;
            public final int securityMode;

            @Retention(RetentionPolicy.SOURCE)
            public @interface ContentType {
            }

            @Retention(RetentionPolicy.SOURCE)
            public @interface SecurityMode {
            }

            SecurityInformation(GeckoBundle geckoBundle) {
                GeckoBundle bundle = geckoBundle.getBundle("mode");
                this.mixedModePassive = bundle.getInt("mixed_display");
                this.mixedModeActive = bundle.getInt("mixed_active");
                this.securityMode = bundle.getInt("identity");
                this.isSecure = geckoBundle.getBoolean("secure");
                this.isException = geckoBundle.getBoolean("securityException");
                this.origin = geckoBundle.getString("origin");
                this.host = geckoBundle.getString("host");
                X509Certificate x509Certificate = null;
                try {
                    CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
                    String string = geckoBundle.getString("certificate");
                    if (string != null) {
                        x509Certificate = (X509Certificate) certificateFactory.generateCertificate(new ByteArrayInputStream(Base64.decode(string, 2)));
                    }
                } catch (CertificateException e) {
                    Log.e(GeckoSession.LOGTAG, "Failed to decode certificate", e);
                }
                this.certificate = x509Certificate;
            }

            protected SecurityInformation() {
                this.mixedModePassive = 0;
                this.mixedModeActive = 0;
                this.securityMode = 0;
                this.isSecure = false;
                this.isException = false;
                this.origin = "";
                this.host = "";
                this.certificate = null;
            }
        }
    }

    public static class WebResponseInfo {
        public final long contentLength;
        public final String contentType;
        public final String filename;
        public final String uri;

        WebResponseInfo(GeckoBundle geckoBundle) {
            String string = geckoBundle.getString("uri");
            this.uri = string;
            if (string == null) {
                throw new IllegalArgumentException("URI cannot be null");
            }
            this.contentType = geckoBundle.getString("contentType");
            this.contentLength = geckoBundle.getLong("contentLength");
            this.filename = geckoBundle.getString("filename");
        }

        protected WebResponseInfo() {
            this.uri = "";
            this.contentType = "";
            this.contentLength = 0L;
            this.filename = "";
        }
    }

    public static class ReviewAnalysis {
        public final Double adjustedRating;
        public final String analysisURL;
        public final boolean deletedProduct;
        public final boolean deletedProductReported;
        public final String grade;
        public final Highlight highlights;
        public final long lastAnalysisTime;
        public final boolean needsAnalysis;
        public final boolean notEnoughReviews;
        public final boolean pageNotSupported;
        public final String productId;

        ReviewAnalysis(GeckoBundle geckoBundle) {
            this.analysisURL = geckoBundle.getString("analysis_url");
            this.productId = geckoBundle.getString("product_id");
            this.grade = geckoBundle.getString("grade");
            this.adjustedRating = geckoBundle.getDoubleObject("adjusted_rating");
            this.needsAnalysis = geckoBundle.getBoolean("needs_analysis");
            this.pageNotSupported = geckoBundle.getBoolean("page_not_supported");
            this.notEnoughReviews = geckoBundle.getBoolean("not_enough_reviews");
            if (geckoBundle.getBundle("highlights") == null) {
                this.highlights = null;
            } else {
                this.highlights = new Highlight(geckoBundle.getBundle("highlights"));
            }
            this.lastAnalysisTime = geckoBundle.getLong("last_analysis_time");
            this.deletedProductReported = geckoBundle.getBoolean("deleted_product_reported");
            this.deletedProduct = geckoBundle.getBoolean("deleted_product");
        }

        protected ReviewAnalysis(Builder builder) {
            this.analysisURL = builder.mAnalysisUrl;
            this.productId = builder.mProductId;
            this.grade = builder.mGrade;
            this.adjustedRating = builder.mAdjustedRating;
            this.needsAnalysis = builder.mNeedsAnalysis.booleanValue();
            this.pageNotSupported = builder.mPageNotSupported.booleanValue();
            this.notEnoughReviews = builder.mNotEnoughReviews.booleanValue();
            this.highlights = builder.mHighlights;
            this.lastAnalysisTime = builder.mLastAnalysisTime;
            this.deletedProduct = builder.mDeletedProduct.booleanValue();
            this.deletedProductReported = builder.mDeletedProductReported.booleanValue();
        }

        public static class Builder {
            String mAnalysisUrl = "";
            String mProductId = "";
            String mGrade = null;
            Double mAdjustedRating = Double.valueOf(FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);
            Boolean mNeedsAnalysis = false;
            Boolean mPageNotSupported = false;
            Boolean mNotEnoughReviews = false;
            Highlight mHighlights = new Highlight();
            long mLastAnalysisTime = 0;
            Boolean mDeletedProductReported = false;
            Boolean mDeletedProduct = false;

            public Builder(String str) {
                productId(str);
            }

            public Builder analysisUrl(String str) {
                this.mAnalysisUrl = str;
                return this;
            }

            public Builder productId(String str) {
                this.mProductId = str;
                return this;
            }

            public Builder grade(String str) {
                this.mGrade = str;
                return this;
            }

            public Builder adjustedRating(Double d) {
                this.mAdjustedRating = d;
                return this;
            }

            public Builder needsAnalysis(Boolean bool) {
                this.mNeedsAnalysis = bool;
                return this;
            }

            public Builder pageNotSupported(Boolean bool) {
                this.mPageNotSupported = bool;
                return this;
            }

            public Builder notEnoughReviews(Boolean bool) {
                this.mNotEnoughReviews = bool;
                return this;
            }

            public Builder highlights(Highlight highlight) {
                this.mHighlights = highlight;
                return this;
            }

            public Builder lastAnalysisTime(long j) {
                this.mLastAnalysisTime = j;
                return this;
            }

            public Builder deletedProductReported(Boolean bool) {
                this.mDeletedProductReported = bool;
                return this;
            }

            public Builder deletedProduct(Boolean bool) {
                this.mDeletedProduct = bool;
                return this;
            }

            public ReviewAnalysis build() {
                return new ReviewAnalysis(this);
            }
        }

        public static class Highlight {
            public final String[] appearance;
            public final String[] competitiveness;
            public final String[] price;
            public final String[] quality;
            public final String[] shipping;

            Highlight(GeckoBundle geckoBundle) {
                this.quality = geckoBundle.getStringArray("quality");
                this.price = geckoBundle.getStringArray(FirebaseAnalytics.Param.PRICE);
                this.shipping = geckoBundle.getStringArray(FirebaseAnalytics.Param.SHIPPING);
                this.appearance = geckoBundle.getStringArray("packaging/appearance");
                this.competitiveness = geckoBundle.getStringArray("competitiveness");
            }

            protected Highlight() {
                this.quality = null;
                this.price = null;
                this.shipping = null;
                this.appearance = null;
                this.competitiveness = null;
            }
        }
    }

    public static class Recommendation {
        public final Double adjustedRating;
        public final String aid;
        public final String analysisUrl;
        public final String currency;
        public final String grade;
        public final String imageUrl;
        public final String name;
        public final String price;
        public final Boolean sponsored;
        public final String url;

        Recommendation(GeckoBundle geckoBundle) {
            this.analysisUrl = geckoBundle.getString("analysis_url");
            this.adjustedRating = Double.valueOf(geckoBundle.getDouble("adjusted_rating"));
            this.sponsored = Boolean.valueOf(geckoBundle.getBoolean("sponsored"));
            this.imageUrl = geckoBundle.getString("image_url");
            this.aid = geckoBundle.getString("aid");
            this.url = geckoBundle.getString(ImagesContract.URL);
            this.name = geckoBundle.getString("name");
            this.grade = geckoBundle.getString("grade");
            this.price = geckoBundle.getString(FirebaseAnalytics.Param.PRICE);
            this.currency = geckoBundle.getString(FirebaseAnalytics.Param.CURRENCY);
        }

        protected Recommendation(Builder builder) {
            this.url = builder.mUrl;
            this.analysisUrl = builder.mAnalysisUrl;
            this.adjustedRating = builder.mAdjustedRating;
            this.sponsored = builder.mSponsored;
            this.imageUrl = builder.mImageUrl;
            this.aid = builder.mAid;
            this.name = builder.mName;
            this.grade = builder.mGrade;
            this.price = builder.mPrice;
            this.currency = builder.mCurrency;
        }

        public static class Builder {
            String mAnalysisUrl = "";
            Double mAdjustedRating = Double.valueOf(FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);
            Boolean mSponsored = false;
            String mImageUrl = "";
            String mAid = "";
            String mUrl = "";
            String mName = "";
            String mGrade = "";
            String mPrice = "";
            String mCurrency = "";

            public Builder(String str) {
                url(str);
            }

            public Builder analysisUrl(String str) {
                this.mAnalysisUrl = str;
                return this;
            }

            public Builder adjustedRating(Double d) {
                this.mAdjustedRating = d;
                return this;
            }

            public Builder sponsored(Boolean bool) {
                this.mSponsored = bool;
                return this;
            }

            public Builder imageUrl(String str) {
                this.mImageUrl = str;
                return this;
            }

            public Builder aid(String str) {
                this.mAid = str;
                return this;
            }

            public Builder url(String str) {
                this.mUrl = str;
                return this;
            }

            public Builder name(String str) {
                this.mName = str;
                return this;
            }

            public Builder grade(String str) {
                this.mGrade = str;
                return this;
            }

            public Builder price(String str) {
                this.mPrice = str;
                return this;
            }

            public Builder currency(String str) {
                this.mCurrency = str;
                return this;
            }

            public Recommendation build() {
                return new Recommendation(this);
            }
        }
    }

    public static class AnalysisStatusResponse {
        public final Double progress;
        public final String status;

        AnalysisStatusResponse(GeckoBundle geckoBundle) {
            this.status = geckoBundle.getString(NotificationCompat.CATEGORY_STATUS);
            this.progress = geckoBundle.getDoubleObject("progress", Double.valueOf(FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
        }

        protected AnalysisStatusResponse(Builder builder) {
            this.status = builder.mStatus;
            this.progress = builder.mProgress;
        }

        public static class Builder {
            String mStatus = "";
            Double mProgress = Double.valueOf(FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE);

            public Builder(String str) {
                status(str);
            }

            public Builder status(String str) {
                this.mStatus = str;
                return this;
            }

            public Builder progress(Double d) {
                this.mProgress = d;
                return this;
            }

            public AnalysisStatusResponse build() {
                return new AnalysisStatusResponse(this);
            }
        }
    }

    public interface ContentDelegate {
        default void onCloseRequest(GeckoSession geckoSession) {
        }

        default void onContextMenu(GeckoSession geckoSession, int i, int i2, ContextElement contextElement) {
        }

        default void onCookieBannerDetected(GeckoSession geckoSession) {
        }

        default void onCookieBannerHandled(GeckoSession geckoSession) {
        }

        default void onCrash(GeckoSession geckoSession) {
        }

        default void onExternalResponse(GeckoSession geckoSession, WebResponse webResponse) {
        }

        default void onFirstComposite(GeckoSession geckoSession) {
        }

        default void onFirstContentfulPaint(GeckoSession geckoSession) {
        }

        default void onFocusRequest(GeckoSession geckoSession) {
        }

        default void onFullScreen(GeckoSession geckoSession, boolean z) {
        }

        default void onHideDynamicToolbar(GeckoSession geckoSession) {
        }

        default void onKill(GeckoSession geckoSession) {
        }

        default void onMetaViewportFitChange(GeckoSession geckoSession, String str) {
        }

        default void onPaintStatusReset(GeckoSession geckoSession) {
        }

        default void onPreviewImage(GeckoSession geckoSession, String str) {
        }

        default void onShowDynamicToolbar(GeckoSession geckoSession) {
        }

        default GeckoResult<SlowScriptResponse> onSlowScript(GeckoSession geckoSession, String str) {
            return null;
        }

        default void onTitleChange(GeckoSession geckoSession, String str) {
        }

        default void onWebAppManifest(GeckoSession geckoSession, JSONObject jSONObject) {
        }

        public static class ContextElement {
            public static final int TYPE_AUDIO = 3;
            public static final int TYPE_IMAGE = 1;
            public static final int TYPE_NONE = 0;
            public static final int TYPE_VIDEO = 2;
            public final String altText;
            public final String baseUri;
            final List<WebExtension.Menu> extensionMenus;
            public final String linkUri;
            public final String srcUri;
            public final String textContent;
            public final String title;
            public final int type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface Type {
            }

            protected ContextElement(String str, String str2, String str3, String str4, String str5, String str6, String str7) {
                this.baseUri = str;
                this.linkUri = str2;
                this.title = str3;
                this.altText = str4;
                this.type = getType(str5);
                this.srcUri = str6;
                this.textContent = str7;
                this.extensionMenus = null;
            }

            protected ContextElement(String str, String str2, String str3, String str4, String str5, String str6) {
                this(str, str2, str3, str4, str5, str6, null);
            }

            private static int getType(String str) {
                if ("HTMLImageElement".equals(str)) {
                    return 1;
                }
                if ("HTMLVideoElement".equals(str)) {
                    return 2;
                }
                return "HTMLAudioElement".equals(str) ? 3 : 0;
            }
        }

        default void onPointerIconChange(GeckoSession geckoSession, PointerIcon pointerIcon) {
            View view = geckoSession.getTextInput().getView();
            if (view != null) {
                view.setPointerIcon(pointerIcon);
            }
        }
    }

    public interface SelectionActionDelegate {
        public static final String ACTION_COLLAPSE_TO_END = "org.mozilla.geckoview.COLLAPSE_TO_END";
        public static final String ACTION_COLLAPSE_TO_START = "org.mozilla.geckoview.COLLAPSE_TO_START";
        public static final String ACTION_COPY = "org.mozilla.geckoview.COPY";
        public static final String ACTION_CUT = "org.mozilla.geckoview.CUT";
        public static final String ACTION_DELETE = "org.mozilla.geckoview.DELETE";
        public static final String ACTION_HIDE = "org.mozilla.geckoview.HIDE";
        public static final String ACTION_PASTE = "org.mozilla.geckoview.PASTE";
        public static final String ACTION_PASTE_AS_PLAIN_TEXT = "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT";
        public static final String ACTION_SELECT_ALL = "org.mozilla.geckoview.SELECT_ALL";
        public static final String ACTION_UNSELECT = "org.mozilla.geckoview.UNSELECT";
        public static final int FLAG_IS_COLLAPSED = 1;
        public static final int FLAG_IS_EDITABLE = 2;
        public static final int FLAG_IS_PASSWORD = 4;
        public static final int HIDE_REASON_ACTIVE_SCROLL = 3;
        public static final int HIDE_REASON_ACTIVE_SELECTION = 2;
        public static final int HIDE_REASON_INVISIBLE_SELECTION = 1;
        public static final int HIDE_REASON_NO_SELECTION = 0;
        public static final int PERMISSION_CLIPBOARD_READ = 1;

        default void onDismissClipboardPermissionRequest(GeckoSession geckoSession) {
        }

        default void onHideAction(GeckoSession geckoSession, int i) {
        }

        default void onShowActionRequest(GeckoSession geckoSession, Selection selection) {
        }

        public static class Selection {
            public final Collection<String> availableActions;
            public final int flags;
            private final String mActionId;
            private final WeakReference<EventDispatcher> mEventDispatcher;
            public final RectF screenRect;
            public final String text;

            Selection(GeckoBundle geckoBundle, Set<String> set, EventDispatcher eventDispatcher) {
                this.flags = (geckoBundle.getBoolean("collapsed") ? 1 : 0) | (geckoBundle.getBoolean("editable") ? 2 : 0) | (geckoBundle.getBoolean(HintConstants.AUTOFILL_HINT_PASSWORD) ? 4 : 0);
                this.text = geckoBundle.getString("selection");
                this.screenRect = geckoBundle.getRectF("screenRect");
                this.availableActions = set;
                this.mActionId = geckoBundle.getString("actionId");
                this.mEventDispatcher = new WeakReference<>(eventDispatcher);
            }

            protected Selection() {
                this.flags = 0;
                this.text = "";
                this.screenRect = null;
                this.availableActions = new HashSet();
                this.mActionId = null;
                this.mEventDispatcher = null;
            }

            public boolean isActionAvailable(String str) {
                return this.availableActions.contains(str);
            }

            public void execute(String str) throws Throwable {
                if (!isActionAvailable(str)) {
                    throw new IllegalStateException("Action not available");
                }
                EventDispatcher eventDispatcher = this.mEventDispatcher.get();
                if (eventDispatcher == null) {
                    Log.w(GeckoSession.LOGTAG, "Calling execute on a stale Selection.");
                    return;
                }
                GeckoBundle geckoBundle = new GeckoBundle(2);
                geckoBundle.putString("id", str);
                geckoBundle.putString("actionId", this.mActionId);
                eventDispatcher.dispatch("GeckoView:ExecuteSelectionAction", geckoBundle);
            }

            public void hide() throws Throwable {
                execute(SelectionActionDelegate.ACTION_HIDE);
            }

            public void cut() throws Throwable {
                execute(SelectionActionDelegate.ACTION_CUT);
            }

            public void copy() throws Throwable {
                execute(SelectionActionDelegate.ACTION_COPY);
            }

            public void delete() throws Throwable {
                execute(SelectionActionDelegate.ACTION_DELETE);
            }

            public void paste() throws Throwable {
                execute(SelectionActionDelegate.ACTION_PASTE);
            }

            public void pasteAsPlainText() throws Throwable {
                execute(SelectionActionDelegate.ACTION_PASTE_AS_PLAIN_TEXT);
            }

            public void selectAll() throws Throwable {
                execute(SelectionActionDelegate.ACTION_SELECT_ALL);
            }

            public void unselect() throws Throwable {
                execute(SelectionActionDelegate.ACTION_UNSELECT);
            }

            public void collapseToStart() throws Throwable {
                execute(SelectionActionDelegate.ACTION_COLLAPSE_TO_START);
            }

            public void collapseToEnd() throws Throwable {
                execute(SelectionActionDelegate.ACTION_COLLAPSE_TO_END);
            }
        }

        public static class ClipboardPermission {
            public final Point screenPoint;
            public final int type;
            public final String uri;

            protected ClipboardPermission() {
                this.uri = "";
                this.type = 1;
                this.screenPoint = null;
            }

            private ClipboardPermission(GeckoBundle geckoBundle) {
                this.uri = geckoBundle.getString("uri");
                this.type = 1;
                this.screenPoint = geckoBundle.getPoint("screenPoint");
            }
        }

        default GeckoResult<AllowOrDeny> onShowClipboardPermissionRequest(GeckoSession geckoSession, ClipboardPermission clipboardPermission) {
            return GeckoResult.deny();
        }
    }

    public interface NavigationDelegate {
        public static final int LOAD_REQUEST_IS_REDIRECT = 8388608;
        public static final int TARGET_WINDOW_CURRENT = 1;
        public static final int TARGET_WINDOW_NEW = 2;
        public static final int TARGET_WINDOW_NONE = 0;

        default void onCanGoBack(GeckoSession geckoSession, boolean z) {
        }

        default void onCanGoForward(GeckoSession geckoSession, boolean z) {
        }

        default GeckoResult<String> onLoadError(GeckoSession geckoSession, String str, WebRequestError webRequestError) {
            return null;
        }

        default GeckoResult<AllowOrDeny> onLoadRequest(GeckoSession geckoSession, LoadRequest loadRequest) {
            return null;
        }

        default void onLocationChange(GeckoSession geckoSession, String str, List<PermissionDelegate.ContentPermission> list, Boolean bool) {
        }

        default GeckoResult<GeckoSession> onNewSession(GeckoSession geckoSession, String str) {
            return null;
        }

        default GeckoResult<AllowOrDeny> onSubframeLoadRequest(GeckoSession geckoSession, LoadRequest loadRequest) {
            return null;
        }

        public static class LoadRequest {
            public final boolean hasUserGesture;
            public final boolean isDirectNavigation;
            public final boolean isRedirect;
            public final int target;
            public final String triggerUri;
            public final String uri;

            private int convertGeckoTarget(int i) {
                return (i == 0 || i == 1) ? 1 : 2;
            }

            LoadRequest(String str, String str2, int i, int i2, boolean z, boolean z2) {
                this.uri = str;
                this.triggerUri = str2;
                this.target = convertGeckoTarget(i);
                this.isRedirect = (8388608 & i2) != 0;
                this.hasUserGesture = z;
                this.isDirectNavigation = z2;
            }

            protected LoadRequest() {
                this.uri = "";
                this.triggerUri = null;
                this.target = 0;
                this.isRedirect = false;
                this.hasUserGesture = false;
                this.isDirectNavigation = false;
            }

            public String toString() {
                StringBuilder sb = new StringBuilder("LoadRequest { ");
                sb.append("uri: " + this.uri);
                sb.append(", triggerUri: " + this.triggerUri);
                sb.append(", target: " + this.target);
                sb.append(", isRedirect: " + this.isRedirect);
                sb.append(", hasUserGesture: " + this.hasUserGesture);
                sb.append(", fromLoadUri: " + this.hasUserGesture);
                sb.append(" }");
                return sb.toString();
            }
        }
    }

    public interface PromptDelegate {

        public interface PromptInstanceDelegate {
            default void onPromptDismiss(BasePrompt basePrompt) {
            }

            default void onPromptUpdate(BasePrompt basePrompt) {
            }
        }

        default GeckoResult<PromptResponse> onAddressSave(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.AddressSaveOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onAddressSelect(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.AddressSelectOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onAlertPrompt(GeckoSession geckoSession, AlertPrompt alertPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onAuthPrompt(GeckoSession geckoSession, AuthPrompt authPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onBeforeUnloadPrompt(GeckoSession geckoSession, BeforeUnloadPrompt beforeUnloadPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onButtonPrompt(GeckoSession geckoSession, ButtonPrompt buttonPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onChoicePrompt(GeckoSession geckoSession, ChoicePrompt choicePrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onColorPrompt(GeckoSession geckoSession, ColorPrompt colorPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onCreditCardSave(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.CreditCardSaveOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onCreditCardSelect(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.CreditCardSelectOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onDateTimePrompt(GeckoSession geckoSession, DateTimePrompt dateTimePrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onFilePrompt(GeckoSession geckoSession, FilePrompt filePrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onLoginSave(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.LoginSaveOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onLoginSelect(GeckoSession geckoSession, AutocompleteRequest<Autocomplete.LoginSelectOption> autocompleteRequest) {
            return null;
        }

        default GeckoResult<PromptResponse> onPopupPrompt(GeckoSession geckoSession, PopupPrompt popupPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onRepostConfirmPrompt(GeckoSession geckoSession, RepostConfirmPrompt repostConfirmPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onSelectIdentityCredentialAccount(GeckoSession geckoSession, IdentityCredential.AccountSelectorPrompt accountSelectorPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onSelectIdentityCredentialProvider(GeckoSession geckoSession, IdentityCredential.ProviderSelectorPrompt providerSelectorPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onSharePrompt(GeckoSession geckoSession, SharePrompt sharePrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onShowPrivacyPolicyIdentityCredential(GeckoSession geckoSession, IdentityCredential.PrivacyPolicyPrompt privacyPolicyPrompt) {
            return null;
        }

        default GeckoResult<PromptResponse> onTextPrompt(GeckoSession geckoSession, TextPrompt textPrompt) {
            return null;
        }

        public static class PromptResponse {
            private final BasePrompt mPrompt;

            PromptResponse(BasePrompt basePrompt) {
                this.mPrompt = basePrompt;
            }

            /* JADX INFO: Access modifiers changed from: package-private */
            public void dispatch(EventCallback eventCallback) {
                BasePrompt basePrompt = this.mPrompt;
                if (basePrompt == null) {
                    throw new RuntimeException("Trying to confirm/dismiss a null prompt.");
                }
                basePrompt.dispatch(eventCallback);
            }
        }

        public static class BasePrompt {
            String id;
            private PromptInstanceDelegate mDelegate;
            private boolean mIsCompleted;
            private boolean mIsConfirmed;
            private final WeakReference<Observer> mObserver;
            private GeckoBundle mResult;
            public final String title;

            protected interface Observer {
                default void onPromptCompleted(BasePrompt basePrompt) {
                }
            }

            private void complete() {
                this.mIsCompleted = true;
                Observer observer = this.mObserver.get();
                if (observer != null) {
                    observer.onPromptCompleted(this);
                }
            }

            private BasePrompt(String str, String str2, Observer observer) {
                this.title = str2;
                this.id = str;
                this.mIsConfirmed = false;
                this.mIsCompleted = false;
                this.mObserver = new WeakReference<>(observer);
            }

            protected PromptResponse confirm() {
                if (this.mIsCompleted) {
                    throw new RuntimeException("Cannot confirm/dismiss a Prompt twice.");
                }
                this.mIsConfirmed = true;
                complete();
                return new PromptResponse(this);
            }

            public PromptResponse dismiss() {
                if (this.mIsCompleted) {
                    throw new RuntimeException("Cannot confirm/dismiss a Prompt twice.");
                }
                complete();
                return new PromptResponse(this);
            }

            public void setDelegate(PromptInstanceDelegate promptInstanceDelegate) {
                this.mDelegate = promptInstanceDelegate;
            }

            public PromptInstanceDelegate getDelegate() {
                return this.mDelegate;
            }

            GeckoBundle ensureResult() {
                if (this.mResult == null) {
                    this.mResult = new GeckoBundle(2);
                }
                return this.mResult;
            }

            public boolean isComplete() {
                return this.mIsCompleted;
            }

            void dispatch(EventCallback eventCallback) {
                if (!this.mIsCompleted) {
                    throw new RuntimeException("Trying to dispatch an incomplete prompt.");
                }
                if (!this.mIsConfirmed) {
                    eventCallback.sendSuccess(null);
                } else {
                    eventCallback.sendSuccess(this.mResult);
                }
            }
        }

        public static class BeforeUnloadPrompt extends BasePrompt {
            /* JADX WARN: Multi-variable type inference failed */
            protected BeforeUnloadPrompt(String str, BasePrompt.Observer observer) {
                super(str, null, observer);
            }

            public PromptResponse confirm(AllowOrDeny allowOrDeny) {
                ensureResult().putBoolean("allow", allowOrDeny != AllowOrDeny.DENY);
                return super.confirm();
            }
        }

        public static class RepostConfirmPrompt extends BasePrompt {
            /* JADX WARN: Multi-variable type inference failed */
            protected RepostConfirmPrompt(String str, BasePrompt.Observer observer) {
                super(str, null, observer);
            }

            public PromptResponse confirm(AllowOrDeny allowOrDeny) {
                ensureResult().putBoolean("allow", allowOrDeny != AllowOrDeny.DENY);
                return super.confirm();
            }
        }

        public static class AlertPrompt extends BasePrompt {
            public final String message;

            protected AlertPrompt(String str, String str2, String str3, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.message = str3;
            }
        }

        public static final class IdentityCredential {

            public static class ProviderSelectorPrompt extends BasePrompt {
                public final Provider[] providers;

                /* JADX WARN: Multi-variable type inference failed */
                protected ProviderSelectorPrompt(String str, Provider[] providerArr, BasePrompt.Observer observer) {
                    super(str, null, observer);
                    this.providers = providerArr;
                }

                public PromptResponse confirm(int i) {
                    ensureResult().putInt("providerIndex", i);
                    return super.confirm();
                }

                public static class Provider {
                    public final String domain;
                    public final String icon;
                    public final int id;
                    public final String name;

                    public Provider(int i, String str, String str2, String str3) {
                        this.id = i;
                        this.icon = str2;
                        this.name = str;
                        this.domain = str3;
                    }

                    static Provider fromBundle(GeckoBundle geckoBundle) {
                        return new Provider(geckoBundle.getInt("providerIndex"), geckoBundle.getString("name"), geckoBundle.getString("icon"), geckoBundle.getString("domain"));
                    }
                }
            }

            public static class AccountSelectorPrompt extends BasePrompt {
                public final Account[] accounts;
                public final Provider provider;

                /* JADX WARN: Multi-variable type inference failed */
                public AccountSelectorPrompt(String str, Account[] accountArr, Provider provider, BasePrompt.Observer observer) {
                    super(str, null, observer);
                    this.accounts = accountArr;
                    this.provider = provider;
                }

                public PromptResponse confirm(int i) {
                    ensureResult().putInt("accountIndex", i);
                    return super.confirm();
                }

                public static class ProviderAccounts {
                    public final Account[] accounts;
                    public final int id;
                    public final Provider provider;

                    public ProviderAccounts(int i, Provider provider, Account[] accountArr) {
                        this.id = i;
                        this.provider = provider;
                        this.accounts = accountArr;
                    }

                    static ProviderAccounts fromBundle(GeckoBundle geckoBundle) {
                        int i = geckoBundle.getInt("accountIndex");
                        Provider providerFromBundle = Provider.fromBundle(geckoBundle.getBundle("provider"));
                        GeckoBundle[] bundleArray = geckoBundle.getBundleArray("accounts");
                        if (bundleArray == null) {
                            return new ProviderAccounts(i, providerFromBundle, new Account[0]);
                        }
                        Account[] accountArr = new Account[bundleArray.length];
                        for (int i2 = 0; i2 < bundleArray.length; i2++) {
                            accountArr[i2] = Account.fromBundle(bundleArray[i2]);
                        }
                        return new ProviderAccounts(i, providerFromBundle, accountArr);
                    }
                }

                public static class Account {
                    public final String email;
                    public final String icon;
                    public final int id;
                    public final String name;

                    public Account(int i, String str, String str2, String str3) {
                        this.email = str;
                        this.name = str2;
                        this.icon = str3;
                        this.id = i;
                    }

                    static Account fromBundle(GeckoBundle geckoBundle) {
                        int i = geckoBundle.getInt("id");
                        String string = geckoBundle.getString("icon");
                        return new Account(i, geckoBundle.getString("email"), geckoBundle.getString("name"), string);
                    }
                }

                public static class Provider {
                    public final String domain;
                    public final String icon;
                    public final String name;

                    public Provider(String str, String str2, String str3) {
                        this.name = str;
                        this.domain = str2;
                        this.icon = str3;
                    }

                    static Provider fromBundle(GeckoBundle geckoBundle) {
                        return new Provider(geckoBundle.getString("name"), geckoBundle.getString("domain"), geckoBundle.getString("icon"));
                    }
                }
            }

            public static class PrivacyPolicyPrompt extends BasePrompt {
                public final String host;
                public final String icon;
                public final String privacyPolicyUrl;
                public final String providerDomain;
                public final String termsOfServiceUrl;

                /* JADX WARN: Multi-variable type inference failed */
                protected PrivacyPolicyPrompt(String str, String str2, String str3, String str4, String str5, String str6, BasePrompt.Observer observer) {
                    super(str, null, observer);
                    this.privacyPolicyUrl = str2;
                    this.termsOfServiceUrl = str3;
                    this.providerDomain = str4;
                    this.host = str5;
                    this.icon = str6;
                }

                public PromptResponse confirm(boolean z) {
                    ensureResult().putBoolean("accept", z);
                    return super.confirm();
                }
            }
        }

        public static class ButtonPrompt extends BasePrompt {
            public final String message;

            @Retention(RetentionPolicy.SOURCE)
            public @interface ButtonType {
            }

            public static class Type {
                public static final int NEGATIVE = 2;
                public static final int POSITIVE = 0;

                protected Type() {
                }
            }

            protected ButtonPrompt(String str, String str2, String str3, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.message = str3;
            }

            public PromptResponse confirm(int i) {
                ensureResult().putInt("button", i);
                return super.confirm();
            }
        }

        public static class TextPrompt extends BasePrompt {
            public final String defaultValue;
            public final String message;

            protected TextPrompt(String str, String str2, String str3, String str4, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.message = str3;
                this.defaultValue = str4;
            }

            public PromptResponse confirm(String str) {
                ensureResult().putString("text", str);
                return super.confirm();
            }
        }

        public static class AuthPrompt extends BasePrompt {
            public final AuthOptions authOptions;
            public final String message;

            public static class AuthOptions {
                public final int flags;
                public final int level;
                public final String password;
                public final String uri;
                public final String username;

                @Retention(RetentionPolicy.SOURCE)
                public @interface AuthFlag {
                }

                @Retention(RetentionPolicy.SOURCE)
                public @interface AuthLevel {
                }

                public static class Flags {
                    public static final int CROSS_ORIGIN_SUB_RESOURCE = 32;
                    public static final int HOST = 1;
                    public static final int ONLY_PASSWORD = 8;
                    public static final int PREVIOUS_FAILED = 16;
                    public static final int PROXY = 2;

                    protected Flags() {
                    }
                }

                public static class Level {
                    public static final int NONE = 0;
                    public static final int PW_ENCRYPTED = 1;
                    public static final int SECURE = 2;

                    protected Level() {
                    }
                }

                AuthOptions(GeckoBundle geckoBundle) {
                    this.flags = geckoBundle.getInt("flags");
                    this.uri = geckoBundle.getString("uri");
                    this.level = geckoBundle.getInt(FirebaseAnalytics.Param.LEVEL);
                    this.username = geckoBundle.getString(HintConstants.AUTOFILL_HINT_USERNAME);
                    this.password = geckoBundle.getString(HintConstants.AUTOFILL_HINT_PASSWORD);
                }

                protected AuthOptions() {
                    this.flags = 0;
                    this.uri = "";
                    this.level = 0;
                    this.username = "";
                    this.password = "";
                }
            }

            protected AuthPrompt(String str, String str2, String str3, AuthOptions authOptions, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.message = str3;
                this.authOptions = authOptions;
            }

            public PromptResponse confirm(String str) {
                ensureResult().putString(HintConstants.AUTOFILL_HINT_PASSWORD, str);
                return super.confirm();
            }

            public PromptResponse confirm(String str, String str2) {
                ensureResult().putString(HintConstants.AUTOFILL_HINT_USERNAME, str);
                ensureResult().putString(HintConstants.AUTOFILL_HINT_PASSWORD, str2);
                return super.confirm();
            }
        }

        public static class ChoicePrompt extends BasePrompt {
            public final Choice[] choices;
            public final String message;
            public final int type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface ChoiceType {
            }

            public static class Choice {
                public final boolean disabled;
                public final String icon;
                public final String id;
                public final Choice[] items;
                public final String label;
                public final boolean selected;
                public final boolean separator;

                Choice(GeckoBundle geckoBundle) {
                    this.disabled = geckoBundle.getBoolean("disabled");
                    this.icon = geckoBundle.getString("icon");
                    this.id = geckoBundle.getString("id");
                    this.label = geckoBundle.getString(Constants.ScionAnalytics.PARAM_LABEL);
                    this.selected = geckoBundle.getBoolean("selected");
                    this.separator = geckoBundle.getBoolean("separator");
                    GeckoBundle[] bundleArray = geckoBundle.getBundleArray(FirebaseAnalytics.Param.ITEMS);
                    if (bundleArray == null) {
                        this.items = null;
                        return;
                    }
                    this.items = new Choice[bundleArray.length];
                    for (int i = 0; i < bundleArray.length; i++) {
                        this.items[i] = new Choice(bundleArray[i]);
                    }
                }

                protected Choice() {
                    this.disabled = false;
                    this.icon = "";
                    this.id = "";
                    this.label = "";
                    this.selected = false;
                    this.separator = false;
                    this.items = null;
                }
            }

            public static class Type {
                public static final int MENU = 1;
                public static final int MULTIPLE = 3;
                public static final int SINGLE = 2;

                protected Type() {
                }
            }

            protected ChoicePrompt(String str, String str2, String str3, int i, Choice[] choiceArr, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.message = str3;
                this.type = i;
                this.choices = choiceArr;
            }

            public PromptResponse confirm(String str) {
                return confirm(new String[]{str});
            }

            public PromptResponse confirm(String[] strArr) {
                int i = this.type;
                if ((1 == i || 2 == i) && (strArr == null || strArr.length != 1)) {
                    throw new IllegalArgumentException();
                }
                ensureResult().putStringArray("choices", strArr);
                return super.confirm();
            }

            public PromptResponse confirm(Choice choice) {
                return confirm(choice == null ? null : choice.id);
            }

            public PromptResponse confirm(Choice[] choiceArr) {
                int i = this.type;
                if ((1 == i || 2 == i) && (choiceArr == null || choiceArr.length != 1)) {
                    throw new IllegalArgumentException();
                }
                if (choiceArr == null) {
                    return confirm((String[]) null);
                }
                int length = choiceArr.length;
                String[] strArr = new String[length];
                for (int i2 = 0; i2 < length; i2++) {
                    Choice choice = choiceArr[i2];
                    strArr[i2] = choice == null ? null : choice.id;
                }
                return confirm(strArr);
            }
        }

        public static class ColorPrompt extends BasePrompt {
            public final String defaultValue;
            public final String[] predefinedValues;

            protected ColorPrompt(String str, String str2, String str3, String[] strArr, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.defaultValue = str3;
                this.predefinedValues = strArr;
            }

            public PromptResponse confirm(String str) {
                ensureResult().putString("color", str);
                return super.confirm();
            }
        }

        public static class DateTimePrompt extends BasePrompt {
            public final String defaultValue;
            public final String maxValue;
            public final String minValue;
            public final String stepValue;
            public final int type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface DatetimeType {
            }

            public static class Type {
                public static final int DATE = 1;
                public static final int DATETIME_LOCAL = 5;
                public static final int MONTH = 2;
                public static final int TIME = 4;
                public static final int WEEK = 3;

                protected Type() {
                }
            }

            /* JADX WARN: Multi-variable type inference failed */
            private DateTimePrompt() {
                super("", null, 0 == true ? 1 : 0);
                this.type = 1;
                this.defaultValue = null;
                this.minValue = null;
                this.maxValue = null;
                this.stepValue = null;
            }

            DateTimePrompt(String str, String str2, int i, String str3, String str4, String str5, String str6, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.type = i;
                this.defaultValue = str3;
                this.minValue = str4;
                this.maxValue = str5;
                this.stepValue = str6;
            }

            public PromptResponse confirm(String str) {
                ensureResult().putString("datetime", str);
                return super.confirm();
            }
        }

        public static class FilePrompt extends BasePrompt {
            public final int capture;
            public final String[] mimeTypes;
            public final int type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface CaptureType {
            }

            @Retention(RetentionPolicy.SOURCE)
            public @interface FileType {
            }

            public static class Type {
                public static final int MULTIPLE = 2;
                public static final int SINGLE = 1;

                protected Type() {
                }
            }

            public static class Capture {
                public static final int ANY = 1;
                public static final int ENVIRONMENT = 3;
                public static final int NONE = 0;
                public static final int USER = 2;

                protected Capture() {
                }
            }

            protected FilePrompt(String str, String str2, int i, int i2, String[] strArr, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.type = i;
                this.capture = i2;
                this.mimeTypes = strArr;
            }

            public PromptResponse confirm(Context context, Uri uri) {
                return confirm(context, new Uri[]{uri});
            }

            public PromptResponse confirm(Context context, Uri[] uriArr) {
                if (1 == this.type && (uriArr == null || uriArr.length != 1)) {
                    throw new IllegalArgumentException();
                }
                int length = uriArr != null ? uriArr.length : 0;
                String[] strArr = new String[length];
                for (int i = 0; i < length; i++) {
                    strArr[i] = getFile(context, uriArr[i]);
                }
                ensureResult().putStringArray("files", strArr);
                return super.confirm();
            }

            private static String getFile(Context context, Uri uri) {
                if (uri == null) {
                    return null;
                }
                if ("file".equals(uri.getScheme())) {
                    return uri.getPath();
                }
                Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{"_data"}, null, null, null);
                if (cursorQuery == null) {
                    return null;
                }
                try {
                    int columnIndex = cursorQuery.getColumnIndex("_data");
                    if (columnIndex < 0 || !cursorQuery.moveToFirst()) {
                        return null;
                    }
                    do {
                        try {
                            String string = cursorQuery.getString(columnIndex);
                            if (string != null && !string.isEmpty()) {
                                return string;
                            }
                        } catch (Exception unused) {
                        }
                    } while (cursorQuery.moveToNext());
                    return null;
                } finally {
                    cursorQuery.close();
                }
            }
        }

        public static class PopupPrompt extends BasePrompt {
            public final String targetUri;

            /* JADX WARN: Multi-variable type inference failed */
            protected PopupPrompt(String str, String str2, BasePrompt.Observer observer) {
                super(str, null, observer);
                this.targetUri = str2;
            }

            public PromptResponse confirm(AllowOrDeny allowOrDeny) {
                ensureResult().putBoolean("response", AllowOrDeny.ALLOW == allowOrDeny);
                return super.confirm();
            }
        }

        public static class SharePrompt extends BasePrompt {
            public final String text;
            public final String uri;

            @Retention(RetentionPolicy.SOURCE)
            public @interface ShareResult {
            }

            public static class Result {
                public static final int ABORT = 2;
                public static final int FAILURE = 1;
                public static final int SUCCESS = 0;

                protected Result() {
                }
            }

            protected SharePrompt(String str, String str2, String str3, String str4, BasePrompt.Observer observer) {
                super(str, str2, observer);
                this.text = str3;
                this.uri = str4;
            }

            public PromptResponse confirm(int i) {
                ensureResult().putInt("response", i);
                return super.confirm();
            }

            @Override // org.mozilla.geckoview.GeckoSession.PromptDelegate.BasePrompt
            public PromptResponse dismiss() {
                ensureResult().putInt("response", 2);
                return super.dismiss();
            }
        }

        public static class AutocompleteRequest<T extends Autocomplete.Option<?>> extends BasePrompt {
            public final T[] options;

            /* JADX WARN: Multi-variable type inference failed */
            protected AutocompleteRequest(String str, T[] tArr, BasePrompt.Observer observer) {
                super(str, null, observer);
                this.options = tArr;
            }

            public PromptResponse confirm(Autocomplete.Option<?> option) {
                ensureResult().putBundle("selection", option.toBundle());
                return super.confirm();
            }

            @Override // org.mozilla.geckoview.GeckoSession.PromptDelegate.BasePrompt
            public PromptResponse dismiss() {
                return super.dismiss();
            }
        }
    }

    public class ScrollPositionUpdate {
        public static final int SOURCE_OTHER = 1;
        public static final int SOURCE_USER_INTERACTION = 0;
        public float scrollX;
        public float scrollY;
        public int source;
        public float zoom;

        public ScrollPositionUpdate() {
        }
    }

    public PanZoomController getPanZoomController() {
        ThreadUtils.assertOnUiThread();
        return this.mPanZoomController;
    }

    public OverscrollEdgeEffect getOverscrollEdgeEffect() {
        ThreadUtils.assertOnUiThread();
        if (this.mOverscroll == null) {
            this.mOverscroll = new OverscrollEdgeEffect();
        }
        return this.mOverscroll;
    }

    public CompositorController getCompositorController() {
        ThreadUtils.assertOnUiThread();
        if (this.mController == null) {
            CompositorController compositorController = new CompositorController(this);
            this.mController = compositorController;
            if (this.mCompositorReady) {
                compositorController.onCompositorReady();
            }
        }
        return this.mController;
    }

    public void getClientToSurfaceMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        float f = this.mViewportZoom;
        matrix.setScale(f, f);
        int i = this.mClientTop;
        int i2 = this.mTop;
        if (i != i2) {
            matrix.postTranslate(0.0f, i - i2);
        }
    }

    public void getClientToScreenMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        getClientToSurfaceMatrix(matrix);
        matrix.postTranslate(this.mLeft, this.mTop);
    }

    public void getPageToScreenMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        getPageToSurfaceMatrix(matrix);
        matrix.postTranslate(this.mLeft, this.mTop);
    }

    public void getPageToSurfaceMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        getClientToSurfaceMatrix(matrix);
        matrix.postTranslate(-this.mViewportLeft, -this.mViewportTop);
    }

    void getClientToScreenOffsetMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        matrix.postTranslate(this.mLeft, this.mTop);
    }

    void getScreenToWindowManagerOffsetMatrix(Matrix matrix) {
        ThreadUtils.assertOnUiThread();
        if (Build.VERSION.SDK_INT >= 30) {
            Rect bounds = ((WindowManager) GeckoAppShell.getApplicationContext().getSystemService("window")).getCurrentWindowMetrics().getBounds();
            matrix.postTranslate(-bounds.left, -bounds.top);
        }
    }

    public void getClientBounds(RectF rectF) {
        ThreadUtils.assertOnUiThread();
        float f = this.mWidth;
        float f2 = this.mViewportZoom;
        rectF.set(0.0f, 0.0f, f / f2, this.mClientHeight / f2);
    }

    public void getSurfaceBounds(Rect rect) {
        ThreadUtils.assertOnUiThread();
        rect.set(0, this.mClientTop - this.mTop, this.mWidth, this.mHeight);
    }

    public interface PermissionDelegate {
        public static final int PERMISSION_AUTOPLAY_AUDIBLE = 5;
        public static final int PERMISSION_AUTOPLAY_INAUDIBLE = 4;
        public static final int PERMISSION_DESKTOP_NOTIFICATION = 1;
        public static final int PERMISSION_GEOLOCATION = 0;
        public static final int PERMISSION_MEDIA_KEY_SYSTEM_ACCESS = 6;
        public static final int PERMISSION_PERSISTENT_STORAGE = 2;
        public static final int PERMISSION_STORAGE_ACCESS = 8;
        public static final int PERMISSION_TRACKING = 7;
        public static final int PERMISSION_XR = 3;

        public interface Callback {
            default void grant() {
            }

            default void reject() {
            }
        }

        public interface MediaCallback {
            default void grant(String str, String str2) {
            }

            default void grant(MediaSource mediaSource, MediaSource mediaSource2) {
            }

            default void reject() {
            }
        }

        public static class ContentPermission {
            public static final int VALUE_ALLOW = 1;
            public static final int VALUE_DENY = 2;
            public static final int VALUE_PROMPT = 3;
            public final String contextId;
            private final String mPrincipal;
            public final int permission;
            public final boolean privateMode;
            public final String thirdPartyOrigin;
            public final String uri;
            public final int value;

            @Retention(RetentionPolicy.SOURCE)
            public @interface Value {
            }

            protected ContentPermission() {
                this.uri = "";
                this.thirdPartyOrigin = null;
                this.privateMode = false;
                this.permission = 0;
                this.value = 1;
                this.mPrincipal = "";
                this.contextId = null;
            }

            private ContentPermission(GeckoBundle geckoBundle) {
                this.uri = geckoBundle.getString("uri");
                this.mPrincipal = geckoBundle.getString("principal");
                this.privateMode = geckoBundle.getBoolean("privateMode");
                String string = geckoBundle.getString("perm");
                this.permission = convertType(string);
                if (string.startsWith("3rdPartyStorage^")) {
                    this.thirdPartyOrigin = string.substring(16);
                } else if (string.startsWith("3rdPartyFrameStorage^")) {
                    this.thirdPartyOrigin = string.substring(21);
                } else {
                    this.thirdPartyOrigin = geckoBundle.getString("thirdPartyOrigin");
                }
                this.value = geckoBundle.getInt("value");
                this.contextId = StorageController.retrieveUnsafeSessionContextId(geckoBundle.getString("contextId"));
            }

            public static ContentPermission fromJson(JSONObject jSONObject) {
                try {
                    return new ContentPermission(GeckoBundle.fromJSONObject(jSONObject));
                } catch (JSONException e) {
                    Log.w(GeckoSession.LOGTAG, "Failed to create ContentPermission; invalid JSONObject.", e);
                    return null;
                }
            }

            public JSONObject toJson() throws JSONException {
                return toGeckoBundle().toJSONObject();
            }

            private static int convertType(String str) {
                if ("geolocation".equals(str)) {
                    return 0;
                }
                if ("desktop-notification".equals(str)) {
                    return 1;
                }
                if ("persistent-storage".equals(str)) {
                    return 2;
                }
                if ("xr".equals(str)) {
                    return 3;
                }
                if ("autoplay-media-inaudible".equals(str)) {
                    return 4;
                }
                if ("autoplay-media-audible".equals(str)) {
                    return 5;
                }
                if ("media-key-system-access".equals(str)) {
                    return 6;
                }
                if ("trackingprotection".equals(str) || "trackingprotection-pb".equals(str)) {
                    return 7;
                }
                return ("storage-access".equals(str) || str.startsWith("3rdPartyStorage^") || str.startsWith("3rdPartyFrameStorage^")) ? 8 : -1;
            }

            static String convertType(int i, boolean z) {
                switch (i) {
                    case 0:
                        return "geolocation";
                    case 1:
                        return "desktop-notification";
                    case 2:
                        return "persistent-storage";
                    case 3:
                        return "xr";
                    case 4:
                        return "autoplay-media-inaudible";
                    case 5:
                        return "autoplay-media-audible";
                    case 6:
                        return "media-key-system-access";
                    case 7:
                        return z ? "trackingprotection-pb" : "trackingprotection";
                    case 8:
                        return "storage-access";
                    default:
                        return "";
                }
            }

            /* JADX INFO: Access modifiers changed from: package-private */
            public static ArrayList<ContentPermission> fromBundleArray(GeckoBundle[] geckoBundleArr) {
                int i;
                ArrayList<ContentPermission> arrayList = new ArrayList<>();
                if (geckoBundleArr != null) {
                    for (GeckoBundle geckoBundle : geckoBundleArr) {
                        ContentPermission contentPermission = new ContentPermission(geckoBundle);
                        if (contentPermission.permission != -1 && (i = contentPermission.value) >= 1 && i <= 3) {
                            arrayList.add(contentPermission);
                        }
                    }
                }
                return arrayList;
            }

            GeckoBundle toGeckoBundle() {
                GeckoBundle geckoBundle = new GeckoBundle(7);
                geckoBundle.putString("uri", this.uri);
                geckoBundle.putString("thirdPartyOrigin", this.thirdPartyOrigin);
                geckoBundle.putString("principal", this.mPrincipal);
                geckoBundle.putBoolean("privateMode", this.privateMode);
                geckoBundle.putString("perm", convertType(this.permission, this.privateMode));
                geckoBundle.putInt("value", this.value);
                geckoBundle.putString("contextId", this.contextId);
                return geckoBundle;
            }
        }

        default void onAndroidPermissionsRequest(GeckoSession geckoSession, String[] strArr, Callback callback) {
            callback.reject();
        }

        default GeckoResult<Integer> onContentPermissionRequest(GeckoSession geckoSession, ContentPermission contentPermission) {
            return GeckoResult.fromValue(3);
        }

        public static class MediaSource {
            public static final int SOURCE_AUDIOCAPTURE = 3;
            public static final int SOURCE_CAMERA = 0;
            public static final int SOURCE_MICROPHONE = 2;
            public static final int SOURCE_OTHER = 4;
            public static final int SOURCE_SCREEN = 1;
            public static final int TYPE_AUDIO = 1;
            public static final int TYPE_VIDEO = 0;
            public final String id;
            public final String name;
            public final int source;
            public final int type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface Source {
            }

            @Retention(RetentionPolicy.SOURCE)
            public @interface Type {
            }

            private static int getSourceFromString(String str) {
                if ("camera".equals(str)) {
                    return 0;
                }
                if ("screen".equals(str) || "window".equals(str) || "browser".equals(str)) {
                    return 1;
                }
                if ("microphone".equals(str)) {
                    return 2;
                }
                if ("audioCapture".equals(str)) {
                    return 3;
                }
                if ("other".equals(str) || "application".equals(str)) {
                    return 4;
                }
                throw new IllegalArgumentException("String: " + str + " is not a valid media source string");
            }

            private static int getTypeFromString(String str) {
                if ("videoinput".equals(str)) {
                    return 0;
                }
                if ("audioinput".equals(str)) {
                    return 1;
                }
                throw new IllegalArgumentException("String: " + str + " is not a valid media type string");
            }

            MediaSource(GeckoBundle geckoBundle) {
                this.id = geckoBundle.getString("id");
                this.name = geckoBundle.getString("name");
                this.source = getSourceFromString(geckoBundle.getString("mediaSource"));
                this.type = getTypeFromString(geckoBundle.getString("type"));
            }

            protected MediaSource() {
                this.id = null;
                this.name = null;
                this.source = 0;
                this.type = 0;
            }
        }

        default void onMediaPermissionRequest(GeckoSession geckoSession, String str, MediaSource[] mediaSourceArr, MediaSource[] mediaSourceArr2, MediaCallback mediaCallback) {
            mediaCallback.reject();
        }
    }

    void onSurfaceChanged(GeckoDisplay.SurfaceInfo surfaceInfo) {
        ThreadUtils.assertOnUiThread();
        this.mWidth = surfaceInfo.mWidth;
        this.mHeight = surfaceInfo.mHeight;
        this.mNewSurfaceProvider = surfaceInfo.mNewSurfaceProvider;
        if (this.mCompositorReady) {
            this.mCompositor.syncResumeResizeCompositor(surfaceInfo.mLeft, surfaceInfo.mTop, surfaceInfo.mWidth, surfaceInfo.mHeight, surfaceInfo.mSurface, surfaceInfo.mSurfaceControl);
            onWindowBoundsChanged();
        } else {
            this.mSurfaceInfo = surfaceInfo;
            onWindowBoundsChanged();
        }
    }

    void onSurfaceDestroyed() {
        ThreadUtils.assertOnUiThread();
        this.mNewSurfaceProvider = null;
        if (this.mCompositorReady) {
            this.mCompositor.syncPauseCompositor();
        } else {
            this.mSurfaceInfo = null;
        }
    }

    void onScreenOriginChanged(int i, int i2) {
        ThreadUtils.assertOnUiThread();
        if (this.mLeft == i && this.mTop == i2) {
            return;
        }
        this.mLeft = i;
        this.mTop = i2;
        onWindowBoundsChanged();
    }

    void setDynamicToolbarMaxHeight(int i) {
        if (this.mDynamicToolbarMaxHeight == i) {
            return;
        }
        int i2 = this.mHeight;
        if (i2 != 0 && i != 0 && i2 < i) {
            Log.w(LOGTAG, new AssertionError("The maximum height of the dynamic toolbar (" + i + ") should be smaller than GeckoView height (" + this.mHeight + ")"));
        }
        this.mDynamicToolbarMaxHeight = i;
        if (this.mAttachedCompositor) {
            this.mCompositor.setDynamicToolbarMaxHeight(i);
        }
    }

    void setFixedBottomOffset(int i) {
        if (this.mFixedBottomOffset == i) {
            return;
        }
        this.mFixedBottomOffset = i;
        if (this.mCompositorReady) {
            this.mCompositor.setFixedBottomOffset(i);
        }
    }

    void onCompositorAttached() {
        this.mAttachedCompositor = true;
        this.mCompositor.attachNPZC(this.mPanZoomController.mNative);
        GeckoDisplay.SurfaceInfo surfaceInfo = this.mSurfaceInfo;
        if (surfaceInfo != null) {
            onSurfaceChanged(surfaceInfo);
        }
        this.mCompositor.sendToolbarAnimatorMessage(3);
        this.mCompositor.setDynamicToolbarMaxHeight(this.mDynamicToolbarMaxHeight);
    }

    void onCompositorDetached() {
        CompositorController compositorController = this.mController;
        if (compositorController != null) {
            compositorController.onCompositorDetached();
        }
        this.mAttachedCompositor = false;
        this.mCompositorReady = false;
    }

    void handleCompositorMessage(int i) {
        if (i == 0) {
            CompositorController compositorController = this.mController;
            if (compositorController != null) {
                compositorController.onFirstPaint();
            }
            ContentDelegate delegate = this.mContentHandler.getDelegate();
            if (delegate != null) {
                delegate.onFirstComposite(this);
                return;
            }
            return;
        }
        if (i == 1) {
            CompositorController compositorController2 = this.mController;
            if (compositorController2 != null) {
                compositorController2.notifyDrawCallbacks();
                return;
            }
            return;
        }
        if (i == 2) {
            if (isCompositorReady()) {
                return;
            }
            ThreadUtils.postToUiThread(new Runnable() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.onCompositorReady();
                }
            });
        } else {
            Log.w(LOGTAG, "Unexpected message: " + i);
        }
    }

    boolean isCompositorReady() {
        return this.mCompositorReady;
    }

    void onCompositorReady() {
        if (this.mAttachedCompositor) {
            this.mCompositorReady = true;
            CompositorController compositorController = this.mController;
            if (compositorController != null) {
                compositorController.onCompositorReady();
            }
            GeckoDisplay.SurfaceInfo surfaceInfo = this.mSurfaceInfo;
            if (surfaceInfo != null) {
                onSurfaceChanged(surfaceInfo);
                this.mSurfaceInfo = null;
            }
            int i = this.mFixedBottomOffset;
            if (i != 0) {
                this.mCompositor.setFixedBottomOffset(i);
            }
        }
    }

    void updateOverscrollVelocity(float f, float f2) {
        OverscrollEdgeEffect overscrollEdgeEffect = this.mOverscroll;
        if (overscrollEdgeEffect == null) {
            return;
        }
        overscrollEdgeEffect.setVelocity(f * 1000.0f, 0);
        this.mOverscroll.setVelocity(f2 * 1000.0f, 1);
    }

    void updateOverscrollOffset(float f, float f2) {
        OverscrollEdgeEffect overscrollEdgeEffect = this.mOverscroll;
        if (overscrollEdgeEffect == null) {
            return;
        }
        overscrollEdgeEffect.setDistance(f, 0);
        this.mOverscroll.setDistance(f2, 1);
    }

    void onMetricsChanged(float f, float f2, float f3) {
        this.mViewportLeft = f;
        this.mViewportTop = f2;
        this.mViewportZoom = f3;
        ScrollPositionUpdate scrollPositionUpdate = new ScrollPositionUpdate();
        scrollPositionUpdate.scrollX = f / f3;
        scrollPositionUpdate.scrollY = f2 / f3;
        scrollPositionUpdate.zoom = f3;
        scrollPositionUpdate.source = 0;
        CompositorScrollDelegate compositorScrollDelegate = this.mCompositorScrollDelegate;
        if (compositorScrollDelegate != null) {
            compositorScrollDelegate.onScrollChanged(this, scrollPositionUpdate);
        }
    }

    void onWindowBoundsChanged() {
        int i;
        int i2 = this.mHeight;
        if (i2 != 0 && (i = this.mDynamicToolbarMaxHeight) != 0 && i2 < i) {
            Log.w(LOGTAG, new AssertionError("The maximum height of the dynamic toolbar (" + this.mDynamicToolbarMaxHeight + ") should be smaller than GeckoView height (" + this.mHeight + ")"));
        }
        this.mClientTop = this.mTop;
        int iMax = Math.max(this.mHeight, 0);
        this.mClientHeight = iMax;
        if (this.mAttachedCompositor) {
            this.mCompositor.onBoundsChanged(this.mLeft, this.mClientTop, this.mWidth, iMax);
        }
        OverscrollEdgeEffect overscrollEdgeEffect = this.mOverscroll;
        if (overscrollEdgeEffect != null) {
            overscrollEdgeEffect.setSize(this.mWidth, this.mClientHeight);
        }
    }

    void onSafeAreaInsetsChanged(int i, int i2, int i3, int i4) {
        ThreadUtils.assertOnUiThread();
        if (this.mAttachedCompositor) {
            this.mCompositor.onSafeAreaInsetsChanged(i, i2, i3, i4);
        }
    }

    void onKeyboardHeight(int i) {
        ThreadUtils.assertOnUiThread();
        if (this.mKeyboardHeight == i) {
            return;
        }
        this.mKeyboardHeight = i;
        if (this.mAttachedCompositor) {
            this.mCompositor.onKeyboardHeightChanged(i);
        }
    }

    void setPointerIcon(int i, Bitmap bitmap, float f, float f2) {
        PointerIcon pointerIconCreate;
        ThreadUtils.assertOnUiThread();
        if (bitmap != null) {
            try {
                pointerIconCreate = PointerIcon.create(bitmap, f, f2);
            } catch (IllegalArgumentException unused) {
                return;
            }
        } else {
            pointerIconCreate = PointerIcon.getSystemIcon(GeckoAppShell.getApplicationContext(), i);
        }
        ContentDelegate contentDelegate = getContentDelegate();
        if (contentDelegate != null) {
            contentDelegate.onPointerIconChange(this, pointerIconCreate);
        }
    }

    void startDragAndDrop(Bitmap bitmap) {
        ThreadUtils.assertOnUiThread();
        View view = getTextInput().getView();
        if (view == null) {
            return;
        }
        GeckoDragAndDrop.startDragAndDrop(view, bitmap);
    }

    void updateDragImage(Bitmap bitmap) {
        ThreadUtils.assertOnUiThread();
        View view = getTextInput().getView();
        if (view == null) {
            return;
        }
        GeckoDragAndDrop.updateDragImage(view, bitmap);
    }

    public interface MediaDelegate {
        default void onRecordingStatusChanged(GeckoSession geckoSession, RecordingDevice[] recordingDeviceArr) {
        }

        public static class RecordingDevice {
            public final long status;
            public final long type;

            @Retention(RetentionPolicy.SOURCE)
            public @interface DeviceType {
            }

            @Retention(RetentionPolicy.SOURCE)
            public @interface RecordingStatus {
            }

            public static class Status {
                public static final long INACTIVE = 1;
                public static final long RECORDING = 0;

                protected Status() {
                }
            }

            public static class Type {
                public static final long CAMERA = 0;
                public static final long MICROPHONE = 1;

                protected Type() {
                }
            }

            private static long getTypeFromString(String str) {
                if ("microphone".equals(str)) {
                    return 1L;
                }
                if ("camera".equals(str)) {
                    return 0L;
                }
                throw new IllegalArgumentException("String: " + str + " is not a valid recording device string");
            }

            private static long getStatusFromString(String str) {
                return "recording".equals(str) ? 0L : 1L;
            }

            RecordingDevice(GeckoBundle geckoBundle) {
                this.status = getStatusFromString(geckoBundle.getString(NotificationCompat.CATEGORY_STATUS));
                this.type = getTypeFromString(geckoBundle.getString("type"));
            }

            protected RecordingDevice() {
                this.status = 1L;
                this.type = 0L;
            }
        }
    }

    public interface HistoryDelegate {
        public static final int VISIT_REDIRECT_PERMANENT = 4;
        public static final int VISIT_REDIRECT_SOURCE = 8;
        public static final int VISIT_REDIRECT_SOURCE_PERMANENT = 16;
        public static final int VISIT_REDIRECT_TEMPORARY = 2;
        public static final int VISIT_TOP_LEVEL = 1;
        public static final int VISIT_UNRECOVERABLE_ERROR = 32;

        default GeckoResult<boolean[]> getVisited(GeckoSession geckoSession, String[] strArr) {
            return null;
        }

        default void onHistoryStateChange(GeckoSession geckoSession, HistoryList historyList) {
        }

        default GeckoResult<Boolean> onVisited(GeckoSession geckoSession, String str, String str2, int i) {
            return null;
        }

        public interface HistoryItem {
            default String getUri() {
                throw new UnsupportedOperationException("HistoryItem.getUri() called on invalid object.");
            }

            default String getTitle() {
                throw new UnsupportedOperationException("HistoryItem.getString() called on invalid object.");
            }
        }

        public interface HistoryList extends List<HistoryItem> {
            default int getCurrentIndex() {
                throw new UnsupportedOperationException("HistoryList.getCurrentIndex() called on invalid object.");
            }
        }
    }

    private Autofill.Support getAutofillSupport() {
        return this.mAutofillSupport;
    }

    public void setAutofillDelegate(Autofill.Delegate delegate) {
        getAutofillSupport().setDelegate(delegate);
    }

    public Autofill.Delegate getAutofillDelegate() {
        return getAutofillSupport().getDelegate();
    }

    public Autofill.Session getAutofillSession() {
        return getAutofillSupport().getAutofillSession();
    }

    public GeckoResult<InputStream> saveAsPdf() {
        return saveAsPdfByBrowsingContext(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public GeckoResult<InputStream> saveAsPdfByBrowsingContext(Long l) throws Throwable {
        GeckoResult<InputStream> geckoResult = new GeckoResult<>();
        if (l == null) {
            setFocused(true);
            this.mWindow.printToPdf(geckoResult);
            return geckoResult;
        }
        this.mWindow.printToPdf(geckoResult, l.longValue());
        return geckoResult;
    }

    public void printPageContent() {
        PrintDelegate printDelegate = getPrintDelegate();
        if (printDelegate != null) {
            printDelegate.onPrint(this);
        } else {
            Log.w(LOGTAG, "Print delegate required for printing.");
        }
    }

    public GeckoResult<Boolean> didPrintPageContent() {
        final PrintDelegate printDelegate = getPrintDelegate();
        GeckoResult<Boolean> geckoResult = new GeckoResult<>();
        if (printDelegate == null) {
            geckoResult.completeExceptionally(new GeckoPrintException(-6));
            return geckoResult;
        }
        return saveAsPdfByBrowsingContext(null).then(new GeckoResult.OnValueListener() { // from class: org.mozilla.geckoview.GeckoSession$$ExternalSyntheticLambda9
            @Override // org.mozilla.geckoview.GeckoResult.OnValueListener
            public final GeckoResult onValue(Object obj) {
                return printDelegate.onPrintWithStatus((InputStream) obj);
            }
        });
    }

    private static String rgbaToArgb(String str) {
        if (str.length() != 9 || !str.startsWith("#")) {
            throw new IllegalArgumentException("Invalid color format");
        }
        return "#" + str.substring(7) + str.substring(1, 7);
    }

    private static void fixupManifestColor(JSONObject jSONObject, String str) throws JSONException {
        if (jSONObject.isNull(str)) {
            return;
        }
        jSONObject.put(str, rgbaToArgb(jSONObject.getString(str)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static JSONObject fixupWebAppManifest(JSONObject jSONObject) {
        try {
            fixupManifestColor(jSONObject, "theme_color");
            fixupManifestColor(jSONObject, "background_color");
            return jSONObject;
        } catch (JSONException e) {
            Log.w(LOGTAG, "Failed to fixup web app manifest", e);
            return jSONObject;
        }
    }

    private static boolean maybeCheckDataUriLength(Loader loader) {
        return !loader.mIsDataUri || loader.mUri.length() <= 2097152;
    }

    public PrintDelegate getPrintDelegate() {
        return this.mPrintHandler.getDelegate();
    }

    public void setPrintDelegate(PrintDelegate printDelegate) {
        this.mPrintHandler.setDelegate(printDelegate, this);
    }

    public ExperimentDelegate getExperimentDelegate() {
        return this.mExperimentHandler.getDelegate();
    }

    private ExperimentDelegate getRuntimeExperimentDelegate() {
        GeckoRuntimeSettings settings;
        GeckoRuntime runtime = getRuntime();
        if (runtime != null && (settings = runtime.getSettings()) != null) {
            return settings.getExperimentDelegate();
        }
        Log.w(LOGTAG, "Could not retrieve experiment delegate from runtime.");
        return null;
    }

    public void setExperimentDelegate(ExperimentDelegate experimentDelegate) {
        this.mExperimentHandler.setDelegate(experimentDelegate, this);
    }

    @WrapForJNI
    public static class GeckoPrintException extends Exception {
        public static final int ERROR_NO_ACTIVITY_CONTEXT = -5;
        public static final int ERROR_NO_ACTIVITY_CONTEXT_DELEGATE = -4;
        public static final int ERROR_NO_PRINT_DELEGATE = -6;
        public static final int ERROR_PRINT_SETTINGS_SERVICE_NOT_AVAILABLE = -1;
        public static final int ERROR_UNABLE_TO_CREATE_PRINT_SETTINGS = -2;
        public static final int ERROR_UNABLE_TO_RETRIEVE_CANONICAL_BROWSING_CONTEXT = -3;
        public final int code;

        @Retention(RetentionPolicy.SOURCE)
        public @interface Codes {
        }

        @Override // java.lang.Throwable
        public String toString() {
            return "GeckoPrintException: " + this.code;
        }

        GeckoPrintException(int i) {
            this.code = i;
        }

        protected GeckoPrintException() {
            this.code = -1;
        }
    }
}
