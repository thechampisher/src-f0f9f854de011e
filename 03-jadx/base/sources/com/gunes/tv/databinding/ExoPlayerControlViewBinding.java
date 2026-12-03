package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.media3.ui.DefaultTimeBar;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ExoPlayerControlViewBinding implements ViewBinding {
    public final LinearLayout exoBasicControls;
    public final FrameLayout exoBottomBar;
    public final LinearLayout exoCenterControls;
    public final View exoControlsBackground;
    public final TextView exoDuration;
    public final LinearLayout exoExtraControls;
    public final HorizontalScrollView exoExtraControlsScrollView;
    public final ImageButton exoFullscreen;
    public final View exoMediaRouteButtonPlaceholder;
    public final LinearLayout exoMinimalControls;
    public final ImageButton exoMinimalFullscreen;
    public final ImageButton exoNext;
    public final ImageButton exoOverflowHide;
    public final ImageButton exoOverflowShow;
    public final ImageButton exoPlayPause;
    public final TextView exoPosition;
    public final ImageButton exoPrev;
    public final DefaultTimeBar exoProgress;
    public final ImageButton exoRepeatToggle;
    public final ImageButton exoSettings;
    public final ImageButton exoShuffle;
    public final ImageButton exoSubtitle;
    public final LinearLayout exoTime;
    public final LinearLayout exoTopControls;
    public final ImageButton exoVr;
    private final View rootView;

    private ExoPlayerControlViewBinding(View rootView, LinearLayout exoBasicControls, FrameLayout exoBottomBar, LinearLayout exoCenterControls, View exoControlsBackground, TextView exoDuration, LinearLayout exoExtraControls, HorizontalScrollView exoExtraControlsScrollView, ImageButton exoFullscreen, View exoMediaRouteButtonPlaceholder, LinearLayout exoMinimalControls, ImageButton exoMinimalFullscreen, ImageButton exoNext, ImageButton exoOverflowHide, ImageButton exoOverflowShow, ImageButton exoPlayPause, TextView exoPosition, ImageButton exoPrev, DefaultTimeBar exoProgress, ImageButton exoRepeatToggle, ImageButton exoSettings, ImageButton exoShuffle, ImageButton exoSubtitle, LinearLayout exoTime, LinearLayout exoTopControls, ImageButton exoVr) {
        this.rootView = rootView;
        this.exoBasicControls = exoBasicControls;
        this.exoBottomBar = exoBottomBar;
        this.exoCenterControls = exoCenterControls;
        this.exoControlsBackground = exoControlsBackground;
        this.exoDuration = exoDuration;
        this.exoExtraControls = exoExtraControls;
        this.exoExtraControlsScrollView = exoExtraControlsScrollView;
        this.exoFullscreen = exoFullscreen;
        this.exoMediaRouteButtonPlaceholder = exoMediaRouteButtonPlaceholder;
        this.exoMinimalControls = exoMinimalControls;
        this.exoMinimalFullscreen = exoMinimalFullscreen;
        this.exoNext = exoNext;
        this.exoOverflowHide = exoOverflowHide;
        this.exoOverflowShow = exoOverflowShow;
        this.exoPlayPause = exoPlayPause;
        this.exoPosition = exoPosition;
        this.exoPrev = exoPrev;
        this.exoProgress = exoProgress;
        this.exoRepeatToggle = exoRepeatToggle;
        this.exoSettings = exoSettings;
        this.exoShuffle = exoShuffle;
        this.exoSubtitle = exoSubtitle;
        this.exoTime = exoTime;
        this.exoTopControls = exoTopControls;
        this.exoVr = exoVr;
    }

    @Override // androidx.viewbinding.ViewBinding
    public View getRoot() {
        return this.rootView;
    }

    public static ExoPlayerControlViewBinding inflate(LayoutInflater inflater, ViewGroup parent) {
        if (parent == null) {
            throw new NullPointerException("parent");
        }
        inflater.inflate(R.layout.exo_player_control_view, parent);
        return bind(parent);
    }

    public static ExoPlayerControlViewBinding bind(View rootView) {
        View viewFindChildViewById;
        View viewFindChildViewById2;
        int i = androidx.media3.ui.R.id.exo_basic_controls;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
        if (linearLayout != null) {
            i = androidx.media3.ui.R.id.exo_bottom_bar;
            FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
            if (frameLayout != null) {
                i = androidx.media3.ui.R.id.exo_center_controls;
                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                if (linearLayout2 != null && (viewFindChildViewById = ViewBindings.findChildViewById(rootView, (i = androidx.media3.ui.R.id.exo_controls_background))) != null) {
                    i = androidx.media3.ui.R.id.exo_duration;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = androidx.media3.ui.R.id.exo_extra_controls;
                        LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                        if (linearLayout3 != null) {
                            i = androidx.media3.ui.R.id.exo_extra_controls_scroll_view;
                            HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                            if (horizontalScrollView != null) {
                                i = androidx.media3.ui.R.id.exo_fullscreen;
                                ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                if (imageButton != null && (viewFindChildViewById2 = ViewBindings.findChildViewById(rootView, (i = R.id.exo_media_route_button_placeholder))) != null) {
                                    i = androidx.media3.ui.R.id.exo_minimal_controls;
                                    LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                    if (linearLayout4 != null) {
                                        i = androidx.media3.ui.R.id.exo_minimal_fullscreen;
                                        ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                        if (imageButton2 != null) {
                                            i = androidx.media3.ui.R.id.exo_next;
                                            ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                            if (imageButton3 != null) {
                                                i = androidx.media3.ui.R.id.exo_overflow_hide;
                                                ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                if (imageButton4 != null) {
                                                    i = androidx.media3.ui.R.id.exo_overflow_show;
                                                    ImageButton imageButton5 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageButton5 != null) {
                                                        i = androidx.media3.ui.R.id.exo_play_pause;
                                                        ImageButton imageButton6 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (imageButton6 != null) {
                                                            i = androidx.media3.ui.R.id.exo_position;
                                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                            if (textView2 != null) {
                                                                i = androidx.media3.ui.R.id.exo_prev;
                                                                ImageButton imageButton7 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                if (imageButton7 != null) {
                                                                    i = androidx.media3.ui.R.id.exo_progress;
                                                                    DefaultTimeBar defaultTimeBar = (DefaultTimeBar) ViewBindings.findChildViewById(rootView, i);
                                                                    if (defaultTimeBar != null) {
                                                                        i = androidx.media3.ui.R.id.exo_repeat_toggle;
                                                                        ImageButton imageButton8 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                        if (imageButton8 != null) {
                                                                            i = androidx.media3.ui.R.id.exo_settings;
                                                                            ImageButton imageButton9 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                            if (imageButton9 != null) {
                                                                                i = androidx.media3.ui.R.id.exo_shuffle;
                                                                                ImageButton imageButton10 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                if (imageButton10 != null) {
                                                                                    i = androidx.media3.ui.R.id.exo_subtitle;
                                                                                    ImageButton imageButton11 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (imageButton11 != null) {
                                                                                        i = androidx.media3.ui.R.id.exo_time;
                                                                                        LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (linearLayout5 != null) {
                                                                                            i = R.id.exo_top_controls;
                                                                                            LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (linearLayout6 != null) {
                                                                                                i = androidx.media3.ui.R.id.exo_vr;
                                                                                                ImageButton imageButton12 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (imageButton12 != null) {
                                                                                                    return new ExoPlayerControlViewBinding(rootView, linearLayout, frameLayout, linearLayout2, viewFindChildViewById, textView, linearLayout3, horizontalScrollView, imageButton, viewFindChildViewById2, linearLayout4, imageButton2, imageButton3, imageButton4, imageButton5, imageButton6, textView2, imageButton7, defaultTimeBar, imageButton8, imageButton9, imageButton10, imageButton11, linearLayout5, linearLayout6, imageButton12);
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
