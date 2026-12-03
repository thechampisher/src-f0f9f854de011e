package com.gunes.tv;

import android.content.Context;
import android.os.Handler;
import android.util.Log;
import android.widget.Toast;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.cast.CastPlayer;
import androidx.media3.cast.RemoteCastPlayer;
import androidx.media3.common.MediaItem;
import androidx.media3.common.TrackSelectionParameters;
import com.google.android.gms.cast.framework.CastButtonFactory;
import com.google.android.gms.cast.framework.CastContext;
import com.google.android.gms.cast.framework.CastSession;
import com.google.android.gms.cast.framework.SessionManager;
import com.google.android.gms.cast.framework.SessionManagerListener;
import com.google.android.gms.common.internal.ImagesContract;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.mozilla.thirdparty.com.google.android.exoplayer2.source.hls.DefaultHlsExtractorFactory;

/* JADX INFO: compiled from: PlayerFragmentPlaybackState.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\u001a\f\u0010\u0002\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010\u0005\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\f\u0010\u0006\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0014\u0010\u0007\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\b\u001a\u00020\tH\u0002\u001a\f\u0010\n\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u000e\u0010\u000b\u001a\u0004\u0018\u00010\f*\u00020\u0004H\u0002\u001a\f\u0010\r\u001a\u00020\u000e*\u00020\u0004H\u0002\u001a\u0014\u0010\u000f\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0010\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0011\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0014\u0010\u0012\u001a\u00020\u0001*\u00020\u00042\u0006\u0010\u0013\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0014\u001a\u00020\u0003*\u00020\u00042\u0006\u0010\u0015\u001a\u00020\tH\u0000\u001a\f\u0010\u0016\u001a\u00020\u0003*\u00020\u0004H\u0000\u001a\u0016\u0010\u0017\u001a\u00020\u0003*\u00020\u00042\b\b\u0002\u0010\u0018\u001a\u00020\u0019H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u001a"}, d2 = {"TAG_VOD_PLAYBACK_STATE", "", "startPlaybackSaver", "", "Lcom/gunes/tv/PlayerFragment;", "stopPlaybackSaver", "saveCurrentPlaybackState", "saveWebPlaybackState", "appContext", "Landroid/content/Context;", "flushPlaybackStateAndRefreshWatchNext", "captureCurrentPlaybackState", "Lcom/gunes/tv/PlaybackState;", "playbackPersistenceScope", "Landroidx/lifecycle/LifecycleCoroutineScope;", "showErrorToast", "message", "releasePlayers", "determineMimeType", ImagesContract.URL, "setupCast", "ctx", "setupCastPlayer", "syncRemoteTrackSelectionParameters", "parameters", "Landroidx/media3/common/TrackSelectionParameters;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentPlaybackStateKt {
    private static final String TAG_VOD_PLAYBACK_STATE = "VodPlaybackState";

    public static final void startPlaybackSaver(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        playerFragment.setPlaybackUpdateRunnable$app_release(new Runnable() { // from class: com.gunes.tv.PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentPlaybackStateKt.startPlaybackSaver$lambda$0(playerFragment);
            }
        });
        Handler playbackUpdateHandler = playerFragment.getPlaybackUpdateHandler();
        Runnable playbackUpdateRunnable = playerFragment.getPlaybackUpdateRunnable();
        Intrinsics.checkNotNull(playbackUpdateRunnable);
        playbackUpdateHandler.post(playbackUpdateRunnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startPlaybackSaver$lambda$0(PlayerFragment playerFragment) {
        saveCurrentPlaybackState(playerFragment);
        Handler playbackUpdateHandler = playerFragment.getPlaybackUpdateHandler();
        Runnable playbackUpdateRunnable = playerFragment.getPlaybackUpdateRunnable();
        Intrinsics.checkNotNull(playbackUpdateRunnable);
        playbackUpdateHandler.postDelayed(playbackUpdateRunnable, 5000L);
    }

    public static final void stopPlaybackSaver(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable playbackUpdateRunnable = playerFragment.getPlaybackUpdateRunnable();
        if (playbackUpdateRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(playbackUpdateRunnable);
        }
        playerFragment.setPlaybackUpdateRunnable$app_release(null);
    }

    public static final void saveCurrentPlaybackState(PlayerFragment playerFragment) {
        Context applicationContext;
        PlaybackState playbackStateCaptureCurrentPlaybackState;
        String vodStreamId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        boolean z = Intrinsics.areEqual(playerFragment.getPlaybackOrigin(), "origin_vod") || !((vodStreamId = playerFragment.getVodStreamId()) == null || StringsKt.isBlank(vodStreamId));
        if ((Intrinsics.areEqual(playerFragment.getPlaybackOrigin(), "origin_web") || (playerFragment.getWebItemId() != null && !z)) && playerFragment.getWebItemId() != null) {
            saveWebPlaybackState(playerFragment, applicationContext);
        }
        if (!z || (playbackStateCaptureCurrentPlaybackState = captureCurrentPlaybackState(playerFragment)) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(GunesTvApp.INSTANCE.getProcessScope(), Dispatchers.getIO(), null, new C06491(applicationContext, playbackStateCaptureCurrentPlaybackState, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentPlaybackStateKt$saveCurrentPlaybackState$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentPlaybackState.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentPlaybackStateKt$saveCurrentPlaybackState$1", f = "PlayerFragmentPlaybackState.kt", i = {}, l = {48}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06491 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        final /* synthetic */ PlaybackState $state;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06491(Context context, PlaybackState playbackState, Continuation<? super C06491> continuation) {
            super(2, continuation);
            this.$appContext = context;
            this.$state = playbackState;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06491(this.$appContext, this.$state, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06491) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                if (VodDatabase.INSTANCE.getDatabase(this.$appContext).vodDao().updatePlaybackState(this.$state, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Log.d(PlayerFragmentPlaybackStateKt.TAG_VOD_PLAYBACK_STATE, "saved streamId=" + this.$state.getStreamId() + " pos=" + this.$state.getLastPositionMs() + " dur=" + this.$state.getDurationMs());
            return Unit.INSTANCE;
        }
    }

    private static final void saveWebPlaybackState(PlayerFragment playerFragment, Context context) {
        String webItemId = playerFragment.getWebItemId();
        if (webItemId != null && playerFragment.isPlayerInitialized$app_release()) {
            long currentPosition = playerFragment.getPlayer$app_release().getCurrentPosition();
            long duration = playerFragment.getPlayer$app_release().getDuration();
            long contentDuration = playerFragment.getPlayer$app_release().getContentDuration();
            if (duration <= 0 || duration == -9223372036854775807L) {
                duration = (contentDuration <= 0 || contentDuration == -9223372036854775807L) ? 0L : contentDuration;
            }
            if (currentPosition > 0 || duration > 0) {
                WebWatchHistoryManager.INSTANCE.getInstance(context).updateProgress(webItemId, currentPosition, duration);
            }
        }
    }

    public static final void flushPlaybackStateAndRefreshWatchNext(PlayerFragment playerFragment) {
        Context applicationContext;
        PlaybackState playbackStateCaptureCurrentPlaybackState;
        String vodStreamId;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null || (applicationContext = context.getApplicationContext()) == null) {
            return;
        }
        boolean z = Intrinsics.areEqual(playerFragment.getPlaybackOrigin(), "origin_vod") || !((vodStreamId = playerFragment.getVodStreamId()) == null || StringsKt.isBlank(vodStreamId));
        if ((Intrinsics.areEqual(playerFragment.getPlaybackOrigin(), "origin_web") || (playerFragment.getWebItemId() != null && !z)) && playerFragment.getWebItemId() != null) {
            saveWebPlaybackState(playerFragment, applicationContext);
        }
        if (!z || (playbackStateCaptureCurrentPlaybackState = captureCurrentPlaybackState(playerFragment)) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(GunesTvApp.INSTANCE.getProcessScope(), Dispatchers.getIO(), null, new AnonymousClass1(applicationContext, playbackStateCaptureCurrentPlaybackState, null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentPlaybackState.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentPlaybackStateKt$flushPlaybackStateAndRefreshWatchNext$1", f = "PlayerFragmentPlaybackState.kt", i = {}, l = {90, 95}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $appContext;
        final /* synthetic */ PlaybackState $state;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Context context, PlaybackState playbackState, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$appContext = context;
            this.$state = playbackState;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$appContext, this.$state, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:14:0x007b, code lost:
        
            if (com.gunes.tv.TvHomeRefreshPersistenceKt.refreshWatchNextFromStorage(r8.$appContext, r8) == r0) goto L15;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r9) {
            /*
                r8 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r8.label
                r2 = 2
                r3 = 1
                if (r1 == 0) goto L1e
                if (r1 == r3) goto L1a
                if (r1 != r2) goto L12
                kotlin.ResultKt.throwOnFailure(r9)
                goto L7e
            L12:
                java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r9.<init>(r0)
                throw r9
            L1a:
                kotlin.ResultKt.throwOnFailure(r9)
                goto L3b
            L1e:
                kotlin.ResultKt.throwOnFailure(r9)
                com.gunes.tv.VodDatabase$Companion r9 = com.gunes.tv.VodDatabase.INSTANCE
                android.content.Context r1 = r8.$appContext
                com.gunes.tv.VodDatabase r9 = r9.getDatabase(r1)
                com.gunes.tv.VodDao r9 = r9.vodDao()
                com.gunes.tv.PlaybackState r1 = r8.$state
                r4 = r8
                kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
                r8.label = r3
                java.lang.Object r9 = r9.updatePlaybackState(r1, r4)
                if (r9 != r0) goto L3b
                goto L7d
            L3b:
                com.gunes.tv.PlaybackState r9 = r8.$state
                java.lang.String r9 = r9.getStreamId()
                com.gunes.tv.PlaybackState r1 = r8.$state
                long r3 = r1.getLastPositionMs()
                com.gunes.tv.PlaybackState r1 = r8.$state
                long r5 = r1.getDurationMs()
                java.lang.StringBuilder r1 = new java.lang.StringBuilder
                java.lang.String r7 = "flushed streamId="
                r1.<init>(r7)
                r1.append(r9)
                java.lang.String r9 = " pos="
                r1.append(r9)
                r1.append(r3)
                java.lang.String r9 = " dur="
                r1.append(r9)
                r1.append(r5)
                java.lang.String r9 = r1.toString()
                java.lang.String r1 = "VodPlaybackState"
                android.util.Log.d(r1, r9)
                android.content.Context r9 = r8.$appContext
                r1 = r8
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r8.label = r2
                java.lang.Object r9 = com.gunes.tv.TvHomeRefreshPersistenceKt.refreshWatchNextFromStorage(r9, r1)
                if (r9 != r0) goto L7e
            L7d:
                return r0
            L7e:
                kotlin.Unit r9 = kotlin.Unit.INSTANCE
                return r9
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentPlaybackStateKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    private static final PlaybackState captureCurrentPlaybackState(PlayerFragment playerFragment) {
        if (playerFragment.getVodStreamId() == null) {
            Log.d(TAG_VOD_PLAYBACK_STATE, "skip capture: vodStreamId null");
            return null;
        }
        if (!playerFragment.isPlayerInitialized$app_release() || playerFragment.getContext() == null) {
            Log.d(TAG_VOD_PLAYBACK_STATE, "skip capture: player not initialized or context null");
            return null;
        }
        long currentPosition = playerFragment.getPlayer$app_release().getCurrentPosition();
        long duration = playerFragment.getPlayer$app_release().getDuration();
        long contentDuration = playerFragment.getPlayer$app_release().getContentDuration();
        if (duration > 0 && duration != -9223372036854775807L) {
            contentDuration = duration;
        } else if (contentDuration <= 0 || contentDuration == -9223372036854775807L) {
            contentDuration = 0;
        }
        if (currentPosition <= 0) {
            Log.d(TAG_VOD_PLAYBACK_STATE, "skip capture: currentPosition=" + currentPosition + " rawDuration=" + duration + " contentDuration=" + contentDuration);
            return null;
        }
        if (contentDuration <= 0) {
            Log.d(TAG_VOD_PLAYBACK_STATE, "skip capture: unresolved duration streamId=" + playerFragment.getVodStreamId() + " pos=" + currentPosition + " rawDuration=" + duration + " contentDuration=" + contentDuration + " playbackState=" + playerFragment.getPlayer$app_release().getPlaybackState());
            return null;
        }
        String vodStreamId = playerFragment.getVodStreamId();
        Intrinsics.checkNotNull(vodStreamId);
        return new PlaybackState(vodStreamId, currentPosition, contentDuration, playerFragment.getVodEpisodeNumber(), playerFragment.getVodEpisodeTitle(), 0L, 32, null);
    }

    private static final LifecycleCoroutineScope playbackPersistenceScope(PlayerFragment playerFragment) {
        LifecycleCoroutineScope lifecycleScope;
        MainActivity mainActivity$app_release = playerFragment.getMainActivity$app_release();
        return (mainActivity$app_release == null || (lifecycleScope = LifecycleOwnerKt.getLifecycleScope(mainActivity$app_release)) == null) ? LifecycleOwnerKt.getLifecycleScope(playerFragment) : lifecycleScope;
    }

    public static final void showErrorToast(final PlayerFragment playerFragment, final String message) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(message, "message");
        FragmentActivity activity = playerFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.PlayerFragmentPlaybackStateKt$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentPlaybackStateKt.showErrorToast$lambda$0(playerFragment, message);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showErrorToast$lambda$0(PlayerFragment playerFragment, String str) {
        Toast.makeText(playerFragment.getContext(), str, 0).show();
    }

    public static final void releasePlayers(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        PlayerFragmentSetupKt.stopLiveStreamProxyServer(playerFragment);
        if (playerFragment.isPlayerInitialized$app_release()) {
            playerFragment.getPlayer$app_release().release();
        }
        if (playerFragment.isAnimationPlayerInitialized$app_release()) {
            playerFragment.getAnimationPlayer$app_release().release();
        }
        CastPlayer castPlayer = playerFragment.getCastPlayer();
        if (castPlayer != null) {
            castPlayer.release();
        }
    }

    public static final String determineMimeType(PlayerFragment playerFragment, String url) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.endsWith(url, ".m3u8", true)) {
            return "application/x-mpegURL";
        }
        if (StringsKt.endsWith(url, ".mp4", true)) {
            return "video/mp4";
        }
        return StringsKt.endsWith(url, DefaultHlsExtractorFactory.MP3_FILE_EXTENSION, true) ? "audio/mpeg" : "application/x-mpegURL";
    }

    public static final void setupCast(PlayerFragment playerFragment, Context ctx) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            playerFragment.setCastContext$app_release(CastContext.getSharedInstance(ctx));
            if (playerFragment.getCastContext() != null) {
                if (!VpnHelperKt.isTvDevice(ctx)) {
                    CastButtonFactory.setUpMediaRouteButton(ctx, playerFragment.getCastButtonPlayer$app_release());
                } else {
                    playerFragment.getCastButtonContainer$app_release().setVisibility(8);
                }
                setupCastPlayer(playerFragment);
            }
        } catch (Exception e) {
            Log.e(playerFragment.getTAG_PLAYER(), "Cast context alÄ±namadÄ±", e);
            playerFragment.getCastButtonContainer$app_release().setVisibility(8);
        }
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [com.gunes.tv.PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1] */
    public static final void setupCastPlayer(final PlayerFragment playerFragment) {
        CastPlayer castPlayer;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        CastContext castContext = playerFragment.getCastContext();
        if (castContext == null) {
            return;
        }
        try {
            try {
                RemoteCastPlayer remoteCastPlayerBuild = new RemoteCastPlayer.Builder(playerFragment.requireContext()).build();
                Intrinsics.checkNotNullExpressionValue(remoteCastPlayerBuild, "build(...)");
                castPlayer = new CastPlayer.Builder(playerFragment.requireContext()).setLocalPlayer(playerFragment.getPlayer$app_release()).setRemotePlayer(remoteCastPlayerBuild).build();
            } catch (Exception unused) {
                castPlayer = new CastPlayer(castContext);
            }
        } catch (Exception e) {
            Log.e(playerFragment.getTAG_PLAYER(), "CastPlayer oluÅŸturulamadÄ±", e);
            castPlayer = null;
        }
        playerFragment.setCastPlayer$app_release(castPlayer);
        final CastPlayer castPlayer2 = playerFragment.getCastPlayer();
        if (castPlayer2 == null) {
            return;
        }
        ?? r2 = new SessionManagerListener<CastSession>() { // from class: com.gunes.tv.PlayerFragmentPlaybackStateKt$setupCastPlayer$listener$1
            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionEnding(CastSession session) {
                Intrinsics.checkNotNullParameter(session, "session");
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionResumeFailed(CastSession session, int error) {
                Intrinsics.checkNotNullParameter(session, "session");
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionResuming(CastSession session, String sessionId) {
                Intrinsics.checkNotNullParameter(session, "session");
                Intrinsics.checkNotNullParameter(sessionId, "sessionId");
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionStarting(CastSession session) {
                Intrinsics.checkNotNullParameter(session, "session");
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionSuspended(CastSession session, int reason) {
                Intrinsics.checkNotNullParameter(session, "session");
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionStarted(CastSession session, String sessionId) {
                Intrinsics.checkNotNullParameter(session, "session");
                Intrinsics.checkNotNullParameter(sessionId, "sessionId");
                if (!playerFragment.isAdded() || playerFragment.getView() == null) {
                    return;
                }
                Log.d(playerFragment.getTAG_PLAYER(), "Cast session baÅŸladÄ±: " + sessionId);
                playerFragment.getPlayer$app_release().stop();
                playerFragment.getPlayer$app_release().setPlayWhenReady(false);
                playerFragment.getPlayerView$app_release().setPlayer(castPlayer2);
                playerFragment.getAnimationPlayerView$app_release().setPlayer(castPlayer2);
                PlayerService.INSTANCE.setPlayer(castPlayer2);
                PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters$default(playerFragment, null, 1, null);
                String playUrl = playerFragment.getPlayUrl();
                if (playUrl != null) {
                    CastPlayer castPlayer3 = castPlayer2;
                    PlayerFragment playerFragment2 = playerFragment;
                    castPlayer3.setMediaItems(CollectionsKt.listOf(MediaItem.fromUri(playUrl).buildUpon().setMimeType(PlayerFragmentPlaybackStateKt.determineMimeType(playerFragment2, playUrl)).build()), true);
                    castPlayer3.prepare();
                    PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters$default(playerFragment2, null, 1, null);
                    castPlayer3.setPlayWhenReady(true);
                }
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionEnded(CastSession session, int error) {
                Intrinsics.checkNotNullParameter(session, "session");
                if (!playerFragment.isAdded() || playerFragment.getView() == null) {
                    return;
                }
                Log.d(playerFragment.getTAG_PLAYER(), "Cast session bitti, local player'a dÃ¶nÃ¼lÃ¼yor");
                playerFragment.getPlayerView$app_release().setPlayer(playerFragment.getPlayer$app_release());
                playerFragment.getAnimationPlayerView$app_release().setPlayer(playerFragment.getPlayer$app_release());
                PlayerService.INSTANCE.setPlayer(playerFragment.getPlayer$app_release());
                String playUrl = playerFragment.getPlayUrl();
                if (playUrl != null) {
                    PlayerFragmentSetupKt.setupPlayer$default(playerFragment, playUrl, null, null, 6, null);
                }
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionResumed(CastSession session, boolean wasSuspended) {
                Intrinsics.checkNotNullParameter(session, "session");
                if (!playerFragment.isAdded() || playerFragment.getView() == null) {
                    return;
                }
                Log.d(playerFragment.getTAG_PLAYER(), "Cast session resumed");
                playerFragment.getPlayerView$app_release().setPlayer(castPlayer2);
                playerFragment.getAnimationPlayerView$app_release().setPlayer(castPlayer2);
                PlayerService.INSTANCE.setPlayer(castPlayer2);
                PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters$default(playerFragment, null, 1, null);
            }

            @Override // com.google.android.gms.cast.framework.SessionManagerListener
            public void onSessionStartFailed(CastSession session, int error) {
                Intrinsics.checkNotNullParameter(session, "session");
                Log.w(playerFragment.getTAG_PLAYER(), "Cast session baÅŸlatÄ±lamadÄ±, hata: " + error);
            }
        };
        SessionManagerListener<CastSession> sessionManagerListener = (SessionManagerListener) r2;
        playerFragment.setCastSessionListener$app_release(sessionManagerListener);
        castContext.getSessionManager().addSessionManagerListener(sessionManagerListener, CastSession.class);
        CastSession currentCastSession = castContext.getSessionManager().getCurrentCastSession();
        if (currentCastSession == null || !currentCastSession.isConnected()) {
            return;
        }
        CastSession currentCastSession2 = castContext.getSessionManager().getCurrentCastSession();
        Intrinsics.checkNotNull(currentCastSession2);
        CastSession currentCastSession3 = castContext.getSessionManager().getCurrentCastSession();
        Intrinsics.checkNotNull(currentCastSession3);
        String sessionId = currentCastSession3.getSessionId();
        if (sessionId == null) {
            sessionId = "";
        }
        r2.onSessionStarted(currentCastSession2, sessionId);
    }

    public static /* synthetic */ void syncRemoteTrackSelectionParameters$default(PlayerFragment playerFragment, TrackSelectionParameters trackSelectionParameters, int i, Object obj) {
        if ((i & 1) != 0) {
            trackSelectionParameters = playerFragment.getPlayer$app_release().getTrackSelectionParameters();
            Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
        }
        syncRemoteTrackSelectionParameters(playerFragment, trackSelectionParameters);
    }

    public static final void syncRemoteTrackSelectionParameters(PlayerFragment playerFragment, TrackSelectionParameters parameters) {
        SessionManager sessionManager;
        CastSession currentCastSession;
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(parameters, "parameters");
        CastContext castContext = playerFragment.getCastContext();
        if (castContext == null || (sessionManager = castContext.getSessionManager()) == null || (currentCastSession = sessionManager.getCurrentCastSession()) == null || !currentCastSession.isConnected()) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            CastPlayer castPlayer = playerFragment.getCastPlayer();
            if (castPlayer != null) {
                castPlayer.setTrackSelectionParameters(parameters);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(playerFragment.getTAG_PLAYER(), "Cast track selection parametreleri senkronize edilemedi", thM11379exceptionOrNullimpl);
        }
    }
}
