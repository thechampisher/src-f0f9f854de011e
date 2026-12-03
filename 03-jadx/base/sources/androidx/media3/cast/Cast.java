package androidx.media3.cast;

import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.text.TextUtils;
import androidx.media3.common.util.BackgroundExecutor;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import androidx.mediarouter.media.MediaRouteSelector;
import com.google.android.gms.cast.framework.CastContext;
import com.google.android.gms.cast.framework.CastSession;
import com.google.android.gms.cast.framework.SessionManager;
import com.google.android.gms.cast.framework.SessionManagerListener;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.common.base.Preconditions;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes6.dex */
public class Cast {
    private static final String TAG = "Cast";
    private static Cast singletonInstance;
    private CastContext castContext;
    private Throwable castContextLoadFailure;
    private final Context context;
    private boolean isInitOngoing;
    private CastParams pendingCastParams;
    private final List<SessionManagerListener<CastSession>> pendingListeners;
    private final Set<MediaRouteSelectorListener> pendingMediaRouteSelectorListeners;

    interface CastContextInitializer {
        Task<CastContext> init();
    }

    public static Cast getSingletonInstance(Context context) {
        CastUtils.verifyMainThread();
        Preconditions.checkNotNull(context);
        if (singletonInstance == null) {
            singletonInstance = new Cast(context);
        }
        Cast cast = singletonInstance;
        Preconditions.checkState((cast.context == null && cast.needsInitialization()) ? false : true);
        return singletonInstance;
    }

    static Cast getSingletonInstance(CastContext castContext) {
        CastUtils.verifyMainThread();
        Preconditions.checkNotNull(castContext);
        if (singletonInstance == null) {
            singletonInstance = new Cast(null);
        }
        if (singletonInstance.needsInitialization()) {
            singletonInstance.setCastContext(castContext);
        }
        Cast cast = singletonInstance;
        Preconditions.checkState((cast.context == null && cast.needsInitialization()) ? false : true);
        return singletonInstance;
    }

    public void initialize() {
        initialize(CastParams.DEFAULT);
    }

    public void initialize(final CastParams castParams) {
        Preconditions.checkNotNull(castParams, "castParams must not be null.");
        initialize(new CastContextInitializer() { // from class: androidx.media3.cast.Cast$$ExternalSyntheticLambda2
            @Override // androidx.media3.cast.Cast.CastContextInitializer
            public final Task init() {
                return this.f$0.m9401lambda$initialize$0$androidxmedia3castCast(castParams);
            }
        }, castParams);
    }

    /* JADX INFO: renamed from: lambda$initialize$0$androidx-media3-cast-Cast, reason: not valid java name */
    /* synthetic */ Task m9401lambda$initialize$0$androidxmedia3castCast(CastParams castParams) {
        return CastContext.getSharedInstance((Context) Preconditions.checkNotNull(this.context), BackgroundExecutor.get(), new DefaultCastOptionsProvider(), castParams.toCastOptionsModifier(this.context));
    }

    void initialize(CastContextInitializer castContextInitializer, CastParams castParams) {
        CastUtils.verifyMainThread();
        CastContext castContext = this.castContext;
        if (castContext != null) {
            castContext.applyOptionsModifier(castParams.toCastOptionsModifier(this.context));
            return;
        }
        if (this.castContextLoadFailure != null) {
            Log.w(TAG, "Tried to initialize Cast after already failed initialization.");
        } else if (this.isInitOngoing) {
            this.pendingCastParams = castParams;
        } else {
            initialize(castContextInitializer);
        }
    }

    void initialize(CastContextInitializer castContextInitializer) {
        CastUtils.verifyMainThread();
        if (!needsInitialization()) {
            Log.w(TAG, "Tried to initialize an already initialized Cast.");
        } else {
            castContextInitializer.init().addOnCompleteListener(new OnCompleteListener() { // from class: androidx.media3.cast.Cast$$ExternalSyntheticLambda3
                @Override // com.google.android.gms.tasks.OnCompleteListener
                public final void onComplete(Task task) {
                    this.f$0.m9402lambda$initialize$1$androidxmedia3castCast(task);
                }
            });
            this.isInitOngoing = true;
        }
    }

    /* JADX INFO: renamed from: lambda$initialize$1$androidx-media3-cast-Cast, reason: not valid java name */
    /* synthetic */ void m9402lambda$initialize$1$androidxmedia3castCast(Task task) {
        if (task.isSuccessful()) {
            setCastContext((CastContext) task.getResult());
        } else {
            onCastContextLoadFailure(task.getException());
        }
    }

    public boolean needsInitialization() {
        return this.castContext == null && this.castContextLoadFailure == null && !this.isInitOngoing;
    }

    void ensureInitialized(final Context context) {
        ensureInitialized(new CastContextInitializer() { // from class: androidx.media3.cast.Cast$$ExternalSyntheticLambda1
            @Override // androidx.media3.cast.Cast.CastContextInitializer
            public final Task init() {
                return CastContext.getSharedInstance(context, BackgroundExecutor.get());
            }
        });
    }

    void ensureInitialized(CastContextInitializer castContextInitializer) {
        CastUtils.verifyMainThread();
        if (needsInitialization()) {
            try {
                initialize(castContextInitializer);
            } catch (IllegalStateException e) {
                throw new IllegalStateException("Must initialize Cast prior to using it. To achieve this, call androidx.media3.cast.Cast.getSingletoninstance(context).initialize() in Application#onCreate() method.", e);
            }
        }
    }

