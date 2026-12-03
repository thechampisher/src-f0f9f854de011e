package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.core.widget.NestedScrollView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.airbnb.lottie.LottieAnimationView;
import com.google.android.material.imageview.ShapeableImageView;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentVodDetailBinding implements ViewBinding {
    public final FrameLayout backdropContainer;
    public final ImageButton btnBack;
    public final Button btnDownload;
    public final Button btnPlay;
    public final Button btnResume;
    public final Button btnReverseEpisodes;
    public final Button btnTrailer;
    public final Button btnWatchlist;
    public final NestedScrollView contentLayout;
    public final ImageView ivBackdrop;
    public final ShapeableImageView ivPoster;
    public final LinearLayout layoutButtons;
    public final LinearLayout layoutCredits;
    public final LinearLayout layoutMetaChips;
    public final LinearLayout layoutMovieDetails;
    public final LottieAnimationView loadingAnimationView;
    public final FrameLayout loadingLayout;
    public final ProgressBar progressBar;
    private final ConstraintLayout rootView;
    public final LinearLayout seasonsLayout;
    public final RecyclerView seasonsRecyclerView;
    public final TextView tvCast;
    public final TextView tvDescription;
    public final TextView tvDirector;
    public final TextView tvGenres;
    public final TextView tvPlatform;
    public final TextView tvQualityBadge;
    public final TextView tvRating;
    public final TextView tvSourceBadge;
    public final TextView tvSubtitlesBadge;
    public final TextView tvTitle;
    public final TextView tvYear;

    private FragmentVodDetailBinding(ConstraintLayout rootView, FrameLayout backdropContainer, ImageButton btnBack, Button btnDownload, Button btnPlay, Button btnResume, Button btnReverseEpisodes, Button btnTrailer, Button btnWatchlist, NestedScrollView contentLayout, ImageView ivBackdrop, ShapeableImageView ivPoster, LinearLayout layoutButtons, LinearLayout layoutCredits, LinearLayout layoutMetaChips, LinearLayout layoutMovieDetails, LottieAnimationView loadingAnimationView, FrameLayout loadingLayout, ProgressBar progressBar, LinearLayout seasonsLayout, RecyclerView seasonsRecyclerView, TextView tvCast, TextView tvDescription, TextView tvDirector, TextView tvGenres, TextView tvPlatform, TextView tvQualityBadge, TextView tvRating, TextView tvSourceBadge, TextView tvSubtitlesBadge, TextView tvTitle, TextView tvYear) {
        this.rootView = rootView;
        this.backdropContainer = backdropContainer;
        this.btnBack = btnBack;
        this.btnDownload = btnDownload;
        this.btnPlay = btnPlay;
        this.btnResume = btnResume;
        this.btnReverseEpisodes = btnReverseEpisodes;
        this.btnTrailer = btnTrailer;
        this.btnWatchlist = btnWatchlist;
        this.contentLayout = contentLayout;
        this.ivBackdrop = ivBackdrop;
        this.ivPoster = ivPoster;
        this.layoutButtons = layoutButtons;
        this.layoutCredits = layoutCredits;
        this.layoutMetaChips = layoutMetaChips;
        this.layoutMovieDetails = layoutMovieDetails;
        this.loadingAnimationView = loadingAnimationView;
        this.loadingLayout = loadingLayout;
        this.progressBar = progressBar;
        this.seasonsLayout = seasonsLayout;
        this.seasonsRecyclerView = seasonsRecyclerView;
        this.tvCast = tvCast;
        this.tvDescription = tvDescription;
        this.tvDirector = tvDirector;
        this.tvGenres = tvGenres;
        this.tvPlatform = tvPlatform;
        this.tvQualityBadge = tvQualityBadge;
        this.tvRating = tvRating;
        this.tvSourceBadge = tvSourceBadge;
        this.tvSubtitlesBadge = tvSubtitlesBadge;
        this.tvTitle = tvTitle;
        this.tvYear = tvYear;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static FragmentVodDetailBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentVodDetailBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_vod_detail, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentVodDetailBinding bind(View rootView) {
        int i = R.id.backdrop_container;
        FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
        if (frameLayout != null) {
            i = R.id.btn_back;
            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton != null) {
                i = R.id.btn_download;
                Button button = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button != null) {
                    i = R.id.btn_play;
                    Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button2 != null) {
                        i = R.id.btn_resume;
                        Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                        if (button3 != null) {
                            i = R.id.btn_reverse_episodes;
                            Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                            if (button4 != null) {
                                i = R.id.btn_trailer;
                                Button button5 = (Button) ViewBindings.findChildViewById(rootView, i);
                                if (button5 != null) {
                                    i = R.id.btn_watchlist;
                                    Button button6 = (Button) ViewBindings.findChildViewById(rootView, i);
                                    if (button6 != null) {
                                        i = R.id.content_layout;
                                        NestedScrollView nestedScrollView = (NestedScrollView) ViewBindings.findChildViewById(rootView, i);
                                        if (nestedScrollView != null) {
                                            i = R.id.iv_backdrop;
                                            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                            if (imageView != null) {
                                                i = R.id.iv_poster;
                                                ShapeableImageView shapeableImageView = (ShapeableImageView) ViewBindings.findChildViewById(rootView, i);
                                                if (shapeableImageView != null) {
                                                    i = R.id.layout_buttons;
                                                    LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                    if (linearLayout != null) {
                                                        i = R.id.layout_credits;
                                                        LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                        if (linearLayout2 != null) {
                                                            i = R.id.layout_meta_chips;
                                                            LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                            if (linearLayout3 != null) {
                                                                i = R.id.layout_movie_details;
                                                                LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                if (linearLayout4 != null) {
                                                                    i = R.id.loading_animation_view;
                                                                    LottieAnimationView lottieAnimationView = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (lottieAnimationView != null) {
                                                                        i = R.id.loading_layout;
                                                                        FrameLayout frameLayout2 = (FrameLayout) ViewBindings.findChildViewById(rootView, i);
                                                                        if (frameLayout2 != null) {
                                                                            i = R.id.progress_bar;
                                                                            ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                            if (progressBar != null) {
                                                                                i = R.id.seasons_layout;
                                                                                LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                if (linearLayout5 != null) {
                                                                                    i = R.id.seasons_recycler_view;
                                                                                    RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (recyclerView != null) {
                                                                                        i = R.id.tv_cast;
                                                                                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView != null) {
                                                                                            i = R.id.tv_description;
                                                                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView2 != null) {
                                                                                                i = R.id.tv_director;
                                                                                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (textView3 != null) {
                                                                                                    i = R.id.tv_genres;
                                                                                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (textView4 != null) {
                                                                                                        i = R.id.tv_platform;
                                                                                                        TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (textView5 != null) {
                                                                                                            i = R.id.tv_quality_badge;
                                                                                                            TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (textView6 != null) {
                                                                                                                i = R.id.tv_rating;
                                                                                                                TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (textView7 != null) {
                                                                                                                    i = R.id.tv_source_badge;
                                                                                                                    TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (textView8 != null) {
                                                                                                                        i = R.id.tv_subtitles_badge;
                                                                                                                        TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (textView9 != null) {
                                                                                                                            i = R.id.tv_title;
                                                                                                                            TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (textView10 != null) {
                                                                                                                                i = R.id.tv_year;
                                                                                                                                TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (textView11 != null) {
                                                                                                                                    return new FragmentVodDetailBinding((ConstraintLayout) rootView, frameLayout, imageButton, button, button2, button3, button4, button5, button6, nestedScrollView, imageView, shapeableImageView, linearLayout, linearLayout2, linearLayout3, linearLayout4, lottieAnimationView, frameLayout2, progressBar, linearLayout5, recyclerView, textView, textView2, textView3, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11);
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
