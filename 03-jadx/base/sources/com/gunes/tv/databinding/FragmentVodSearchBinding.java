package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.chip.ChipGroup;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentVodSearchBinding implements ViewBinding {
    public final ImageButton btnBack;
    public final ImageButton btnClearQuery;
    public final ImageButton btnToggleKeyboard;
    public final ChipGroup chipGroupHistory;
    public final RecyclerView keyboardRecycler;
    public final LinearLayout layoutHistory;
    public final LinearLayout layoutLeftPanel;
    public final LinearLayout layoutOnlineSearchStatus;
    public final LinearLayout layoutResultsContainer;
    public final LinearLayout layoutSearchInput;
    public final ProgressBar pbOnlineSearch;
    private final LinearLayout rootView;
    public final RecyclerView searchResultsRecycler;
    public final TextView tvHistoryLabel;
    public final TextView tvNoResults;
    public final TextView tvOnlineSearchStatus;
    public final EditText tvSearchQuery;

    private FragmentVodSearchBinding(LinearLayout rootView, ImageButton btnBack, ImageButton btnClearQuery, ImageButton btnToggleKeyboard, ChipGroup chipGroupHistory, RecyclerView keyboardRecycler, LinearLayout layoutHistory, LinearLayout layoutLeftPanel, LinearLayout layoutOnlineSearchStatus, LinearLayout layoutResultsContainer, LinearLayout layoutSearchInput, ProgressBar pbOnlineSearch, RecyclerView searchResultsRecycler, TextView tvHistoryLabel, TextView tvNoResults, TextView tvOnlineSearchStatus, EditText tvSearchQuery) {
        this.rootView = rootView;
        this.btnBack = btnBack;
        this.btnClearQuery = btnClearQuery;
        this.btnToggleKeyboard = btnToggleKeyboard;
        this.chipGroupHistory = chipGroupHistory;
        this.keyboardRecycler = keyboardRecycler;
        this.layoutHistory = layoutHistory;
        this.layoutLeftPanel = layoutLeftPanel;
        this.layoutOnlineSearchStatus = layoutOnlineSearchStatus;
        this.layoutResultsContainer = layoutResultsContainer;
        this.layoutSearchInput = layoutSearchInput;
        this.pbOnlineSearch = pbOnlineSearch;
        this.searchResultsRecycler = searchResultsRecycler;
        this.tvHistoryLabel = tvHistoryLabel;
        this.tvNoResults = tvNoResults;
        this.tvOnlineSearchStatus = tvOnlineSearchStatus;
        this.tvSearchQuery = tvSearchQuery;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static FragmentVodSearchBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentVodSearchBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_vod_search, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentVodSearchBinding bind(View rootView) {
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
                        i = R.id.keyboard_recycler;
                        RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                        if (recyclerView != null) {
                            i = R.id.layout_history;
                            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                            if (linearLayout != null) {
                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, R.id.layout_left_panel);
                                i = R.id.layout_online_search_status;
                                LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                if (linearLayout3 != null) {
                                    LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, R.id.layout_results_container);
                                    i = R.id.layout_search_input;
                                    LinearLayout linearLayout5 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                    if (linearLayout5 != null) {
                                        i = R.id.pb_online_search;
                                        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                        if (progressBar != null) {
                                            i = R.id.search_results_recycler;
                                            RecyclerView recyclerView2 = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                            if (recyclerView2 != null) {
                                                i = R.id.tv_history_label;
                                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                if (textView != null) {
                                                    i = R.id.tv_no_results;
                                                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                    if (textView2 != null) {
                                                        i = R.id.tv_online_search_status;
                                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                        if (textView3 != null) {
                                                            i = R.id.tv_search_query;
                                                            EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                            if (editText != null) {
                                                                return new FragmentVodSearchBinding((LinearLayout) rootView, imageButton, imageButton2, imageButton3, chipGroup, recyclerView, linearLayout, linearLayout2, linearLayout3, linearLayout4, linearLayout5, progressBar, recyclerView2, textView, textView2, textView3, editText);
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
