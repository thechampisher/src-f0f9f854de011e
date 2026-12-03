package androidx.media3.session;

import android.os.Looper;
import androidx.collection.ArrayMap;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.Timeline;
import androidx.media3.common.Tracks;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.MoreExecutors;
import java.lang.ref.WeakReference;
import java.util.ArrayDeque;
import java.util.Collection;
import java.util.Deque;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes6.dex */
final class ConnectedControllersManager<T> {
    private final ArrayMap<T, MediaSession.ControllerInfo> controllerInfoMap = new ArrayMap<>();
    private final ArrayMap<MediaSession.ControllerInfo, ConnectedControllerRecord<T>> controllerRecords = new ArrayMap<>();
    private final WeakReference<MediaSessionImpl> sessionImpl;

    public interface AsyncCommand {
        ListenableFuture<Void> run();
    }

    public ConnectedControllersManager(MediaSessionImpl mediaSessionImpl) {
        this.sessionImpl = new WeakReference<>(mediaSessionImpl);
    }

    public void addController(T t, MediaSession.ControllerInfo controllerInfo, SessionCommands sessionCommands, Player.Commands commands) {
        Timeline timeline;
        Tracks currentTracksWithCommandCheck;
        verifyApplicationThread();
        MediaSession.ControllerInfo controller = getController(t);
        if (controller == null) {
            this.controllerInfoMap.put(t, controllerInfo);
            Timeline timeline2 = Timeline.EMPTY;
            Tracks tracks = Tracks.EMPTY;
            MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
            if (mediaSessionImpl != null) {
                PlayerWrapper playerWrapper = mediaSessionImpl.getPlayerWrapper();
                Timeline currentTimelineWithCommandCheck = playerWrapper.getCurrentTimelineWithCommandCheck();
                currentTracksWithCommandCheck = playerWrapper.getCurrentTracksWithCommandCheck();
                timeline = currentTimelineWithCommandCheck;
            } else {
                timeline = timeline2;
                currentTracksWithCommandCheck = tracks;
            }
            this.controllerRecords.put(controllerInfo, new ConnectedControllerRecord<>(t, new SequencedFutureManager(), sessionCommands, commands, timeline, currentTracksWithCommandCheck));
            return;
        }
        ConnectedControllerRecord connectedControllerRecord = (ConnectedControllerRecord) Preconditions.checkNotNull(this.controllerRecords.get(controller));
        connectedControllerRecord.sessionCommands = sessionCommands;
        connectedControllerRecord.playerCommands = commands;
    }

