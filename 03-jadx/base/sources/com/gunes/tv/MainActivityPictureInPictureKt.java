package com.gunes.tv;

import android.app.PictureInPictureParams;
import android.content.Context;
import android.content.Intent;
import android.graphics.Rect;
import android.os.Build;
import android.util.Log;
import android.util.Rational;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import androidx.fragment.app.Fragment;
import com.google.android.gms.cast.framework.CastContext;
import com.google.android.gms.cast.framework.CastSession;
import com.google.android.gms.cast.framework.SessionManager;
import java.util.List;
import java.util.ListIterator;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityPictureInPicture.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\u001a\f\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\u0003\u001a\u00020\u0004*\u00020\u0002H\u0000\u001a\u0016\u0010\u0005\u001a\u00020\u0001*\u00020\u00022\b\b\u0002\u0010\u0006\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0007\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\f\u0010\b\u001a\u00020\t*\u00020\u0002H\u0000\u001a\f\u0010\n\u001a\u00020\u000b*\u00020\u0002H\u0000\u001a\u0014\u0010\f\u001a\u00020\u000b*\u00020\u00022\u0006\u0010\r\u001a\u00020\u0001H\u0000\u001a\f\u0010\u000e\u001a\u00020\u0001*\u00020\u000fH\u0000\u001a\f\u0010\u0010\u001a\u00020\u0001*\u00020\u000fH\u0000\u001a\f\u0010\b\u001a\u00020\t*\u00020\u000fH\u0000\u001a\f\u0010\u0011\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\f\u0010\u0012\u001a\u00020\u0013*\u00020\u000fH\u0000\u001a\f\u0010\u0014\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\f\u0010\u0015\u001a\u00020\u000b*\u00020\u000fH\u0000\u001a\u0014\u0010\u0016\u001a\u00020\u000b*\u00020\u000f2\u0006\u0010\r\u001a\u00020\u0001H\u0000\u001a\u000e\u0010\u0017\u001a\u0004\u0018\u00010\u0018*\u00020\u000fH\u0002¨\u0006\u0019"}, d2 = {"supportsPictureInPictureMode", "", "Lcom/gunes/tv/MainActivity;", "togglePlayerBackgroundMode", "Lcom/gunes/tv/PlayerBackgroundMode;", "enterPlayerPictureInPictureIfNeeded", "ignoreBackgroundMode", "enterPlayerPictureInPictureForInterstitialAd", "interstitialPipReadiness", "Lcom/gunes/tv/InterstitialPipReadiness;", "expandPlayerFromPictureInPictureIfNeeded", "", "handlePlayerPictureInPictureModeChanged", "isInPictureInPictureMode", "shouldEnterPictureInPicture", "Lcom/gunes/tv/PlayerFragment;", "shouldEnterPictureInPictureForInterstitialAd", "prepareForPictureInPicture", "buildPictureInPictureParams", "Landroid/app/PictureInPictureParams;", "ensurePlaybackUnmuted", "resumeAndRecoverPlaybackAfterPictureInPicture", "onHostPictureInPictureModeChanged", "resolvePictureInPictureSourceView", "Landroid/view/View;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityPictureInPictureKt {

    /* JADX INFO: compiled from: MainActivityPictureInPicture.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[PlayerBackgroundMode.values().length];
            try {
                iArr[PlayerBackgroundMode.AUTO_PIP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[PlayerBackgroundMode.AUDIO_ONLY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    public static final boolean supportsPictureInPictureMode(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        return !VpnHelperKt.isTvDevice(mainActivity) && mainActivity.getPackageManager().hasSystemFeature("android.software.picture_in_picture") && Build.VERSION.SDK_INT >= 26;
    }

    public static final PlayerBackgroundMode togglePlayerBackgroundMode(MainActivity mainActivity) {
        PlayerBackgroundMode playerBackgroundMode;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        int i = WhenMappings.$EnumSwitchMapping$0[mainActivity.getPlayerBackgroundMode().ordinal()];
        if (i == 1) {
            playerBackgroundMode = PlayerBackgroundMode.AUDIO_ONLY;
        } else {
            if (i != 2) {
                throw new NoWhenBranchMatchedException();
            }
            playerBackgroundMode = PlayerBackgroundMode.AUTO_PIP;
        }
        mainActivity.setPlayerBackgroundMode$app_release(playerBackgroundMode);
        return mainActivity.getPlayerBackgroundMode();
    }

    public static /* synthetic */ boolean enterPlayerPictureInPictureIfNeeded$default(MainActivity mainActivity, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        return enterPlayerPictureInPictureIfNeeded(mainActivity, z);
    }

    public static final boolean enterPlayerPictureInPictureIfNeeded(MainActivity mainActivity, boolean z) {
        Fragment fragmentPrevious;
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        View view;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (!supportsPictureInPictureMode(mainActivity) || mainActivity.isInPictureInPictureMode()) {
            return false;
        }
        List<Fragment> fragments = mainActivity.getSupportFragmentManager().getFragments();
        Intrinsics.checkNotNullExpressionValue(fragments, "getFragments(...)");
        ListIterator<Fragment> listIterator = fragments.listIterator(fragments.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                fragmentPrevious = null;
                break;
            }
            fragmentPrevious = listIterator.previous();
            Fragment fragment = fragmentPrevious;
            if (fragment instanceof YouTubePlayerFragment) {
                YouTubePlayerFragment youTubePlayerFragment = (YouTubePlayerFragment) fragment;
                if (youTubePlayerFragment.isAdded() && !youTubePlayerFragment.isHidden() && (view = youTubePlayerFragment.getView()) != null && view.getVisibility() == 0) {
                    break;
                }
            }
        }
        YouTubePlayerFragment youTubePlayerFragment2 = fragmentPrevious instanceof YouTubePlayerFragment ? (YouTubePlayerFragment) fragmentPrevious : null;
        if (youTubePlayerFragment2 != null && youTubePlayerFragment2.shouldEnterPictureInPicture$app_release()) {
            youTubePlayerFragment2.prepareForPictureInPicture$app_release();
            PictureInPictureParams pictureInPictureParamsBuildPictureInPictureParams$app_release = youTubePlayerFragment2.buildPictureInPictureParams$app_release();
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(Boolean.valueOf(mainActivity.enterPictureInPictureMode(pictureInPictureParamsBuildPictureInPictureParams$app_release)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl2);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w(mainActivity.getTAG(), "YouTube PiP moduna gecilemedi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            }
            return ((Boolean) (Result.m11382isFailureimpl(objM11376constructorimpl2) ? false : objM11376constructorimpl2)).booleanValue();
        }
        if (!z && mainActivity.getPlayerBackgroundMode() == PlayerBackgroundMode.AUDIO_ONLY) {
            return false;
        }
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment == null || !shouldEnterPictureInPicture(playerFragment)) {
            return false;
        }
        prepareForPictureInPicture(playerFragment);
        PictureInPictureParams pictureInPictureParamsBuildPictureInPictureParams = buildPictureInPictureParams(playerFragment);
        try {
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(mainActivity.enterPictureInPictureMode(pictureInPictureParamsBuildPictureInPictureParams)));
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        Throwable thM11379exceptionOrNullimpl2 = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl2 != null) {
            Log.w(mainActivity.getTAG(), "PiP moduna gecilemedi: " + thM11379exceptionOrNullimpl2.getMessage(), thM11379exceptionOrNullimpl2);
        }
        return ((Boolean) (Result.m11382isFailureimpl(objM11376constructorimpl) ? false : objM11376constructorimpl)).booleanValue();
    }

    public static final boolean enterPlayerPictureInPictureForInterstitialAd(MainActivity mainActivity) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (!supportsPictureInPictureMode(mainActivity) || mainActivity.isInPictureInPictureMode()) {
            return false;
        }
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment == null || !shouldEnterPictureInPictureForInterstitialAd(playerFragment)) {
            return false;
        }
        prepareForPictureInPicture(playerFragment);
        PictureInPictureParams pictureInPictureParamsBuildPictureInPictureParams = buildPictureInPictureParams(playerFragment);
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(mainActivity.enterPictureInPictureMode(pictureInPictureParamsBuildPictureInPictureParams)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(mainActivity.getTAG(), "Reklam oncesi PiP moduna gecilemedi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    public static final InterstitialPipReadiness interstitialPipReadiness(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (!supportsPictureInPictureMode(mainActivity)) {
            return InterstitialPipReadiness.INELIGIBLE;
        }
        if (mainActivity.isInPictureInPictureMode()) {
            return InterstitialPipReadiness.READY;
        }
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment == null) {
            return InterstitialPipReadiness.INELIGIBLE;
        }
        return interstitialPipReadiness(playerFragment);
    }

    public static final void expandPlayerFromPictureInPictureIfNeeded(MainActivity mainActivity) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        if (Build.VERSION.SDK_INT < 26 || !mainActivity.isInPictureInPictureMode()) {
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Intent intent = new Intent(mainActivity, (Class<?>) MainActivity.class);
            intent.addFlags(805437440);
            mainActivity.startActivity(intent);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(mainActivity.getTAG(), "PiP modundan ana ekrana donulemedi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
        }
    }

    public static final void handlePlayerPictureInPictureModeChanged(MainActivity mainActivity, boolean z) {
        Fragment fragmentPrevious;
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        List<Fragment> fragments = mainActivity.getSupportFragmentManager().getFragments();
        Intrinsics.checkNotNullExpressionValue(fragments, "getFragments(...)");
        ListIterator<Fragment> listIterator = fragments.listIterator(fragments.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                fragmentPrevious = null;
                break;
            }
            fragmentPrevious = listIterator.previous();
            Fragment fragment = fragmentPrevious;
            if ((fragment instanceof YouTubePlayerFragment) && ((YouTubePlayerFragment) fragment).isAdded()) {
                break;
            }
        }
        YouTubePlayerFragment youTubePlayerFragment = fragmentPrevious instanceof YouTubePlayerFragment ? (YouTubePlayerFragment) fragmentPrevious : null;
        if (youTubePlayerFragment != null) {
            youTubePlayerFragment.onHostPictureInPictureModeChanged$app_release(z);
            return;
        }
        Fragment fragmentFindFragmentById = mainActivity.getSupportFragmentManager().findFragmentById(R.id.main_content);
        PlayerFragment playerFragment = fragmentFindFragmentById instanceof PlayerFragment ? (PlayerFragment) fragmentFindFragmentById : null;
        if (playerFragment != null) {
            onHostPictureInPictureModeChanged(playerFragment, z);
        }
    }

    public static final boolean shouldEnterPictureInPicture(PlayerFragment playerFragment) {
        SessionManager sessionManager;
        CastSession currentCastSession;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.isAdded() || playerFragment.getView() == null || playerFragment.getIsRadioMode() || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe") || !playerFragment.isPlayerInitialized$app_release()) {
            return false;
        }
        CastContext castContext = playerFragment.getCastContext();
        return (castContext == null || (sessionManager = castContext.getSessionManager()) == null || (currentCastSession = sessionManager.getCurrentCastSession()) == null || !currentCastSession.isConnected()) && playerFragment.getPlayerView$app_release().getVisibility() == 0;
    }

    public static final boolean shouldEnterPictureInPictureForInterstitialAd(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        return interstitialPipReadiness(playerFragment) == InterstitialPipReadiness.READY;
    }

    public static final InterstitialPipReadiness interstitialPipReadiness(PlayerFragment playerFragment) {
        SessionManager sessionManager;
        CastSession currentCastSession;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (!playerFragment.isAdded() || playerFragment.getView() == null) {
            return InterstitialPipReadiness.WAITING_FOR_PLAYER;
        }
        if (playerFragment.getIsRadioMode()) {
            return InterstitialPipReadiness.INELIGIBLE;
        }
        CastContext castContext = playerFragment.getCastContext();
        if (castContext != null && (sessionManager = castContext.getSessionManager()) != null && (currentCastSession = sessionManager.getCurrentCastSession()) != null && currentCastSession.isConnected()) {
            return InterstitialPipReadiness.INELIGIBLE;
        }
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe")) {
            return playerFragment.isPlayerInitialized$app_release() ? InterstitialPipReadiness.READY : InterstitialPipReadiness.WAITING_FOR_PLAYER;
        }
        if (!playerFragment.isPlayerInitialized$app_release()) {
            return InterstitialPipReadiness.WAITING_FOR_PLAYER;
        }
        if (playerFragment.getPlayer$app_release().getPlaybackState() == 3 && playerFragment.getPlayer$app_release().isPlaying() && (playerFragment.getPlayerView$app_release().getVisibility() == 0 || playerFragment.getAnimationPlayerView$app_release().getVisibility() == 0)) {
            return InterstitialPipReadiness.READY;
        }
        return InterstitialPipReadiness.WAITING_FOR_PLAYER;
    }

    public static final void prepareForPictureInPicture(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        PlayerFragmentNextEpisodeKt.stopNextEpisodePreviewMonitor(playerFragment);
        PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(playerFragment);
        PlayerFragmentNextEpisodeKt.hideNextEpisodePreviewOverlay(playerFragment);
        playerFragment.setEpgOverlayOpen$app_release(false);
        LinearLayout epgOverlay = playerFragment.getEpgOverlay();
        if (epgOverlay != null) {
            epgOverlay.setVisibility(8);
        }
        playerFragment.getPlayerView$app_release().hideController();
        playerFragment.getAnimationPlayerView$app_release().hideController();
        playerFragment.setControllerVisible$app_release(false);
        PlayerFragmentUIKt.updateOverlayVisibility(playerFragment, false);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(8);
        }
        PlayerFragmentSetupKt.cancelPendingLivePlaybackRestart(playerFragment, true, true);
        if (playerFragment.isPlayerInitialized$app_release()) {
            playerFragment.getPlayer$app_release().setVolume(1.0f);
            playerFragment.getPlayer$app_release().setPlayWhenReady(true);
            if (playerFragment.getPlayer$app_release().isPlaying()) {
                return;
            }
            playerFragment.getPlayer$app_release().play();
        }
    }

    public static final PictureInPictureParams buildPictureInPictureParams(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        PictureInPictureParams.Builder aspectRatio = GunesTvApp$$ExternalSyntheticApiModelOutline0.m().setAspectRatio(new Rational(16, 9));
        View viewResolvePictureInPictureSourceView = resolvePictureInPictureSourceView(playerFragment);
        if (viewResolvePictureInPictureSourceView != null) {
            Rect rect = new Rect();
            if (viewResolvePictureInPictureSourceView.getGlobalVisibleRect(rect) && rect.width() > 0 && rect.height() > 0) {
                aspectRatio.setSourceRectHint(rect);
            }
        }
        if (Build.VERSION.SDK_INT >= 31) {
            aspectRatio.setSeamlessResizeEnabled(true);
        }
        PictureInPictureParams pictureInPictureParamsBuild = aspectRatio.build();
        Intrinsics.checkNotNullExpressionValue(pictureInPictureParamsBuild, "build(...)");
        return pictureInPictureParamsBuild;
    }

    public static final void ensurePlaybackUnmuted(PlayerFragment playerFragment) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.isPlayerInitialized$app_release()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                playerFragment.getPlayer$app_release().setVolume(1.0f);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w(playerFragment.getTAG_PLAYER(), "Ses seviyesi ayarlanamadi: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            }
        }
    }

    public static final void resumeAndRecoverPlaybackAfterPictureInPicture(PlayerFragment playerFragment) {
        Object objM11376constructorimpl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        ensurePlaybackUnmuted(playerFragment);
        if (playerFragment.isPlayerInitialized$app_release()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                if (playerFragment.getPlayerView$app_release().getPlayer() != playerFragment.getPlayer$app_release()) {
                    playerFragment.getPlayerView$app_release().setPlayer(playerFragment.getPlayer$app_release());
                }
                int playbackState = playerFragment.getPlayer$app_release().getPlaybackState();
                boolean z = playerFragment.getPlayer$app_release().getPlayerError() != null;
                if (z || playbackState == 1 || playbackState == 4) {
                    if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                        Log.i(playerFragment.getTAG_PLAYER(), "PiP sonrasi canli yayin yeniden baslatiliyor (state=" + playbackState + ", error=" + z + ")");
                        PlayerFragmentSetupKt.restartLivePlayback(playerFragment);
                    } else {
                        Log.i(playerFragment.getTAG_PLAYER(), "PiP sonrasi VOD yeniden hazirlaniyor (state=" + playbackState + ")");
                        playerFragment.getPlayer$app_release().prepare();
                        playerFragment.getPlayer$app_release().setPlayWhenReady(true);
                        playerFragment.getPlayer$app_release().play();
                    }
                } else {
                    playerFragment.getPlayer$app_release().setPlayWhenReady(true);
                    if (!playerFragment.getPlayer$app_release().isPlaying()) {
                        playerFragment.getPlayer$app_release().play();
                    }
                    if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playbackState == 2) {
                        PlayerFragmentSetupKt.scheduleLivePlaybackRestart(playerFragment, "pip_exit_buffering", true);
                    }
                }
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w(playerFragment.getTAG_PLAYER(), "PiP cikisi oynatma kurtarma basarisiz: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            }
        }
    }

    public static final void onHostPictureInPictureModeChanged(PlayerFragment playerFragment, boolean z) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        playerFragment.setInPictureInPictureModeCompat$app_release(z);
        if (z) {
            prepareForPictureInPicture(playerFragment);
            if (playerFragment.isPlayerInitialized$app_release()) {
                playerFragment.getPlayer$app_release().setVolume(1.0f);
                playerFragment.getPlayer$app_release().setPlayWhenReady(true);
                if (playerFragment.getPlayer$app_release().isPlaying()) {
                    return;
                }
                playerFragment.getPlayer$app_release().play();
                return;
            }
            return;
        }
        PlayerFragmentUIKt.updateBackgroundModeButton(playerFragment);
        Context context = playerFragment.getContext();
        if (context != null && VpnHelperKt.isTvDevice(context)) {
            PlayerFragmentUIKt.hideControls(playerFragment);
        } else {
            PlayerFragmentUIKt.updateOverlayVisibility(playerFragment, false);
        }
        resumeAndRecoverPlaybackAfterPictureInPicture(playerFragment);
    }

    private static final View resolvePictureInPictureSourceView(PlayerFragment playerFragment) {
        if (playerFragment.getPlayerView$app_release().getVisibility() == 0) {
            return playerFragment.getPlayerView$app_release();
        }
        return playerFragment.getAnimationPlayerView$app_release().getVisibility() == 0 ? playerFragment.getAnimationPlayerView$app_release() : playerFragment.getView();
    }
}
