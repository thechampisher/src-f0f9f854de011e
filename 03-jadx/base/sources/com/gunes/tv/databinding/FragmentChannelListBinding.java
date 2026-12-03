package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.media3.ui.PlayerView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.airbnb.lottie.LottieAnimationView;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentChannelListBinding implements ViewBinding {
    public final MaterialButton btnCategoryFilter;
    public final ImageButton btnGridBack;
    public final ImageButton btnOpenSearch;
    public final Button btnPreviewFullscreen;
    public final TextView btnProviderSwitch;
    public final MaterialButton btnSort;
    public final RecyclerView categoryRecyclerView;
    public final View contentLayout;
    public final LottieAnimationView errorAnimationView;
    public final LinearLayout errorLayout;
    public final TextView errorTextView;
    public final ImageView ivPreviewBackdrop;
    public final MaterialCardView liveMiniPlayerCard;
    public final PlayerView liveMiniPlayerView;
    public final LottieAnimationView loadingAnimationView;
    public final ProgressBar previewEpgBar;
    public final ProgressBar previewLoadingSpinner;
    public final TextView refreshStatusTextView;
    private final ConstraintLayout rootView;
    public final HorizontalScrollView topMenuContainer;
    public final TextView tvPreviewBadgeLive;
    public final TextView tvPreviewChannelEpg;
    public final TextView tvPreviewStreamInfo;
    public final TextView tvPreviewTimeRemaining;

    private FragmentChannelListBinding(ConstraintLayout rootView, MaterialButton btnCategoryFilter, ImageButton btnGridBack, ImageButton btnOpenSearch, Button btnPreviewFullscreen, TextView btnProviderSwitch, MaterialButton btnSort, RecyclerView categoryRecyclerView, View contentLayout, LottieAnimationView errorAnimationView, LinearLayout errorLayout, TextView errorTextView, ImageView ivPreviewBackdrop, MaterialCardView liveMiniPlayerCard, PlayerView liveMiniPlayerView, LottieAnimationView loadingAnimationView, ProgressBar previewEpgBar, ProgressBar previewLoadingSpinner, TextView refreshStatusTextView, HorizontalScrollView topMenuContainer, TextView tvPreviewBadgeLive, TextView tvPreviewChannelEpg, TextView tvPreviewStreamInfo, TextView tvPreviewTimeRemaining) {
        this.rootView = rootView;
        this.btnCategoryFilter = btnCategoryFilter;
        this.btnGridBack = btnGridBack;
        this.btnOpenSearch = btnOpenSearch;
        this.btnPreviewFullscreen = btnPreviewFullscreen;
        this.btnProviderSwitch = btnProviderSwitch;
        this.btnSort = btnSort;
        this.categoryRecyclerView = categoryRecyclerView;
        this.contentLayout = contentLayout;
        this.errorAnimationView = errorAnimationView;
        this.errorLayout = errorLayout;
        this.errorTextView = errorTextView;
        this.ivPreviewBackdrop = ivPreviewBackdrop;
        this.liveMiniPlayerCard = liveMiniPlayerCard;
        this.liveMiniPlayerView = liveMiniPlayerView;
        this.loadingAnimationView = loadingAnimationView;
        this.previewEpgBar = previewEpgBar;
        this.previewLoadingSpinner = previewLoadingSpinner;
        this.refreshStatusTextView = refreshStatusTextView;
        this.topMenuContainer = topMenuContainer;
        this.tvPreviewBadgeLive = tvPreviewBadgeLive;
        this.tvPreviewChannelEpg = tvPreviewChannelEpg;
        this.tvPreviewStreamInfo = tvPreviewStreamInfo;
        this.tvPreviewTimeRemaining = tvPreviewTimeRemaining;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static FragmentChannelListBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentChannelListBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_channel_list, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentChannelListBinding bind(View rootView) {
        View viewFindChildViewById;
        int i = R.id.btn_category_filter;
        MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
        if (materialButton != null) {
            i = R.id.btn_grid_back;
            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton != null) {
                i = R.id.btn_open_search;
                ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                if (imageButton2 != null) {
                    i = R.id.btn_preview_fullscreen;
                    Button button = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button != null) {
                        i = R.id.btn_provider_switch;
                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView != null) {
                            i = R.id.btn_sort;
                            MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                            if (materialButton2 != null) {
                                i = R.id.category_recycler_view;
                                RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                if (recyclerView != null && (viewFindChildViewById = ViewBindings.findChildViewById(rootView, (i = R.id.content_layout))) != null) {
                                    i = R.id.error_animation_view;
                                    LottieAnimationView lottieAnimationView = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                    if (lottieAnimationView != null) {
                                        i = R.id.error_layout;
                                        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                        if (linearLayout != null) {
                                            i = R.id.error_text_view;
                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView2 != null) {
                                                i = R.id.iv_preview_backdrop;
                                                ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                if (imageView != null) {
                                                    i = R.id.live_mini_player_card;
                                                    MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                    if (materialCardView != null) {
                                                        i = R.id.live_mini_player_view;
                                                        PlayerView playerView = (PlayerView) ViewBindings.findChildViewById(rootView, i);
                                                        if (playerView != null) {
                                                            i = R.id.loading_animation_view;
                                                            LottieAnimationView lottieAnimationView2 = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                                            if (lottieAnimationView2 != null) {
                                                                i = R.id.preview_epg_bar;
                                                                ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                if (progressBar != null) {
                                                                    i = R.id.preview_loading_spinner;
                                                                    ProgressBar progressBar2 = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                    if (progressBar2 != null) {
                                                                        i = R.id.refresh_status_text_view;
                                                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (textView3 != null) {
                                                                            i = R.id.top_menu_container;
                                                                            HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (horizontalScrollView != null) {
                                                                                i = R.id.tv_preview_badge_live;
                                                                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView4 != null) {
                                                                                    i = R.id.tv_preview_channel_epg;
                                                                                    TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView5 != null) {
                                                                                        i = R.id.tv_preview_stream_info;
                                                                                        TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView6 != null) {
                                                                                            i = R.id.tv_preview_time_remaining;
                                                                                            TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView7 != null) {
                                                                                                return new FragmentChannelListBinding((ConstraintLayout) rootView, materialButton, imageButton, imageButton2, button, textView, materialButton2, recyclerView, viewFindChildViewById, lottieAnimationView, linearLayout, textView2, imageView, materialCardView, playerView, lottieAnimationView2, progressBar, progressBar2, textView3, horizontalScrollView, textView4, textView5, textView6, textView7);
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
