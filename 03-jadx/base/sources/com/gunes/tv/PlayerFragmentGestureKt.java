package com.gunes.tv;

import android.content.Context;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ImageView;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.activity.OnBackPressedCallback;
import androidx.activity.OnBackPressedDispatcher;
import androidx.core.app.NotificationCompat;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwner;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: PlayerFragmentGesture.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\u001a\f\u0010\u0007\u001a\u00020\b*\u00020\tH\u0002\u001a\f\u0010\n\u001a\u00020\u000b*\u00020\tH\u0002\u001a,\u0010\f\u001a\u00020\u000b*\u00020\t2\u0006\u0010\r\u001a\u00020\u00012\u0006\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u0001H\u0002\u001a\f\u0010\u0011\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u001c\u0010\u0013\u001a\u00020\u000b*\u00020\t2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0000\u001a\u0014\u0010\u0018\u001a\u00020\u0012*\u00020\t2\u0006\u0010\u0019\u001a\u00020\bH\u0000\u001a\f\u0010\u001a\u001a\u00020\u0012*\u00020\tH\u0000\u001a\f\u0010\u001b\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u0016\u0010\u001c\u001a\u00020\u0012*\u00020\t2\b\b\u0002\u0010\u001d\u001a\u00020\u0015H\u0000\u001a\f\u0010\u001e\u001a\u00020\u0012*\u00020\tH\u0000\u001a\f\u0010\u001f\u001a\u00020\u0012*\u00020\tH\u0000\u001a\u0016\u0010 \u001a\u00020\u0012*\u00020\t2\b\b\u0002\u0010\u001d\u001a\u00020\u0015H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"CHANNEL_SWIPE_EDGE_GUARD_DP", "", "CHANNEL_SWIPE_EDGE_GUARD_RATIO", "CHANNEL_SWIPE_MIN_DISTANCE_DP", "CHANNEL_SWIPE_MIN_DISTANCE_RATIO", "CHANNEL_SWIPE_VERTICAL_MARGIN_RATIO", "CHANNEL_SWIPE_HORIZONTAL_DOMINANCE_RATIO", "activeGestureView", "Landroid/view/View;", "Lcom/gunes/tv/PlayerFragment;", "canHandleHiddenControlsChannelSwipe", "", "handleHiddenControlsChannelSwipe", "startX", "startY", "endX", "endY", "setupGestureDetector", "", "handleSmartSeekKey", "keyCode", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/KeyEvent;", "setupTvSpecificLogic", "view", "setupBackPressCallback", "setupSeekbarKeyInterceptor", "applyEffectiveScaleMode", "orientation", "toggleScreenOrientation", "changeScaleMode", "updateScaleButtonUI", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentGestureKt {
    private static final float CHANNEL_SWIPE_EDGE_GUARD_DP = 48.0f;
    private static final float CHANNEL_SWIPE_EDGE_GUARD_RATIO = 0.08f;
    private static final float CHANNEL_SWIPE_HORIZONTAL_DOMINANCE_RATIO = 1.05f;
    private static final float CHANNEL_SWIPE_MIN_DISTANCE_DP = 32.0f;
    private static final float CHANNEL_SWIPE_MIN_DISTANCE_RATIO = 0.07f;
    private static final float CHANNEL_SWIPE_VERTICAL_MARGIN_RATIO = 0.06f;

    /* JADX INFO: Access modifiers changed from: private */
    public static final View activeGestureView(PlayerFragment playerFragment) {
        if (playerFragment.getIsRadioMode() && playerFragment.getAnimationPlayerView$app_release().getVisibility() == 0) {
            return playerFragment.getAnimationPlayerView$app_release();
        }
        return playerFragment.getPlayerView$app_release();
    }

    private static final boolean canHandleHiddenControlsChannelSwipe(PlayerFragment playerFragment) {
        GunesVisionStudioOverlay visionStudioOverlay;
        GunesAudioStudioOverlay audioStudioOverlay;
        MainActivity mainActivity$app_release;
        Context context = playerFragment.getContext();
        return (context == null || VpnHelperKt.isTvDevice(context) || !PlayerSettingsManager.INSTANCE.isGesturesEnabled(context) || playerFragment.getIsScreenLocked() || !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsControllerVisible() || playerFragment.getIsInPictureInPictureModeCompat() || playerFragment.getIsEpgOverlayOpen() || ((visionStudioOverlay = playerFragment.getVisionStudioOverlay()) != null && visionStudioOverlay.getIsDrawerOpen()) || (((audioStudioOverlay = playerFragment.getAudioStudioOverlay()) != null && audioStudioOverlay.getIsDrawerOpen()) || GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled() || PlayerFragmentNextEpisodeKt.isNextEpisodeOverlayVisible(playerFragment) || (((mainActivity$app_release = playerFragment.getMainActivity$app_release()) != null && MainActivityDrawerKt.isDrawerOpen(mainActivity$app_release)) || !playerFragment.isAdded() || playerFragment.getView() == null))) ? false : true;
    }

    private static final boolean handleHiddenControlsChannelSwipe(PlayerFragment playerFragment, float f, float f2, float f3, float f4) {
        if (!canHandleHiddenControlsChannelSwipe(playerFragment)) {
            return false;
        }
        View viewActiveGestureView = activeGestureView(playerFragment);
        float width = viewActiveGestureView.getWidth();
        float height = viewActiveGestureView.getHeight();
        if (width > 0.0f && height > 0.0f) {
            float f5 = playerFragment.getResources().getDisplayMetrics().density;
            float fMax = Math.max(CHANNEL_SWIPE_EDGE_GUARD_DP * f5, 0.08f * width);
            float f6 = CHANNEL_SWIPE_VERTICAL_MARGIN_RATIO * height;
            if (f >= fMax && f <= width - fMax && f2 >= f6 && f2 <= height - f6) {
                float f7 = f3 - f;
                float fAbs = Math.abs(f7);
                float fAbs2 = Math.abs(f4 - f2);
                if (fAbs < Math.max(f5 * CHANNEL_SWIPE_MIN_DISTANCE_DP, width * CHANNEL_SWIPE_MIN_DISTANCE_RATIO) || fAbs <= fAbs2 * CHANNEL_SWIPE_HORIZONTAL_DOMINANCE_RATIO) {
                    return false;
                }
                if (f7 > 0.0f) {
                    PlayerFragmentChannelsKt.playPreviousChannel(playerFragment, true, true);
                } else {
                    PlayerFragmentChannelsKt.playNextChannel(playerFragment, true, true);
                }
                return true;
            }
        }
        return false;
    }

    public static final void setupGestureDetector(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final float scaledTouchSlop = ViewConfiguration.get(playerFragment.requireContext()).getScaledTouchSlop();
        final Ref.FloatRef floatRef = new Ref.FloatRef();
        final Ref.FloatRef floatRef2 = new Ref.FloatRef();
        final Ref.IntRef intRef = new Ref.IntRef();
        intRef.element = -1;
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        playerFragment.setGestureDetector$app_release(new GestureDetector(playerFragment.requireContext(), new GestureDetector.SimpleOnGestureListener() { // from class: com.gunes.tv.PlayerFragmentGestureKt.setupGestureDetector.1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                PlayerFragment playerFragment2 = playerFragment;
                playerFragment2.setGestureStartVolume$app_release(playerFragment2.getAudioManager$app_release().getStreamVolume(3));
                WindowManager.LayoutParams attributes = playerFragment.requireActivity().getWindow().getAttributes();
                playerFragment.setGestureStartBrightness$app_release(attributes.screenBrightness < 0.0f ? 0.5f : attributes.screenBrightness);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                if (!playerFragment.getIsSpeedBoostActive() && !playerFragment.getIsTouchSpeedBoostHolding()) {
                    if (playerFragment.getIsScreenLocked()) {
                        PlayerFragmentUIKt.showLockCenterButtonTemporarily(playerFragment);
                        return true;
                    }
                    if (playerFragment.getIsEpgOverlayOpen()) {
                        PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
                        return true;
                    }
                    GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
                    if (visionStudioOverlay != null && visionStudioOverlay.getIsDrawerOpen()) {
                        GunesVisionStudioOverlay visionStudioOverlay2 = playerFragment.getVisionStudioOverlay();
                        if (visionStudioOverlay2 != null) {
                            GunesVisionStudioOverlay.hideStudioDrawer$default(visionStudioOverlay2, false, 1, null);
                        }
                        return true;
                    }
                    GunesAudioStudioOverlay audioStudioOverlay = playerFragment.getAudioStudioOverlay();
                    if (audioStudioOverlay != null && audioStudioOverlay.getIsDrawerOpen()) {
                        GunesAudioStudioOverlay audioStudioOverlay2 = playerFragment.getAudioStudioOverlay();
                        if (audioStudioOverlay2 != null) {
                            GunesAudioStudioOverlay.hideStudioDrawer$default(audioStudioOverlay2, false, 1, null);
                        }
                        return true;
                    }
                    if (playerFragment.getIsControllerVisible() || playerFragment.getIsChannelListUserActive() || playerFragment.getPlayerView$app_release().isControllerFullyVisible() || playerFragment.getAnimationPlayerView$app_release().isControllerFullyVisible()) {
                        PlayerFragmentUIKt.hideControls(playerFragment);
                    } else {
                        PlayerFragmentUIKt.showControls(playerFragment);
                    }
                }
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                if (playerFragment.getIsScreenLocked() || !PlayerFragmentUIKt.isSpeedBoostEligible(playerFragment) || playerFragment.getIsTouchSpeedBoostHolding() || playerFragment.getIsSpeedBoostActive() || playerFragment.getIsEpgOverlayOpen()) {
                    return;
                }
                playerFragment.setTouchSpeedBoostHolding$app_release(true);
                if (playerFragment.getIsControllerVisible() || playerFragment.getIsChannelListUserActive()) {
                    PlayerFragmentUIKt.hideControls(playerFragment);
                }
                PlayerFragmentUIKt.startSpeedBoost(playerFragment, false);
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent e) {
                Intrinsics.checkNotNullParameter(e, "e");
                if (playerFragment.getIsScreenLocked() || playerFragment.getIsSpeedBoostActive() || playerFragment.getIsTouchSpeedBoostHolding()) {
                    return false;
                }
                if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "vod") && !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe") && !Intrinsics.areEqual(playerFragment.getPlaybackMode(), "direct")) {
                    return false;
                }
                float width = PlayerFragmentGestureKt.activeGestureView(playerFragment).getWidth();
                if (width <= 0.0f) {
                    return false;
                }
                boolean z = e.getX() > width / ((float) 2);
                SmartSeekManager smartSeekManager = playerFragment.getSmartSeekManager();
                if (smartSeekManager != null) {
                    smartSeekManager.onDoubleTapSeek(z);
                }
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onScroll(MotionEvent e1, MotionEvent e2, float distanceX, float distanceY) {
                Intrinsics.checkNotNullParameter(e2, "e2");
                if (playerFragment.getIsSpeedBoostActive() || playerFragment.getIsTouchSpeedBoostHolding() || e1 == null) {
                    return false;
                }
                PlayerSettingsManager playerSettingsManager = PlayerSettingsManager.INSTANCE;
                Context contextRequireContext = playerFragment.requireContext();
                Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
                if (playerSettingsManager.isGesturesEnabled(contextRequireContext) && !playerFragment.getIsScreenLocked()) {
                    View viewActiveGestureView = PlayerFragmentGestureKt.activeGestureView(playerFragment);
                    float width = viewActiveGestureView.getWidth();
                    float height = viewActiveGestureView.getHeight();
                    if (height > 0.0f && width > 0.0f) {
                        float f = 0.02f * width;
                        float f2 = 0.1f * height;
                        if (e1.getX() < f || e1.getX() > width - f || e1.getY() < f2 || e1.getY() > height - f2 || Math.abs(distanceX) > Math.abs(distanceY)) {
                            return false;
                        }
                        float y = ((e1.getY() - e2.getY()) / height) * 3.0f;
                        View gestureFeedbackContainer = playerFragment.getGestureFeedbackContainer();
                        if (gestureFeedbackContainer != null) {
                            gestureFeedbackContainer.setVisibility(0);
                        }
                        if (e1.getX() < width / 2) {
                            float gestureStartBrightness = playerFragment.getGestureStartBrightness() + y;
                            if (gestureStartBrightness > 1.0f) {
                                gestureStartBrightness = 1.0f;
                            }
                            if (gestureStartBrightness < 0.01f) {
                                gestureStartBrightness = 0.01f;
                            }
                            Window window = playerFragment.requireActivity().getWindow();
                            WindowManager.LayoutParams attributes = window.getAttributes();
                            attributes.screenBrightness = gestureStartBrightness;
                            window.setAttributes(attributes);
                            ImageView gestureIcon = playerFragment.getGestureIcon();
                            if (gestureIcon != null) {
                                gestureIcon.setImageResource(R.drawable.ic_brightness);
                            }
                            int i = (int) (gestureStartBrightness * 100);
                            TextView gestureText = playerFragment.getGestureText();
                            if (gestureText == null) {
                                return true;
                            }
                            gestureText.setText("%" + i);
                            return true;
                        }
                        int streamMaxVolume = playerFragment.getAudioManager$app_release().getStreamMaxVolume(3);
                        float f3 = streamMaxVolume;
                        int gestureStartVolume = playerFragment.getGestureStartVolume() + ((int) (y * f3));
                        if (gestureStartVolume <= streamMaxVolume) {
                            streamMaxVolume = gestureStartVolume;
                        }
                        if (streamMaxVolume < 0) {
                            streamMaxVolume = 0;
                        }
                        playerFragment.getAudioManager$app_release().setStreamVolume(3, streamMaxVolume, 0);
                        ImageView gestureIcon2 = playerFragment.getGestureIcon();
                        if (gestureIcon2 != null) {
                            gestureIcon2.setImageResource(android.R.drawable.ic_lock_silent_mode_off);
                        }
                        int i2 = (int) ((streamMaxVolume / f3) * 100);
                        TextView gestureText2 = playerFragment.getGestureText();
                        if (gestureText2 == null) {
                            return true;
                        }
                        gestureText2.setText("%" + i2);
                        return true;
                    }
                }
                return false;
            }
        }));
        View.OnTouchListener onTouchListener = new View.OnTouchListener() { // from class: com.gunes.tv.PlayerFragmentGestureKt$$ExternalSyntheticLambda2
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return PlayerFragmentGestureKt.setupGestureDetector$lambda$0(intRef, floatRef, floatRef2, booleanRef, playerFragment, scaledTouchSlop, view, motionEvent);
            }
        };
        playerFragment.getPlayerView$app_release().setOnTouchListener(onTouchListener);
        playerFragment.getAnimationPlayerView$app_release().setOnTouchListener(onTouchListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupGestureDetector$lambda$0(Ref.IntRef intRef, Ref.FloatRef floatRef, Ref.FloatRef floatRef2, Ref.BooleanRef booleanRef, final PlayerFragment playerFragment, float f, View view, MotionEvent motionEvent) {
        Runnable touchSpeedBoostHoldRunnable;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            intRef.element = motionEvent.getPointerId(0);
            floatRef.element = motionEvent.getX();
            floatRef2.element = motionEvent.getY();
            booleanRef.element = false;
            Runnable touchSpeedBoostHoldRunnable2 = playerFragment.getTouchSpeedBoostHoldRunnable();
            if (touchSpeedBoostHoldRunnable2 != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(touchSpeedBoostHoldRunnable2);
            }
            playerFragment.setTouchSpeedBoostHolding$app_release(false);
            if (!playerFragment.getIsScreenLocked() && PlayerFragmentUIKt.isSpeedBoostEligible(playerFragment)) {
                Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentGestureKt$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        PlayerFragmentGestureKt.setupGestureDetector$lambda$0$1(playerFragment);
                    }
                };
                playerFragment.setTouchSpeedBoostHoldRunnable$app_release(runnable);
                playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 360L);
            }
        } else if (actionMasked == 5) {
            booleanRef.element = true;
        }
        if (booleanRef.element && !playerFragment.getIsTouchSpeedBoostHolding() && !playerFragment.getIsSpeedBoostActive()) {
            Runnable touchSpeedBoostHoldRunnable3 = playerFragment.getTouchSpeedBoostHoldRunnable();
            if (touchSpeedBoostHoldRunnable3 != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(touchSpeedBoostHoldRunnable3);
                playerFragment.setTouchSpeedBoostHoldRunnable$app_release(null);
            }
            if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
                View gestureFeedbackContainer = playerFragment.getGestureFeedbackContainer();
                if (gestureFeedbackContainer != null) {
                    gestureFeedbackContainer.setVisibility(8);
                }
                intRef.element = -1;
                booleanRef.element = false;
            }
            return true;
        }
        if (motionEvent.getActionMasked() == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(intRef.element);
            float x = iFindPointerIndex >= 0 ? motionEvent.getX(iFindPointerIndex) : motionEvent.getX();
            float y = iFindPointerIndex >= 0 ? motionEvent.getY(iFindPointerIndex) : motionEvent.getY();
            float fMax = Math.max(f * 2.8f, playerFragment.getResources().getDisplayMetrics().density * CHANNEL_SWIPE_MIN_DISTANCE_DP);
            float fHypot = (float) Math.hypot(x - floatRef.element, y - floatRef2.element);
            if (!playerFragment.getIsTouchSpeedBoostHolding() && !playerFragment.getIsSpeedBoostActive() && fHypot > fMax && (touchSpeedBoostHoldRunnable = playerFragment.getTouchSpeedBoostHoldRunnable()) != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(touchSpeedBoostHoldRunnable);
                playerFragment.setTouchSpeedBoostHoldRunnable$app_release(null);
            }
        }
        if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            Runnable touchSpeedBoostHoldRunnable4 = playerFragment.getTouchSpeedBoostHoldRunnable();
            if (touchSpeedBoostHoldRunnable4 != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(touchSpeedBoostHoldRunnable4);
                playerFragment.setTouchSpeedBoostHoldRunnable$app_release(null);
            }
            if (playerFragment.getIsTouchSpeedBoostHolding() || playerFragment.getIsSpeedBoostActive()) {
                boolean isTouchSpeedBoostHolding = playerFragment.getIsTouchSpeedBoostHolding();
                playerFragment.setTouchSpeedBoostHolding$app_release(false);
                if (!playerFragment.getIsSpeedBoostToggled()) {
                    PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                }
                View gestureFeedbackContainer2 = playerFragment.getGestureFeedbackContainer();
                if (gestureFeedbackContainer2 != null) {
                    gestureFeedbackContainer2.setVisibility(8);
                }
                intRef.element = -1;
                booleanRef.element = false;
                if (isTouchSpeedBoostHolding) {
                    return true;
                }
            }
        }
        if (!playerFragment.getIsTouchSpeedBoostHolding() && !playerFragment.getIsSpeedBoostActive()) {
            playerFragment.getGestureDetector$app_release().onTouchEvent(motionEvent);
            if (motionEvent.getActionMasked() == 2 || motionEvent.getActionMasked() == 1) {
                int iFindPointerIndex2 = motionEvent.findPointerIndex(intRef.element);
                float x2 = iFindPointerIndex2 >= 0 ? motionEvent.getX(iFindPointerIndex2) : motionEvent.getX();
                float y2 = iFindPointerIndex2 >= 0 ? motionEvent.getY(iFindPointerIndex2) : motionEvent.getY();
                if ((Math.abs(x2 - floatRef.element) > f || Math.abs(y2 - floatRef2.element) > f) && handleHiddenControlsChannelSwipe(playerFragment, floatRef.element, floatRef2.element, x2, y2)) {
                    View gestureFeedbackContainer3 = playerFragment.getGestureFeedbackContainer();
                    if (gestureFeedbackContainer3 != null) {
                        gestureFeedbackContainer3.setVisibility(8);
                    }
                    intRef.element = -1;
                    booleanRef.element = motionEvent.getActionMasked() != 1;
                    return true;
                }
            }
            if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
                View gestureFeedbackContainer4 = playerFragment.getGestureFeedbackContainer();
                if (gestureFeedbackContainer4 != null) {
                    gestureFeedbackContainer4.setVisibility(8);
                }
                intRef.element = -1;
                booleanRef.element = false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupGestureDetector$lambda$0$1(PlayerFragment playerFragment) {
        if (playerFragment.getIsScreenLocked() || !PlayerFragmentUIKt.isSpeedBoostEligible(playerFragment)) {
            return;
        }
        playerFragment.setTouchSpeedBoostHolding$app_release(true);
        if (playerFragment.getIsControllerVisible() || playerFragment.getIsChannelListUserActive()) {
            PlayerFragmentUIKt.hideControls(playerFragment);
        }
        PlayerFragmentUIKt.startSpeedBoost(playerFragment, false);
    }

    public static final boolean handleSmartSeekKey(PlayerFragment playerFragment, int i, KeyEvent event) {
        SmartSeekManager smartSeekManager;
        SmartSeekManager smartSeekManager2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(event, "event");
        if (playerFragment.getIsSpeedBoostActive()) {
            PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
        }
        if (i == 21 || i == 22) {
            boolean z = i == 22;
            int action = event.getAction();
            if (action == 0) {
                SmartSeekManager smartSeekManager3 = playerFragment.getSmartSeekManager();
                if (smartSeekManager3 != null && smartSeekManager3.onSeekKeyDown(z)) {
                    return true;
                }
            } else if (action == 1 && (smartSeekManager = playerFragment.getSmartSeekManager()) != null && smartSeekManager.onSeekKeyUp()) {
                return true;
            }
        } else if (i == 89 || i == 90) {
            boolean z2 = i == 90;
            int action2 = event.getAction();
            if (action2 == 0) {
                SmartSeekManager smartSeekManager4 = playerFragment.getSmartSeekManager();
                if (smartSeekManager4 != null && smartSeekManager4.onSeekKeyDown(z2)) {
                    return true;
                }
            } else if (action2 == 1 && (smartSeekManager2 = playerFragment.getSmartSeekManager()) != null && smartSeekManager2.onSeekKeyUp()) {
                return true;
            }
        }
        return false;
    }

    public static final void setupTvSpecificLogic(final PlayerFragment playerFragment, View view) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        view.setFocusableInTouchMode(true);
        view.requestFocus();
        setupSeekbarKeyInterceptor(playerFragment);
        view.setOnKeyListener(new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentGestureKt$$ExternalSyntheticLambda0
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view2, int i, KeyEvent keyEvent) {
                return PlayerFragmentGestureKt.setupTvSpecificLogic$lambda$0(playerFragment, view2, i, keyEvent);
            }
        });
        setupBackPressCallback(playerFragment);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:28:0x0051  */
    /* JADX WARN: Code duplicated, block: B:52:0x0093  */
    public static final boolean setupTvSpecificLogic$lambda$0(final PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        Object objM11376constructorimpl;
        Object objM11376constructorimpl2;
        GunesVisionStudioOverlay visionStudioOverlay;
        GunesVisionStudioOverlay visionStudioOverlay2;
        GunesVisionStudioOverlay visionStudioOverlay3;
        GunesAudioStudioOverlay audioStudioOverlay;
        GunesAudioStudioOverlay audioStudioOverlay2;
        GunesAudioStudioOverlay audioStudioOverlay3;
        GunesVisionStudioOverlay visionStudioOverlay4;
        GunesVisionStudioOverlay visionStudioOverlay5;
        GunesAudioStudioOverlay audioStudioOverlay4;
        Intrinsics.checkNotNull(keyEvent);
        if (PlayerFragmentChannelsKt.handleRemoteKeyEvent(playerFragment, keyEvent)) {
            return true;
        }
        if (keyEvent.getAction() == 0 && ((i == 4 || i == 111) && (((visionStudioOverlay5 = playerFragment.getVisionStudioOverlay()) != null && visionStudioOverlay5.handleBackPress()) || ((audioStudioOverlay4 = playerFragment.getAudioStudioOverlay()) != null && audioStudioOverlay4.handleBackPress())))) {
            return true;
        }
        if (PlayerFragmentUIKt.isAnyStudioDrawerOpen(playerFragment)) {
            if (keyEvent.getAction() == 0) {
                if (i == 66 || i == 160) {
                    visionStudioOverlay3 = playerFragment.getVisionStudioOverlay();
                    if (visionStudioOverlay3 == null && visionStudioOverlay3.getIsDrawerOpen() && ((visionStudioOverlay4 = playerFragment.getVisionStudioOverlay()) == null || !visionStudioOverlay4.hasFocusInsideDrawer())) {
                        GunesVisionStudioOverlay visionStudioOverlay6 = playerFragment.getVisionStudioOverlay();
                        if (visionStudioOverlay6 != null) {
                            visionStudioOverlay6.ensureFocusInsideDrawer();
                        }
                        return true;
                    }
                    audioStudioOverlay = playerFragment.getAudioStudioOverlay();
                    if (audioStudioOverlay != null && audioStudioOverlay.getIsDrawerOpen() && ((audioStudioOverlay2 = playerFragment.getAudioStudioOverlay()) == null || !audioStudioOverlay2.hasFocusInsideDrawer())) {
                        audioStudioOverlay3 = playerFragment.getAudioStudioOverlay();
                        if (audioStudioOverlay3 != null) {
                            audioStudioOverlay3.ensureFocusInsideDrawer();
                        }
                        return true;
                    }
                } else {
                    switch (i) {
                        case 19:
                        case 20:
                        case 21:
                        case 22:
                        case 23:
                            visionStudioOverlay3 = playerFragment.getVisionStudioOverlay();
                            if (visionStudioOverlay3 == null) {
                                break;
                            }
                            audioStudioOverlay = playerFragment.getAudioStudioOverlay();
                            if (audioStudioOverlay != null) {
                                audioStudioOverlay3 = playerFragment.getAudioStudioOverlay();
                                if (audioStudioOverlay3 != null) {
                                    audioStudioOverlay3.ensureFocusInsideDrawer();
                                }
                                return true;
                            }
                        default:
                            return false;
                    }
                }
            }
            return false;
        }
        if (!playerFragment.getIsControllerVisible() && (((visionStudioOverlay = playerFragment.getVisionStudioOverlay()) == null || !visionStudioOverlay.getIsDrawerOpen()) && (visionStudioOverlay2 = playerFragment.getVisionStudioOverlay()) != null && visionStudioOverlay2.handleTvKeyWhenDrawerClosed(i, keyEvent))) {
            return true;
        }
        if (PlayerFragmentNextEpisodeKt.isNextEpisodeOverlayVisible(playerFragment) && keyEvent.getAction() == 0 && (i == 4 || i == 111)) {
            PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(playerFragment);
            return true;
        }
        if (PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment) && keyEvent.getAction() == 0 && (i == 4 || i == 111)) {
            PlayerFragmentUIKt.dismissStreamSourceBannerFromUser(playerFragment);
            return true;
        }
        if (keyEvent.getAction() == 0 && ((i == 4 || i == 111) && (playerFragment.getIsTvOkKeyHolding() || playerFragment.getTvOkKeyHoldRunnable() != null))) {
            Runnable tvOkKeyHoldRunnable = playerFragment.getTvOkKeyHoldRunnable();
            if (tvOkKeyHoldRunnable != null) {
                playerFragment.getPlaybackUpdateHandler().removeCallbacks(tvOkKeyHoldRunnable);
            }
            playerFragment.setTvOkKeyHoldRunnable$app_release(null);
            playerFragment.setTvOkKeyHolding$app_release(false);
            PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
            return true;
        }
        if (keyEvent.getAction() == 0 && i == 172 && Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode()) {
            PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
            return true;
        }
        if (playerFragment.getIsEpgOverlayOpen()) {
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(playerFragment.getInPlayerChannelRecyclerView$app_release().hasFocus()));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = false;
            }
            if (!((Boolean) objM11376constructorimpl).booleanValue()) {
                if (keyEvent.getAction() == 0) {
                    if (i == 4 || i == 111) {
                        PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
                        return true;
                    }
                    switch (i) {
                        case 19:
                        case 20:
                            ScrollView epgTimelineContainer = playerFragment.getEpgTimelineContainer();
                            if (epgTimelineContainer != null && epgTimelineContainer.getVisibility() == 0) {
                                epgTimelineContainer.requestFocus();
                                int iCoerceAtLeast = RangesKt.coerceAtLeast((int) (epgTimelineContainer.getHeight() * 0.72f), 72);
                                if (i != 20) {
                                    iCoerceAtLeast = -iCoerceAtLeast;
                                }
                                epgTimelineContainer.scrollBy(0, iCoerceAtLeast);
                            }
                            return true;
                        case 21:
                            PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
                            return true;
                        case 22:
                            PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
                            return true;
                    }
                }
                if (keyEvent.getAction() == 1 && (i == 20 || i == 19 || i == 21 || i == 22 || i == 4 || i == 111)) {
                    return true;
                }
            } else if (keyEvent.getAction() == 0 && (i == 4 || i == 111)) {
                PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
                return true;
            }
        }
        if (!playerFragment.getIsControllerVisible()) {
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getIsChannelListUserActive()) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(Boolean.valueOf(playerFragment.getInPlayerChannelRecyclerView$app_release().hasFocus()));
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                    objM11376constructorimpl2 = false;
                }
                if (((Boolean) objM11376constructorimpl2).booleanValue()) {
                    if (keyEvent.getAction() == 0 && PlayerFragmentUIKt.isPlayerChannelListInteractionKey(i)) {
                        PlayerFragmentUIKt.keepChannelListVisibleAfterInteraction$default(playerFragment, false, 1, null);
                    }
                    return false;
                }
            }
            if ((i == 21 || i == 22 || i == 89 || i == 90) && handleSmartSeekKey(playerFragment, i, keyEvent)) {
                return true;
            }
        }
        if (keyEvent.getAction() == 0) {
            if (playerFragment.getIsControllerVisible()) {
                if (i != 4 && i != 111) {
                    PlayerFragmentUIKt.resetControllerTimeout(playerFragment);
                }
                return (i == 89 || i == 90) && handleSmartSeekKey(playerFragment, i, keyEvent);
            }
            if (i != 19) {
                if (i != 20) {
                    if (i == 23 || i == 66) {
                        if (PlayerFragmentUIKt.isSpeedBoostEligible(playerFragment)) {
                            if (keyEvent.getRepeatCount() == 0) {
                                Runnable tvOkKeyHoldRunnable2 = playerFragment.getTvOkKeyHoldRunnable();
                                if (tvOkKeyHoldRunnable2 != null) {
                                    playerFragment.getPlaybackUpdateHandler().removeCallbacks(tvOkKeyHoldRunnable2);
                                }
                                playerFragment.setTvOkKeyHolding$app_release(false);
                                Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentGestureKt$$ExternalSyntheticLambda1
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        PlayerFragmentGestureKt.setupTvSpecificLogic$lambda$0$4(playerFragment);
                                    }
                                };
                                playerFragment.setTvOkKeyHoldRunnable$app_release(runnable);
                                playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 380L);
                            }
                            return true;
                        }
                        PlayerFragmentUIKt.showControls(playerFragment);
                        return true;
                    }
                } else {
                    if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                        if (playerFragment.getIsSpeedBoostActive()) {
                            PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                            return true;
                        }
                        PlayerFragmentChannelsKt.playPreviousChannel$default(playerFragment, false, false, 3, null);
                        return true;
                    }
                    if (playerFragment.getIsSpeedBoostActive() && playerFragment.getIsSpeedBoostToggled()) {
                        PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                        return true;
                    }
                }
            } else {
                if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                    PlayerFragmentChannelsKt.playNextChannel$default(playerFragment, false, false, 3, null);
                    return true;
                }
                if (!playerFragment.getIsRadioMode()) {
                    PlayerFragmentUIKt.toggleSpeedBoost(playerFragment);
                    return true;
                }
            }
        }
        if (keyEvent.getAction() == 1) {
            if (i == 23 || i == 66) {
                boolean isTvOkKeyHolding = playerFragment.getIsTvOkKeyHolding();
                boolean z = playerFragment.getTvOkKeyHoldRunnable() != null;
                Runnable tvOkKeyHoldRunnable3 = playerFragment.getTvOkKeyHoldRunnable();
                if (tvOkKeyHoldRunnable3 != null) {
                    playerFragment.getPlaybackUpdateHandler().removeCallbacks(tvOkKeyHoldRunnable3);
                    playerFragment.setTvOkKeyHoldRunnable$app_release(null);
                }
                playerFragment.setTvOkKeyHolding$app_release(false);
                if (isTvOkKeyHolding) {
                    PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                    return true;
                }
                if (z && !playerFragment.getIsControllerVisible()) {
                    if (playerFragment.getIsSpeedBoostActive() && playerFragment.getIsSpeedBoostToggled()) {
                        PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                    } else {
                        PlayerFragmentUIKt.showControls(playerFragment);
                    }
                    return true;
                }
            }
            if (playerFragment.getIsControllerVisible() && ((i == 89 || i == 90) && handleSmartSeekKey(playerFragment, i, keyEvent))) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setupTvSpecificLogic$lambda$0$4(PlayerFragment playerFragment) {
        if (playerFragment.getIsControllerVisible() || !PlayerFragmentUIKt.isSpeedBoostEligible(playerFragment)) {
            return;
        }
        playerFragment.setTvOkKeyHolding$app_release(true);
        PlayerFragmentUIKt.startSpeedBoost(playerFragment, false);
    }

    public static final void setupBackPressCallback(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (playerFragment.getTvBackCallback() != null) {
            return;
        }
        playerFragment.setTvBackCallback$app_release(new OnBackPressedCallback() { // from class: com.gunes.tv.PlayerFragmentGestureKt.setupBackPressCallback.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(true);
            }

            @Override // androidx.activity.OnBackPressedCallback
            public void handleOnBackPressed() {
                Object objM11376constructorimpl;
                Object objM11376constructorimpl2;
                GunesVisionStudioOverlay visionStudioOverlay = playerFragment.getVisionStudioOverlay();
                if (visionStudioOverlay == null || !visionStudioOverlay.handleBackPress()) {
                    GunesAudioStudioOverlay audioStudioOverlay = playerFragment.getAudioStudioOverlay();
                    if (audioStudioOverlay == null || !audioStudioOverlay.handleBackPress()) {
                        if (PlayerFragmentNextEpisodeKt.isNextEpisodeOverlayVisible(playerFragment)) {
                            PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(playerFragment);
                            return;
                        }
                        if (PlayerFragmentUIKt.isStreamSourceBannerVisible(playerFragment)) {
                            PlayerFragmentUIKt.dismissStreamSourceBannerFromUser(playerFragment);
                            return;
                        }
                        if (playerFragment.getIsEpgOverlayOpen()) {
                            PlayerFragmentUIKt.toggleEpgOverlay(playerFragment);
                            return;
                        }
                        if (playerFragment.getIsSpeedBoostActive()) {
                            PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                            return;
                        }
                        SmartSeekManager smartSeekManager = playerFragment.getSmartSeekManager();
                        if (smartSeekManager != null && smartSeekManager.isSeeking()) {
                            SmartSeekManager smartSeekManager2 = playerFragment.getSmartSeekManager();
                            if (smartSeekManager2 != null) {
                                smartSeekManager2.onSeekKeyUp();
                                return;
                            }
                            return;
                        }
                        if (!playerFragment.getIsControllerVisible() && !playerFragment.getIsChannelListUserActive()) {
                            PlayerFragment playerFragment2 = playerFragment;
                            try {
                                Result.Companion companion = Result.INSTANCE;
                                AnonymousClass1 anonymousClass1 = this;
                                objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(playerFragment2.getPlayerView$app_release().isControllerFullyVisible()));
                            } catch (Throwable th) {
                                Result.Companion companion2 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                            }
                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                objM11376constructorimpl = false;
                            }
                            if (!((Boolean) objM11376constructorimpl).booleanValue()) {
                                PlayerFragment playerFragment3 = playerFragment;
                                try {
                                    Result.Companion companion3 = Result.INSTANCE;
                                    AnonymousClass1 anonymousClass2 = this;
                                    objM11376constructorimpl2 = Result.m11376constructorimpl(Boolean.valueOf(playerFragment3.getAnimationPlayerView$app_release().isControllerFullyVisible()));
                                } catch (Throwable th2) {
                                    Result.Companion companion4 = Result.INSTANCE;
                                    objM11376constructorimpl2 = Result.m11376constructorimpl(ResultKt.createFailure(th2));
                                }
                                if (Result.m11382isFailureimpl(objM11376constructorimpl2)) {
                                    objM11376constructorimpl2 = false;
                                }
                                if (!((Boolean) objM11376constructorimpl2).booleanValue()) {
                                    if (playerFragment.getVodStreamId() != null || playerFragment.getWebItemId() != null) {
                                        PlayerFragmentPlaybackStateKt.saveCurrentPlaybackState(playerFragment);
                                    }
                                    if (playerFragment.getParentFragmentManager().getBackStackEntryCount() > 0) {
                                        playerFragment.getParentFragmentManager().popBackStack();
                                        return;
                                    } else {
                                        playerFragment.getParentFragmentManager().beginTransaction().remove(playerFragment).commitAllowingStateLoss();
                                        return;
                                    }
                                }
                            }
                        }
                        PlayerFragmentUIKt.hideControls(playerFragment);
                    }
                }
            }
        });
        OnBackPressedDispatcher onBackPressedDispatcher = playerFragment.requireActivity().getOnBackPressedDispatcher();
        LifecycleOwner viewLifecycleOwner = playerFragment.getViewLifecycleOwner();
        Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
        OnBackPressedCallback tvBackCallback = playerFragment.getTvBackCallback();
        Intrinsics.checkNotNull(tvBackCallback);
        onBackPressedDispatcher.addCallback(viewLifecycleOwner, tvBackCallback);
    }

    public static final void setupSeekbarKeyInterceptor(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.gunes.tv.PlayerFragmentGestureKt$$ExternalSyntheticLambda3
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i, KeyEvent keyEvent) {
                return PlayerFragmentGestureKt.setupSeekbarKeyInterceptor$lambda$0(playerFragment, view, i, keyEvent);
            }
        };
        View viewFindViewById = playerFragment.getPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_progress);
        if (viewFindViewById != null) {
            viewFindViewById.setOnKeyListener(onKeyListener);
        }
        View viewFindViewById2 = playerFragment.getAnimationPlayerView$app_release().findViewById(androidx.media3.ui.R.id.exo_progress);
        if (viewFindViewById2 != null) {
            viewFindViewById2.setOnKeyListener(onKeyListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean setupSeekbarKeyInterceptor$lambda$0(PlayerFragment playerFragment, View view, int i, KeyEvent keyEvent) {
        if (i != 21 && i != 22) {
            return false;
        }
        Intrinsics.checkNotNull(keyEvent);
        return handleSmartSeekKey(playerFragment, i, keyEvent);
    }

    public static /* synthetic */ void applyEffectiveScaleMode$default(PlayerFragment playerFragment, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = playerFragment.getResources().getConfiguration().orientation;
        }
        applyEffectiveScaleMode(playerFragment, i);
    }

    public static final void applyEffectiveScaleMode(PlayerFragment playerFragment, int i) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        int iResolveResizeMode = PlayerSettingsManager.INSTANCE.resolveResizeMode(context, playerFragment.getCurrentScaleMode(), i);
        if (playerFragment.isPlayerViewInitialized$app_release()) {
            playerFragment.getPlayerView$app_release().setResizeMode(iResolveResizeMode);
        }
        if (playerFragment.isAnimationPlayerViewInitialized$app_release()) {
            playerFragment.getAnimationPlayerView$app_release().setResizeMode(iResolveResizeMode);
        }
        updateScaleButtonUI(playerFragment, i);
    }

    public static final void toggleScreenOrientation(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        FragmentActivity activity = playerFragment.getActivity();
        if (activity == null) {
            return;
        }
        int i = playerFragment.getResources().getConfiguration().orientation == 1 ? 1 : 0;
        activity.setRequestedOrientation(i ^ 1);
        applyEffectiveScaleMode(playerFragment, i != 0 ? 2 : 1);
        Toast.makeText(activity, i != 0 ? "Tam Ekran (Yatay)" : "Orijinal (Dikey)", 0).show();
    }

    public static final void changeScaleMode(PlayerFragment playerFragment) {
        int i;
        String string;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        int currentScaleMode = playerFragment.getCurrentScaleMode();
        if (currentScaleMode == -1) {
            i = 0;
        } else if (currentScaleMode != 0) {
            i = currentScaleMode != 3 ? -1 : 4;
        } else {
            i = 3;
        }
        playerFragment.setCurrentScaleMode$app_release(i);
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        PlayerSettingsManager.INSTANCE.setResizeMode(context, playerFragment.getCurrentScaleMode());
        applyEffectiveScaleMode$default(playerFragment, 0, 1, null);
        int currentScaleMode2 = playerFragment.getCurrentScaleMode();
        if (currentScaleMode2 != -1) {
            if (currentScaleMode2 == 3) {
                string = playerFragment.getString(R.string.player_scale_toast_fill);
            } else if (currentScaleMode2 == 4) {
                string = playerFragment.getString(R.string.player_scale_toast_zoom);
            } else {
                string = playerFragment.getString(R.string.player_scale_toast_fit);
            }
        } else if (MainActivity.INSTANCE.isTvDevice(context)) {
            string = playerFragment.getString(R.string.player_scale_toast_auto_tv);
        } else if (playerFragment.getResources().getConfiguration().orientation == 1) {
            string = playerFragment.getString(R.string.player_scale_toast_auto_portrait);
        } else {
            string = playerFragment.getString(R.string.player_scale_toast_auto_landscape);
        }
        Intrinsics.checkNotNull(string);
        Toast.makeText(context, string, 0).show();
    }

    public static /* synthetic */ void updateScaleButtonUI$default(PlayerFragment playerFragment, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = playerFragment.getResources().getConfiguration().orientation;
        }
        updateScaleButtonUI(playerFragment, i);
    }

    public static final void updateScaleButtonUI(PlayerFragment playerFragment, int i) {
        Pair pair;
        TextView textView;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Context context = playerFragment.getContext();
        int currentScaleMode = playerFragment.getCurrentScaleMode();
        if (currentScaleMode == -1) {
            int iResolveResizeMode = context != null ? PlayerSettingsManager.INSTANCE.resolveResizeMode(context, playerFragment.getCurrentScaleMode(), i) : 0;
            String str = iResolveResizeMode == 3 ? "Tam" : "Orijinal";
            pair = new Pair(Integer.valueOf(iResolveResizeMode == 3 ? R.drawable.ic_scale_zoom : R.drawable.ic_scale_fit), "⚡ Otomatik (" + str + ")");
        } else if (currentScaleMode == 3) {
            pair = new Pair(Integer.valueOf(R.drawable.ic_scale_zoom), "⛶ Tam Ekran");
        } else if (currentScaleMode == 4) {
            pair = new Pair(Integer.valueOf(R.drawable.ic_scale_zoom), "🔍 Yakınlaştır");
        } else {
            pair = new Pair(Integer.valueOf(R.drawable.ic_scale_fit), "📐 Orijinal");
        }
        int iIntValue = ((Number) pair.component1()).intValue();
        String str2 = (String) pair.component2();
        ImageView ivScaleIcon = playerFragment.getIvScaleIcon();
        if (ivScaleIcon != null) {
            ivScaleIcon.setImageResource(iIntValue);
        }
        View btnScale = playerFragment.getBtnScale();
        ImageView imageView = btnScale instanceof ImageView ? (ImageView) btnScale : null;
        if (imageView != null) {
            imageView.setImageResource(iIntValue);
        }
        View view = playerFragment.getView();
        if (view == null || (textView = (TextView) view.findViewById(R.id.tv_scale_text)) == null) {
            return;
        }
        textView.setText(str2);
    }
}
