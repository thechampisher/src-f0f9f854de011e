package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.chip.ChipGroup;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentChannelSearchBinding implements ViewBinding {
    public final ImageButton btnBack;
    public final ImageButton btnClearQuery;
    public final ImageButton btnToggleKeyboard;
    public final ChipGroup chipGroupHistory;
    public final TextView chipSearchAll;
    public final TextView chipSearchChannels;
    public final TextView chipSearchRadio;
    public final TextView chipSearchVod;
    public final TextView chipSearchWeb;
    public final RecyclerView keyboardRecycler;
    public final LinearLayout layoutHistory;
    public final LinearLayout layoutLeftPanel;
    public final FrameLayout layoutResultsContainer;
    public final LinearLayout layoutSearchInput;
    private final LinearLayout rootView;
    public final HorizontalScrollView scrollSearchCategories;
    public final RecyclerView searchResultsRecycler;
    public final TextView tvHistoryLabel;
    public final TextView tvNoResults;
    public final EditText tvSearchQuery;

    private FragmentChannelSearchBinding(LinearLayout rootView, ImageButton btnBack, ImageButton btnClearQuery, ImageButton btnToggleKeyboard, ChipGroup chipGroupHistory, TextView chipSearchAll, TextView chipSearchChannels, TextView chipSearchRadio, TextView chipSearchVod, TextView chipSearchWeb, RecyclerView keyboardRecycler, LinearLayout layoutHistory, LinearLayout layoutLeftPanel, FrameLayout layoutResultsContainer, LinearLayout layoutSearchInput, HorizontalScrollView scrollSearchCategories, RecyclerView searchResultsRecycler, TextView tvHistoryLabel, TextView tvNoResults, EditText tvSearchQuery) {
        this.rootView = rootView;
        this.btnBack = btnBack;
        this.btnClearQuery = btnClearQuery;
        this.btnToggleKeyboard = btnToggleKeyboard;
        this.chipGroupHistory = chipGroupHistory;
        this.chipSearchAll = chipSearchAll;
        this.chipSearchChannels = chipSearchChannels;
        this.chipSearchRadio = chipSearchRadio;
        this.chipSearchVod = chipSearchVod;
        this.chipSearchWeb = chipSearchWeb;
        this.keyboardRecycler = keyboardRecycler;
        this.layoutHistory = layoutHistory;
        this.layoutLeftPanel = layoutLeftPanel;
        this.layoutResultsContainer = layoutResultsContainer;
        this.layoutSearchInput = layoutSearchInput;
        this.scrollSearchCategories = scrollSearchCategories;
        this.searchResultsRecycler = searchResultsRecycler;
        this.tvHistoryLabel = tvHistoryLabel;
        this.tvNoResults = tvNoResults;
        this.tvSearchQuery = tvSearchQuery;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static FragmentChannelSearchBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentChannelSearchBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_channel_search, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentChannelSearchBinding bind(View rootView) {
        int i = R.id.btn_back;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_clear_query;
            ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton2 != null) {
                i = R.id.btn_toggle_keyboard;
                ImageButton imageButton3 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                if (imageButton3 != null) {
                    i = R.id.chip_group_history;
                    ChipGroup chipGroup = (ChipGroup) ViewBindings.findChildViewById(rootView, i);
                    if (chipGroup != null) {
                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, R.id.chip_search_all);
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, R.id.chip_search_channels);
                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, R.id.chip_search_radio);
                        TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, R.id.chip_search_vod);
                        TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, R.id.chip_search_web);
                        i = R.id.keyboard_recycler;
                        RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                        if (recyclerView != null) {
                            i = R.id.layout_history;
                            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                            if (linearLayout != null) {
                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, R.id.layout_left_panel);
                                FrameLayout frameLayout = (FrameLayout) ViewBindings.findChildViewById(rootView, R.id.layout_results_container);
                                i = R.id.layout_search_input;
                                LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                if (linearLayout3 != null) {
                                    HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, R.id.scroll_search_categories);
                                    i = R.id.search_results_recycler;
                                    RecyclerView recyclerView2 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                    if (recyclerView2 != null) {
                                        i = R.id.tv_history_label;
                                        TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView6 != null) {
                                            i = R.id.tv_no_results;
                                            TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView7 != null) {
                                                i = R.id.tv_search_query;
                                                EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                if (editText != null) {
                                                    return new FragmentChannelSearchBinding((LinearLayout) rootView, imageButton, imageButton2, imageButton3, chipGroup, textView, textView2, textView3, textView4, textView5, recyclerView, linearLayout, linearLayout2, frameLayout, linearLayout3, horizontalScrollView, recyclerView2, textView6, textView7, editText);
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
