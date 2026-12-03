package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.core.widget.NestedScrollView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentHomeBinding implements ViewBinding {
    public final LinearLayout ambPreviewPill;
    public final ProgressBar ambProgressBar;
    public final TextView ambProgressText;
    public final LinearLayout ambProgressWrap;
    public final TextView announcementBadge;
    public final MaterialCardView announcementCard;
    public final TextView announcementText;
    public final ImageButton btnDismissAnnouncement;
    public final MaterialButton btnHeroPlay;
    public final MaterialButton btnHeroWatchlist;
    public final TextView btnHomeDnsShield;
    public final ImageButton btnHomeSearch;
    public final ImageButton btnHomeSettings;
    public final TextView favoriteChannelsTitle;
    public final RecyclerView featuredChannelsRecycler;
    public final RecyclerView featuredFavoritesRecycler;
    public final ImageButton gridOverlayBack;
    public final TextView gridOverlayTitle;
    public final MaterialCardView heroBannerCard;
    public final LinearLayout homeContentLayout;
    public final LinearLayout homeGridOverlay;
    public final RecyclerView homeGridRecycler;
    public final NestedScrollView homeScrollView;
    public final LinearLayout homeTopBar;
    public final ImageView ivHeroBackdrop;
    public final ImageView ivHomeLogo;
    public final RecyclerView moviesRecycler;
    public final TextView moviesTitle;
    public final TextView radioTitle;
    public final TextView recentChannelsTitle;
    public final RecyclerView recentlyWatchedRadiosRecycler;
    private final FrameLayout rootView;
    public final LinearLayout sectionContainerFavoriteChannels;
    public final LinearLayout sectionContainerRecentChannels;
    public final LinearLayout sectionContainerRecentMovies;
    public final LinearLayout sectionContainerRecentRadios;
    public final LinearLayout sectionContainerRecentSeries;
    public final LinearLayout sectionContainerRecentWeb;
    public final LinearLayout sectionContainerWatchlist;
    public final RecyclerView seriesRecycler;
    public final TextView seriesTitle;
    public final TextView tvHeroEyebrow;
    public final TextView tvHeroMeta;
    public final TextView tvHeroTitle;
    public final RecyclerView watchlistRecycler;
    public final TextView watchlistTitle;
    public final RecyclerView webWatchedRecycler;
    public final TextView webWatchedTitle;

    private FragmentHomeBinding(FrameLayout rootView, LinearLayout ambPreviewPill, ProgressBar ambProgressBar, TextView ambProgressText, LinearLayout ambProgressWrap, TextView announcementBadge, MaterialCardView announcementCard, TextView announcementText, ImageButton btnDismissAnnouncement, MaterialButton btnHeroPlay, MaterialButton btnHeroWatchlist, TextView btnHomeDnsShield, ImageButton btnHomeSearch, ImageButton btnHomeSettings, TextView favoriteChannelsTitle, RecyclerView featuredChannelsRecycler, RecyclerView featuredFavoritesRecycler, ImageButton gridOverlayBack, TextView gridOverlayTitle, MaterialCardView heroBannerCard, LinearLayout homeContentLayout, LinearLayout homeGridOverlay, RecyclerView homeGridRecycler, NestedScrollView homeScrollView, LinearLayout homeTopBar, ImageView ivHeroBackdrop, ImageView ivHomeLogo, RecyclerView moviesRecycler, TextView moviesTitle, TextView radioTitle, TextView recentChannelsTitle, RecyclerView recentlyWatchedRadiosRecycler, LinearLayout sectionContainerFavoriteChannels, LinearLayout sectionContainerRecentChannels, LinearLayout sectionContainerRecentMovies, LinearLayout sectionContainerRecentRadios, LinearLayout sectionContainerRecentSeries, LinearLayout sectionContainerRecentWeb, LinearLayout sectionContainerWatchlist, RecyclerView seriesRecycler, TextView seriesTitle, TextView tvHeroEyebrow, TextView tvHeroMeta, TextView tvHeroTitle, RecyclerView watchlistRecycler, TextView watchlistTitle, RecyclerView webWatchedRecycler, TextView webWatchedTitle) {
        this.rootView = rootView;
        this.ambPreviewPill = ambPreviewPill;
        this.ambProgressBar = ambProgressBar;
        this.ambProgressText = ambProgressText;
        this.ambProgressWrap = ambProgressWrap;
        this.announcementBadge = announcementBadge;
        this.announcementCard = announcementCard;
        this.announcementText = announcementText;
        this.btnDismissAnnouncement = btnDismissAnnouncement;
        this.btnHeroPlay = btnHeroPlay;
        this.btnHeroWatchlist = btnHeroWatchlist;
        this.btnHomeDnsShield = btnHomeDnsShield;
        this.btnHomeSearch = btnHomeSearch;
        this.btnHomeSettings = btnHomeSettings;
        this.favoriteChannelsTitle = favoriteChannelsTitle;
        this.featuredChannelsRecycler = featuredChannelsRecycler;
        this.featuredFavoritesRecycler = featuredFavoritesRecycler;
        this.gridOverlayBack = gridOverlayBack;
        this.gridOverlayTitle = gridOverlayTitle;
        this.heroBannerCard = heroBannerCard;
        this.homeContentLayout = homeContentLayout;
        this.homeGridOverlay = homeGridOverlay;
        this.homeGridRecycler = homeGridRecycler;
        this.homeScrollView = homeScrollView;
        this.homeTopBar = homeTopBar;
        this.ivHeroBackdrop = ivHeroBackdrop;
        this.ivHomeLogo = ivHomeLogo;
        this.moviesRecycler = moviesRecycler;
        this.moviesTitle = moviesTitle;
        this.radioTitle = radioTitle;
        this.recentChannelsTitle = recentChannelsTitle;
        this.recentlyWatchedRadiosRecycler = recentlyWatchedRadiosRecycler;
        this.sectionContainerFavoriteChannels = sectionContainerFavoriteChannels;
        this.sectionContainerRecentChannels = sectionContainerRecentChannels;
        this.sectionContainerRecentMovies = sectionContainerRecentMovies;
        this.sectionContainerRecentRadios = sectionContainerRecentRadios;
        this.sectionContainerRecentSeries = sectionContainerRecentSeries;
        this.sectionContainerRecentWeb = sectionContainerRecentWeb;
        this.sectionContainerWatchlist = sectionContainerWatchlist;
        this.seriesRecycler = seriesRecycler;
        this.seriesTitle = seriesTitle;
        this.tvHeroEyebrow = tvHeroEyebrow;
        this.tvHeroMeta = tvHeroMeta;
        this.tvHeroTitle = tvHeroTitle;
        this.watchlistRecycler = watchlistRecycler;
        this.watchlistTitle = watchlistTitle;
        this.webWatchedRecycler = webWatchedRecycler;
        this.webWatchedTitle = webWatchedTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static FragmentHomeBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentHomeBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_home, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentHomeBinding bind(View rootView) {
        int i = R.id.amb_preview_pill;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
        if (linearLayout != null) {
            i = R.id.amb_progress_bar;
            ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
            if (progressBar != null) {
                i = R.id.amb_progress_text;
                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView != null) {
                    i = R.id.amb_progress_wrap;
                    LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                    if (linearLayout2 != null) {
                        i = R.id.announcement_badge;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            i = R.id.announcement_card;
                            MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                            if (materialCardView != null) {
                                i = R.id.announcement_text;
                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView3 != null) {
                                    i = R.id.btn_dismiss_announcement;
                                    ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                    if (imageButton != null) {
                                        i = R.id.btn_hero_play;
                                        MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                        if (materialButton != null) {
                                            i = R.id.btn_hero_watchlist;
                                            MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                            if (materialButton2 != null) {
                                                i = R.id.btn_home_dns_shield;
                                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                if (textView4 != null) {
                                                    i = R.id.btn_home_search;
                                                    ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (imageButton2 != null) {
                                                        i = R.id.btn_home_settings;
                                                        ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                        if (imageButton3 != null) {
                                                            i = R.id.favorite_channels_title;
                                                            TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                            if (textView5 != null) {
                                                                i = R.id.featured_channels_recycler;
                                                                RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                if (recyclerView != null) {
                                                                    i = R.id.featured_favorites_recycler;
                                                                    RecyclerView recyclerView2 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (recyclerView2 != null) {
                                                                        i = R.id.grid_overlay_back;
                                                                        ImageButton imageButton4 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                                                        if (imageButton4 != null) {
                                                                            i = R.id.grid_overlay_title;
                                                                            TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (textView6 != null) {
                                                                                i = R.id.hero_banner_card;
                                                                                MaterialCardView materialCardView2 = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (materialCardView2 != null) {
                                                                                    i = R.id.home_content_layout;
                                                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (linearLayout3 != null) {
                                                                                        i = R.id.home_grid_overlay;
                                                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (linearLayout4 != null) {
                                                                                            i = R.id.home_grid_recycler;
                                                                                            RecyclerView recyclerView3 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (recyclerView3 != null) {
                                                                                                i = R.id.home_scroll_view;
                                                                                                NestedScrollView nestedScrollView = (NestedScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (nestedScrollView != null) {
                                                                                                    i = R.id.home_top_bar;
                                                                                                    LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (linearLayout5 != null) {
                                                                                                        i = R.id.iv_hero_backdrop;
                                                                                                        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (imageView != null) {
                                                                                                            i = R.id.iv_home_logo;
                                                                                                            ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (imageView2 != null) {
                                                                                                                i = R.id.movies_recycler;
                                                                                                                RecyclerView recyclerView4 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (recyclerView4 != null) {
                                                                                                                    i = R.id.movies_title;
                                                                                                                    TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (textView7 != null) {
                                                                                                                        i = R.id.radio_title;
                                                                                                                        TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (textView8 != null) {
                                                                                                                            i = R.id.recent_channels_title;
                                                                                                                            TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (textView9 != null) {
                                                                                                                                i = R.id.recently_watched_radios_recycler;
                                                                                                                                RecyclerView recyclerView5 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (recyclerView5 != null) {
                                                                                                                                    i = R.id.section_container_favorite_channels;
                                                                                                                                    LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (linearLayout6 != null) {
                                                                                                                                        i = R.id.section_container_recent_channels;
                                                                                                                                        LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (linearLayout7 != null) {
                                                                                                                                            i = R.id.section_container_recent_movies;
                                                                                                                                            LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (linearLayout8 != null) {
                                                                                                                                                i = R.id.section_container_recent_radios;
                                                                                                                                                LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (linearLayout9 != null) {
                                                                                                                                                    i = R.id.section_container_recent_series;
                                                                                                                                                    LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (linearLayout10 != null) {
                                                                                                                                                        i = R.id.section_container_recent_web;
                                                                                                                                                        LinearLayout linearLayout11 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (linearLayout11 != null) {
                                                                                                                                                            i = R.id.section_container_watchlist;
                                                                                                                                                            LinearLayout linearLayout12 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (linearLayout12 != null) {
                                                                                                                                                                i = R.id.series_recycler;
                                                                                                                                                                RecyclerView recyclerView6 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (recyclerView6 != null) {
                                                                                                                                                                    i = R.id.series_title;
                                                                                                                                                                    TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                    if (textView10 != null) {
                                                                                                                                                                        i = R.id.tv_hero_eyebrow;
                                                                                                                                                                        TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                        if (textView11 != null) {
                                                                                                                                                                            i = R.id.tv_hero_meta;
                                                                                                                                                                            TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                            if (textView12 != null) {
                                                                                                                                                                                i = R.id.tv_hero_title;
                                                                                                                                                                                TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                if (textView13 != null) {
                                                                                                                                                                                    i = R.id.watchlist_recycler;
                                                                                                                                                                                    RecyclerView recyclerView7 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                    if (recyclerView7 != null) {
                                                                                                                                                                                        i = R.id.watchlist_title;
                                                                                                                                                                                        TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                        if (textView14 != null) {
                                                                                                                                                                                            i = R.id.web_watched_recycler;
                                                                                                                                                                                            RecyclerView recyclerView8 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                            if (recyclerView8 != null) {
                                                                                                                                                                                                i = R.id.web_watched_title;
                                                                                                                                                                                                TextView textView15 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                                                if (textView15 != null) {
                                                                                                                                                                                                    return new FragmentHomeBinding((FrameLayout) rootView, linearLayout, progressBar, textView, linearLayout2, textView2, materialCardView, textView3, imageButton, materialButton, materialButton2, textView4, imageButton2, imageButton3, textView5, recyclerView, recyclerView2, imageButton4, textView6, materialCardView2, linearLayout3, linearLayout4, recyclerView3, nestedScrollView, linearLayout5, imageView, imageView2, recyclerView4, textView7, textView8, textView9, recyclerView5, linearLayout6, linearLayout7, linearLayout8, linearLayout9, linearLayout10, linearLayout11, linearLayout12, recyclerView6, textView10, textView11, textView12, textView13, recyclerView7, textView14, recyclerView8, textView15);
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
