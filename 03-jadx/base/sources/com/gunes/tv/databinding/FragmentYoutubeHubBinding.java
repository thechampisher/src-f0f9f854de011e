package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentYoutubeHubBinding implements ViewBinding {
    public final AppCompatButton btnYtAddChannel;
    public final AppCompatButton btnYtCatalogChannels;
    public final AppCompatButton btnYtClearHistory;
    public final ImageButton btnYtHubBack;
    public final AppCompatButton btnYtHubBrowse;
    public final AppCompatButton btnYtHubClearSearch;
    public final AppCompatButton btnYtHubExploreChannels;
    public final AppCompatButton btnYtHubSearch;
    public final ImageButton btnYtRefreshDiscover;
    public final ImageButton btnYtRefreshFeed;
    public final AppCompatButton btnYtSearchOnWeb;
    public final AppCompatButton btnYtSubscribeCategoryChannel;
    public final EditText etYtHubSearch;
    public final LinearLayout layoutYtChannelChips;
    public final LinearLayout layoutYtChannelsSection;
    public final LinearLayout layoutYtContinueSection;
    public final LinearLayout layoutYtDiscoverCategoryChips;
    public final LinearLayout layoutYtDiscoverChannelChips;
    public final LinearLayout layoutYtDiscoverSection;
    public final LinearLayout layoutYtHistorySection;
    public final LinearLayout layoutYtHubHeader;
    public final LinearLayout layoutYtSearchChannelChips;
    public final LinearLayout layoutYtSearchResultsSection;
    public final ProgressBar progressYtDiscover;
    public final ProgressBar progressYtFeed;
    private final LinearLayout rootView;
    public final RecyclerView rvYtChannelVideos;
    public final RecyclerView rvYtContinue;
    public final RecyclerView rvYtDiscoverVideos;
    public final RecyclerView rvYtHistory;
    public final RecyclerView rvYtSearchResults;
    public final HorizontalScrollView scrollYtChannelChips;
    public final HorizontalScrollView scrollYtDiscoverCategoryChips;
    public final HorizontalScrollView scrollYtDiscoverChannelChips;
    public final HorizontalScrollView scrollYtSearchChannelChips;
    public final TextView tvYtChannelsEmpty;
    public final TextView tvYtDiscoverEmpty;
    public final TextView tvYtDiscoverTitle;
    public final TextView tvYtSearchEmpty;
    public final TextView tvYtSearchResultsTitle;

    private FragmentYoutubeHubBinding(LinearLayout rootView, AppCompatButton btnYtAddChannel, AppCompatButton btnYtCatalogChannels, AppCompatButton btnYtClearHistory, ImageButton btnYtHubBack, AppCompatButton btnYtHubBrowse, AppCompatButton btnYtHubClearSearch, AppCompatButton btnYtHubExploreChannels, AppCompatButton btnYtHubSearch, ImageButton btnYtRefreshDiscover, ImageButton btnYtRefreshFeed, AppCompatButton btnYtSearchOnWeb, AppCompatButton btnYtSubscribeCategoryChannel, EditText etYtHubSearch, LinearLayout layoutYtChannelChips, LinearLayout layoutYtChannelsSection, LinearLayout layoutYtContinueSection, LinearLayout layoutYtDiscoverCategoryChips, LinearLayout layoutYtDiscoverChannelChips, LinearLayout layoutYtDiscoverSection, LinearLayout layoutYtHistorySection, LinearLayout layoutYtHubHeader, LinearLayout layoutYtSearchChannelChips, LinearLayout layoutYtSearchResultsSection, ProgressBar progressYtDiscover, ProgressBar progressYtFeed, RecyclerView rvYtChannelVideos, RecyclerView rvYtContinue, RecyclerView rvYtDiscoverVideos, RecyclerView rvYtHistory, RecyclerView rvYtSearchResults, HorizontalScrollView scrollYtChannelChips, HorizontalScrollView scrollYtDiscoverCategoryChips, HorizontalScrollView scrollYtDiscoverChannelChips, HorizontalScrollView scrollYtSearchChannelChips, TextView tvYtChannelsEmpty, TextView tvYtDiscoverEmpty, TextView tvYtDiscoverTitle, TextView tvYtSearchEmpty, TextView tvYtSearchResultsTitle) {
        this.rootView = rootView;
        this.btnYtAddChannel = btnYtAddChannel;
        this.btnYtCatalogChannels = btnYtCatalogChannels;
        this.btnYtClearHistory = btnYtClearHistory;
        this.btnYtHubBack = btnYtHubBack;
        this.btnYtHubBrowse = btnYtHubBrowse;
        this.btnYtHubClearSearch = btnYtHubClearSearch;
        this.btnYtHubExploreChannels = btnYtHubExploreChannels;
        this.btnYtHubSearch = btnYtHubSearch;
        this.btnYtRefreshDiscover = btnYtRefreshDiscover;
        this.btnYtRefreshFeed = btnYtRefreshFeed;
        this.btnYtSearchOnWeb = btnYtSearchOnWeb;
        this.btnYtSubscribeCategoryChannel = btnYtSubscribeCategoryChannel;
        this.etYtHubSearch = etYtHubSearch;
        this.layoutYtChannelChips = layoutYtChannelChips;
        this.layoutYtChannelsSection = layoutYtChannelsSection;
        this.layoutYtContinueSection = layoutYtContinueSection;
        this.layoutYtDiscoverCategoryChips = layoutYtDiscoverCategoryChips;
        this.layoutYtDiscoverChannelChips = layoutYtDiscoverChannelChips;
        this.layoutYtDiscoverSection = layoutYtDiscoverSection;
        this.layoutYtHistorySection = layoutYtHistorySection;
        this.layoutYtHubHeader = layoutYtHubHeader;
        this.layoutYtSearchChannelChips = layoutYtSearchChannelChips;
        this.layoutYtSearchResultsSection = layoutYtSearchResultsSection;
        this.progressYtDiscover = progressYtDiscover;
        this.progressYtFeed = progressYtFeed;
        this.rvYtChannelVideos = rvYtChannelVideos;
        this.rvYtContinue = rvYtContinue;
        this.rvYtDiscoverVideos = rvYtDiscoverVideos;
        this.rvYtHistory = rvYtHistory;
        this.rvYtSearchResults = rvYtSearchResults;
        this.scrollYtChannelChips = scrollYtChannelChips;
        this.scrollYtDiscoverCategoryChips = scrollYtDiscoverCategoryChips;
        this.scrollYtDiscoverChannelChips = scrollYtDiscoverChannelChips;
        this.scrollYtSearchChannelChips = scrollYtSearchChannelChips;
        this.tvYtChannelsEmpty = tvYtChannelsEmpty;
        this.tvYtDiscoverEmpty = tvYtDiscoverEmpty;
        this.tvYtDiscoverTitle = tvYtDiscoverTitle;
        this.tvYtSearchEmpty = tvYtSearchEmpty;
        this.tvYtSearchResultsTitle = tvYtSearchResultsTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static FragmentYoutubeHubBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentYoutubeHubBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_youtube_hub, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentYoutubeHubBinding bind(View rootView) {
        int i = R.id.btn_yt_add_channel;
        AppCompatButton appCompatButton = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
        if (appCompatButton != null) {
            i = R.id.btn_yt_catalog_channels;
            AppCompatButton appCompatButton2 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
            if (appCompatButton2 != null) {
                i = R.id.btn_yt_clear_history;
                AppCompatButton appCompatButton3 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                if (appCompatButton3 != null) {
                    i = R.id.btn_yt_hub_back;
                    ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                    if (imageButton != null) {
                        i = R.id.btn_yt_hub_browse;
                        AppCompatButton appCompatButton4 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                        if (appCompatButton4 != null) {
                            i = R.id.btn_yt_hub_clear_search;
                            AppCompatButton appCompatButton5 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                            if (appCompatButton5 != null) {
                                i = R.id.btn_yt_hub_explore_channels;
                                AppCompatButton appCompatButton6 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                                if (appCompatButton6 != null) {
                                    i = R.id.btn_yt_hub_search;
                                    AppCompatButton appCompatButton7 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                                    if (appCompatButton7 != null) {
                                        i = R.id.btn_yt_refresh_discover;
                                        ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                        if (imageButton2 != null) {
                                            i = R.id.btn_yt_refresh_feed;
                                            ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                                            if (imageButton3 != null) {
                                                i = R.id.btn_yt_search_on_web;
                                                AppCompatButton appCompatButton8 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                                                if (appCompatButton8 != null) {
                                                    i = R.id.btn_yt_subscribe_category_channel;
                                                    AppCompatButton appCompatButton9 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                                                    if (appCompatButton9 != null) {
                                                        i = R.id.et_yt_hub_search;
                                                        EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                        if (editText != null) {
                                                            i = R.id.layout_yt_channel_chips;
                                                            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                            if (linearLayout != null) {
                                                                i = R.id.layout_yt_channels_section;
                                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                if (linearLayout2 != null) {
                                                                    i = R.id.layout_yt_continue_section;
                                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                    if (linearLayout3 != null) {
                                                                        i = R.id.layout_yt_discover_category_chips;
                                                                        LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                        if (linearLayout4 != null) {
                                                                            i = R.id.layout_yt_discover_channel_chips;
                                                                            LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                            if (linearLayout5 != null) {
                                                                                i = R.id.layout_yt_discover_section;
                                                                                LinearLayout linearLayout6 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                if (linearLayout6 != null) {
                                                                                    i = R.id.layout_yt_history_section;
                                                                                    LinearLayout linearLayout7 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (linearLayout7 != null) {
                                                                                        i = R.id.layout_yt_hub_header;
                                                                                        LinearLayout linearLayout8 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (linearLayout8 != null) {
                                                                                            i = R.id.layout_yt_search_channel_chips;
                                                                                            LinearLayout linearLayout9 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (linearLayout9 != null) {
                                                                                                i = R.id.layout_yt_search_results_section;
                                                                                                LinearLayout linearLayout10 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (linearLayout10 != null) {
                                                                                                    i = R.id.progress_yt_discover;
                                                                                                    ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (progressBar != null) {
                                                                                                        i = R.id.progress_yt_feed;
                                                                                                        ProgressBar progressBar2 = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (progressBar2 != null) {
                                                                                                            i = R.id.rv_yt_channel_videos;
                                                                                                            RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (recyclerView != null) {
                                                                                                                i = R.id.rv_yt_continue;
                                                                                                                RecyclerView recyclerView2 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (recyclerView2 != null) {
                                                                                                                    i = R.id.rv_yt_discover_videos;
                                                                                                                    RecyclerView recyclerView3 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                    if (recyclerView3 != null) {
                                                                                                                        i = R.id.rv_yt_history;
                                                                                                                        RecyclerView recyclerView4 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                        if (recyclerView4 != null) {
                                                                                                                            i = R.id.rv_yt_search_results;
                                                                                                                            RecyclerView recyclerView5 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                            if (recyclerView5 != null) {
                                                                                                                                i = R.id.scroll_yt_channel_chips;
                                                                                                                                HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                if (horizontalScrollView != null) {
                                                                                                                                    i = R.id.scroll_yt_discover_category_chips;
                                                                                                                                    HorizontalScrollView horizontalScrollView2 = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                    if (horizontalScrollView2 != null) {
                                                                                                                                        i = R.id.scroll_yt_discover_channel_chips;
                                                                                                                                        HorizontalScrollView horizontalScrollView3 = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                        if (horizontalScrollView3 != null) {
                                                                                                                                            i = R.id.scroll_yt_search_channel_chips;
                                                                                                                                            HorizontalScrollView horizontalScrollView4 = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                            if (horizontalScrollView4 != null) {
                                                                                                                                                i = R.id.tv_yt_channels_empty;
                                                                                                                                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                if (textView != null) {
                                                                                                                                                    i = R.id.tv_yt_discover_empty;
                                                                                                                                                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                    if (textView2 != null) {
                                                                                                                                                        i = R.id.tv_yt_discover_title;
                                                                                                                                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                        if (textView3 != null) {
                                                                                                                                                            i = R.id.tv_yt_search_empty;
                                                                                                                                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                            if (textView4 != null) {
                                                                                                                                                                i = R.id.tv_yt_search_results_title;
                                                                                                                                                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                                                                if (textView5 != null) {
                                                                                                                                                                    return new FragmentYoutubeHubBinding((LinearLayout) rootView, appCompatButton, appCompatButton2, appCompatButton3, imageButton, appCompatButton4, appCompatButton5, appCompatButton6, appCompatButton7, imageButton2, imageButton3, appCompatButton8, appCompatButton9, editText, linearLayout, linearLayout2, linearLayout3, linearLayout4, linearLayout5, linearLayout6, linearLayout7, linearLayout8, linearLayout9, linearLayout10, progressBar, progressBar2, recyclerView, recyclerView2, recyclerView3, recyclerView4, recyclerView5, horizontalScrollView, horizontalScrollView2, horizontalScrollView3, horizontalScrollView4, textView, textView2, textView3, textView4, textView5);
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
