package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class LayoutDrawerPanelBinding implements ViewBinding {
    public final Button btnDrawerDownloads;
    public final Button btnDrawerEditDone;
    public final Button btnDrawerFavorites;
    public final Button btnDrawerWatchlist;
    public final LinearLayout drawerPanelRoot;
    private final LinearLayout rootView;
    public final RecyclerView rvDrawerContent;
    public final TextView tvDrawerEmpty;

    private LayoutDrawerPanelBinding(LinearLayout rootView, Button btnDrawerDownloads, Button btnDrawerEditDone, Button btnDrawerFavorites, Button btnDrawerWatchlist, LinearLayout drawerPanelRoot, RecyclerView rvDrawerContent, TextView tvDrawerEmpty) {
        this.rootView = rootView;
        this.btnDrawerDownloads = btnDrawerDownloads;
        this.btnDrawerEditDone = btnDrawerEditDone;
        this.btnDrawerFavorites = btnDrawerFavorites;
        this.btnDrawerWatchlist = btnDrawerWatchlist;
        this.drawerPanelRoot = drawerPanelRoot;
        this.rvDrawerContent = rvDrawerContent;
        this.tvDrawerEmpty = tvDrawerEmpty;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static LayoutDrawerPanelBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static LayoutDrawerPanelBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.layout_drawer_panel, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static LayoutDrawerPanelBinding bind(View rootView) {
        int i = R.id.btn_drawer_downloads;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_drawer_edit_done;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btn_drawer_favorites;
                Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button3 != null) {
                    i = R.id.btn_drawer_watchlist;
                    Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button4 != null) {
                        LinearLayout linearLayout = (LinearLayout) rootView;
                        i = R.id.rv_drawer_content;
                        RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                        if (recyclerView != null) {
                            i = R.id.tv_drawer_empty;
                            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView != null) {
                                return new LayoutDrawerPanelBinding(linearLayout, button, button2, button3, button4, linearLayout, recyclerView, textView);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
