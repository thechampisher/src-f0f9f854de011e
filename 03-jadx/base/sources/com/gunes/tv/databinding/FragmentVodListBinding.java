package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.airbnb.lottie.LottieAnimationView;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentVodListBinding implements ViewBinding {
    public final Button btnFilterCategory;
    public final Button btnFilterMovies;
    public final Button btnFilterPlatform;
    public final Button btnFilterSeries;
    public final ImageButton btnGridBack;
    public final ImageButton btnOpenSearch;
    public final Button btnSort;
    public final HorizontalScrollView chipsContainer;
    public final LottieAnimationView errorAnimationView;
    public final LinearLayout errorLayout;
    public final TextView errorTextView;
    public final LottieAnimationView loadingAnimationView;
    public final LinearLayout refreshStatusTextView;
    private final ConstraintLayout rootView;
    public final RecyclerView vodRecyclerView;

    private FragmentVodListBinding(ConstraintLayout rootView, Button btnFilterCategory, Button btnFilterMovies, Button btnFilterPlatform, Button btnFilterSeries, ImageButton btnGridBack, ImageButton btnOpenSearch, Button btnSort, HorizontalScrollView chipsContainer, LottieAnimationView errorAnimationView, LinearLayout errorLayout, TextView errorTextView, LottieAnimationView loadingAnimationView, LinearLayout refreshStatusTextView, RecyclerView vodRecyclerView) {
        this.rootView = rootView;
        this.btnFilterCategory = btnFilterCategory;
        this.btnFilterMovies = btnFilterMovies;
        this.btnFilterPlatform = btnFilterPlatform;
        this.btnFilterSeries = btnFilterSeries;
        this.btnGridBack = btnGridBack;
        this.btnOpenSearch = btnOpenSearch;
        this.btnSort = btnSort;
        this.chipsContainer = chipsContainer;
        this.errorAnimationView = errorAnimationView;
        this.errorLayout = errorLayout;
        this.errorTextView = errorTextView;
        this.loadingAnimationView = loadingAnimationView;
        this.refreshStatusTextView = refreshStatusTextView;
        this.vodRecyclerView = vodRecyclerView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static FragmentVodListBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentVodListBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_vod_list, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentVodListBinding bind(View rootView) {
        int i = R.id.btn_filter_category;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_filter_movies;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btn_filter_platform;
                Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button3 != null) {
                    i = R.id.btn_filter_series;
                    Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button4 != null) {
                        i = R.id.btn_grid_back;
                        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                        if (imageButton != null) {
                            i = R.id.btn_open_search;
                            ImageButton imageButton2 = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                            if (imageButton2 != null) {
                                i = R.id.btn_sort;
                                Button button5 = (Button) ViewBindings.findChildViewById(rootView, i);
                                if (button5 != null) {
                                    i = R.id.chips_container;
                                    HorizontalScrollView horizontalScrollView = (HorizontalScrollView) ViewBindings.findChildViewById(rootView, i);
                                    if (horizontalScrollView != null) {
                                        i = R.id.error_animation_view;
                                        LottieAnimationView lottieAnimationView = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                        if (lottieAnimationView != null) {
                                            i = R.id.error_layout;
                                            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                            if (linearLayout != null) {
                                                i = R.id.error_text_view;
                                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                if (textView != null) {
                                                    i = R.id.loading_animation_view;
                                                    LottieAnimationView lottieAnimationView2 = (LottieAnimationView) ViewBindings.findChildViewById(rootView, i);
                                                    if (lottieAnimationView2 != null) {
                                                        i = R.id.refresh_status_text_view;
                                                        LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                        if (linearLayout2 != null) {
                                                            i = R.id.vod_recycler_view;
                                                            RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                                                            if (recyclerView != null) {
                                                                return new FragmentVodListBinding((ConstraintLayout) rootView, button, button2, button3, button4, imageButton, imageButton2, button5, horizontalScrollView, lottieAnimationView, linearLayout, textView, lottieAnimationView2, linearLayout2, recyclerView);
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
