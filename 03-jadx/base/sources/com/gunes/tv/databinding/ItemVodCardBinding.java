package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemVodCardBinding implements ViewBinding {
    private final CardView rootView;
    public final TextView vodEpisodeBadge;
    public final TextView vodEpisodeTitle;
    public final TextView vodImdbBadge;
    public final ImageView vodPoster;
    public final ProgressBar vodProgressBar;
    public final TextView vodSourceBadge;
    public final TextView vodTitle;
    public final TextView vodWatchedBadge;
    public final TextView vodYearBadge;

    private ItemVodCardBinding(CardView rootView, TextView vodEpisodeBadge, TextView vodEpisodeTitle, TextView vodImdbBadge, ImageView vodPoster, ProgressBar vodProgressBar, TextView vodSourceBadge, TextView vodTitle, TextView vodWatchedBadge, TextView vodYearBadge) {
        this.rootView = rootView;
        this.vodEpisodeBadge = vodEpisodeBadge;
        this.vodEpisodeTitle = vodEpisodeTitle;
        this.vodImdbBadge = vodImdbBadge;
        this.vodPoster = vodPoster;
        this.vodProgressBar = vodProgressBar;
        this.vodSourceBadge = vodSourceBadge;
        this.vodTitle = vodTitle;
        this.vodWatchedBadge = vodWatchedBadge;
        this.vodYearBadge = vodYearBadge;
    }

    @Override // androidx.viewbinding.ViewBinding
    public CardView getRoot() {
        return this.rootView;
    }

    public static ItemVodCardBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemVodCardBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_vod_card, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemVodCardBinding bind(View rootView) {
        int i = R.id.vod_episode_badge;
        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
        if (textView != null) {
            i = R.id.vod_episode_title;
            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView2 != null) {
                i = R.id.vod_imdb_badge;
                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView3 != null) {
                    i = R.id.vod_poster;
                    ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                    if (imageView != null) {
                        i = R.id.vod_progress_bar;
                        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                        if (progressBar != null) {
                            i = R.id.vod_source_badge;
                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView4 != null) {
                                i = R.id.vod_title;
                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView5 != null) {
                                    i = R.id.vod_watched_badge;
                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView6 != null) {
                                        i = R.id.vod_year_badge;
                                        TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView7 != null) {
                                            return new ItemVodCardBinding((CardView) rootView, textView, textView2, textView3, imageView, progressBar, textView4, textView5, textView6, textView7);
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