    public Throwable getCastContextLoadFailure() {
        return this.castContextLoadFailure;
    }

    public void addSessionManagerListener(SessionManagerListener<CastSession> sessionManagerListener) {
        CastUtils.verifyMainThread();
        CastContext castContext = this.castContext;
        if (castContext != null) {
            castContext.getSessionManager().addSessionManagerListener(sessionManagerListener, CastSession.class);
        } else {
            this.pendingListeners.add(sessionManagerListener);
        }
    }

    public void removeSessionManagerListener(SessionManagerListener<CastSession> sessionManagerListener) {
        CastUtils.verifyMainThread();
        CastContext castContext = this.castContext;
        if (castContext != null) {
            castContext.getSessionManager().removeSessionManagerListener(sessionManagerListener, CastSession.class);
        } else {
            this.pendingListeners.remove(sessionManagerListener);
        }
    }

    MediaRouteSelector registerListenerAndGetCurrentSelector(MediaRouteSelectorListener mediaRouteSelectorListener) {
        Preconditions.checkNotNull(mediaRouteSelectorListener);
        CastContext castContext = this.castContext;
        if (castContext != null) {
            MediaRouteSelector mergedSelector = castContext.getMergedSelector();
            return mergedSelector == null ? MediaRouteSelector.EMPTY : mergedSelector;
        }
        if (this.castContextLoadFailure != null) {
            return MediaRouteSelector.EMPTY;
        }
        this.pendingMediaRouteSelectorListeners.add(mediaRouteSelectorListener);
        return null;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public void unregisterListener(MediaRouteSelectorListener mediaRouteSelectorListener) {
        this.pendingMediaRouteSelectorListeners.remove(mediaRouteSelectorListener);
    }

    public CastSession getCurrentCastSession() {
        CastUtils.verifyMainThread();
        CastContext castContext = this.castContext;
        if (castContext != null) {
            return castContext.getSessionManager().getCurrentCastSession();
        }
        return null;
    }

    public void endCurrentSession(boolean z) {
        CastUtils.verifyMainThread();
        CastContext castContext = this.castContext;
        if (castContext != null) {
            castContext.getSessionManager().endCurrentSession(z);
        }
    }

    private void setCastContext(CastContext castContext) {
        CastUtils.verifyMainThread();
        this.isInitOngoing = false;
        this.castContext = castContext;
        CastParams castParams = this.pendingCastParams;
        if (castParams != null) {
            castContext.applyOptionsModifier(castParams.toCastOptionsModifier(this.context));
            this.pendingCastParams = null;
        }
        SessionManager sessionManager = castContext.getSessionManager();
        Iterator<SessionManagerListener<CastSession>> it = this.pendingListeners.iterator();
        while (it.hasNext()) {
            sessionManager.addSessionManagerListener(it.next(), CastSession.class);
        }
        CastSession currentCastSession = sessionManager.getCurrentCastSession();
        String sessionId = currentCastSession != null ? currentCastSession.getSessionId() : null;
        if (currentCastSession != null && currentCastSession.isConnected() && sessionId != null) {
            Iterator<SessionManagerListener<CastSession>> it2 = this.pendingListeners.iterator();
            while (it2.hasNext()) {
                it2.next().onSessionStarted(currentCastSession, sessionId);
            }
        }
        this.pendingListeners.clear();
        MediaRouteSelector mergedSelector = castContext.getMergedSelector();
        if (mergedSelector == null) {
            mergedSelector = MediaRouteSelector.EMPTY;
        }
        notifyPendingMediaRouteSelectorListeners(mergedSelector);
    }

    private void onCastContextLoadFailure(Exception exc) {
        this.isInitOngoing = false;
        this.pendingCastParams = null;
        Throwable unknownError = exc;
        if (exc == null) {
            unknownError = new UnknownError("Cast context load failed with a null exception.");
        }
        this.castContextLoadFailure = unknownError;
        Log.e(TAG, "Failed to load CastContext", unknownError);
        notifyPendingMediaRouteSelectorListeners(MediaRouteSelector.EMPTY);
    }

    private void notifyPendingMediaRouteSelectorListeners(MediaRouteSelector mediaRouteSelector) {
        Iterator<MediaRouteSelectorListener> it = this.pendingMediaRouteSelectorListeners.iterator();
        while (it.hasNext()) {
            it.next().onMediaRouteSelectorChanged(mediaRouteSelector);
        }
        this.pendingMediaRouteSelectorListeners.clear();
    }

    private Cast(Context context) {
        checkRunningOnMainProcess(context);
        this.context = context != null ? context.getApplicationContext() : null;
        this.pendingListeners = new ArrayList();
        this.pendingMediaRouteSelectorListeners = new HashSet();
    }

    static void reset() {
        CastUtils.verifyMainThread();
        singletonInstance = null;
    }

    private void checkRunningOnMainProcess(Context context) {
        if (context != null && Build.VERSION.SDK_INT >= 28) {
            String packageName = context.getPackageName();
            String processName = Application.getProcessName();
            if (!TextUtils.equals(processName, packageName)) {
                throw new IllegalStateException(Util.formatInvariant("The method must be called on the main process (%s), but was called on the process (%s).", packageName, processName));
            }
        }
    }

    static abstract class MediaRouteSelectorListener {
        void onMediaRouteSelectorChanged(MediaRouteSelector mediaRouteSelector) {
        }

        MediaRouteSelectorListener() {
        }
    }
}
