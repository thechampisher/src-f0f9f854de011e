package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemDrawerWatchlistBinding implements ViewBinding {
    public final ImageView ivDrawerWatchlistPoster;
    private final LinearLayout rootView;
    public final TextView tvDrawerWatchlistName;
    public final TextView tvDrawerWatchlistType;

    private ItemDrawerWatchlistBinding(LinearLayout rootView, ImageView ivDrawerWatchlistPoster, TextView tvDrawerWatchlistName, TextView tvDrawerWatchlistType) {
        this.rootView = rootView;
        this.ivDrawerWatchlistPoster = ivDrawerWatchlistPoster;
        this.tvDrawerWatchlistName = tvDrawerWatchlistName;
        this.tvDrawerWatchlistType = tvDrawerWatchlistType;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemDrawerWatchlistBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemDrawerWatchlistBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_drawer_watchlist, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemDrawerWatchlistBinding bind(View rootView) {
        int i = R.id.iv_drawer_watchlist_poster;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            i = R.id.tv_drawer_watchlist_name;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                i = R.id.tv_drawer_watchlist_type;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView2 != null) {
                    return new ItemDrawerWatchlistBinding((LinearLayout) rootView, imageView, textView, textView2);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
