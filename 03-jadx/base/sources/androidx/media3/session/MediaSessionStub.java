package androidx.media3.session;

import android.app.PendingIntent;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Looper;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.Surface;
import android.view.SurfaceHolder;
import androidx.core.util.ObjectsCompat;
import androidx.media3.common.AudioAttributes;
import androidx.media3.common.BundleListRetriever;
import androidx.media3.common.Format;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MediaLibraryInfo;
import androidx.media3.common.MediaMetadata;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.Player;
import androidx.media3.common.Rating;
import androidx.media3.common.Timeline;
import androidx.media3.common.TrackGroup;
import androidx.media3.common.TrackSelectionOverride;
import androidx.media3.common.TrackSelectionParameters;
import androidx.media3.common.Tracks;
import androidx.media3.common.util.BundleCollectionUtil;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import com.google.common.base.Function;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableBiMap;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.ImmutableMap;
import com.google.common.collect.UnmodifiableIterator;
import com.google.common.util.concurrent.AsyncFunction;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.MoreExecutors;
import com.google.common.util.concurrent.SettableFuture;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class MediaSessionStub extends IMediaSession.Stub {
    private static final String TAG = "MediaSessionStub";
    public static final int UNKNOWN_SEQUENCE_NUMBER = Integer.MIN_VALUE;
    private final ConnectedControllersManager<IBinder> connectedControllersManager;
    private Timeline lastOriginalTimeline;
    private Timeline lastUidMappingTimeline;
    private int nextUniqueTrackGroupIdPrefix;
    private final WeakReference<MediaSessionImpl> sessionImpl;
    private SurfaceHolderWithSize surfaceHolderWithSize;
    private final CopyOnWriteArraySet<MediaSession.ControllerInfo> pendingControllers = new CopyOnWriteArraySet<>();
    private ImmutableBiMap<TrackGroup, String> trackGroupIdMap = ImmutableBiMap.of();
    private ImmutableMap<String, String> trackGroupOriginalToUniqueIdMap = ImmutableMap.of();
    private ImmutableBiMap<Object, String> windowUidMap = ImmutableBiMap.of();
    private ImmutableBiMap<Object, String> periodUidMap = ImmutableBiMap.of();
    private int nextUniqueTimelineUidPrefix = 0;

    /* JADX INFO: Access modifiers changed from: private */
    interface ControllerPlayerTask {
        void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface MediaItemPlayerTask {
        void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List<MediaItem> list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface MediaItemsWithStartPositionPlayerTask {
        void run(PlayerWrapper playerWrapper, MediaSession.MediaItemsWithStartPosition mediaItemsWithStartPosition);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface PlayerCommandTask {
        void run(MediaSession.ControllerInfo controllerInfo, int i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface SessionTask<T, K extends MediaSessionImpl> {
        T run(K k, MediaSession.ControllerInfo controllerInfo, int i);
    }

    public MediaSessionStub(MediaSessionImpl mediaSessionImpl) {
        this.sessionImpl = new WeakReference<>(mediaSessionImpl);
        this.connectedControllersManager = new ConnectedControllersManager<>(mediaSessionImpl);
    }

    public ConnectedControllersManager<IBinder> getConnectedControllersManager() {
        return this.connectedControllersManager;
    }

    private static void sendSessionResult(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i, SessionResult sessionResult) {
        try {
            ((MediaSession.ControllerCb) Preconditions.checkNotNull(controllerInfo.getControllerCb())).onSessionResult(i, sessionResult);
            mediaSessionImpl.triggerPlayerInfoUpdate();
        } catch (RemoteException e) {
            Log.w(TAG, "Failed to send result to controller " + controllerInfo, e);
        }
    }

    private static <K extends MediaSessionImpl> SessionTask<ListenableFuture<Void>, K> sendSessionResultSuccess(final Consumer<PlayerWrapper> consumer) {
        return sendSessionResultSuccess(new ControllerPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda97
            @Override // androidx.media3.session.MediaSessionStub.ControllerPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
                consumer.accept(playerWrapper);
            }
        });
    }

    private static <K extends MediaSessionImpl> SessionTask<ListenableFuture<Void>, K> sendSessionResultSuccess(final ControllerPlayerTask controllerPlayerTask) {
        return new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda96
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
                return MediaSessionStub.lambda$sendSessionResultSuccess$1(controllerPlayerTask, mediaSessionImpl, controllerInfo, i);
            }
        };
    }

    static /* synthetic */ ListenableFuture lambda$sendSessionResultSuccess$1(ControllerPlayerTask controllerPlayerTask, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        if (mediaSessionImpl.isReleased()) {
            return Futures.immediateVoidFuture();
        }
        controllerPlayerTask.run(mediaSessionImpl.getPlayerWrapper(), controllerInfo);
        sendSessionResult(mediaSessionImpl, controllerInfo, i, new SessionResult(0));
        return Futures.immediateVoidFuture();
    }

    private static <K extends MediaSessionImpl> SessionTask<ListenableFuture<Void>, K> sendSessionResultWhenReady(final SessionTask<ListenableFuture<SessionResult>, K> sessionTask) {
        return new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda100
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
                return MediaSessionStub.handleSessionTaskWhenReady(mediaSessionImpl, controllerInfo, i, sessionTask, new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda106
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj) {
                        MediaSessionStub.lambda$sendSessionResultWhenReady$2(mediaSessionImpl, controllerInfo, i, (ListenableFuture) obj);
                    }
                });
            }
        };
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0023  */
    /* JADX WARN: Code duplicated, block: B:11:0x0025  */
    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void lambda$sendSessionResultWhenReady$2(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i, ListenableFuture listenableFuture) {
        SessionResult sessionResult;
        int i2;
        try {
            sessionResult = (SessionResult) Preconditions.checkNotNull((SessionResult) listenableFuture.get(), "SessionResult must not be null");
        } catch (InterruptedException e) {
            e = e;
            Log.w(TAG, "Session operation failed", e);
            if (e.getCause() instanceof UnsupportedOperationException) {
                i2 = -6;
            } else {
                i2 = -1;
            }
            sessionResult = new SessionResult(i2);
        } catch (CancellationException e2) {
            Log.w(TAG, "Session operation cancelled", e2);
            sessionResult = new SessionResult(1);
        } catch (ExecutionException e3) {
            e = e3;
            Log.w(TAG, "Session operation failed", e);
            if (e.getCause() instanceof UnsupportedOperationException) {
                i2 = -6;
            } else {
                i2 = -1;
            }
            sessionResult = new SessionResult(i2);
        }
        sendSessionResult(mediaSessionImpl, controllerInfo, i, sessionResult);
    }

    private static <K extends MediaSessionImpl> SessionTask<ListenableFuture<SessionResult>, K> handleMediaItemsWhenReady(final SessionTask<ListenableFuture<List<MediaItem>>, K> sessionTask, final MediaItemPlayerTask mediaItemPlayerTask) {
        return new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda5
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
                return MediaSessionStub.lambda$handleMediaItemsWhenReady$6(sessionTask, mediaItemPlayerTask, mediaSessionImpl, controllerInfo, i);
            }
        };
    }

    static /* synthetic */ ListenableFuture lambda$handleMediaItemsWhenReady$6(SessionTask sessionTask, final MediaItemPlayerTask mediaItemPlayerTask, final MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        if (mediaSessionImpl.isReleased()) {
            return Futures.immediateFuture(new SessionResult(-100));
        }
        return Util.transformFutureAsync((ListenableFuture) sessionTask.run(mediaSessionImpl, controllerInfo, i), new AsyncFunction() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda36
            @Override // com.google.common.util.concurrent.AsyncFunction
            public final ListenableFuture apply(Object obj) {
                MediaSessionImpl mediaSessionImpl2 = mediaSessionImpl;
                MediaSession.ControllerInfo controllerInfo2 = controllerInfo;
                return Util.postOrRunWithCompletion(mediaSessionImpl2.getApplicationHandler(), mediaSessionImpl2.callWithControllerForCurrentRequestSet(controllerInfo2, new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        MediaSessionStub.lambda$handleMediaItemsWhenReady$4(mediaSessionImpl2, mediaItemPlayerTask, controllerInfo2, list);
                    }
                }), new SessionResult(0));
            }
        });
    }

    static /* synthetic */ void lambda$handleMediaItemsWhenReady$4(MediaSessionImpl mediaSessionImpl, MediaItemPlayerTask mediaItemPlayerTask, MediaSession.ControllerInfo controllerInfo, List list) {
        if (mediaSessionImpl.isReleased()) {
            return;
        }
        mediaItemPlayerTask.run(mediaSessionImpl.getPlayerWrapper(), controllerInfo, list);
    }

    private static <K extends MediaSessionImpl> SessionTask<ListenableFuture<SessionResult>, K> handleMediaItemsWithStartPositionWhenReady(final SessionTask<ListenableFuture<MediaSession.MediaItemsWithStartPosition>, K> sessionTask, final MediaItemsWithStartPositionPlayerTask mediaItemsWithStartPositionPlayerTask) {
        return new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda92
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
                return MediaSessionStub.lambda$handleMediaItemsWithStartPositionWhenReady$9(sessionTask, mediaItemsWithStartPositionPlayerTask, mediaSessionImpl, controllerInfo, i);
            }
        };
    }

    static /* synthetic */ ListenableFuture lambda$handleMediaItemsWithStartPositionWhenReady$9(SessionTask sessionTask, final MediaItemsWithStartPositionPlayerTask mediaItemsWithStartPositionPlayerTask, final MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        if (mediaSessionImpl.isReleased()) {
            return Futures.immediateFuture(new SessionResult(-100));
        }
        return Util.transformFutureAsync((ListenableFuture) sessionTask.run(mediaSessionImpl, controllerInfo, i), new AsyncFunction() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda22
            @Override // com.google.common.util.concurrent.AsyncFunction
            public final ListenableFuture apply(Object obj) {
                MediaSessionImpl mediaSessionImpl2 = mediaSessionImpl;
                return Util.postOrRunWithCompletion(mediaSessionImpl2.getApplicationHandler(), mediaSessionImpl2.callWithControllerForCurrentRequestSet(controllerInfo, new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda54
                    @Override // java.lang.Runnable
                    public final void run() {
                        MediaSessionStub.lambda$handleMediaItemsWithStartPositionWhenReady$7(mediaSessionImpl2, mediaItemsWithStartPositionPlayerTask, mediaItemsWithStartPosition);
                    }
                }), new SessionResult(0));
            }
        });
    }

    static /* synthetic */ void lambda$handleMediaItemsWithStartPositionWhenReady$7(MediaSessionImpl mediaSessionImpl, MediaItemsWithStartPositionPlayerTask mediaItemsWithStartPositionPlayerTask, MediaSession.MediaItemsWithStartPosition mediaItemsWithStartPosition) {
        if (mediaSessionImpl.isReleased()) {
            return;
        }
        mediaItemsWithStartPositionPlayerTask.run(mediaSessionImpl.getPlayerWrapper(), mediaItemsWithStartPosition);
    }

    private static void sendLibraryResult(MediaSession.ControllerInfo controllerInfo, int i, LibraryResult<?> libraryResult) {
        try {
            ((MediaSession.ControllerCb) Preconditions.checkNotNull(controllerInfo.getControllerCb())).onLibraryResult(i, libraryResult);
        } catch (RemoteException e) {
            Log.w(TAG, "Failed to send result to browser " + controllerInfo, e);
        }
    }

    private static <V, K extends MediaLibrarySessionImpl> SessionTask<ListenableFuture<Void>, K> sendLibraryResultWhenReady(final SessionTask<ListenableFuture<LibraryResult<V>>, K> sessionTask) {
        return new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda98
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
                return MediaSessionStub.handleSessionTaskWhenReady((MediaLibrarySessionImpl) mediaSessionImpl, controllerInfo, i, sessionTask, new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda19
                    @Override // androidx.media3.common.util.Consumer
                    public final void accept(Object obj) {
                        MediaSessionStub.lambda$sendLibraryResultWhenReady$10(controllerInfo, i, (ListenableFuture) obj);
                    }
                });
            }
        };
    }

    /* JADX WARN: Multi-variable type inference failed */
    static /* synthetic */ void lambda$sendLibraryResultWhenReady$10(MediaSession.ControllerInfo controllerInfo, int i, ListenableFuture listenableFuture) {
        LibraryResult libraryResultOfError;
        try {
            libraryResultOfError = (LibraryResult) Preconditions.checkNotNull((LibraryResult) listenableFuture.get(), "LibraryResult must not be null");
        } catch (InterruptedException e) {
            e = e;
            Log.w(TAG, "Library operation failed", e);
            libraryResultOfError = LibraryResult.ofError(-1);
        } catch (CancellationException e2) {
            Log.w(TAG, "Library operation cancelled", e2);
            libraryResultOfError = LibraryResult.ofError(1);
        } catch (ExecutionException e3) {
            e = e3;
            Log.w(TAG, "Library operation failed", e);
            libraryResultOfError = LibraryResult.ofError(-1);
        }
        sendLibraryResult(controllerInfo, i, libraryResultOfError);
    }

    private void verifyApplicationThread() {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl != null) {
            Preconditions.checkState(Looper.myLooper() == mediaSessionImpl.getApplicationHandler().getLooper());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void postOrRunOnApplicationHandler(Runnable runnable) {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl != null) {
            Util.postOrRun(mediaSessionImpl.getApplicationHandler(), runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: queueSessionTaskWithPlayerCommand, reason: merged with bridge method [inline-methods] */
    public void m10044xe7745087(final MediaSession.ControllerInfo controllerInfo, final int i, int i2, final SessionTask<ListenableFuture<Void>, MediaSessionImpl> sessionTask) {
        verifyApplicationThread();
        final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl == null || mediaSessionImpl.isReleased() || !this.connectedControllersManager.isConnected(controllerInfo)) {
            return;
        }
        if (!this.connectedControllersManager.isPlayerCommandAvailable(controllerInfo, i2)) {
            sendSessionResult(mediaSessionImpl, controllerInfo, i, new SessionResult(-4));
            return;
        }
        int iOnPlayerCommandRequestOnHandler = mediaSessionImpl.onPlayerCommandRequestOnHandler(controllerInfo, i2);
        if (iOnPlayerCommandRequestOnHandler != 0) {
            sendSessionResult(mediaSessionImpl, controllerInfo, i, new SessionResult(iOnPlayerCommandRequestOnHandler));
        } else if (i2 == 27) {
            mediaSessionImpl.callWithControllerForCurrentRequestSet(controllerInfo, new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda57
                @Override // java.lang.Runnable
                public final void run() {
                    sessionTask.run(mediaSessionImpl, controllerInfo, i);
                }
            }).run();
            this.connectedControllersManager.addToCommandQueue(controllerInfo, i2, new ConnectedControllersManager.AsyncCommand() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda58
                @Override // androidx.media3.session.ConnectedControllersManager.AsyncCommand
                public final ListenableFuture run() {
                    return Futures.immediateVoidFuture();
                }
            });
        } else {
            this.connectedControllersManager.addToCommandQueue(controllerInfo, i2, new ConnectedControllersManager.AsyncCommand() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda59
                @Override // androidx.media3.session.ConnectedControllersManager.AsyncCommand
                public final ListenableFuture run() {
                    return MediaSessionStub.lambda$queueSessionTaskWithPlayerCommand$13(sessionTask, mediaSessionImpl, controllerInfo, i);
                }
            });
        }
    }

    static /* synthetic */ ListenableFuture lambda$queueSessionTaskWithPlayerCommand$13(SessionTask sessionTask, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        return (ListenableFuture) sessionTask.run(mediaSessionImpl, controllerInfo, i);
    }

    private void dispatchPlayerCommand(IMediaController iMediaController, final int i, final PlayerCommandTask playerCommandTask) {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                final IBinder iBinderAsBinder = iMediaController.asBinder();
                postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda64
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m10046xedc769a1(iBinderAsBinder, playerCommandTask, i);
                    }
                });
            }
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    /* JADX INFO: renamed from: lambda$dispatchPlayerCommand$14$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10046xedc769a1(IBinder iBinder, PlayerCommandTask playerCommandTask, int i) {
        MediaSession.ControllerInfo controller = this.connectedControllersManager.getController(iBinder);
        if (controller != null) {
            playerCommandTask.run(controller, i);
        }
    }

    private void dispatchAndQueueSessionTaskWithPlayerCommand(IMediaController iMediaController, int i, final int i2, final SessionTask<ListenableFuture<Void>, MediaSessionImpl> sessionTask) {
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda25
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i3) {
                this.f$0.m10044xe7745087(i2, sessionTask, controllerInfo, i3);
            }
        });
    }

    private <K extends MediaSessionImpl> void dispatchSessionTaskWithSessionCommand(IMediaController iMediaController, int i, int i2, SessionTask<ListenableFuture<Void>, K> sessionTask) {
        dispatchSessionTaskWithSessionCommand(iMediaController, i, null, i2, sessionTask);
    }

    private <K extends MediaSessionImpl> void dispatchSessionTaskWithSessionCommand(IMediaController iMediaController, int i, SessionCommand sessionCommand, SessionTask<ListenableFuture<Void>, K> sessionTask) {
        dispatchSessionTaskWithSessionCommand(iMediaController, i, sessionCommand, 0, sessionTask);
    }

    private <K extends MediaSessionImpl> void dispatchSessionTaskWithSessionCommand(IMediaController iMediaController, final int i, final SessionCommand sessionCommand, final int i2, final SessionTask<ListenableFuture<Void>, K> sessionTask) {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                final IBinder iBinderAsBinder = iMediaController.asBinder();
                postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda72
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m10047xcf78618b(iBinderAsBinder, sessionCommand, mediaSessionImpl, i, i2, sessionTask);
                    }
                });
            }
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    /* JADX INFO: renamed from: lambda$dispatchSessionTaskWithSessionCommand$16$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10047xcf78618b(IBinder iBinder, SessionCommand sessionCommand, MediaSessionImpl mediaSessionImpl, int i, int i2, SessionTask sessionTask) {
        MediaSession.ControllerInfo controller = this.connectedControllersManager.getController(iBinder);
        if (controller != null && this.connectedControllersManager.isConnected(controller)) {
            if (sessionCommand != null) {
                if (!this.connectedControllersManager.isSessionCommandAvailable(controller, sessionCommand)) {
                    sendSessionResult(mediaSessionImpl, controller, i, new SessionResult(-4));
                    return;
                }
            } else if (!this.connectedControllersManager.isSessionCommandAvailable(controller, i2)) {
                sendSessionResult(mediaSessionImpl, controller, i, new SessionResult(-4));
                return;
            }
            sessionTask.run(mediaSessionImpl, controller, i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static <T, K extends MediaSessionImpl> ListenableFuture<Void> handleSessionTaskWhenReady(final K k, MediaSession.ControllerInfo controllerInfo, int i, SessionTask<ListenableFuture<T>, K> sessionTask, final Consumer<ListenableFuture<T>> consumer) {
        if (k.isReleased()) {
            return Futures.immediateVoidFuture();
        }
        final ListenableFuture<T> listenableFutureRun = sessionTask.run(k, controllerInfo, i);
        final SettableFuture settableFutureCreate = SettableFuture.create();
        listenableFutureRun.addListener(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                MediaSessionStub.lambda$handleSessionTaskWhenReady$17(k, settableFutureCreate, consumer, listenableFutureRun);
            }
        }, MoreExecutors.directExecutor());
        return settableFutureCreate;
    }

    static /* synthetic */ void lambda$handleSessionTaskWhenReady$17(MediaSessionImpl mediaSessionImpl, SettableFuture settableFuture, Consumer consumer, ListenableFuture listenableFuture) {
        if (mediaSessionImpl.isReleased()) {
            settableFuture.set(null);
            return;
        }
        try {
            consumer.accept(listenableFuture);
            settableFuture.set(null);
        } catch (Throwable th) {
            settableFuture.setException(th);
        }
    }

    private int maybeCorrectMediaItemIndex(MediaSession.ControllerInfo controllerInfo, PlayerWrapper playerWrapper, int i) {
        return (playerWrapper.isCommandAvailable(17) && !this.connectedControllersManager.isPlayerCommandAvailable(controllerInfo, 17) && this.connectedControllersManager.isPlayerCommandAvailable(controllerInfo, 16)) ? i + playerWrapper.getCurrentMediaItemIndex() : i;
    }

    public void connect(final IMediaController iMediaController, final MediaSession.ControllerInfo controllerInfo) {
        if (iMediaController == null || controllerInfo == null) {
            SessionUtil.disconnectIMediaController(iMediaController);
            return;
        }
        final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl == null || mediaSessionImpl.isReleased()) {
            SessionUtil.disconnectIMediaController(iMediaController);
        } else {
            this.pendingControllers.add(controllerInfo);
            Util.postOrRun(mediaSessionImpl.getApplicationHandler(), new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda52
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m10043lambda$connect$18$androidxmedia3sessionMediaSessionStub(mediaSessionImpl, controllerInfo, iMediaController);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$connect$18$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10043lambda$connect$18$androidxmedia3sessionMediaSessionStub(final MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, final IMediaController iMediaController) {
        if (mediaSessionImpl.isReleased()) {
            this.pendingControllers.remove(controllerInfo);
            SessionUtil.disconnectIMediaController(iMediaController);
        } else {
            Futures.addCallback(mediaSessionImpl.onConnectOnHandler(controllerInfo), new FutureCallback<MediaSession.ConnectionResult>() { // from class: androidx.media3.session.MediaSessionStub.1
                @Override // com.google.common.util.concurrent.FutureCallback
                public void onSuccess(MediaSession.ConnectionResult connectionResult) {
                    Player.Commands commands;
                    PendingIntent sessionActivity;
                    ImmutableList<CommandButton> customLayout;
                    ImmutableList<CommandButton> mediaButtonPreferences;
                    Bundle sessionExtras;
                    Bundle bundleForRemoteProcess;
                    MediaSession.ConnectionResult connectionResultAccept = connectionResult;
                    MediaSessionStub.this.pendingControllers.remove(controllerInfo);
                    boolean z = false;
                    try {
                        if (!mediaSessionImpl.isReleased()) {
                            IBinder callbackBinder = ((Controller2Cb) Preconditions.checkNotNull((Controller2Cb) controllerInfo.getControllerCb())).getCallbackBinder();
                            if (connectionResultAccept.isAccepted || controllerInfo.isTrusted()) {
                                if (!connectionResultAccept.isAccepted) {
                                    connectionResultAccept = MediaSession.ConnectionResult.accept(SessionCommands.EMPTY, Player.Commands.EMPTY);
                                }
                                if (MediaSessionStub.this.connectedControllersManager.isConnected(controllerInfo)) {
                                    Log.w(MediaSessionStub.TAG, "Controller " + controllerInfo + " has sent connection request multiple times");
                                }
                                MediaSessionStub.this.connectedControllersManager.addController(callbackBinder, controllerInfo, connectionResultAccept.availableSessionCommands, connectionResultAccept.availablePlayerCommands);
                                SequencedFutureManager sequencedFutureManager = MediaSessionStub.this.connectedControllersManager.getSequencedFutureManager(controllerInfo);
                                if (sequencedFutureManager == null) {
                                    Log.w(MediaSessionStub.TAG, "Ignoring connection request from unknown controller info");
                                } else {
                                    PlayerWrapper playerWrapper = mediaSessionImpl.getPlayerWrapper();
                                    PlayerInfo playerInfo = mediaSessionImpl.getPlayerInfo();
                                    PlaybackException playbackException = mediaSessionImpl.getPlaybackException();
                                    if (playbackException != null) {
                                        MediaSessionStub.this.connectedControllersManager.setPlaybackException(controllerInfo, playbackException, connectionResultAccept.availablePlayerCommands);
                                        playerInfo = MediaSessionImpl.createPlayerInfoForCustomPlaybackException(playerInfo, playbackException);
                                        commands = (Player.Commands) Preconditions.checkNotNull(MediaSessionImpl.createPlayerCommandsForCustomErrorState(connectionResultAccept.availablePlayerCommands));
                                    } else {
                                        commands = connectionResultAccept.availablePlayerCommands;
                                    }
                                    Player.Commands commands2 = commands;
                                    PlayerInfo playerInfoUpdatePlayerInfoWithUniqueTimelineUids = MediaSessionStub.this.updatePlayerInfoWithUniqueTimelineUids(MediaSessionStub.this.updatePlayerInfoWithUniqueTrackGroupIds(playerInfo));
                                    if (MediaSessionStub.this.connectedControllersManager.isConnected(controllerInfo)) {
                                        MediaSessionStub.this.connectedControllersManager.updateLastSentTimelineAndTracks(controllerInfo, playerInfoUpdatePlayerInfoWithUniqueTimelineUids.timeline, playerInfoUpdatePlayerInfoWithUniqueTimelineUids.currentTracks);
                                    }
                                    android.media.session.MediaSession.Token platformToken = mediaSessionImpl.getPlatformToken();
                                    MediaSessionStub mediaSessionStub = MediaSessionStub.this;
                                    if (connectionResultAccept.sessionActivity != null) {
                                        sessionActivity = connectionResultAccept.sessionActivity;
                                    } else {
                                        sessionActivity = mediaSessionImpl.getSessionActivity();
                                    }
                                    PendingIntent pendingIntent = sessionActivity;
                                    if (connectionResultAccept.customLayout != null) {
                                        customLayout = connectionResultAccept.customLayout;
                                    } else {
                                        customLayout = mediaSessionImpl.getCustomLayout();
                                    }
                                    ImmutableList<CommandButton> immutableList = customLayout;
                                    if (connectionResultAccept.mediaButtonPreferences != null) {
                                        mediaButtonPreferences = connectionResultAccept.mediaButtonPreferences;
                                    } else {
                                        mediaButtonPreferences = mediaSessionImpl.getMediaButtonPreferences();
                                    }
                                    ImmutableList<CommandButton> immutableList2 = mediaButtonPreferences;
                                    ImmutableList<CommandButton> commandButtonsForMediaItems = mediaSessionImpl.getCommandButtonsForMediaItems();
                                    SessionCommands sessionCommands = connectionResultAccept.availableSessionCommands;
                                    Player.Commands availableCommands = playerWrapper.getAvailableCommands();
                                    Bundle extras = mediaSessionImpl.getToken().getExtras();
                                    if (connectionResultAccept.sessionExtras != null) {
                                        sessionExtras = connectionResultAccept.sessionExtras;
                                    } else {
                                        sessionExtras = mediaSessionImpl.getSessionExtras();
                                    }
                                    ConnectionState connectionState = new ConnectionState(MediaLibraryInfo.VERSION_INT, 10, mediaSessionStub, pendingIntent, immutableList, immutableList2, commandButtonsForMediaItems, sessionCommands, commands2, availableCommands, extras, sessionExtras, playerInfoUpdatePlayerInfoWithUniqueTimelineUids, platformToken, mediaSessionImpl.getPackageNameOverride());
                                    if (!mediaSessionImpl.isReleased()) {
                                        try {
                                            IMediaController iMediaController2 = iMediaController;
                                            int iObtainNextSequenceNumber = sequencedFutureManager.obtainNextSequenceNumber();
                                            if (iMediaController instanceof MediaControllerStub) {
                                                bundleForRemoteProcess = connectionState.toBundleInProcess();
                                            } else {
                                                bundleForRemoteProcess = connectionState.toBundleForRemoteProcess(controllerInfo.getInterfaceVersion());
                                            }
                                            iMediaController2.onConnected(iObtainNextSequenceNumber, bundleForRemoteProcess);
                                            z = true;
                                        } catch (RemoteException unused) {
                                        }
                                        if (z) {
                                            mediaSessionImpl.onPostConnectOnHandler(controllerInfo);
                                        }
                                        if (z) {
                                            return;
                                        }
                                        SessionUtil.disconnectIMediaController(iMediaController);
                                        return;
                                    }
                                }
                            }
                        }
                        SessionUtil.disconnectIMediaController(iMediaController);
                    } catch (Throwable th) {
                        if (0 == 0) {
                            SessionUtil.disconnectIMediaController(iMediaController);
                        }
                        throw th;
                    }
                }

                @Override // com.google.common.util.concurrent.FutureCallback
                public void onFailure(Throwable th) {
                    MediaSessionStub.this.pendingControllers.remove(controllerInfo);
                    SessionUtil.disconnectIMediaController(iMediaController);
                }
            }, new Executor() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda23
                @Override // java.util.concurrent.Executor
                public final void execute(Runnable runnable) {
                    this.f$0.postOrRunOnApplicationHandler(runnable);
                }
            });
        }
    }

    public void release() {
        this.sessionImpl.clear();
        this.connectedControllersManager.release();
        for (MediaSession.ControllerInfo controllerInfo : this.connectedControllersManager.getConnectedControllers()) {
            this.connectedControllersManager.removeController(controllerInfo);
            MediaSession.ControllerCb controllerCb = controllerInfo.getControllerCb();
            if (controllerCb != null) {
                controllerCb.onDisconnected(0);
            }
        }
        Iterator<MediaSession.ControllerInfo> it = this.pendingControllers.iterator();
        while (it.hasNext()) {
            MediaSession.ControllerCb controllerCb2 = it.next().getControllerCb();
            if (controllerCb2 != null) {
                controllerCb2.onDisconnected(0);
            }
        }
        this.pendingControllers.clear();
    }

    @Override // androidx.media3.session.IMediaSession
    public void connect(IMediaController iMediaController, int i, Bundle bundle) {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (iMediaController == null || bundle == null || mediaSessionImpl == null) {
            SessionUtil.disconnectIMediaController(iMediaController);
            return;
        }
        try {
            ConnectionRequest connectionRequestFromBundle = ConnectionRequest.fromBundle(bundle);
            int callingUid = Binder.getCallingUid();
            int callingPid = Binder.getCallingPid();
            String str = connectionRequestFromBundle.packageName;
            int iCheckPackageValidity = SessionUtil.checkPackageValidity(mediaSessionImpl.getContext(), str, callingUid);
            boolean z = true;
            if (iCheckPackageValidity == 1) {
                Log.w(TAG, "Ignoring connection from invalid package name " + str + " (uid=" + callingUid + ")");
                SessionUtil.disconnectIMediaController(iMediaController);
                return;
            }
            long jClearCallingIdentity = Binder.clearCallingIdentity();
            if (callingPid == 0) {
                callingPid = connectionRequestFromBundle.pid;
            }
            try {
                androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo remoteUserInfo = new androidx.media3.session.legacy.MediaSessionManager.RemoteUserInfo(str, callingPid, callingUid);
                boolean zIsTrustedForMediaControl = androidx.media3.session.legacy.MediaSessionManager.getSessionManager(mediaSessionImpl.getContext()).isTrustedForMediaControl(remoteUserInfo);
                int i2 = connectionRequestFromBundle.libraryVersion;
                int i3 = connectionRequestFromBundle.controllerInterfaceVersion;
                Controller2Cb controller2Cb = new Controller2Cb(iMediaController, connectionRequestFromBundle.controllerInterfaceVersion);
                Bundle bundle2 = connectionRequestFromBundle.connectionHints;
                int i4 = connectionRequestFromBundle.maxCommandsForMediaItems;
                if (iCheckPackageValidity != 0) {
                    z = false;
                }
                connect(iMediaController, new MediaSession.ControllerInfo(remoteUserInfo, i2, i3, zIsTrustedForMediaControl, controller2Cb, bundle2, i4, z));
            } finally {
                Binder.restoreCallingIdentity(jClearCallingIdentity);
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for ConnectionRequest", e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void stop(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda56
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.stopForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void stopForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 3, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda88
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).stop();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void release(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                final IBinder iBinderAsBinder = iMediaController.asBinder();
                postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda13
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m10052lambda$release$19$androidxmedia3sessionMediaSessionStub(iBinderAsBinder);
                    }
                });
            }
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    /* JADX INFO: renamed from: lambda$release$19$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10052lambda$release$19$androidxmedia3sessionMediaSessionStub(IBinder iBinder) {
        this.connectedControllersManager.removeController(iBinder);
    }

    @Override // androidx.media3.session.IMediaSession
    public void onControllerResult(IMediaController iMediaController, final int i, Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        try {
            final SessionResult sessionResultFromBundle = SessionResult.fromBundle(bundle);
            long jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
                if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                    final IBinder iBinderAsBinder = iMediaController.asBinder();
                    postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda99
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m10049x576c2e08(iBinderAsBinder, i, sessionResultFromBundle);
                        }
                    });
                }
            } finally {
                Binder.restoreCallingIdentity(jClearCallingIdentity);
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for SessionResult", e);
        }
    }

    /* JADX INFO: renamed from: lambda$onControllerResult$20$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10049x576c2e08(IBinder iBinder, int i, SessionResult sessionResult) {
        SequencedFutureManager sequencedFutureManager = this.connectedControllersManager.getSequencedFutureManager(iBinder);
        if (sequencedFutureManager != null) {
            sequencedFutureManager.setFutureResult(i, sessionResult);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void play(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda55
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.playForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void playForControllerInfo(final MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 1, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda51
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                this.f$0.m10051x30439674(controllerInfo, (PlayerWrapper) obj);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$playForControllerInfo$21$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10051x30439674(MediaSession.ControllerInfo controllerInfo, PlayerWrapper playerWrapper) {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl == null || mediaSessionImpl.isReleased()) {
            return;
        }
        mediaSessionImpl.handleMediaControllerPlayRequest(controllerInfo, false);
    }

    @Override // androidx.media3.session.IMediaSession
    public void pause(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda69
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.pauseForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void pauseForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 1, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda32
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).pause();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void prepare(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 2, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda95
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).prepare();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToDefaultPosition(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 4, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda74
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekToDefaultPosition();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToDefaultPositionWithMediaItemIndex(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 10, sendSessionResultSuccess(new ControllerPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda20
            @Override // androidx.media3.session.MediaSessionStub.ControllerPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
                this.f$0.m10057x7ad4956b(i2, playerWrapper, controllerInfo);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$seekToDefaultPositionWithMediaItemIndex$23$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10057x7ad4956b(int i, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
        playerWrapper.seekToDefaultPosition(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekTo(IMediaController iMediaController, int i, final long j) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 5, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda6
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekTo(j);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToWithMediaItemIndex(IMediaController iMediaController, int i, final int i2, final long j) {
        if (iMediaController == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 10, sendSessionResultSuccess(new ControllerPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda28
            @Override // androidx.media3.session.MediaSessionStub.ControllerPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
                this.f$0.m10058x52f479df(i2, j, playerWrapper, controllerInfo);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$seekToWithMediaItemIndex$25$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10058x52f479df(int i, long j, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
        playerWrapper.seekTo(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), j);
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekBack(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda24
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.seekBackForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void seekBackForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 11, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda44
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekBack();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekForward(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda68
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.seekForwardForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void seekForwardForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 12, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda67
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekForward();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void onCustomCommand(IMediaController iMediaController, int i, Bundle bundle, Bundle bundle2) throws Throwable {
        onCustomCommandWithProgressUpdate(iMediaController, i, bundle, bundle2, false);
    }

    @Override // androidx.media3.session.IMediaSession
    public void onCustomCommandWithProgressUpdate(IMediaController iMediaController, int i, Bundle bundle, Bundle bundle2, final boolean z) throws Throwable {
        final Bundle bundleConvertToNullIfInvalid = Util.convertToNullIfInvalid(bundle2);
        if (iMediaController == null || bundle == null || bundleConvertToNullIfInvalid == null) {
            return;
        }
        try {
            final SessionCommand sessionCommandFromBundle = SessionCommand.fromBundle(bundle);
            if (CommandButton.isPredefinedCustomCommandButtonCode(sessionCommandFromBundle.customAction)) {
                dispatchCustomCommandAsPredefinedCommand(iMediaController, i, sessionCommandFromBundle);
            } else {
                dispatchSessionTaskWithSessionCommand(iMediaController, i, sessionCommandFromBundle, sendSessionResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda39
                    @Override // androidx.media3.session.MediaSessionStub.SessionTask
                    public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                        return MediaSessionStub.lambda$onCustomCommandWithProgressUpdate$26(z, sessionCommandFromBundle, bundleConvertToNullIfInvalid, mediaSessionImpl, controllerInfo, i2);
                    }
                }));
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for SessionCommand", e);
        }
    }

    static /* synthetic */ ListenableFuture lambda$onCustomCommandWithProgressUpdate$26(boolean z, SessionCommand sessionCommand, Bundle bundle, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        Bundle bundle2;
        MediaSession.ControllerInfo controllerInfo2;
        SessionCommand sessionCommand2;
        MediaSessionImpl mediaSessionImpl2;
        ProgressReporter progressReporter;
        if (z) {
            sessionCommand2 = sessionCommand;
            mediaSessionImpl2 = mediaSessionImpl;
            bundle2 = bundle;
            controllerInfo2 = controllerInfo;
            progressReporter = new ProgressReporter(mediaSessionImpl2, controllerInfo2, i, sessionCommand2, bundle2);
        } else {
            bundle2 = bundle;
            controllerInfo2 = controllerInfo;
            sessionCommand2 = sessionCommand;
            mediaSessionImpl2 = mediaSessionImpl;
            progressReporter = null;
        }
        ListenableFuture<SessionResult> listenableFutureOnCustomCommandOnHandler = mediaSessionImpl2.onCustomCommandOnHandler(controllerInfo2, progressReporter, sessionCommand2, bundle2);
        if (progressReporter != null) {
            progressReporter.setFuture(listenableFutureOnCustomCommandOnHandler);
        }
        return listenableFutureOnCustomCommandOnHandler;
    }

    private void dispatchCustomCommandAsPredefinedCommand(final IMediaController iMediaController, final int i, final SessionCommand sessionCommand) throws Throwable {
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                final IBinder iBinderAsBinder = iMediaController.asBinder();
                try {
                    postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m10045x8af3e4fa(iBinderAsBinder, sessionCommand, mediaSessionImpl, i, iMediaController);
                        }
                    });
                    Binder.restoreCallingIdentity(jClearCallingIdentity);
                    return;
                } catch (Throwable th) {
                    th = th;
                    Throwable th2 = th;
                    Binder.restoreCallingIdentity(jClearCallingIdentity);
                    throw th2;
                }
            }
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        } catch (Throwable th3) {
            th = th3;
        }
    }

    /* JADX INFO: renamed from: lambda$dispatchCustomCommandAsPredefinedCommand$29$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10045x8af3e4fa(IBinder iBinder, SessionCommand sessionCommand, MediaSessionImpl mediaSessionImpl, int i, IMediaController iMediaController) {
        MediaSession.ControllerInfo controller = this.connectedControllersManager.getController(iBinder);
        if (controller != null && this.connectedControllersManager.isConnected(controller)) {
            try {
                final CommandButton commandButtonConvertFromPredefinedCustomCommand = CommandButton.convertFromPredefinedCustomCommand(sessionCommand);
                if (!commandButtonConvertFromPredefinedCustomCommand.canExecuteAction()) {
                    Log.w(TAG, "Can't execute predefined custom command: " + sessionCommand.customAction);
                    sendSessionResult(mediaSessionImpl, controller, i, new SessionResult(-6));
                    return;
                }
                if (commandButtonConvertFromPredefinedCustomCommand.sessionCommand != null) {
                    Preconditions.checkState(commandButtonConvertFromPredefinedCustomCommand.sessionCommand.commandCode == 40010);
                    dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_SESSION_SET_RATING, sendSessionResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda81
                        @Override // androidx.media3.session.MediaSessionStub.SessionTask
                        public final Object run(MediaSessionImpl mediaSessionImpl2, MediaSession.ControllerInfo controllerInfo, int i2) {
                            return mediaSessionImpl2.onSetRatingOnHandler(controllerInfo, (Rating) Preconditions.checkNotNull(commandButtonConvertFromPredefinedCustomCommand.parameter));
                        }
                    }));
                    return;
                }
                if (commandButtonConvertFromPredefinedCustomCommand.isPlayRequestPlayerAction(mediaSessionImpl.getPlayerWrapper())) {
                    playForControllerInfo(controller, i);
                } else if (commandButtonConvertFromPredefinedCustomCommand.playerCommand == 31) {
                    setMediaItemItemWithResetPositionForControllerInfo(controller, i, (MediaItem) Preconditions.checkNotNull(commandButtonConvertFromPredefinedCustomCommand.parameter), true);
                } else {
                    m10044xe7745087(controller, i, commandButtonConvertFromPredefinedCustomCommand.playerCommand, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda82
                        @Override // androidx.media3.common.util.Consumer
                        public final void accept(Object obj) {
                            commandButtonConvertFromPredefinedCustomCommand.executePlayerAction((PlayerWrapper) obj);
                        }
                    }));
                }
                this.connectedControllersManager.flushCommandQueue(controller);
            } catch (RuntimeException e) {
                Log.w(TAG, "Failed to convert predefined custom command: " + sessionCommand.customAction, e);
                sendSessionResult(mediaSessionImpl, controller, i, new SessionResult(-3));
            }
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setRatingWithMediaId(IMediaController iMediaController, int i, final String str, Bundle bundle) {
        if (iMediaController == null || str == null || bundle == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "setRatingWithMediaId(): Ignoring empty mediaId");
            return;
        }
        try {
            final Rating ratingFromBundle = Rating.fromBundle(bundle);
            dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_SESSION_SET_RATING, sendSessionResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda71
                @Override // androidx.media3.session.MediaSessionStub.SessionTask
                public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                    return mediaSessionImpl.onSetRatingOnHandler(controllerInfo, str, ratingFromBundle);
                }
            }));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for Rating", e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setRating(IMediaController iMediaController, int i, Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        try {
            final Rating ratingFromBundle = Rating.fromBundle(bundle);
            dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_SESSION_SET_RATING, sendSessionResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda10
                @Override // androidx.media3.session.MediaSessionStub.SessionTask
                public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                    return mediaSessionImpl.onSetRatingOnHandler(controllerInfo, ratingFromBundle);
                }
            }));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for Rating", e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setPlaybackSpeed(IMediaController iMediaController, int i, final float f) {
        if (iMediaController == null || f <= 0.0f) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 13, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda27
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setPlaybackSpeed(f);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setPlaybackParameters(IMediaController iMediaController, int i, Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        try {
            final PlaybackParameters playbackParametersFromBundle = PlaybackParameters.fromBundle(bundle);
            dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 13, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda46
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    ((PlayerWrapper) obj).setPlaybackParameters(playbackParametersFromBundle);
                }
            }));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for PlaybackParameters", e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItem(IMediaController iMediaController, int i, Bundle bundle) {
        setMediaItemWithResetPosition(iMediaController, i, bundle, true);
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItemWithStartPosition(IMediaController iMediaController, int i, final Bundle bundle, final long j) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 31, sendSessionResultWhenReady(handleMediaItemsWithStartPositionWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda103
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$setMediaItemWithStartPosition$34(bundle, j, mediaSessionImpl, controllerInfo, i2);
            }
        }, new MediaSessionStub$$ExternalSyntheticLambda9())));
    }

    static /* synthetic */ ListenableFuture lambda$setMediaItemWithStartPosition$34(Bundle bundle, long j, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onSetMediaItemsOnHandler(controllerInfo, ImmutableList.of(MediaItem.fromBundle(bundle, controllerInfo.getInterfaceVersion())), 0, j);
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItemWithResetPosition(IMediaController iMediaController, int i, final Bundle bundle, final boolean z) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 31, sendSessionResultWhenReady(handleMediaItemsWithStartPositionWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda47
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$setMediaItemWithResetPosition$35(bundle, z, mediaSessionImpl, controllerInfo, i2);
            }
        }, new MediaSessionStub$$ExternalSyntheticLambda9())));
    }

    static /* synthetic */ ListenableFuture lambda$setMediaItemWithResetPosition$35(Bundle bundle, boolean z, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onSetMediaItemsOnHandler(controllerInfo, ImmutableList.of(MediaItem.fromBundle(bundle, controllerInfo.getInterfaceVersion())), z ? -1 : mediaSessionImpl.getPlayerWrapper().getCurrentMediaItemIndex(), z ? -9223372036854775807L : mediaSessionImpl.getPlayerWrapper().getCurrentPosition());
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    private void setMediaItemItemWithResetPositionForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i, final MediaItem mediaItem, final boolean z) {
        m10044xe7745087(controllerInfo, i, 31, sendSessionResultWhenReady(handleMediaItemsWithStartPositionWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda17
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo2, int i2) {
                MediaItem mediaItem2 = mediaItem;
                boolean z2 = z;
                return mediaSessionImpl.onSetMediaItemsOnHandler(controllerInfo2, ImmutableList.of(mediaItem2), z2 ? -1 : mediaSessionImpl.getPlayerWrapper().getCurrentMediaItemIndex(), z2 ? -9223372036854775807L : mediaSessionImpl.getPlayerWrapper().getCurrentPosition());
            }
        }, new MediaSessionStub$$ExternalSyntheticLambda9())));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItems(IMediaController iMediaController, int i, IBinder iBinder) {
        setMediaItemsWithResetPosition(iMediaController, i, iBinder, true);
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItemsWithResetPosition(IMediaController iMediaController, int i, final IBinder iBinder, final boolean z) {
        if (iMediaController == null || iBinder == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWithStartPositionWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda107
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$setMediaItemsWithResetPosition$38(iBinder, z, mediaSessionImpl, controllerInfo, i2);
            }
        }, new MediaSessionStub$$ExternalSyntheticLambda9())));
    }

    static /* synthetic */ ListenableFuture lambda$setMediaItemsWithResetPosition$38(IBinder iBinder, boolean z, MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onSetMediaItemsOnHandler(controllerInfo, BundleCollectionUtil.fromBundleList(new Function() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda84
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return MediaItem.fromBundle((Bundle) obj, controllerInfo.getInterfaceVersion());
                }
            }, BundleListRetriever.getList(iBinder)), z ? -1 : mediaSessionImpl.getPlayerWrapper().getCurrentMediaItemIndex(), z ? -9223372036854775807L : mediaSessionImpl.getPlayerWrapper().getCurrentPosition());
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setMediaItemsWithStartIndex(IMediaController iMediaController, int i, final IBinder iBinder, final int i2, final long j) {
        if (iMediaController == null || iBinder == null) {
            return;
        }
        if (i2 == -1 || i2 >= 0) {
            dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWithStartPositionWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda65
                @Override // androidx.media3.session.MediaSessionStub.SessionTask
                public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i3) {
                    return MediaSessionStub.lambda$setMediaItemsWithStartIndex$40(iBinder, i2, j, mediaSessionImpl, controllerInfo, i3);
                }
            }, new MediaSessionStub$$ExternalSyntheticLambda9())));
        }
    }

    static /* synthetic */ ListenableFuture lambda$setMediaItemsWithStartIndex$40(IBinder iBinder, int i, long j, MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i2) {
        try {
            ImmutableList immutableListFromBundleList = BundleCollectionUtil.fromBundleList(new Function() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda18
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return MediaItem.fromBundle((Bundle) obj, controllerInfo.getInterfaceVersion());
                }
            }, BundleListRetriever.getList(iBinder));
            int currentMediaItemIndex = i == -1 ? mediaSessionImpl.getPlayerWrapper().getCurrentMediaItemIndex() : i;
            if (i == -1) {
                j = mediaSessionImpl.getPlayerWrapper().getCurrentPosition();
            }
            return mediaSessionImpl.onSetMediaItemsOnHandler(controllerInfo, immutableListFromBundleList, currentMediaItemIndex, j);
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setPlaylistMetadata(IMediaController iMediaController, int i, final Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 19, sendSessionResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda102
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$setPlaylistMetadata$41(bundle, mediaSessionImpl, controllerInfo, i2);
            }
        }));
    }

    static /* synthetic */ ListenableFuture lambda$setPlaylistMetadata$41(Bundle bundle, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            mediaSessionImpl.getPlayerWrapper().setPlaylistMetadata(MediaMetadata.fromBundle(bundle, controllerInfo.getInterfaceVersion()));
            return Futures.immediateFuture(new SessionResult(0));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaMetadata", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void addMediaItem(IMediaController iMediaController, int i, final Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda79
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$addMediaItem$42(bundle, mediaSessionImpl, controllerInfo, i2);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda80
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                playerWrapper.addMediaItems(list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$addMediaItem$42(Bundle bundle, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, ImmutableList.of(MediaItem.fromBundle(bundle, controllerInfo.getInterfaceVersion())));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void addMediaItemWithIndex(IMediaController iMediaController, int i, final int i2, final Bundle bundle) {
        if (iMediaController == null || bundle == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda34
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i3) {
                return MediaSessionStub.lambda$addMediaItemWithIndex$44(bundle, mediaSessionImpl, controllerInfo, i3);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda35
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                this.f$0.m10041x724eca09(i2, playerWrapper, controllerInfo, list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$addMediaItemWithIndex$44(Bundle bundle, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, ImmutableList.of(MediaItem.fromBundle(bundle, controllerInfo.getInterfaceVersion())));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    /* JADX INFO: renamed from: lambda$addMediaItemWithIndex$45$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10041x724eca09(int i, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
        playerWrapper.addMediaItems(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), list);
    }

    @Override // androidx.media3.session.IMediaSession
    public void addMediaItems(IMediaController iMediaController, int i, final IBinder iBinder) {
        if (iMediaController == null || iBinder == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda77
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return MediaSessionStub.lambda$addMediaItems$47(iBinder, mediaSessionImpl, controllerInfo, i2);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda78
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                playerWrapper.addMediaItems(list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$addMediaItems$47(IBinder iBinder, MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, BundleCollectionUtil.fromBundleList(new Function() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda26
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return MediaItem.fromBundle((Bundle) obj, controllerInfo.getInterfaceVersion());
                }
            }, BundleListRetriever.getList(iBinder)));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void addMediaItemsWithIndex(IMediaController iMediaController, int i, final int i2, final IBinder iBinder) {
        if (iMediaController == null || iBinder == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda49
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i3) {
                return MediaSessionStub.lambda$addMediaItemsWithIndex$50(iBinder, mediaSessionImpl, controllerInfo, i3);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda50
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                this.f$0.m10042x85a47e01(i2, playerWrapper, controllerInfo, list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$addMediaItemsWithIndex$50(IBinder iBinder, MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, BundleCollectionUtil.fromBundleList(new Function() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda31
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return MediaItem.fromBundle((Bundle) obj, controllerInfo.getInterfaceVersion());
                }
            }, BundleListRetriever.getList(iBinder)));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    /* JADX INFO: renamed from: lambda$addMediaItemsWithIndex$51$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10042x85a47e01(int i, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
        playerWrapper.addMediaItems(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), list);
    }

    @Override // androidx.media3.session.IMediaSession
    public void removeMediaItem(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultSuccess(new ControllerPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda85
            @Override // androidx.media3.session.MediaSessionStub.ControllerPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
                this.f$0.m10053x51f9524a(i2, playerWrapper, controllerInfo);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$removeMediaItem$52$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10053x51f9524a(int i, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
        playerWrapper.removeMediaItem(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i));
    }

    @Override // androidx.media3.session.IMediaSession
    public void removeMediaItems(IMediaController iMediaController, int i, final int i2, final int i3) {
        if (iMediaController == null || i2 < 0 || i3 < i2) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultSuccess(new ControllerPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda0
            @Override // androidx.media3.session.MediaSessionStub.ControllerPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
                this.f$0.m10054x1578d7f0(i2, i3, playerWrapper, controllerInfo);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$removeMediaItems$53$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10054x1578d7f0(int i, int i2, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo) {
        playerWrapper.removeMediaItems(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i2));
    }

    @Override // androidx.media3.session.IMediaSession
    public void clearMediaItems(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda7
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).clearMediaItems();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void moveMediaItem(IMediaController iMediaController, int i, final int i2, final int i3) {
        if (iMediaController == null || i2 < 0 || i3 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda105
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).moveMediaItem(i2, i3);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void moveMediaItems(IMediaController iMediaController, int i, final int i2, final int i3, final int i4) {
        if (iMediaController == null || i2 < 0 || i3 < i2 || i4 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda62
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).moveMediaItems(i2, i3, i4);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void replaceMediaItem(IMediaController iMediaController, int i, final int i2, final Bundle bundle) {
        if (iMediaController == null || bundle == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda42
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i3) {
                return MediaSessionStub.lambda$replaceMediaItem$56(bundle, mediaSessionImpl, controllerInfo, i3);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda43
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                this.f$0.m10055x520152cf(i2, playerWrapper, controllerInfo, list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$replaceMediaItem$56(Bundle bundle, MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, ImmutableList.of(MediaItem.fromBundle(bundle, controllerInfo.getInterfaceVersion())));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    /* JADX INFO: renamed from: lambda$replaceMediaItem$57$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10055x520152cf(int i, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
        if (list.size() == 1) {
            playerWrapper.replaceMediaItem(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), (MediaItem) list.get(0));
        } else {
            playerWrapper.replaceMediaItems(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i + 1), list);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void replaceMediaItems(IMediaController iMediaController, int i, final int i2, final int i3, final IBinder iBinder) {
        if (iMediaController == null || iBinder == null || i2 < 0 || i3 < i2) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 20, sendSessionResultWhenReady(handleMediaItemsWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda15
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i4) {
                return MediaSessionStub.lambda$replaceMediaItems$59(iBinder, mediaSessionImpl, controllerInfo, i4);
            }
        }, new MediaItemPlayerTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda16
            @Override // androidx.media3.session.MediaSessionStub.MediaItemPlayerTask
            public final void run(PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
                this.f$0.m10056x6b3b8daa(i2, i3, playerWrapper, controllerInfo, list);
            }
        })));
    }

    static /* synthetic */ ListenableFuture lambda$replaceMediaItems$59(IBinder iBinder, MediaSessionImpl mediaSessionImpl, final MediaSession.ControllerInfo controllerInfo, int i) {
        try {
            return mediaSessionImpl.onAddMediaItemsOnHandler(controllerInfo, BundleCollectionUtil.fromBundleList(new Function() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda89
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return MediaItem.fromBundle((Bundle) obj, controllerInfo.getInterfaceVersion());
                }
            }, BundleListRetriever.getList(iBinder)));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for MediaItem", e);
            return Futures.immediateFailedFuture(e);
        }
    }

    /* JADX INFO: renamed from: lambda$replaceMediaItems$60$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10056x6b3b8daa(int i, int i2, PlayerWrapper playerWrapper, MediaSession.ControllerInfo controllerInfo, List list) {
        playerWrapper.replaceMediaItems(maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i), maybeCorrectMediaItemIndex(controllerInfo, playerWrapper, i2), list);
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToPreviousMediaItem(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 6, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda61
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekToPreviousMediaItem();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToNextMediaItem(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 8, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda38
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekToNextMediaItem();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToPrevious(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda4
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.seekToPreviousForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void seekToPreviousForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 7, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda48
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekToPrevious();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void seekToNext(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchPlayerCommand(iMediaController, i, new PlayerCommandTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda91
            @Override // androidx.media3.session.MediaSessionStub.PlayerCommandTask
            public final void run(MediaSession.ControllerInfo controllerInfo, int i2) {
                this.f$0.seekToNextForControllerInfo(controllerInfo, i2);
            }
        });
    }

    public void seekToNextForControllerInfo(MediaSession.ControllerInfo controllerInfo, int i) {
        m10044xe7745087(controllerInfo, i, 9, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda70
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).seekToNext();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setRepeatMode(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null) {
            return;
        }
        if (i2 == 2 || i2 == 0 || i2 == 1) {
            dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 15, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda75
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    ((PlayerWrapper) obj).setRepeatMode(i2);
                }
            }));
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setShuffleModeEnabled(IMediaController iMediaController, int i, final boolean z) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 14, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda87
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setShuffleModeEnabled(z);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setVideoSurface(IMediaController iMediaController, int i, final Surface surface) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 27, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda93
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                this.f$0.m10060x686f1ceb(surface, (PlayerWrapper) obj);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$setVideoSurface$63$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10060x686f1ceb(Surface surface, PlayerWrapper playerWrapper) {
        if (((MediaSessionImpl) Preconditions.checkNotNull(this.sessionImpl.get())).shouldUseLegacySurfaceHandling()) {
            playerWrapper.setVideoSurface(surface);
            return;
        }
        if (surface == null) {
            playerWrapper.setVideoSurfaceHolder(null);
            this.surfaceHolderWithSize = null;
        } else {
            SurfaceHolderWithSize surfaceHolderWithSize = new SurfaceHolderWithSize(surface);
            this.surfaceHolderWithSize = surfaceHolderWithSize;
            playerWrapper.setVideoSurfaceHolder(surfaceHolderWithSize);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setVideoSurfaceWithSize(IMediaController iMediaController, int i, final Surface surface, final int i2, final int i3) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 27, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda29
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                this.f$0.m10061x67427291(surface, i2, i3, (PlayerWrapper) obj);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$setVideoSurfaceWithSize$64$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10061x67427291(Surface surface, int i, int i2, PlayerWrapper playerWrapper) {
        if (((MediaSessionImpl) Preconditions.checkNotNull(this.sessionImpl.get())).shouldUseLegacySurfaceHandling()) {
            playerWrapper.setVideoSurface(surface);
            return;
        }
        if (surface == null) {
            playerWrapper.setVideoSurfaceHolder(null);
            this.surfaceHolderWithSize = null;
        } else {
            SurfaceHolderWithSize surfaceHolderWithSize = new SurfaceHolderWithSize(surface, i, i2);
            this.surfaceHolderWithSize = surfaceHolderWithSize;
            playerWrapper.setVideoSurfaceHolder(surfaceHolderWithSize);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void onSurfaceSizeChanged(IMediaController iMediaController, int i, final int i2, final int i3) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 27, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda37
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                this.f$0.m10050x6b38a5d4(i2, i3, (PlayerWrapper) obj);
            }
        }));
    }

    /* JADX INFO: renamed from: lambda$onSurfaceSizeChanged$65$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10050x6b38a5d4(int i, int i2, PlayerWrapper playerWrapper) {
        SurfaceHolderWithSize surfaceHolderWithSize;
        if (((MediaSessionImpl) Preconditions.checkNotNull(this.sessionImpl.get())).shouldUseLegacySurfaceHandling() || (surfaceHolderWithSize = this.surfaceHolderWithSize) == null) {
            return;
        }
        surfaceHolderWithSize.setFixedSize(i, i2);
    }

    @Override // androidx.media3.session.IMediaSession
    public void setVolume(IMediaController iMediaController, int i, final float f) {
        if (iMediaController == null || f < 0.0f || f > 1.0f) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 24, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda86
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setVolume(f);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void mute(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 24, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda14
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).mute();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void unmute(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 24, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda90
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).unmute();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setDeviceVolume(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 25, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda3
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setDeviceVolume(i2);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setDeviceVolumeWithFlags(IMediaController iMediaController, int i, final int i2, final int i3) {
        if (iMediaController == null || i2 < 0) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 33, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda73
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setDeviceVolume(i2, i3);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void increaseDeviceVolume(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 26, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda40
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).increaseDeviceVolume();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void increaseDeviceVolumeWithFlags(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 34, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda53
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).increaseDeviceVolume(i2);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void decreaseDeviceVolume(IMediaController iMediaController, int i) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 26, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda63
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).decreaseDeviceVolume();
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void decreaseDeviceVolumeWithFlags(IMediaController iMediaController, int i, final int i2) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 34, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda41
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).decreaseDeviceVolume(i2);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setDeviceMuted(IMediaController iMediaController, int i, final boolean z) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 26, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda45
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setDeviceMuted(z);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setDeviceMutedWithFlags(IMediaController iMediaController, int i, final boolean z, final int i2) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 34, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda101
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setDeviceMuted(z, i2);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void setAudioAttributes(IMediaController iMediaController, int i, Bundle bundle, final boolean z) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        try {
            final AudioAttributes audioAttributesFromBundle = AudioAttributes.fromBundle(bundle);
            dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 35, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda76
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    ((PlayerWrapper) obj).setAudioAttributes(audioAttributesFromBundle, z);
                }
            }));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for AudioAttributes", e);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setPlayWhenReady(IMediaController iMediaController, int i, final boolean z) {
        if (iMediaController == null) {
            return;
        }
        dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 1, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda21
            @Override // androidx.media3.common.util.Consumer
            public final void accept(Object obj) {
                ((PlayerWrapper) obj).setPlayWhenReady(z);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void flushCommandQueue(IMediaController iMediaController) {
        if (iMediaController == null) {
            return;
        }
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null && !mediaSessionImpl.isReleased()) {
                final IBinder iBinderAsBinder = iMediaController.asBinder();
                postOrRunOnApplicationHandler(new Runnable() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda60
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m10048x73e7a6de(iBinderAsBinder);
                    }
                });
            }
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    /* JADX INFO: renamed from: lambda$flushCommandQueue$77$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10048x73e7a6de(IBinder iBinder) {
        MediaSession.ControllerInfo controller = this.connectedControllersManager.getController(iBinder);
        if (controller != null) {
            this.connectedControllersManager.flushCommandQueue(controller);
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void setTrackSelectionParameters(IMediaController iMediaController, int i, Bundle bundle) {
        if (iMediaController == null || bundle == null) {
            return;
        }
        try {
            final TrackSelectionParameters trackSelectionParametersFromBundle = TrackSelectionParameters.fromBundle(bundle);
            dispatchAndQueueSessionTaskWithPlayerCommand(iMediaController, i, 29, sendSessionResultSuccess((Consumer<PlayerWrapper>) new Consumer() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda30
                @Override // androidx.media3.common.util.Consumer
                public final void accept(Object obj) {
                    this.f$0.m10059x86c2d9e0(trackSelectionParametersFromBundle, (PlayerWrapper) obj);
                }
            }));
        } catch (RuntimeException e) {
            Log.w(TAG, "Ignoring malformed Bundle for TrackSelectionParameters", e);
        }
    }

    /* JADX INFO: renamed from: lambda$setTrackSelectionParameters$78$androidx-media3-session-MediaSessionStub, reason: not valid java name */
    /* synthetic */ void m10059x86c2d9e0(TrackSelectionParameters trackSelectionParameters, PlayerWrapper playerWrapper) {
        playerWrapper.setTrackSelectionParameters(updateOverridesUsingUniqueTrackGroupIds(trackSelectionParameters));
    }

    @Override // androidx.media3.session.IMediaSession
    public void getLibraryRoot(IMediaController iMediaController, int i, Bundle bundle) {
        final MediaLibraryService.LibraryParams libraryParamsFromBundle;
        if (iMediaController == null) {
            return;
        }
        if (bundle == null) {
            libraryParamsFromBundle = null;
        } else {
            try {
                libraryParamsFromBundle = MediaLibraryService.LibraryParams.fromBundle(bundle);
            } catch (RuntimeException e) {
                Log.w(TAG, "Ignoring malformed Bundle for LibraryParams", e);
                return;
            }
        }
        dispatchSessionTaskWithSessionCommand(iMediaController, i, 50000, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda94
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return ((MediaLibrarySessionImpl) mediaSessionImpl).onGetLibraryRootOnHandler(controllerInfo, libraryParamsFromBundle);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void getItem(IMediaController iMediaController, int i, final String str) {
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "getItem(): Ignoring empty mediaId");
        } else {
            dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_GET_ITEM, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda66
                @Override // androidx.media3.session.MediaSessionStub.SessionTask
                public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                    return ((MediaLibrarySessionImpl) mediaSessionImpl).onGetItemOnHandler(controllerInfo, str);
                }
            }));
        }
    }

    @Override // androidx.media3.session.IMediaSession
    public void getChildren(IMediaController iMediaController, int i, final String str, final int i2, final int i3, Bundle bundle) {
        final MediaLibraryService.LibraryParams libraryParamsFromBundle;
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "getChildren(): Ignoring empty parentId");
            return;
        }
        if (i2 < 0) {
            Log.w(TAG, "getChildren(): Ignoring negative page");
            return;
        }
        if (i3 < 1) {
            Log.w(TAG, "getChildren(): Ignoring pageSize less than 1");
            return;
        }
        if (bundle == null) {
            libraryParamsFromBundle = null;
        } else {
            try {
                libraryParamsFromBundle = MediaLibraryService.LibraryParams.fromBundle(bundle);
            } catch (RuntimeException e) {
                Log.w(TAG, "Ignoring malformed Bundle for LibraryParams", e);
                return;
            }
        }
        dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_GET_CHILDREN, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda12
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i4) {
                return ((MediaLibrarySessionImpl) mediaSessionImpl).onGetChildrenOnHandler(controllerInfo, str, i2, i3, libraryParamsFromBundle);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void search(IMediaController iMediaController, int i, final String str, Bundle bundle) {
        final MediaLibraryService.LibraryParams libraryParamsFromBundle;
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "search(): Ignoring empty query");
            return;
        }
        if (bundle == null) {
            libraryParamsFromBundle = null;
        } else {
            try {
                libraryParamsFromBundle = MediaLibraryService.LibraryParams.fromBundle(bundle);
            } catch (RuntimeException e) {
                Log.w(TAG, "Ignoring malformed Bundle for LibraryParams", e);
                return;
            }
        }
        dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_SEARCH, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda8
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return ((MediaLibrarySessionImpl) mediaSessionImpl).onSearchOnHandler(controllerInfo, str, libraryParamsFromBundle);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void getSearchResult(IMediaController iMediaController, int i, final String str, final int i2, final int i3, Bundle bundle) {
        final MediaLibraryService.LibraryParams libraryParamsFromBundle;
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "getSearchResult(): Ignoring empty query");
            return;
        }
        if (i2 < 0) {
            Log.w(TAG, "getSearchResult(): Ignoring negative page");
            return;
        }
        if (i3 < 1) {
            Log.w(TAG, "getSearchResult(): Ignoring pageSize less than 1");
            return;
        }
        if (bundle == null) {
            libraryParamsFromBundle = null;
        } else {
            try {
                libraryParamsFromBundle = MediaLibraryService.LibraryParams.fromBundle(bundle);
            } catch (RuntimeException e) {
                Log.w(TAG, "Ignoring malformed Bundle for LibraryParams", e);
                return;
            }
        }
        dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_GET_SEARCH_RESULT, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda83
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i4) {
                return ((MediaLibrarySessionImpl) mediaSessionImpl).onGetSearchResultOnHandler(controllerInfo, str, i2, i3, libraryParamsFromBundle);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void subscribe(IMediaController iMediaController, int i, final String str, Bundle bundle) {
        final MediaLibraryService.LibraryParams libraryParamsFromBundle;
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "subscribe(): Ignoring empty parentId");
            return;
        }
        if (bundle == null) {
            libraryParamsFromBundle = null;
        } else {
            try {
                libraryParamsFromBundle = MediaLibraryService.LibraryParams.fromBundle(bundle);
            } catch (RuntimeException e) {
                Log.w(TAG, "Ignoring malformed Bundle for LibraryParams", e);
                return;
            }
        }
        dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_SUBSCRIBE, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda104
            @Override // androidx.media3.session.MediaSessionStub.SessionTask
            public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                return ((MediaLibrarySessionImpl) mediaSessionImpl).onSubscribeOnHandler(controllerInfo, str, libraryParamsFromBundle);
            }
        }));
    }

    @Override // androidx.media3.session.IMediaSession
    public void unsubscribe(IMediaController iMediaController, int i, final String str) {
        if (iMediaController == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            Log.w(TAG, "unsubscribe(): Ignoring empty parentId");
        } else {
            dispatchSessionTaskWithSessionCommand(iMediaController, i, SessionCommand.COMMAND_CODE_LIBRARY_UNSUBSCRIBE, sendLibraryResultWhenReady(new SessionTask() { // from class: androidx.media3.session.MediaSessionStub$$ExternalSyntheticLambda11
                @Override // androidx.media3.session.MediaSessionStub.SessionTask
                public final Object run(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i2) {
                    return ((MediaLibrarySessionImpl) mediaSessionImpl).onUnsubscribeOnHandler(controllerInfo, str);
                }
            }));
        }
    }

    PlayerInfo updatePlayerInfoWithUniqueTrackGroupIds(PlayerInfo playerInfo) {
        ImmutableList<Tracks.Group> groups = playerInfo.currentTracks.getGroups();
        generateAndCacheUniqueTrackGroupIds(groups);
        ImmutableList.Builder builder = ImmutableList.builder();
        for (int i = 0; i < groups.size(); i++) {
            Tracks.Group group = groups.get(i);
            builder.add(group.copyWithMediaTrackGroup(updateTrackGroupWithUniqueIds(group.getMediaTrackGroup())));
        }
        PlayerInfo playerInfoCopyWithCurrentTracks = playerInfo.copyWithCurrentTracks(new Tracks(builder.build()));
        if (playerInfoCopyWithCurrentTracks.trackSelectionParameters.overrides.isEmpty()) {
            return playerInfoCopyWithCurrentTracks;
        }
        TrackSelectionParameters.Builder builderClearOverrides = playerInfoCopyWithCurrentTracks.trackSelectionParameters.buildUpon().clearOverrides();
        UnmodifiableIterator<TrackSelectionOverride> it = playerInfoCopyWithCurrentTracks.trackSelectionParameters.overrides.values().iterator();
        while (it.hasNext()) {
            TrackSelectionOverride next = it.next();
            builderClearOverrides.addOverride(new TrackSelectionOverride(updateTrackGroupWithUniqueIds(next.mediaTrackGroup), next.trackIndices));
        }
        return playerInfoCopyWithCurrentTracks.copyWithTrackSelectionParameters(builderClearOverrides.build());
    }

    private void generateAndCacheUniqueTrackGroupIds(ImmutableList<Tracks.Group> immutableList) {
        ImmutableBiMap.Builder builder = ImmutableBiMap.builder();
        ImmutableMap.Builder builder2 = ImmutableMap.builder();
        for (int i = 0; i < immutableList.size(); i++) {
            TrackGroup mediaTrackGroup = immutableList.get(i).getMediaTrackGroup();
            String strGenerateUniqueTrackGroupId = this.trackGroupIdMap.get(mediaTrackGroup);
            if (strGenerateUniqueTrackGroupId == null) {
                strGenerateUniqueTrackGroupId = generateUniqueTrackGroupId(mediaTrackGroup);
            }
            builder.put(mediaTrackGroup, strGenerateUniqueTrackGroupId);
            builder2.put(mediaTrackGroup.id, strGenerateUniqueTrackGroupId);
        }
        this.trackGroupIdMap = builder.buildOrThrow();
        this.trackGroupOriginalToUniqueIdMap = builder2.buildKeepingLast();
    }

    private TrackGroup updateTrackGroupWithUniqueIds(TrackGroup trackGroup) {
        String str = this.trackGroupIdMap.get(trackGroup);
        if (str == null) {
            str = trackGroup.id;
        }
        for (int i = 0; i < trackGroup.length; i++) {
            if (trackGroup.getFormat(i).primaryTrackGroupId != null) {
                Format[] formatArr = new Format[trackGroup.length];
                for (int i2 = 0; i2 < trackGroup.length; i2++) {
                    Format format = trackGroup.getFormat(i2);
                    String str2 = format.primaryTrackGroupId != null ? this.trackGroupOriginalToUniqueIdMap.get(format.primaryTrackGroupId) : null;
                    if (str2 != null) {
                        formatArr[i2] = format.buildUpon().setPrimaryTrackGroupId(str2).build();
                    } else {
                        formatArr[i2] = format;
                    }
                }
                return new TrackGroup(str, formatArr);
            }
        }
        return trackGroup.copyWithId(str);
    }

    private TrackSelectionParameters updateOverridesUsingUniqueTrackGroupIds(TrackSelectionParameters trackSelectionParameters) {
        if (trackSelectionParameters.overrides.isEmpty()) {
            return trackSelectionParameters;
        }
        TrackSelectionParameters.Builder builderClearOverrides = trackSelectionParameters.buildUpon().clearOverrides();
        UnmodifiableIterator<TrackSelectionOverride> it = trackSelectionParameters.overrides.values().iterator();
        while (it.hasNext()) {
            TrackSelectionOverride next = it.next();
            TrackGroup trackGroup = this.trackGroupIdMap.inverse().get(next.mediaTrackGroup.id);
            if (trackGroup != null && next.mediaTrackGroup.length == trackGroup.length) {
                builderClearOverrides.addOverride(new TrackSelectionOverride(trackGroup, next.trackIndices));
            } else {
                builderClearOverrides.addOverride(next);
            }
        }
        return builderClearOverrides.build();
    }

    private String generateUniqueTrackGroupId(TrackGroup trackGroup) {
        StringBuilder sb = new StringBuilder();
        int i = this.nextUniqueTrackGroupIdPrefix;
        this.nextUniqueTrackGroupIdPrefix = i + 1;
        sb.append(Util.intToStringMaxRadix(i));
        sb.append("-");
        sb.append(trackGroup.id);
        return sb.toString();
    }

    PlayerInfo updatePlayerInfoWithUniqueTimelineUids(PlayerInfo playerInfo) {
        Timeline timeline = playerInfo.timeline;
        if (timeline.isEmpty()) {
            return playerInfo;
        }
        Timeline timelineUpdateTimelineWithUniqueUids = updateTimelineWithUniqueUids(timeline, playerInfo);
        SessionPositionInfo sessionPositionInfoCopyWithUniqueUids = copyWithUniqueUids(playerInfo.sessionPositionInfo);
        Player.PositionInfo positionInfoCopyWithUniqueUids = copyWithUniqueUids(playerInfo.oldPositionInfo);
        return new PlayerInfo.Builder(playerInfo).setTimeline(timelineUpdateTimelineWithUniqueUids).setSessionPositionInfo(sessionPositionInfoCopyWithUniqueUids).setOldPositionInfo(positionInfoCopyWithUniqueUids).setNewPositionInfo(copyWithUniqueUids(playerInfo.newPositionInfo)).build();
    }

    private Timeline updateTimelineWithUniqueUids(Timeline timeline, PlayerInfo playerInfo) {
        Timeline timeline2;
        if (Objects.equals(this.lastOriginalTimeline, timeline) && (timeline2 = this.lastUidMappingTimeline) != null) {
            return timeline2;
        }
        generateAndCacheUniqueTimelineUids(timeline, playerInfo);
        this.lastOriginalTimeline = timeline;
        UidMappingTimeline uidMappingTimeline = new UidMappingTimeline(timeline, this.windowUidMap, this.periodUidMap);
        this.lastUidMappingTimeline = uidMappingTimeline;
        return uidMappingTimeline;
    }

    private void generateAndCacheUniqueTimelineUids(Timeline timeline, PlayerInfo playerInfo) {
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        Timeline.Window window = new Timeline.Window();
        for (int i = 0; i < timeline.getWindowCount(); i++) {
            timeline.getWindow(i, window);
            if (window.uid != null && !map.containsKey(window.uid)) {
                String strGenerateUniqueTimelineUid = this.windowUidMap.get(window.uid);
                Object obj = window.uid;
                if (strGenerateUniqueTimelineUid == null) {
                    strGenerateUniqueTimelineUid = generateUniqueTimelineUid();
                }
                map.put(obj, strGenerateUniqueTimelineUid);
            }
        }
        Timeline.Period period = new Timeline.Period();
        for (int i2 = 0; i2 < timeline.getPeriodCount(); i2++) {
            timeline.getPeriod(i2, period, true);
            if (period.uid != null && !map2.containsKey(period.uid)) {
                String strGenerateUniqueTimelineUid2 = this.periodUidMap.get(period.uid);
                Object obj2 = period.uid;
                if (strGenerateUniqueTimelineUid2 == null) {
                    strGenerateUniqueTimelineUid2 = generateUniqueTimelineUid();
                }
                map2.put(obj2, strGenerateUniqueTimelineUid2);
            }
            if (period.id != null && !map2.containsKey(period.id)) {
                String strGenerateUniqueTimelineUid3 = this.periodUidMap.get(period.id);
                Object obj3 = period.id;
                if (strGenerateUniqueTimelineUid3 == null) {
                    strGenerateUniqueTimelineUid3 = generateUniqueTimelineUid();
                }
                map2.put(obj3, strGenerateUniqueTimelineUid3);
            }
        }
        retainPositionInfoWindowUids(playerInfo.sessionPositionInfo.positionInfo, map);
        retainPositionInfoWindowUids(playerInfo.oldPositionInfo, map);
        retainPositionInfoWindowUids(playerInfo.newPositionInfo, map);
        retainPositionInfoPeriodUids(playerInfo.sessionPositionInfo.positionInfo, map2);
        retainPositionInfoPeriodUids(playerInfo.oldPositionInfo, map2);
        retainPositionInfoPeriodUids(playerInfo.newPositionInfo, map2);
        this.windowUidMap = ImmutableBiMap.copyOf((Map) map);
        this.periodUidMap = ImmutableBiMap.copyOf((Map) map2);
    }

    private void retainPositionInfoWindowUids(Player.PositionInfo positionInfo, Map<Object, String> map) {
        String str;
        if (positionInfo.windowUid == null || map.containsKey(positionInfo.windowUid) || (str = this.windowUidMap.get(positionInfo.windowUid)) == null) {
            return;
        }
        map.put(positionInfo.windowUid, str);
    }

    private void retainPositionInfoPeriodUids(Player.PositionInfo positionInfo, Map<Object, String> map) {
        String str;
        if (positionInfo.periodUid == null || map.containsKey(positionInfo.periodUid) || (str = this.periodUidMap.get(positionInfo.periodUid)) == null) {
            return;
        }
        map.put(positionInfo.periodUid, str);
    }

    private String generateUniqueTimelineUid() {
        int i = this.nextUniqueTimelineUidPrefix;
        this.nextUniqueTimelineUidPrefix = i + 1;
        return Util.intToStringMaxRadix(i);
    }

    private Player.PositionInfo copyWithUniqueUids(Player.PositionInfo positionInfo) {
        Object uniqueWindowUid;
        Object obj;
        if (positionInfo.windowUid == null) {
            uniqueWindowUid = null;
            obj = null;
        } else {
            uniqueWindowUid = getUniqueWindowUid(positionInfo.windowUid);
            obj = null;
        }
        int i = positionInfo.mediaItemIndex;
        Object uniquePeriodUid = obj;
        MediaItem mediaItem = positionInfo.mediaItem;
        if (positionInfo.periodUid != null) {
            uniquePeriodUid = getUniquePeriodUid(positionInfo.periodUid);
        }
        return new Player.PositionInfo(uniqueWindowUid, i, mediaItem, uniquePeriodUid, positionInfo.periodIndex, positionInfo.positionMs, positionInfo.contentPositionMs, positionInfo.adGroupIndex, positionInfo.adIndexInAdGroup);
    }

    private SessionPositionInfo copyWithUniqueUids(SessionPositionInfo sessionPositionInfo) {
        return new SessionPositionInfo(copyWithUniqueUids(sessionPositionInfo.positionInfo), sessionPositionInfo.isPlayingAd, sessionPositionInfo.eventTimeMs, sessionPositionInfo.durationMs, sessionPositionInfo.bufferedPositionMs, sessionPositionInfo.bufferedPercentage, sessionPositionInfo.totalBufferedDurationMs, sessionPositionInfo.currentLiveOffsetMs, sessionPositionInfo.contentDurationMs, sessionPositionInfo.contentBufferedPositionMs);
    }

    private Object getUniqueWindowUid(Object obj) {
        String str = this.windowUidMap.get(obj);
        return str == null ? obj : str;
    }

    private Object getUniquePeriodUid(Object obj) {
        String str = this.periodUidMap.get(obj);
        return str == null ? obj : str;
    }

    static final class UidMappingTimeline extends Timeline {
        private final ImmutableBiMap<Object, String> periodUidMap;
        private final Timeline timeline;
        private final ImmutableBiMap<Object, String> windowUidMap;

        UidMappingTimeline(Timeline timeline, ImmutableBiMap<Object, String> immutableBiMap, ImmutableBiMap<Object, String> immutableBiMap2) {
            this.timeline = timeline;
            this.windowUidMap = immutableBiMap;
            this.periodUidMap = immutableBiMap2;
        }

        @Override // androidx.media3.common.Timeline
        public int getWindowCount() {
            return this.timeline.getWindowCount();
        }

        @Override // androidx.media3.common.Timeline
        public Timeline.Window getWindow(int i, Timeline.Window window, long j) {
            String str;
            this.timeline.getWindow(i, window, j);
            if (window.uid != null && (str = this.windowUidMap.get(window.uid)) != null) {
                window.uid = str;
            }
            return window;
        }

        @Override // androidx.media3.common.Timeline
        public int getPeriodCount() {
            return this.timeline.getPeriodCount();
        }

        @Override // androidx.media3.common.Timeline
        public Timeline.Period getPeriod(int i, Timeline.Period period, boolean z) {
            String str;
            String str2;
            this.timeline.getPeriod(i, period, z);
            if (z) {
                if (period.id != null && (str2 = this.periodUidMap.get(period.id)) != null) {
                    period.id = str2;
                }
                if (period.uid != null && (str = this.periodUidMap.get(period.uid)) != null) {
                    period.uid = str;
                }
            }
            return period;
        }

        @Override // androidx.media3.common.Timeline
        public int getIndexOfPeriod(Object obj) {
            Object obj2;
            if ((obj instanceof String) && (obj2 = this.periodUidMap.inverse().get(obj)) != null) {
                return this.timeline.getIndexOfPeriod(obj2);
            }
            return this.timeline.getIndexOfPeriod(obj);
        }

        @Override // androidx.media3.common.Timeline
        public Object getUidOfPeriod(int i) {
            Object uidOfPeriod = this.timeline.getUidOfPeriod(i);
            String str = this.periodUidMap.get(uidOfPeriod);
            return str == null ? uidOfPeriod : str;
        }

        @Override // androidx.media3.common.Timeline
        public int getPreviousWindowIndex(int i, int i2, boolean z) {
            return this.timeline.getPreviousWindowIndex(i, i2, z);
        }

        @Override // androidx.media3.common.Timeline
        public int getNextWindowIndex(int i, int i2, boolean z) {
            return this.timeline.getNextWindowIndex(i, i2, z);
        }

        @Override // androidx.media3.common.Timeline
        public int getLastWindowIndex(boolean z) {
            return this.timeline.getLastWindowIndex(z);
        }

        @Override // androidx.media3.common.Timeline
        public int getFirstWindowIndex(boolean z) {
            return this.timeline.getFirstWindowIndex(z);
        }
    }

    static final class Controller2Cb implements MediaSession.ControllerCb {
        private final int controllerInterfaceVersion;
        private final IMediaController iController;

        public Controller2Cb(IMediaController iMediaController, int i) {
            this.iController = iMediaController;
            this.controllerInterfaceVersion = i;
        }

        public IBinder getCallbackBinder() {
            return this.iController.asBinder();
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onSessionResult(int i, SessionResult sessionResult) throws RemoteException {
            this.iController.onSessionResult(i, sessionResult.toBundle());
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onLibraryResult(int i, LibraryResult<?> libraryResult) throws RemoteException {
            this.iController.onLibraryResult(i, libraryResult.toBundle(this.controllerInterfaceVersion));
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onPlayerInfoChanged(int i, PlayerInfo playerInfo, Player.Commands commands, boolean z, boolean z2) throws RemoteException {
            Bundle bundleForRemoteProcess;
            Preconditions.checkState(this.controllerInterfaceVersion != 0);
            boolean z3 = z || !commands.contains(17);
            boolean z4 = z2 || !commands.contains(30);
            if (this.controllerInterfaceVersion >= 2) {
                PlayerInfo playerInfoFilterByAvailableCommands = playerInfo.filterByAvailableCommands(commands, z, z2);
                if (this.iController instanceof MediaControllerStub) {
                    bundleForRemoteProcess = playerInfoFilterByAvailableCommands.toBundleInProcess();
                } else {
                    bundleForRemoteProcess = playerInfoFilterByAvailableCommands.toBundleForRemoteProcess(this.controllerInterfaceVersion);
                }
                this.iController.onPlayerInfoChangedWithExclusions(i, bundleForRemoteProcess, new PlayerInfo.BundlingExclusions(z3, z4).toBundle());
                return;
            }
            this.iController.onPlayerInfoChanged(i, playerInfo.filterByAvailableCommands(commands, z, true).toBundleForRemoteProcess(this.controllerInterfaceVersion), z3);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void setCustomLayout(int i, List<CommandButton> list) throws RemoteException {
            this.iController.onSetCustomLayout(i, BundleCollectionUtil.toBundleList(list, new Function() { // from class: androidx.media3.session.MediaSessionStub$Controller2Cb$$ExternalSyntheticLambda0
                @Override // com.google.common.base.Function
                public final Object apply(Object obj) {
                    return this.f$0.m10062x9d16f7ba((CommandButton) obj);
                }
            }));
        }

        /* JADX INFO: renamed from: lambda$setCustomLayout$0$androidx-media3-session-MediaSessionStub$Controller2Cb, reason: not valid java name */
        /* synthetic */ Bundle m10062x9d16f7ba(CommandButton commandButton) {
            return commandButton.toBundle(this.controllerInterfaceVersion);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void setMediaButtonPreferences(int i, List<CommandButton> list) throws RemoteException {
            if (this.controllerInterfaceVersion >= 7) {
                this.iController.onSetMediaButtonPreferences(i, BundleCollectionUtil.toBundleList(list, new Function() { // from class: androidx.media3.session.MediaSessionStub$Controller2Cb$$ExternalSyntheticLambda1
                    @Override // com.google.common.base.Function
                    public final Object apply(Object obj) {
                        return this.f$0.m10063x9ff123d2((CommandButton) obj);
                    }
                }));
            } else {
                this.iController.onSetCustomLayout(i, BundleCollectionUtil.toBundleList(CommandButton.getCustomLayoutFromMediaButtonPreferences(list, true, true, 10), new Function() { // from class: androidx.media3.session.MediaSessionStub$Controller2Cb$$ExternalSyntheticLambda2
                    @Override // com.google.common.base.Function
                    public final Object apply(Object obj) {
                        return this.f$0.m10064xa12776b1((CommandButton) obj);
                    }
                }));
            }
        }

        /* JADX INFO: renamed from: lambda$setMediaButtonPreferences$1$androidx-media3-session-MediaSessionStub$Controller2Cb, reason: not valid java name */
        /* synthetic */ Bundle m10063x9ff123d2(CommandButton commandButton) {
            return commandButton.toBundle(this.controllerInterfaceVersion);
        }

        /* JADX INFO: renamed from: lambda$setMediaButtonPreferences$2$androidx-media3-session-MediaSessionStub$Controller2Cb, reason: not valid java name */
        /* synthetic */ Bundle m10064xa12776b1(CommandButton commandButton) {
            return commandButton.toBundle(this.controllerInterfaceVersion);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onSessionActivityChanged(int i, PendingIntent pendingIntent) throws RemoteException {
            this.iController.onSessionActivityChanged(i, pendingIntent);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onAvailableCommandsChangedFromSession(int i, SessionCommands sessionCommands, Player.Commands commands) throws RemoteException {
            this.iController.onAvailableCommandsChangedFromSession(i, sessionCommands.toBundle(), commands.toBundle());
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onAvailableCommandsChangedFromPlayer(int i, Player.Commands commands) throws RemoteException {
            this.iController.onAvailableCommandsChangedFromPlayer(i, commands.toBundle());
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void sendCustomCommand(int i, SessionCommand sessionCommand, Bundle bundle) throws RemoteException {
            this.iController.onCustomCommand(i, sessionCommand.toBundle(), bundle);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void sendCustomCommandProgressUpdate(int i, SessionCommand sessionCommand, Bundle bundle, Bundle bundle2) throws RemoteException {
            this.iController.onCustomCommandProgressUpdate(i, sessionCommand.toBundle(), bundle, bundle2);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onChildrenChanged(int i, String str, int i2, MediaLibraryService.LibraryParams libraryParams) throws RemoteException {
            this.iController.onChildrenChanged(i, str, i2, libraryParams == null ? null : libraryParams.toBundle());
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onSearchResultChanged(int i, String str, int i2, MediaLibraryService.LibraryParams libraryParams) throws RemoteException {
            this.iController.onSearchResultChanged(i, str, i2, libraryParams == null ? null : libraryParams.toBundle());
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onDisconnected(int i) {
            SessionUtil.disconnectIMediaController(this.iController);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onPeriodicSessionPositionInfoChanged(int i, SessionPositionInfo sessionPositionInfo, boolean z, boolean z2, int i2) throws RemoteException {
            this.iController.onPeriodicSessionPositionInfoChanged(i, sessionPositionInfo.filterByAvailableCommands(z, z2).toBundle(i2));
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onSurfaceSizeChanged(int i, int i2, int i3) throws RemoteException {
            this.iController.onSurfaceSizeChanged(i, i2, i3);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onRenderedFirstFrame(int i) throws RemoteException {
            this.iController.onRenderedFirstFrame(i);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onSessionExtrasChanged(int i, Bundle bundle) throws RemoteException {
            this.iController.onExtrasChanged(i, bundle);
        }

        @Override // androidx.media3.session.MediaSession.ControllerCb
        public void onError(int i, SessionError sessionError) throws RemoteException {
            this.iController.onError(i, sessionError.toBundle());
        }

        public int hashCode() {
            return ObjectsCompat.hash(getCallbackBinder());
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || obj.getClass() != Controller2Cb.class) {
                return false;
            }
            return Objects.equals(getCallbackBinder(), ((Controller2Cb) obj).getCallbackBinder());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static class ProgressReporter implements MediaSession.ProgressReporter {
        private final SessionCommand command;
        private final MediaSession.ControllerInfo controller;
        private final int customCommandFutureSequence;
        private final Bundle extras;
        private ListenableFuture<SessionResult> future;
        private final MediaSessionImpl session;

        public ProgressReporter(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo, int i, SessionCommand sessionCommand, Bundle bundle) {
            this.session = mediaSessionImpl;
            this.controller = controllerInfo;
            this.customCommandFutureSequence = i;
            this.command = sessionCommand;
            this.extras = bundle;
        }

        @Override // androidx.media3.session.MediaSession.ProgressReporter
        public void sendProgressUpdate(Bundle bundle) {
            ListenableFuture<SessionResult> listenableFuture = this.future;
            if ((listenableFuture == null || !listenableFuture.isDone()) && !this.session.isReleased()) {
                this.session.sendCustomCommandProgressUpdate(this.controller, this.customCommandFutureSequence, this.command, this.extras, bundle);
            }
        }

        public void setFuture(ListenableFuture<SessionResult> listenableFuture) {
            this.future = listenableFuture;
        }
    }

    static class SurfaceHolderWithSize implements SurfaceHolder {
        private SurfaceHolder.Callback callback;
        private final Surface surface;
        private final Rect surfaceFrame;

        @Override // android.view.SurfaceHolder
        public boolean isCreating() {
            return false;
        }

        @Override // android.view.SurfaceHolder
        public void setFormat(int i) {
        }

        @Override // android.view.SurfaceHolder
        public void setKeepScreenOn(boolean z) {
        }

        @Override // android.view.SurfaceHolder
        public void setSizeFromLayout() {
        }

        @Override // android.view.SurfaceHolder
        public void setType(int i) {
        }

        @Override // android.view.SurfaceHolder
        public void unlockCanvasAndPost(Canvas canvas) {
        }

        SurfaceHolderWithSize(Surface surface) {
            this.surfaceFrame = new Rect();
            this.surface = surface;
        }

        SurfaceHolderWithSize(Surface surface, int i, int i2) {
            Rect rect = new Rect();
            this.surfaceFrame = rect;
            this.surface = surface;
            rect.set(0, 0, i, i2);
        }

        @Override // android.view.SurfaceHolder
        public void setFixedSize(int i, int i2) {
            this.surfaceFrame.set(0, 0, i, i2);
            SurfaceHolder.Callback callback = this.callback;
            if (callback != null) {
                callback.surfaceChanged(this, 1, i, i2);
            }
        }

        @Override // android.view.SurfaceHolder
        public void addCallback(SurfaceHolder.Callback callback) {
            this.callback = callback;
        }

        @Override // android.view.SurfaceHolder
        public void removeCallback(SurfaceHolder.Callback callback) {
            if (this.callback == callback) {
                this.callback = null;
            }
        }

        @Override // android.view.SurfaceHolder
        public Surface getSurface() {
            return this.surface;
        }

        @Override // android.view.SurfaceHolder
        public Rect getSurfaceFrame() {
            return this.surfaceFrame;
        }

        @Override // android.view.SurfaceHolder
        public Canvas lockCanvas() {
            throw new UnsupportedOperationException();
        }

        @Override // android.view.SurfaceHolder
        public Canvas lockCanvas(Rect rect) {
            throw new UnsupportedOperationException();
        }
    }
}