    public void updateCommandsFromSession(MediaSession.ControllerInfo controllerInfo, SessionCommands sessionCommands, Player.Commands commands) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            ((ConnectedControllerRecord) connectedControllerRecord).sessionCommands = sessionCommands;
            if (((ConnectedControllerRecord) connectedControllerRecord).playerCommandsBeforePlaybackException != null) {
                ((ConnectedControllerRecord) connectedControllerRecord).playerCommandsBeforePlaybackException = commands;
            } else {
                ((ConnectedControllerRecord) connectedControllerRecord).playerCommands = commands;
            }
        }
    }

    public Player.Commands getAvailablePlayerCommands(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).playerCommands;
        }
        return null;
    }

    public SessionCommands getAvailableSessionCommands(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).sessionCommands;
        }
        return null;
    }

    public void setPlaybackException(MediaSession.ControllerInfo controllerInfo, PlaybackException playbackException, Player.Commands commands) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            ((ConnectedControllerRecord) connectedControllerRecord).playbackException = playbackException;
            ((ConnectedControllerRecord) connectedControllerRecord).playerCommandsBeforePlaybackException = commands;
            ((ConnectedControllerRecord) connectedControllerRecord).playerInfoForPlaybackException = null;
        }
    }

    public void resetPlaybackException(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            ((ConnectedControllerRecord) connectedControllerRecord).playbackException = null;
            ((ConnectedControllerRecord) connectedControllerRecord).playerCommandsBeforePlaybackException = null;
            ((ConnectedControllerRecord) connectedControllerRecord).playerInfoForPlaybackException = null;
        }
    }

    public void setPlayerInfoForPlaybackException(MediaSession.ControllerInfo controllerInfo, PlayerInfo playerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            Preconditions.checkNotNull(((ConnectedControllerRecord) connectedControllerRecord).playbackException);
            ((ConnectedControllerRecord) connectedControllerRecord).playerInfoForPlaybackException = playerInfo;
        }
    }

    public PlaybackException getPlaybackException(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).playbackException;
        }
        return null;
    }

    public PlayerInfo getPlayerInfoForPlaybackException(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).playerInfoForPlaybackException;
        }
        return null;
    }

    public Player.Commands getPlayerCommandsBeforePlaybackException(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).playerCommandsBeforePlaybackException;
        }
        return null;
    }

    public void removeController(T t) {
        verifyApplicationThread();
        MediaSession.ControllerInfo controller = getController(t);
        if (controller != null) {
            removeController(controller);
        }
    }

    public void removeController(final MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecordRemove = this.controllerRecords.remove(controllerInfo);
        if (connectedControllerRecordRemove == null) {
            return;
        }
        this.controllerInfoMap.remove(((ConnectedControllerRecord) connectedControllerRecordRemove).controllerKey);
        ((ConnectedControllerRecord) connectedControllerRecordRemove).sequencedFutureManager.release();
        final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl == null || mediaSessionImpl.isReleased()) {
            return;
        }
        Util.postOrRun(mediaSessionImpl.getApplicationHandler(), new Runnable() { // from class: androidx.media3.session.ConnectedControllersManager$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ConnectedControllersManager.lambda$removeController$0(mediaSessionImpl, controllerInfo);
            }
        });
    }

    static /* synthetic */ void lambda$removeController$0(MediaSessionImpl mediaSessionImpl, MediaSession.ControllerInfo controllerInfo) {
        if (mediaSessionImpl.isReleased()) {
            return;
        }
        mediaSessionImpl.onDisconnectedOnHandler(controllerInfo);
    }

    public void release() {
        this.sessionImpl.clear();
    }

    public ImmutableList<MediaSession.ControllerInfo> getConnectedControllers() {
        verifyApplicationThread();
        return ImmutableList.copyOf((Collection) this.controllerInfoMap.values());
    }

    public boolean isConnected(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        return this.controllerRecords.get(controllerInfo) != null;
    }

    public SequencedFutureManager getSequencedFutureManager(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).sequencedFutureManager;
        }
        return null;
    }

    public SequencedFutureManager getSequencedFutureManager(T t) {
        verifyApplicationThread();
        MediaSession.ControllerInfo controller = getController(t);
        ConnectedControllerRecord<T> connectedControllerRecord = controller != null ? this.controllerRecords.get(controller) : null;
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).sequencedFutureManager;
        }
        return null;
    }

    public boolean isSessionCommandAvailable(MediaSession.ControllerInfo controllerInfo, SessionCommand sessionCommand) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            return ((ConnectedControllerRecord) connectedControllerRecord).sessionCommands.contains(sessionCommand) || CommandButton.isPredefinedCustomCommandButtonCode(sessionCommand.customAction);
        }
        return false;
    }

    public boolean isSessionCommandAvailable(MediaSession.ControllerInfo controllerInfo, int i) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        return connectedControllerRecord != null && ((ConnectedControllerRecord) connectedControllerRecord).sessionCommands.contains(i);
    }

    public boolean isPlayerCommandAvailable(MediaSession.ControllerInfo controllerInfo, int i) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        return connectedControllerRecord != null && ((ConnectedControllerRecord) connectedControllerRecord).playerCommands.contains(i) && mediaSessionImpl != null && mediaSessionImpl.getPlayerWrapper().getAvailableCommands().contains(i);
    }

    public MediaSession.ControllerInfo getController(T t) {
        verifyApplicationThread();
        return this.controllerInfoMap.get(t);
    }

    public Timeline getLastSentTimeline(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        return ((ConnectedControllerRecord) Preconditions.checkNotNull(this.controllerRecords.get(controllerInfo))).lastSentTimeline;
    }

    public Tracks getLastSentTracks(MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        return ((ConnectedControllerRecord) Preconditions.checkNotNull(this.controllerRecords.get(controllerInfo))).lastSentTracks;
    }

    public void updateLastSentTimelineAndTracks(MediaSession.ControllerInfo controllerInfo, Timeline timeline, Tracks tracks) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            ((ConnectedControllerRecord) connectedControllerRecord).lastSentTimeline = timeline;
            ((ConnectedControllerRecord) connectedControllerRecord).lastSentTracks = tracks;
        }
    }

    public void addToCommandQueue(MediaSession.ControllerInfo controllerInfo, int i, AsyncCommand asyncCommand) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord != null) {
            ((ConnectedControllerRecord) connectedControllerRecord).commandQueuePlayerCommands = ((ConnectedControllerRecord) connectedControllerRecord).commandQueuePlayerCommands.buildUpon().add(i).build();
            ((ConnectedControllerRecord) connectedControllerRecord).commandQueue.add(asyncCommand);
        }
    }

    public void flushCommandQueue(final MediaSession.ControllerInfo controllerInfo) {
        verifyApplicationThread();
        ConnectedControllerRecord<T> connectedControllerRecord = this.controllerRecords.get(controllerInfo);
        if (connectedControllerRecord == null) {
            return;
        }
        final Player.Commands commands = ((ConnectedControllerRecord) connectedControllerRecord).commandQueuePlayerCommands;
        ((ConnectedControllerRecord) connectedControllerRecord).commandQueuePlayerCommands = Player.Commands.EMPTY;
        ((ConnectedControllerRecord) connectedControllerRecord).commandQueue.add(new AsyncCommand() { // from class: androidx.media3.session.ConnectedControllersManager$$ExternalSyntheticLambda2
            @Override // androidx.media3.session.ConnectedControllersManager.AsyncCommand
            public final ListenableFuture run() {
                return this.f$0.m9811x2298a984(controllerInfo, commands);
            }
        });
        if (((ConnectedControllerRecord) connectedControllerRecord).commandQueueIsFlushing) {
            return;
        }
        ((ConnectedControllerRecord) connectedControllerRecord).commandQueueIsFlushing = true;
        m9812x3d0e0c86(connectedControllerRecord);
    }

    /* JADX INFO: renamed from: lambda$flushCommandQueue$1$androidx-media3-session-ConnectedControllersManager, reason: not valid java name */
    /* synthetic */ ListenableFuture m9811x2298a984(MediaSession.ControllerInfo controllerInfo, Player.Commands commands) {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl != null) {
            mediaSessionImpl.onPlayerInteractionFinishedOnHandler(controllerInfo, commands);
        }
        return Futures.immediateVoidFuture();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: flushCommandQueue, reason: merged with bridge method [inline-methods] */
    public void m9812x3d0e0c86(final ConnectedControllerRecord<T> connectedControllerRecord) {
        ListenableFuture listenableFuture;
        final MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl == null) {
            return;
        }
        verifyApplicationThread();
        do {
            final AsyncCommand asyncCommand = (AsyncCommand) ((ConnectedControllerRecord) connectedControllerRecord).commandQueue.poll();
            if (asyncCommand != null) {
                final AtomicReference atomicReference = new AtomicReference();
                mediaSessionImpl.callWithControllerForCurrentRequestSet(getController(((ConnectedControllerRecord) connectedControllerRecord).controllerKey), new Runnable() { // from class: androidx.media3.session.ConnectedControllersManager$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        atomicReference.set(asyncCommand.run());
                    }
                }).run();
                listenableFuture = (ListenableFuture) atomicReference.get();
            } else {
                ((ConnectedControllerRecord) connectedControllerRecord).commandQueueIsFlushing = false;
                return;
            }
        } while (listenableFuture.isDone());
        listenableFuture.addListener(new Runnable() { // from class: androidx.media3.session.ConnectedControllersManager$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9813xca48be07(mediaSessionImpl, connectedControllerRecord);
            }
        }, MoreExecutors.directExecutor());
    }

    /* JADX INFO: renamed from: lambda$flushCommandQueue$4$androidx-media3-session-ConnectedControllersManager, reason: not valid java name */
    /* synthetic */ void m9813xca48be07(MediaSessionImpl mediaSessionImpl, final ConnectedControllerRecord connectedControllerRecord) {
        Util.postOrRun(mediaSessionImpl.getApplicationHandler(), new Runnable() { // from class: androidx.media3.session.ConnectedControllersManager$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m9812x3d0e0c86(connectedControllerRecord);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class ConnectedControllerRecord<T> {
        private boolean commandQueueIsFlushing;
        private final T controllerKey;
        private Timeline lastSentTimeline;
        private Tracks lastSentTracks;
        private PlaybackException playbackException;
        private Player.Commands playerCommands;
        private Player.Commands playerCommandsBeforePlaybackException;
        private PlayerInfo playerInfoForPlaybackException;
        private final SequencedFutureManager sequencedFutureManager;
        private SessionCommands sessionCommands;
        private final Deque<AsyncCommand> commandQueue = new ArrayDeque();
        private Player.Commands commandQueuePlayerCommands = Player.Commands.EMPTY;

        public ConnectedControllerRecord(T t, SequencedFutureManager sequencedFutureManager, SessionCommands sessionCommands, Player.Commands commands, Timeline timeline, Tracks tracks) {
            this.controllerKey = t;
            this.sequencedFutureManager = sequencedFutureManager;
            this.sessionCommands = sessionCommands;
            this.playerCommands = commands;
            this.lastSentTimeline = timeline;
            this.lastSentTracks = tracks;
        }
    }

    private void verifyApplicationThread() {
        MediaSessionImpl mediaSessionImpl = this.sessionImpl.get();
        if (mediaSessionImpl != null) {
            Preconditions.checkState(Looper.myLooper() == mediaSessionImpl.getApplicationHandler().getLooper());
        }
    }
}
