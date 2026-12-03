package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemDrawerDownloadBinding implements ViewBinding {
    public final ImageButton btnDrawerDownloadDelete;
    public final ImageView ivDrawerDownloadIcon;
    public final ImageView ivDrawerDownloadPoster;
    private final LinearLayout rootView;
    public final TextView tvDrawerDownloadBadge;
    public final TextView tvDrawerDownloadName;
    public final TextView tvDrawerDownloadQuality;
    public final TextView tvDrawerDownloadSize;
    public final TextView tvDrawerDownloadSubtitle;

    private ItemDrawerDownloadBinding(LinearLayout rootView, ImageButton btnDrawerDownloadDelete, ImageView ivDrawerDownloadIcon, ImageView ivDrawerDownloadPoster, TextView tvDrawerDownloadBadge, TextView tvDrawerDownloadName, TextView tvDrawerDownloadQuality, TextView tvDrawerDownloadSize, TextView tvDrawerDownloadSubtitle) {
        this.rootView = rootView;
        this.btnDrawerDownloadDelete = btnDrawerDownloadDelete;
        this.ivDrawerDownloadIcon = ivDrawerDownloadIcon;
        this.ivDrawerDownloadPoster = ivDrawerDownloadPoster;
        this.tvDrawerDownloadBadge = tvDrawerDownloadBadge;
        this.tvDrawerDownloadName = tvDrawerDownloadName;
        this.tvDrawerDownloadQuality = tvDrawerDownloadQuality;
        this.tvDrawerDownloadSize = tvDrawerDownloadSize;
        this.tvDrawerDownloadSubtitle = tvDrawerDownloadSubtitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemDrawerDownloadBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemDrawerDownloadBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_drawer_download, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemDrawerDownloadBinding bind(View rootView) {
        int i = R.id.btn_drawer_download_delete;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.iv_drawer_download_icon;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.iv_drawer_download_poster;
                ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView2 != null) {
                    i = R.id.tv_drawer_download_badge;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tv_drawer_download_name;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            i = R.id.tv_drawer_download_quality;
                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView3 != null) {
                                i = R.id.tv_drawer_download_size;
                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView4 != null) {
                                    i = R.id.tv_drawer_download_subtitle;
                                    TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView5 != null) {
                                        return new ItemDrawerDownloadBinding((LinearLayout) rootView, imageButton, imageView, imageView2, textView, textView2, textView3, textView4, textView5);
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
