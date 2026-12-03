package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.gunes.tv.R;
import com.pierfrancescosoffritti.androidyoutubeplayer.core.player.views.YouTubePlayerView;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentYoutubePlayerBinding implements ViewBinding {
    public final MaterialButton btnErrorOpenYoutube;
    public final MaterialButton btnErrorReturnBrowser;
    public final MaterialButton btnErrorTryWeb;
    public final MaterialButton btnOpenInYoutube;
    public final MaterialButton btnSwitchEngine;
    public final ImageButton btnYoutubeForward;
    public final ImageButton btnYoutubeMiniClose;
    public final ImageButton btnYoutubeMiniExpand;
    public final ImageButton btnYoutubeMiniPlayPause;
    public final ImageButton btnYoutubeNext;
    public final ImageButton btnYoutubePip;
    public final ImageButton btnYoutubePlayPause;
    public final ImageButton btnYoutubePrev;
    public final MaterialButton btnYoutubeQuality;
    public final ImageButton btnYoutubeRewind;
    public final ImageButton btnbackYoutube;
    public final LinearLayout centerTransportControls;
    public final ImageView ivYoutubeHudIcon;
    public final LinearLayout layoutYoutubeBottomBar;
    public final FrameLayout layoutYoutubeControls;
    public final LinearLayout layoutYoutubeError;
    public final LinearLayout layoutYoutubeHud;
    public final FrameLayout layoutYoutubeMiniControls;
    public final FrameLayout layoutYoutubeRoot;
    public final ProgressBar progressYoutubeLoading;
    private final FrameLayout rootView;
    public final SeekBar seekbarYoutube;
    public final LinearLayout topBarYoutube;
    public final TextView tvYoutubeChannel;
    public final TextView tvYoutubeCurrentTime;
    public final TextView tvYoutubeDuration;
    public final TextView tvYoutubeErrorMessage;
    public final TextView tvYoutubeErrorTitle;
    public final TextView tvYoutubeHudText;
    public final TextView tvYoutubeMiniTitle;
    public final TextView tvYoutubeQueueInfo;
    public final TextView tvYoutubeTitle;
    public final WebView webviewYoutubeFallback;
    public final YouTubePlayerView youtubePlayerView;

    private FragmentYoutubePlayerBinding(FrameLayout rootView, MaterialButton btnErrorOpenYoutube, MaterialButton btnErrorReturnBrowser, MaterialButton btnErrorTryWeb, MaterialButton btnOpenInYoutube, MaterialButton btnSwitchEngine, ImageButton btnYoutubeForward, ImageButton btnYoutubeMiniClose, ImageButton btnYoutubeMiniExpand, ImageButton btnYoutubeMiniPlayPause, ImageButton btnYoutubeNext, ImageButton btnYoutubePip, ImageButton btnYoutubePlayPause, ImageButton btnYoutubePrev, MaterialButton btnYoutubeQuality, ImageButton btnYoutubeRewind, ImageButton btnbackYoutube, LinearLayout centerTransportControls, ImageView ivYoutubeHudIcon, LinearLayout layoutYoutubeBottomBar, FrameLayout layoutYoutubeControls, LinearLayout layoutYoutubeError, LinearLayout layoutYoutubeHud, FrameLayout layoutYoutubeMiniControls, FrameLayout layoutYoutubeRoot, ProgressBar progressYoutubeLoading, SeekBar seekbarYoutube, LinearLayout topBarYoutube, TextView tvYoutubeChannel, TextView tvYoutubeCurrentTime, TextView tvYoutubeDuration, TextView tvYoutubeErrorMessage, TextView tvYoutubeErrorTitle, TextView tvYoutubeHudText, TextView tvYoutubeMiniTitle, TextView tvYoutubeQueueInfo, TextView tvYoutubeTitle, WebView webviewYoutubeFallback, YouTubePlayerView youtubePlayerView) {
        this.rootView = rootView;
        this.btnErrorOpenYoutube = btnErrorOpenYoutube;
        this.btnErrorReturnBrowser = btnErrorReturnBrowser;
        this.btnErrorTryWeb = btnErrorTryWeb;
        this.btnOpenInYoutube = btnOpenInYoutube;
        this.btnSwitchEngine = btnSwitchEngine;
        this.btnYoutubeForward = btnYoutubeForward;
        this.btnYoutubeMiniClose = btnYoutubeMiniClose;
        this.btnYoutubeMiniExpand = btnYoutubeMiniExpand;
        this.btnYoutubeMiniPlayPause = btnYoutubeMiniPlayPause;
        this.btnYoutubeNext = btnYoutubeNext;
        this.btnYoutubePip = btnYoutubePip;
        this.btnYoutubePlayPause = btnYoutubePlayPause;
        this.btnYoutubePrev = btnYoutubePrev;
        this.btnYoutubeQuality = btnYoutubeQuality;
        this.btnYoutubeRewind = btnYoutubeRewind;
        this.btnbackYoutube = btnbackYoutube;
        this.centerTransportControls = centerTransportControls;
        this.ivYoutubeHudIcon = ivYoutubeHudIcon;
        this.layoutYoutubeBottomBar = layoutYoutubeBottomBar;
        this.layoutYoutubeControls = layoutYoutubeControls;
        this.layoutYoutubeError = layoutYoutubeError;
        this.layoutYoutubeHud = layoutYoutubeHud;
        this.layoutYoutubeMiniControls = layoutYoutubeMiniControls;
        this.layoutYoutubeRoot = layoutYoutubeRoot;
        this.progressYoutubeLoading = progressYoutubeLoading;
        this.seekbarYoutube = seekbarYoutube;
        this.topBarYoutube = topBarYoutube;
        this.tvYoutubeChannel = tvYoutubeChannel;
        this.tvYoutubeCurrentTime = tvYoutubeCurrentTime;
        this.tvYoutubeDuration = tvYoutubeDuration;
        this.tvYoutubeErrorMessage = tvYoutubeErrorMessage;
        this.tvYoutubeErrorTitle = tvYoutubeErrorTitle;
        this.tvYoutubeHudText = tvYoutubeHudText;
        this.tvYoutubeMiniTitle = tvYoutubeMiniTitle;
        this.tvYoutubeQueueInfo = tvYoutubeQueueInfo;
        this.tvYoutubeTitle = tvYoutubeTitle;
        this.webviewYoutubeFallback = webviewYoutubeFallback;
        this.youtubePlayerView = youtubePlayerView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static FragmentYoutubePlayerBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentYoutubePlayerBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_youtube_player, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentYoutubePlayerBinding bind(View rootView) {
        int i = R.id.btn_error_open_youtube;
        MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
        if (materialButton != null) {
            i = R.id.btn_error_return_browser;
            MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton2 != null) {
                i = R.id.btn_error_try_web;
                MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton3 != null) {
                    i = R.id.btn_open_in_youtube;
                    MaterialButton materialButton4 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                    if (materialButton4 != null) {
                        i = R.id.btn_switch_engine;
                        MaterialButton materialButton5 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                        if (materialButton5 != null) {
                            i = R.id.btn_youtube_forward;
                            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                            if (imageButton != null) {
                                i = R.id.btn_youtube_mini_close;
                                ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                if (imageButton2 != null) {
                                    i = R.id.btn_youtube_mini_expand;
                                    ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                    if (imageButton3 != null) {
                                        i = R.id.btn_youtube_mini_play_pause;
                                        ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                        if (imageButton4 != null) {
                                            i = R.id.btn_youtube_next;
                                            ImageButton imageButton5 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                            if (imageButton5 != null) {
                                                i = R.id.btn_youtube_pip;
                                                ImageButton imageButton6 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                if (imageButton6 != null) {
                                                    i = R.id.btn_youtube_play_pause;
                                                    ImageButton imageButton7 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageButton7 != null) {
                                                        i = R.id.btn_youtube_prev;
                                                        ImageButton imageButton8 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (imageButton8 != null) {
                                                            i = R.id.btn_youtube_quality;
                                                            MaterialButton materialButton6 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                                            if (materialButton6 != null) {
                                                                i = R.id.btn_youtube_rewind;
                                                                ImageButton imageButton9 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                if (imageButton9 != null) {
                                                                    i = R.id.btnback_youtube;
                                                                    ImageButton imageButton10 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                    if (imageButton10 != null) {
                                                                        i = R.id.center_transport_controls;
                                                                        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                        if (linearLayout != null) {
                                                                            i = R.id.iv_youtube_hud_icon;
                                                                            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (imageView != null) {
                                                                                i = R.id.layout_youtube_bottom_bar;
                                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                if (linearLayout2 != null) {
                                                                                    i = R.id.layout_youtube_controls;
                                                                                    FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (frameLayout != null) {
                                                                                        i = R.id.layout_youtube_error;
                                                                                        LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (linearLayout3 != null) {
                                                                                            i = R.id.layout_youtube_hud;
                                                                                            LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (linearLayout4 != null) {
                                                                                                i = R.id.layout_youtube_mini_controls;
                                                                                                FrameLayout frameLayout2 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (frameLayout2 != null) {
                                                                                                    FrameLayout frameLayout3 = (FrameLayout) rootView;
                                                                                                    i = R.id.progress_youtube_loading;
                                                                                                    ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (progressBar != null) {
                                                                                                        i = R.id.seekbar_youtube;
                                                                                                        SeekBar seekBar = (SeekBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (seekBar != null) {
                                                                                                            i = R.id.top_bar_youtube;
                                                                                                            LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (linearLayout5 != null) {
                                                                                                                i = R.id.tv_youtube_channel;
                                                                                                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (textView != null) {
                                                                                                                    i = R.id.tv_youtube_current_time;
                                                                                                                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (textView2 != null) {
                                                                                                                        i = R.id.tv_youtube_duration;
                                                                                                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (textView3 != null) {
                                                                                                                            i = R.id.tv_youtube_error_message;
                                                                                                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (textView4 != null) {
                                                                                                                                i = R.id.tv_youtube_error_title;
                                                                                                                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (textView5 != null) {
                                                                                                                                    i = R.id.tv_youtube_hud_text;
                                                                                                                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (textView6 != null) {
                                                                                                                                        i = R.id.tv_youtube_mini_title;
                                                                                                                                        TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (textView7 != null) {
                                                                                                                                            i = R.id.tv_youtube_queue_info;
                                                                                                                                            TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (textView8 != null) {
                                                                                                                                                i = R.id.tv_youtube_title;
                                                                                                                                                TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (textView9 != null) {
                                                                                                                                                    i = R.id.webview_youtube_fallback;
                                                                                                                                                    WebView webView = (WebView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (webView != null) {
                                                                                                                                                        i = R.id.youtube_player_view;
                                                                                                                                                        YouTubePlayerView youTubePlayerView = (YouTubePlayerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (youTubePlayerView != null) {
                                                                                                                                                            return new FragmentYoutubePlayerBinding(frameLayout3, materialButton, materialButton2, materialButton3, materialButton4, materialButton5, imageButton, imageButton2, imageButton3, imageButton4, imageButton5, imageButton6, imageButton7, imageButton8, materialButton6, imageButton9, imageButton10, linearLayout, imageView, linearLayout2, frameLayout, linearLayout3, linearLayout4, frameLayout2, frameLayout3, progressBar, seekBar, linearLayout5, textView, textView2, textView3, textView4, textView5, textView6, textView7, textView8, textView9, webView, youTubePlayerView);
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
