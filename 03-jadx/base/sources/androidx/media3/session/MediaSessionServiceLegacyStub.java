package androidx.media3.session;

import android.os.Bundle;
import androidx.media3.common.util.ConditionVariable;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import androidx.media3.session.legacy.MediaBrowserCompat;
import androidx.media3.session.legacy.MediaBrowserServiceCompat;
import androidx.media3.session.legacy.MediaSessionCompat;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.MoreExecutors;
import java.util.List;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes6.dex */
class MediaSessionServiceLegacyStub extends MediaBrowserServiceCompat {
    private static final String TAG = "MSSLegacyStub";
    private final ConnectedControllersManager<androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo> connectedControllersManager;
    private final androidx.media3.session.legacy.MediaSessionManager manager;
    private final MediaSessionImpl sessionImpl;

    public MediaSessionServiceLegacyStub(MediaSessionImpl mediaSessionImpl) {
        this.manager = androidx.media3.session.legacy.MediaSessionManager.getSessionManager(mediaSessionImpl.getContext());
        this.sessionImpl = mediaSessionImpl;
        this.connectedControllersManager = new ConnectedControllersManager<>(mediaSessionImpl);
    }

    private void postOrRunOnApplicationHandler(Runnable runnable) {
        Util.postOrRun(this.sessionImpl.getApplicationHandler(), runnable);
    }

    public void initialize(MediaSessionCompat.Token token) {
        attachToBaseContext(this.sessionImpl.getContext());
        onCreate();
        setSessionToken(token);
    }

    @Override // androidx.media3.session.legacy.MediaBrowserServiceCompat
    public MediaBrowserServiceCompat.BrowserRoot onGetRoot(String str, int i, Bundle bundle) {
        final androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo currentBrowserInfo = getCurrentBrowserInfo();
        if (bundle == null) {
            bundle = Bundle.EMPTY;
        }
        final MediaSession.ControllerInfo controllerInfoCreateControllerInfo = createControllerInfo(currentBrowserInfo, bundle);
        final AtomicReference atomicReference = new AtomicReference();
        final ConditionVariable conditionVariable = new ConditionVariable();
        postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionServiceLegacyStub$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m10039x22fee84d(controllerInfoCreateControllerInfo, atomicReference, conditionVariable);
            }
        });
        try {
            conditionVariable.block();
            final MediaSession.ConnectionResult connectionResult = (MediaSession.ConnectionResult) atomicReference.get();
            if (connectionResult == null || !connectionResult.isAccepted) {
                return null;
            }
            postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionServiceLegacyStub$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m10040x4c533d8e(currentBrowserInfo, controllerInfoCreateControllerInfo, connectionResult);
                }
            });
            return MediaUtils.defaultBrowserRoot;
        } catch (InterruptedException e) {
            Log.e(TAG, "Couldn't get a result from onConnect", e);
            return null;
        }
    }

    /* JADX INFO: renamed from: lambda$onGetRoot$0$androidx-media3-session-MediaSessionServiceLegacyStub, reason: not valid java name */
    /* synthetic */ void m10039x22fee84d(MediaSession.ControllerInfo controllerInfo, final AtomicReference atomicReference, final ConditionVariable conditionVariable) {
        Futures.addCallback(this.sessionImpl.onConnectOnHandler(controllerInfo), new FutureCallback<MediaSession.ConnectionResult>() { // from class: androidx.media3.session.MediaSessionServiceLegacyStub.1
            @Override // com.google.common.util.concurrent.FutureCallback
            public void onSuccess(MediaSession.ConnectionResult connectionResult) {
                atomicReference.set(connectionResult);
                conditionVariable.open();
            }

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onFailure(Throwable th) {
                atomicReference.set(MediaSession.ConnectionResult.reject());
                conditionVariable.open();
            }
        }, MoreExecutors.directExecutor());
    }

    /* JADX INFO: renamed from: lambda$onGetRoot$1$androidx-media3-session-MediaSessionServiceLegacyStub, reason: not valid java name */
    /* synthetic */ void m10040x4c533d8e(androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo remoteUserInfo, MediaSession.ControllerInfo controllerInfo, MediaSession.ConnectionResult connectionResult) {
        if (this.sessionImpl.isReleased()) {
            return;
        }
        this.connectedControllersManager.addController(remoteUserInfo, controllerInfo, connectionResult.availableSessionCommands, connectionResult.availablePlayerCommands);
    }

    @Override // androidx.media3.session.legacy.MediaBrowserServiceCompat
    public void onLoadChildren(String str, MediaBrowserServiceCompat.Result<List<MediaBrowserCompat.MediaItem>> result) {
        result.sendResult(null);
    }

    public MediaSession.ControllerInfo createControllerInfo(androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo remoteUserInfo, Bundle bundle) {
        return new MediaSession.ControllerInfo(remoteUserInfo, 0, 0, this.manager.isTrustedForMediaControl(remoteUserInfo), null, bundle, LegacyConversions.extractMaxCommandsForMediaItemFromRootHints(bundle), true);
    }

    public final androidx.media3.session.legacy.MediaSessionManager getMediaSessionManager() {
        return this.manager;
    }

    public final ConnectedControllersManager<androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo> getConnectedControllersManager() {
        return this.connectedControllersManager;
    }
}
