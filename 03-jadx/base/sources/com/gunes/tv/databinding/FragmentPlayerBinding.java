package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.media3.ui.PlayerView;
import androidx.mediarouter.app.MediaRouteButton;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentPlayerBinding implements ViewBinding {
    public final PlayerView animationPlayerView;
    public final LinearLayout btnAudio;
    public final LinearLayout btnBackgroundMode;
    public final LinearLayout btnChannelList;
    public final LinearLayout btnChannelListLayoutToggle;
    public final ImageButton btnDlna;
    public final LinearLayout btnEpg;
    public final TextView btnEpgClose;
    public final TextView btnEpgNextChannel;
    public final TextView btnEpgPrevChannel;
    public final View btnNerdStats;
    public final Button btnNextEpisodeCancel;
    public final Button btnNextEpisodePlayNow;
    public final View btnPipAction;
    public final LinearLayout btnPlayerPlayPause;
    public final ImageButton btnPlayerSettings;
    public final LinearLayout btnQuality;
    public final View btnRadioAnimation;
    public final ImageButton btnRotate;
    public final LinearLayout btnScale;
    public final ImageButton btnScreenLockCenter;
    public final ImageButton btnScreenLockTop;
    public final Button btnSourceBannerDismiss;
    public final Button btnSourceBannerPrimary;
    public final LinearLayout btnSpeed;
    public final LinearLayout btnStreamSource;
    public final LinearLayout btnSubtitle;
    public final LinearLayout btnVisionPro;
    public final ImageButton btnback;
    public final FrameLayout castButtonContainer;
    public final MediaRouteButton castButtonPlayer;
    public final TextView channelName;
    public final LinearLayout channelNumberInputOverlay;
    public final TextView epgChannelName;
    public final TextView epgHeaderMeta;
    public final ProgressBar epgLoadingProgress;
    public final TextView epgNextDesc;
    public final LinearLayout epgNextRow;
    public final TextView epgNextTime;
    public final TextView epgNextTitle;
    public final TextView epgNoData;
    public final TextView epgNowCategory;
    public final TextView epgNowDesc;
    public final ProgressBar epgNowProgress;
    public final TextView epgNowRemaining;
    public final LinearLayout epgNowRow;
    public final TextView epgNowTime;
    public final TextView epgNowTitle;
    public final LinearLayout epgOverlay;
    public final TextView epgScheduleHeader;
    public final LinearLayout epgScheduleHeaderRow;
    public final ScrollView epgTimelineContainer;
    public final LinearLayout epgTimelineList;
    public final TextView epgTimelineText;
    public final CardView gestureFeedbackContainer;
    public final ImageView gestureIcon;
    public final TextView gestureText;
    public final RecyclerView inPlayerChannelRecycler;
    public final ImageView ivScaleIcon;
    public final ImageView ivSourceBannerIcon;
    public final ImageView ivSpeedBoostIcon;
    public final ImageView ivSpeedIcon;
    public final ImageView ivStreamSourceIcon;
    public final ProgressBar loadingProgressBar;
    public final LinearLayout mediaInfoContainer;
    public final TextView nextEpisodeCountdown;
    public final TextView nextEpisodeMeta;
    public final LinearLayout nextEpisodeOverlay;
    public final TextView nextEpisodeTitle;
    public final LinearLayout osdActionChipsRow;
    public final HorizontalScrollView osdBottomActionBar;
    public final LinearLayout osdBottomContainer;
    public final LinearLayout osdProgramInfoRow;
    public final LinearLayout osdTopContainer;
    public final RelativeLayout osdTopHeaderRow;
    public final LinearLayout osdTopRightControls;
    public final LinearLayout osdTopSpecsRow;
    public final HorizontalScrollView osdTopSpecsScroll;
    public final LinearLayout pillStreamStability;
    public final View playerCenterAnchor;
    public final PlayerView playerView;
    private final RelativeLayout rootView;
    public final LinearLayout rowMediaAudio;
    public final LinearLayout rowMediaNetwork;
    public final LinearLayout rowMediaVideo;
    public final FrameLayout seekOverlayContainer;
    public final LinearLayout speedBoostPill;
    public final LinearLayout streamSourceBanner;
    public final TextView tvAudioProText;
    public final TextView tvChannelListLayoutToggle;
    public final TextView tvChannelNumberDigits;
    public final TextView tvChannelNumberPreview;
    public final TextView tvIframeLoadingMessage;
    public final TextView tvLockCenterText;
    public final TextView tvLockCountdown;
    public final TextView tvMediaAudioInfo;
    public final TextView tvMediaNetworkInfo;
    public final TextView tvMediaVideoInfo;
    public final TextView tvOsdDurationInfo;
    public final TextView tvOsdProgramSubtitle;
    public final TextView tvOsdProgramTitle;
    public final TextView tvPlayerClock;
    public final TextView tvPlayerPlayPauseText;
    public final TextView tvScaleText;
    public final TextView tvSourceBannerSubtitle;
    public final TextView tvSourceBannerTitle;
    public final TextView tvSpeedBoostText;
    public final TextView tvSpeedText;
    public final TextView tvStreamBadgeAudio;
    public final TextView tvStreamBadgeDns;
    public final TextView tvStreamBadgeMode;
    public final TextView tvStreamBadgeQuality;
    public final TextView tvStreamBadgeSource;
    public final TextView tvStreamSourceText;
    public final TextView tvStreamStabilityText;
    public final TextView tvVisionProText;
    public final TextView zapBadgeLive;
    public final TextView zapChannelEpg;
    public final ImageView zapChannelLogo;
    public final TextView zapChannelName;
    public final LinearLayout zapOverlay;

    private FragmentPlayerBinding(RelativeLayout rootView, PlayerView animationPlayerView, LinearLayout btnAudio, LinearLayout btnBackgroundMode, LinearLayout btnChannelList, LinearLayout btnChannelListLayoutToggle, ImageButton btnDlna, LinearLayout btnEpg, TextView btnEpgClose, TextView btnEpgNextChannel, TextView btnEpgPrevChannel, View btnNerdStats, Button btnNextEpisodeCancel, Button btnNextEpisodePlayNow, View btnPipAction, LinearLayout btnPlayerPlayPause, ImageButton btnPlayerSettings, LinearLayout btnQuality, View btnRadioAnimation, ImageButton btnRotate, LinearLayout btnScale, ImageButton btnScreenLockCenter, ImageButton btnScreenLockTop, Button btnSourceBannerDismiss, Button btnSourceBannerPrimary, LinearLayout btnSpeed, LinearLayout btnStreamSource, LinearLayout btnSubtitle, LinearLayout btnVisionPro, ImageButton btnback, FrameLayout castButtonContainer, MediaRouteButton castButtonPlayer, TextView channelName, LinearLayout channelNumberInputOverlay, TextView epgChannelName, TextView epgHeaderMeta, ProgressBar epgLoadingProgress, TextView epgNextDesc, LinearLayout epgNextRow, TextView epgNextTime, TextView epgNextTitle, TextView epgNoData, TextView epgNowCategory, TextView epgNowDesc, ProgressBar epgNowProgress, TextView epgNowRemaining, LinearLayout epgNowRow, TextView epgNowTime, TextView epgNowTitle, LinearLayout epgOverlay, TextView epgScheduleHeader, LinearLayout epgScheduleHeaderRow, ScrollView epgTimelineContainer, LinearLayout epgTimelineList, TextView epgTimelineText, CardView gestureFeedbackContainer, ImageView gestureIcon, TextView gestureText, RecyclerView inPlayerChannelRecycler, ImageView ivScaleIcon, ImageView ivSourceBannerIcon, ImageView ivSpeedBoostIcon, ImageView ivSpeedIcon, ImageView ivStreamSourceIcon, ProgressBar loadingProgressBar, LinearLayout mediaInfoContainer, TextView nextEpisodeCountdown, TextView nextEpisodeMeta, LinearLayout nextEpisodeOverlay, TextView nextEpisodeTitle, LinearLayout osdActionChipsRow, HorizontalScrollView osdBottomActionBar, LinearLayout osdBottomContainer, LinearLayout osdProgramInfoRow, LinearLayout osdTopContainer, RelativeLayout osdTopHeaderRow, LinearLayout osdTopRightControls, LinearLayout osdTopSpecsRow, HorizontalScrollView osdTopSpecsScroll, LinearLayout pillStreamStability, View playerCenterAnchor, PlayerView playerView, LinearLayout rowMediaAudio, LinearLayout rowMediaNetwork, LinearLayout rowMediaVideo, FrameLayout seekOverlayContainer, LinearLayout speedBoostPill, LinearLayout streamSourceBanner, TextView tvAudioProText, TextView tvChannelListLayoutToggle, TextView tvChannelNumberDigits, TextView tvChannelNumberPreview, TextView tvIframeLoadingMessage, TextView tvLockCenterText, TextView tvLockCountdown, TextView tvMediaAudioInfo, TextView tvMediaNetworkInfo, TextView tvMediaVideoInfo, TextView tvOsdDurationInfo, TextView tvOsdProgramSubtitle, TextView tvOsdProgramTitle, TextView tvPlayerClock, TextView tvPlayerPlayPauseText, TextView tvScaleText, TextView tvSourceBannerSubtitle, TextView tvSourceBannerTitle, TextView tvSpeedBoostText, TextView tvSpeedText, TextView tvStreamBadgeAudio, TextView tvStreamBadgeDns, TextView tvStreamBadgeMode, TextView tvStreamBadgeQuality, TextView tvStreamBadgeSource, TextView tvStreamSourceText, TextView tvStreamStabilityText, TextView tvVisionProText, TextView zapBadgeLive, TextView zapChannelEpg, ImageView zapChannelLogo, TextView zapChannelName, LinearLayout zapOverlay) {
        this.rootView = rootView;
        this.animationPlayerView = animationPlayerView;
        this.btnAudio = btnAudio;
        this.btnBackgroundMode = btnBackgroundMode;
        this.btnChannelList = btnChannelList;
        this.btnChannelListLayoutToggle = btnChannelListLayoutToggle;
        this.btnDlna = btnDlna;
        this.btnEpg = btnEpg;
        this.btnEpgClose = btnEpgClose;
        this.btnEpgNextChannel = btnEpgNextChannel;
        this.btnEpgPrevChannel = btnEpgPrevChannel;
        this.btnNerdStats = btnNerdStats;
        this.btnNextEpisodeCancel = btnNextEpisodeCancel;
        this.btnNextEpisodePlayNow = btnNextEpisodePlayNow;
        this.btnPipAction = btnPipAction;
        this.btnPlayerPlayPause = btnPlayerPlayPause;
        this.btnPlayerSettings = btnPlayerSettings;
        this.btnQuality = btnQuality;
        this.btnRadioAnimation = btnRadioAnimation;
        this.btnRotate = btnRotate;
        this.btnScale = btnScale;
        this.btnScreenLockCenter = btnScreenLockCenter;
        this.btnScreenLockTop = btnScreenLockTop;
        this.btnSourceBannerDismiss = btnSourceBannerDismiss;
        this.btnSourceBannerPrimary = btnSourceBannerPrimary;
        this.btnSpeed = btnSpeed;
        this.btnStreamSource = btnStreamSource;
        this.btnSubtitle = btnSubtitle;
        this.btnVisionPro = btnVisionPro;
        this.btnback = btnback;
        this.castButtonContainer = castButtonContainer;
        this.castButtonPlayer = castButtonPlayer;
        this.channelName = channelName;
        this.channelNumberInputOverlay = channelNumberInputOverlay;
        this.epgChannelName = epgChannelName;
        this.epgHeaderMeta = epgHeaderMeta;
        this.epgLoadingProgress = epgLoadingProgress;
        this.epgNextDesc = epgNextDesc;
        this.epgNextRow = epgNextRow;
        this.epgNextTime = epgNextTime;
        this.epgNextTitle = epgNextTitle;
        this.epgNoData = epgNoData;
        this.epgNowCategory = epgNowCategory;
        this.epgNowDesc = epgNowDesc;
        this.epgNowProgress = epgNowProgress;
        this.epgNowRemaining = epgNowRemaining;
        this.epgNowRow = epgNowRow;
        this.epgNowTime = epgNowTime;
        this.epgNowTitle = epgNowTitle;
        this.epgOverlay = epgOverlay;
        this.epgScheduleHeader = epgScheduleHeader;
        this.epgScheduleHeaderRow = epgScheduleHeaderRow;
        this.epgTimelineContainer = epgTimelineContainer;
        this.epgTimelineList = epgTimelineList;
        this.epgTimelineText = epgTimelineText;
        this.gestureFeedbackContainer = gestureFeedbackContainer;
        this.gestureIcon = gestureIcon;
        this.gestureText = gestureText;
        this.inPlayerChannelRecycler = inPlayerChannelRecycler;
        this.ivScaleIcon = ivScaleIcon;
        this.ivSourceBannerIcon = ivSourceBannerIcon;
        this.ivSpeedBoostIcon = ivSpeedBoostIcon;
        this.ivSpeedIcon = ivSpeedIcon;
        this.ivStreamSourceIcon = ivStreamSourceIcon;
        this.loadingProgressBar = loadingProgressBar;
        this.mediaInfoContainer = mediaInfoContainer;
        this.nextEpisodeCountdown = nextEpisodeCountdown;
        this.nextEpisodeMeta = nextEpisodeMeta;
        this.nextEpisodeOverlay = nextEpisodeOverlay;
        this.nextEpisodeTitle = nextEpisodeTitle;
        this.osdActionChipsRow = osdActionChipsRow;
        this.osdBottomActionBar = osdBottomActionBar;
        this.osdBottomContainer = osdBottomContainer;
        this.osdProgramInfoRow = osdProgramInfoRow;
        this.osdTopContainer = osdTopContainer;
        this.osdTopHeaderRow = osdTopHeaderRow;
        this.osdTopRightControls = osdTopRightControls;
        this.osdTopSpecsRow = osdTopSpecsRow;
        this.osdTopSpecsScroll = osdTopSpecsScroll;
        this.pillStreamStability = pillStreamStability;
        this.playerCenterAnchor = playerCenterAnchor;
        this.playerView = playerView;
        this.rowMediaAudio = rowMediaAudio;
        this.rowMediaNetwork = rowMediaNetwork;
        this.rowMediaVideo = rowMediaVideo;
        this.seekOverlayContainer = seekOverlayContainer;
        this.speedBoostPill = speedBoostPill;
        this.streamSourceBanner = streamSourceBanner;
        this.tvAudioProText = tvAudioProText;
        this.tvChannelListLayoutToggle = tvChannelListLayoutToggle;
        this.tvChannelNumberDigits = tvChannelNumberDigits;
        this.tvChannelNumberPreview = tvChannelNumberPreview;
        this.tvIframeLoadingMessage = tvIframeLoadingMessage;
        this.tvLockCenterText = tvLockCenterText;
        this.tvLockCountdown = tvLockCountdown;
        this.tvMediaAudioInfo = tvMediaAudioInfo;
        this.tvMediaNetworkInfo = tvMediaNetworkInfo;
        this.tvMediaVideoInfo = tvMediaVideoInfo;
        this.tvOsdDurationInfo = tvOsdDurationInfo;
        this.tvOsdProgramSubtitle = tvOsdProgramSubtitle;
        this.tvOsdProgramTitle = tvOsdProgramTitle;
        this.tvPlayerClock = tvPlayerClock;
        this.tvPlayerPlayPauseText = tvPlayerPlayPauseText;
        this.tvScaleText = tvScaleText;
        this.tvSourceBannerSubtitle = tvSourceBannerSubtitle;
        this.tvSourceBannerTitle = tvSourceBannerTitle;
        this.tvSpeedBoostText = tvSpeedBoostText;
        this.tvSpeedText = tvSpeedText;
        this.tvStreamBadgeAudio = tvStreamBadgeAudio;
        this.tvStreamBadgeDns = tvStreamBadgeDns;
        this.tvStreamBadgeMode = tvStreamBadgeMode;
        this.tvStreamBadgeQuality = tvStreamBadgeQuality;
        this.tvStreamBadgeSource = tvStreamBadgeSource;
        this.tvStreamSourceText = tvStreamSourceText;
        this.tvStreamStabilityText = tvStreamStabilityText;
        this.tvVisionProText = tvVisionProText;
        this.zapBadgeLive = zapBadgeLive;
        this.zapChannelEpg = zapChannelEpg;
        this.zapChannelLogo = zapChannelLogo;
        this.zapChannelName = zapChannelName;
        this.zapOverlay = zapOverlay;
    }

    @Override // androidx.viewbinding.ViewBinding
    public RelativeLayout getRoot() {
        return this.rootView;
    }

    public static FragmentPlayerBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentPlayerBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_player, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentPlayerBinding bind(View rootView) {
        View viewFindChildViewById;
        View viewFindChildViewById2;
        View viewFindChildViewById3;
        View viewFindChildViewById4;
        int i = R.id.animation_player_view;
        PlayerView playerView = (PlayerView) ViewBindings.findChildViewById(rootView, i);
        if (playerView != null) {
            i = R.id.btn_audio;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
            if (linearLayout != null) {
                i = R.id.btn_background_mode;
                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                if (linearLayout2 != null) {
                    i = R.id.btn_channel_list;
                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                    if (linearLayout3 != null) {
                        i = R.id.btn_channel_list_layout_toggle;
                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                        if (linearLayout4 != null) {
                            i = R.id.btn_dlna;
                            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                            if (imageButton != null) {
                                i = R.id.btn_epg;
                                LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                if (linearLayout5 != null) {
                                    i = R.id.btn_epg_close;
                                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView != null) {
                                        i = R.id.btn_epg_next_channel;
                                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView2 != null) {
                                            i = R.id.btn_epg_prev_channel;
                                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView3 != null && (viewFindChildViewById = ViewBindings.findChildViewById(rootView, (i = R.id.btn_nerd_stats))) != null) {
                                                i = R.id.btn_next_episode_cancel;
                                                Button button = (Button) ViewBindings.findChildViewById(rootView, i);
                                                if (button != null) {
                                                    i = R.id.btn_next_episode_play_now;
                                                    Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                    if (button2 != null && (viewFindChildViewById2 = ViewBindings.findChildViewById(rootView, (i = R.id.btn_pip_action))) != null) {
                                                        i = R.id.btn_player_play_pause;
                                                        LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                        if (linearLayout6 != null) {
                                                            i = R.id.btn_player_settings;
                                                            ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                            if (imageButton2 != null) {
                                                                i = R.id.btn_quality;
                                                                LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                if (linearLayout7 != null && (viewFindChildViewById3 = ViewBindings.findChildViewById(rootView, (i = R.id.btn_radio_animation))) != null) {
                                                                    i = R.id.btn_rotate;
                                                                    ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                    if (imageButton3 != null) {
                                                                        i = R.id.btn_scale;
                                                                        LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                        if (linearLayout8 != null) {
                                                                            i = R.id.btn_screen_lock_center;
                                                                            ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                            if (imageButton4 != null) {
                                                                                i = R.id.btn_screen_lock_top;
                                                                                ImageButton imageButton5 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                if (imageButton5 != null) {
                                                                                    i = R.id.btn_source_banner_dismiss;
                                                                                    Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (button3 != null) {
                                                                                        i = R.id.btn_source_banner_primary;
                                                                                        Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (button4 != null) {
                                                                                            i = R.id.btn_speed;
                                                                                            LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (linearLayout9 != null) {
                                                                                                i = R.id.btn_stream_source;
                                                                                                LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (linearLayout10 != null) {
                                                                                                    i = R.id.btn_subtitle;
                                                                                                    LinearLayout linearLayout11 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (linearLayout11 != null) {
                                                                                                        i = R.id.btn_vision_pro;
                                                                                                        LinearLayout linearLayout12 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (linearLayout12 != null) {
                                                                                                            i = R.id.btnback;
                                                                                                            ImageButton imageButton6 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (imageButton6 != null) {
                                                                                                                i = R.id.cast_button_container;
                                                                                                                FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (frameLayout != null) {
                                                                                                                    i = R.id.cast_button_player;
                                                                                                                    MediaRouteButton mediaRouteButton = (MediaRouteButton) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (mediaRouteButton != null) {
                                                                                                                        i = R.id.channel_name;
                                                                                                                        TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (textView4 != null) {
                                                                                                                            i = R.id.channel_number_input_overlay;
                                                                                                                            LinearLayout linearLayout13 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (linearLayout13 != null) {
                                                                                                                                i = R.id.epg_channel_name;
                                                                                                                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (textView5 != null) {
                                                                                                                                    i = R.id.epg_header_meta;
                                                                                                                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (textView6 != null) {
                                                                                                                                        i = R.id.epg_loading_progress;
                                                                                                                                        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (progressBar != null) {
                                                                                                                                            i = R.id.epg_next_desc;
                                                                                                                                            TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (textView7 != null) {
                                                                                                                                                i = R.id.epg_next_row;
                                                                                                                                                LinearLayout linearLayout14 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (linearLayout14 != null) {
                                                                                                                                                    i = R.id.epg_next_time;
                                                                                                                                                    TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (textView8 != null) {
                                                                                                                                                        i = R.id.epg_next_title;
                                                                                                                                                        TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (textView9 != null) {
                                                                                                                                                            i = R.id.epg_no_data;
                                                                                                                                                            TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (textView10 != null) {
                                                                                                                                                                i = R.id.epg_now_category;
                                                                                                                                                                TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (textView11 != null) {
                                                                                                                                                                    i = R.id.epg_now_desc;
                                                                                                                                                                    TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                    if (textView12 != null) {
                                                                                                                                                                        i = R.id.epg_now_progress;
                                                                                                                                                                        ProgressBar progressBar2 = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                        if (progressBar2 != null) {
                                                                                                                                                                            i = R.id.epg_now_remaining;
                                                                                                                                                                            TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                            if (textView13 != null) {
                                                                                                                                                                                i = R.id.epg_now_row;
                                                                                                                                                                                LinearLayout linearLayout15 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                if (linearLayout15 != null) {
                                                                                                                                                                                    i = R.id.epg_now_time;
                                                                                                                                                                                    TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                    if (textView14 != null) {
                                                                                                                                                                                        i = R.id.epg_now_title;
                                                                                                                                                                                        TextView textView15 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                        if (textView15 != null) {
                                                                                                                                                                                            i = R.id.epg_overlay;
                                                                                                                                                                                            LinearLayout linearLayout16 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                            if (linearLayout16 != null) {
                                                                                                                                                                                                i = R.id.epg_schedule_header;
                                                                                                                                                                                                TextView textView16 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                if (textView16 != null) {
                                                                                                                                                                                                    i = R.id.epg_schedule_header_row;
                                                                                                                                                                                                    LinearLayout linearLayout17 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                    if (linearLayout17 != null) {
                                                                                                                                                                                                        i = R.id.epg_timeline_container;
                                                                                                                                                                                                        ScrollView scrollView = (ScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                        if (scrollView != null) {
                                                                                                                                                                                                            i = R.id.epg_timeline_list;
                                                                                                                                                                                                            LinearLayout linearLayout18 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                            if (linearLayout18 != null) {
                                                                                                                                                                                                                i = R.id.epg_timeline_text;
                                                                                                                                                                                                                TextView textView17 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                if (textView17 != null) {
                                                                                                                                                                                                                    i = R.id.gesture_feedback_container;
                                                                                                                                                                                                                    CardView cardView = (CardView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                    if (cardView != null) {
                                                                                                                                                                                                                        i = R.id.gesture_icon;
                                                                                                                                                                                                                        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                        if (imageView != null) {
                                                                                                                                                                                                                            i = R.id.gesture_text;
                                                                                                                                                                                                                            TextView textView18 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                            if (textView18 != null) {
                                                                                                                                                                                                                                i = R.id.in_player_channel_recycler;
                                                                                                                                                                                                                                RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                if (recyclerView != null) {
                                                                                                                                                                                                                                    i = R.id.iv_scale_icon;
                                                                                                                                                                                                                                    ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                    if (imageView2 != null) {
                                                                                                                                                                                                                                        i = R.id.iv_source_banner_icon;
                                                                                                                                                                                                                                        ImageView imageView3 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                        if (imageView3 != null) {
                                                                                                                                                                                                                                            i = R.id.iv_speed_boost_icon;
                                                                                                                                                                                                                                            ImageView imageView4 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                            if (imageView4 != null) {
                                                                                                                                                                                                                                                i = R.id.iv_speed_icon;
                                                                                                                                                                                                                                                ImageView imageView5 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                if (imageView5 != null) {
                                                                                                                                                                                                                                                    i = R.id.iv_stream_source_icon;
                                                                                                                                                                                                                                                    ImageView imageView6 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                    if (imageView6 != null) {
                                                                                                                                                                                                                                                        i = R.id.loading_progress_bar;
                                                                                                                                                                                                                                                        ProgressBar progressBar3 = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                        if (progressBar3 != null) {
                                                                                                                                                                                                                                                            i = R.id.media_info_container;
                                                                                                                                                                                                                                                            LinearLayout linearLayout19 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                            if (linearLayout19 != null) {
                                                                                                                                                                                                                                                                i = R.id.next_episode_countdown;
                                                                                                                                                                                                                                                                TextView textView19 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                if (textView19 != null) {
                                                                                                                                                                                                                                                                    i = R.id.next_episode_meta;
                                                                                                                                                                                                                                                                    TextView textView20 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                    if (textView20 != null) {
                                                                                                                                                                                                                                                                        i = R.id.next_episode_overlay;
                                                                                                                                                                                                                                                                        LinearLayout linearLayout20 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                        if (linearLayout20 != null) {
                                                                                                                                                                                                                                                                            i = R.id.next_episode_title;
                                                                                                                                                                                                                                                                            TextView textView21 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                            if (textView21 != null) {
                                                                                                                                                                                                                                                                                i = R.id.osd_action_chips_row;
                                                                                                                                                                                                                                                                                LinearLayout linearLayout21 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                if (linearLayout21 != null) {
                                                                                                                                                                                                                                                                                    i = R.id.osd_bottom_action_bar;
                                                                                                                                                                                                                                                                                    HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                    if (horizontalScrollView != null) {
                                                                                                                                                                                                                                                                                        i = R.id.osd_bottom_container;
                                                                                                                                                                                                                                                                                        LinearLayout linearLayout22 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                        if (linearLayout22 != null) {
                                                                                                                                                                                                                                                                                            i = R.id.osd_program_info_row;
                                                                                                                                                                                                                                                                                            LinearLayout linearLayout23 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                            if (linearLayout23 != null) {
                                                                                                                                                                                                                                                                                                i = R.id.osd_top_container;
                                                                                                                                                                                                                                                                                                LinearLayout linearLayout24 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                if (linearLayout24 != null) {
                                                                                                                                                                                                                                                                                                    i = R.id.osd_top_header_row;
                                                                                                                                                                                                                                                                                                    RelativeLayout relativeLayout = (RelativeLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                    if (relativeLayout != null) {
                                                                                                                                                                                                                                                                                                        i = R.id.osd_top_right_controls;
                                                                                                                                                                                                                                                                                                        LinearLayout linearLayout25 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                        if (linearLayout25 != null) {
                                                                                                                                                                                                                                                                                                            i = R.id.osd_top_specs_row;
                                                                                                                                                                                                                                                                                                            LinearLayout linearLayout26 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                            if (linearLayout26 != null) {
                                                                                                                                                                                                                                                                                                                i = R.id.osd_top_specs_scroll;
                                                                                                                                                                                                                                                                                                                HorizontalScrollView horizontalScrollView2 = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                if (horizontalScrollView2 != null) {
                                                                                                                                                                                                                                                                                                                    i = R.id.pill_stream_stability;
                                                                                                                                                                                                                                                                                                                    LinearLayout linearLayout27 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                    if (linearLayout27 != null && (viewFindChildViewById4 = ViewBindings.findChildViewById(rootView, (i = R.id.player_center_anchor))) != null) {
                                                                                                                                                                                                                                                                                                                        i = R.id.player_view;
                                                                                                                                                                                                                                                                                                                        PlayerView playerView2 = (PlayerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                        if (playerView2 != null) {
                                                                                                                                                                                                                                                                                                                            i = R.id.row_media_audio;
                                                                                                                                                                                                                                                                                                                            LinearLayout linearLayout28 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                            if (linearLayout28 != null) {
                                                                                                                                                                                                                                                                                                                                i = R.id.row_media_network;
                                                                                                                                                                                                                                                                                                                                LinearLayout linearLayout29 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                if (linearLayout29 != null) {
                                                                                                                                                                                                                                                                                                                                    i = R.id.row_media_video;
                                                                                                                                                                                                                                                                                                                                    LinearLayout linearLayout30 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                    if (linearLayout30 != null) {
                                                                                                                                                                                                                                                                                                                                        i = R.id.seek_overlay_container;
                                                                                                                                                                                                                                                                                                                                        FrameLayout frameLayout2 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                        if (frameLayout2 != null) {
                                                                                                                                                                                                                                                                                                                                            i = R.id.speed_boost_pill;
                                                                                                                                                                                                                                                                                                                                            LinearLayout linearLayout31 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                            if (linearLayout31 != null) {
                                                                                                                                                                                                                                                                                                                                                i = R.id.stream_source_banner;
                                                                                                                                                                                                                                                                                                                                                LinearLayout linearLayout32 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                if (linearLayout32 != null) {
                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_audio_pro_text;
                                                                                                                                                                                                                                                                                                                                                    TextView textView22 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                    if (textView22 != null) {
                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_channel_list_layout_toggle;
                                                                                                                                                                                                                                                                                                                                                        TextView textView23 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                        if (textView23 != null) {
                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_channel_number_digits;
                                                                                                                                                                                                                                                                                                                                                            TextView textView24 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                            if (textView24 != null) {
                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_channel_number_preview;
                                                                                                                                                                                                                                                                                                                                                                TextView textView25 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                if (textView25 != null) {
                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_iframe_loading_message;
                                                                                                                                                                                                                                                                                                                                                                    TextView textView26 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                    if (textView26 != null) {
                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_lock_center_text;
                                                                                                                                                                                                                                                                                                                                                                        TextView textView27 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                        if (textView27 != null) {
                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_lock_countdown;
                                                                                                                                                                                                                                                                                                                                                                            TextView textView28 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                            if (textView28 != null) {
                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_media_audio_info;
                                                                                                                                                                                                                                                                                                                                                                                TextView textView29 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                if (textView29 != null) {
                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_media_network_info;
                                                                                                                                                                                                                                                                                                                                                                                    TextView textView30 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                    if (textView30 != null) {
                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_media_video_info;
                                                                                                                                                                                                                                                                                                                                                                                        TextView textView31 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                        if (textView31 != null) {
                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_osd_duration_info;
                                                                                                                                                                                                                                                                                                                                                                                            TextView textView32 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                            if (textView32 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_osd_program_subtitle;
                                                                                                                                                                                                                                                                                                                                                                                                TextView textView33 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                if (textView33 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_osd_program_title;
                                                                                                                                                                                                                                                                                                                                                                                                    TextView textView34 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                    if (textView34 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_player_clock;
                                                                                                                                                                                                                                                                                                                                                                                                        TextView textView35 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                        if (textView35 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_player_play_pause_text;
                                                                                                                                                                                                                                                                                                                                                                                                            TextView textView36 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                            if (textView36 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_scale_text;
                                                                                                                                                                                                                                                                                                                                                                                                                TextView textView37 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                if (textView37 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_source_banner_subtitle;
                                                                                                                                                                                                                                                                                                                                                                                                                    TextView textView38 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                    if (textView38 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_source_banner_title;
                                                                                                                                                                                                                                                                                                                                                                                                                        TextView textView39 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                        if (textView39 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_speed_boost_text;
                                                                                                                                                                                                                                                                                                                                                                                                                            TextView textView40 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                            if (textView40 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_speed_text;
                                                                                                                                                                                                                                                                                                                                                                                                                                TextView textView41 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                if (textView41 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_stream_badge_audio;
                                                                                                                                                                                                                                                                                                                                                                                                                                    TextView textView42 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                    if (textView42 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_stream_badge_dns;
                                                                                                                                                                                                                                                                                                                                                                                                                                        TextView textView43 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                        if (textView43 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_stream_badge_mode;
                                                                                                                                                                                                                                                                                                                                                                                                                                            TextView textView44 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                            if (textView44 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_stream_badge_quality;
                                                                                                                                                                                                                                                                                                                                                                                                                                                TextView textView45 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                if (textView45 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.tv_stream_badge_source;
                                                                                                                                                                                                                                                                                                                                                                                                                                                    TextView textView46 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                    if (textView46 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.tv_stream_source_text;
                                                                                                                                                                                                                                                                                                                                                                                                                                                        TextView textView47 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                        if (textView47 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.tv_stream_stability_text;
                                                                                                                                                                                                                                                                                                                                                                                                                                                            TextView textView48 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                            if (textView48 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.tv_vision_pro_text;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                TextView textView49 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                if (textView49 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.zap_badge_live;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                    TextView textView50 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                    if (textView50 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                        i = R.id.zap_channel_epg;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                        TextView textView51 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                        if (textView51 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                            i = R.id.zap_channel_logo;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                            ImageView imageView7 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                            if (imageView7 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                i = R.id.zap_channel_name;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                TextView textView52 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                if (textView52 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    i = R.id.zap_overlay;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    LinearLayout linearLayout33 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    if (linearLayout33 != null) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        return new FragmentPlayerBinding((RelativeLayout) rootView, playerView, linearLayout, linearLayout2, linearLayout3, linearLayout4, imageButton, linearLayout5, textView, textView2, textView3, viewFindChildViewById, button, button2, viewFindChildViewById2, linearLayout6, imageButton2, linearLayout7, viewFindChildViewById3, imageButton3, linearLayout8, imageButton4, imageButton5, button3, button4, linearLayout9, linearLayout10, linearLayout11, linearLayout12, imageButton6, frameLayout, mediaRouteButton, textView4, linearLayout13, textView5, textView6, progressBar, textView7, linearLayout14, textView8, textView9, textView10, textView11, textView12, progressBar2, textView13, linearLayout15, textView14, textView15, linearLayout16, textView16, linearLayout17, scrollView, linearLayout18, textView17, cardView, imageView, textView18, recyclerView, imageView2, imageView3, imageView4, imageView5, imageView6, progressBar3, linearLayout19, textView19, textView20, linearLayout20, textView21, linearLayout21, horizontalScrollView, linearLayout22, linearLayout23, linearLayout24, relativeLayout, linearLayout25, linearLayout26, horizontalScrollView2, linearLayout27, viewFindChildViewById4, playerView2, linearLayout28, linearLayout29, linearLayout30, frameLayout2, linearLayout31, linearLayout32, textView22, textView23, textView24, textView25, textView26, textView27, textView28, textView29, textView30, textView31, textView32, textView33, textView34, textView35, textView36, textView37, textView38, textView39, textView40, textView41, textView42, textView43, textView44, textView45, textView46, textView47, textView48, textView49, textView50, textView51, imageView7, textView52, linearLayout33);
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
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
