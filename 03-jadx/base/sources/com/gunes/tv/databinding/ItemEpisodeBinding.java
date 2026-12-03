package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemEpisodeBinding implements ViewBinding {
    public final ImageButton btnEpisodeDownload;
    public final TextView btnEpisodeDownloadAction;
    public final ProgressBar episodeProgressBar;
    public final FrameLayout flEpisodeImageContainer;
    public final ImageView ivEpisodeIcon;
    private final CardView rootView;
    public final TextView tvEpisodePlot;
    public final TextView tvEpisodeTitle;
    public final TextView tvEpisodeWatchedBadge;
    public final TextView tvEpisodeWatchedBadgeNoImage;

    private ItemEpisodeBinding(CardView rootView, ImageButton btnEpisodeDownload, TextView btnEpisodeDownloadAction, ProgressBar episodeProgressBar, FrameLayout flEpisodeImageContainer, ImageView ivEpisodeIcon, TextView tvEpisodePlot, TextView tvEpisodeTitle, TextView tvEpisodeWatchedBadge, TextView tvEpisodeWatchedBadgeNoImage) {
        this.rootView = rootView;
        this.btnEpisodeDownload = btnEpisodeDownload;
        this.btnEpisodeDownloadAction = btnEpisodeDownloadAction;
        this.episodeProgressBar = episodeProgressBar;
        this.flEpisodeImageContainer = flEpisodeImageContainer;
        this.ivEpisodeIcon = ivEpisodeIcon;
        this.tvEpisodePlot = tvEpisodePlot;
        this.tvEpisodeTitle = tvEpisodeTitle;
        this.tvEpisodeWatchedBadge = tvEpisodeWatchedBadge;
        this.tvEpisodeWatchedBadgeNoImage = tvEpisodeWatchedBadgeNoImage;
    }

    @Override // androidx.viewbinding.ViewBinding
    public CardView getRoot() {
        return this.rootView;
    }

    public static ItemEpisodeBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemEpisodeBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_episode, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemEpisodeBinding bind(View rootView) {
        int i = R.id.btn_episode_download;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_episode_download_action;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                i = R.id.episode_progress_bar;
                ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                if (progressBar != null) {
                    i = R.id.fl_episode_image_container;
                    FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                    if (frameLayout != null) {
                        i = R.id.iv_episode_icon;
                        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                        if (imageView != null) {
                            i = R.id.tv_episode_plot;
                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView2 != null) {
                                i = R.id.tv_episode_title;
                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView3 != null) {
                                    i = R.id.tv_episode_watched_badge;
                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView4 != null) {
                                        i = R.id.tv_episode_watched_badge_no_image;
                                        TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView5 != null) {
                                            return new ItemEpisodeBinding((CardView) rootView, imageButton, textView, progressBar, frameLayout, imageView, textView2, textView3, textView4, textView5);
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
