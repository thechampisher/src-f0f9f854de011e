package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemDrawerDownloadActiveBinding implements ViewBinding {
    public final ImageButton btnDrawerActiveCancel;
    public final ImageView ivDrawerActiveIcon;
    public final ProgressBar pbDrawerActiveProgress;
    private final LinearLayout rootView;
    public final TextView tvDrawerActiveStatus;
    public final TextView tvDrawerActiveTitle;

    private ItemDrawerDownloadActiveBinding(LinearLayout rootView, ImageButton btnDrawerActiveCancel, ImageView ivDrawerActiveIcon, ProgressBar pbDrawerActiveProgress, TextView tvDrawerActiveStatus, TextView tvDrawerActiveTitle) {
        this.rootView = rootView;
        this.btnDrawerActiveCancel = btnDrawerActiveCancel;
        this.ivDrawerActiveIcon = ivDrawerActiveIcon;
        this.pbDrawerActiveProgress = pbDrawerActiveProgress;
        this.tvDrawerActiveStatus = tvDrawerActiveStatus;
        this.tvDrawerActiveTitle = tvDrawerActiveTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemDrawerDownloadActiveBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemDrawerDownloadActiveBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_drawer_download_active, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemDrawerDownloadActiveBinding bind(View rootView) {
        int i = R.id.btn_drawer_active_cancel;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.iv_drawer_active_icon;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.pb_drawer_active_progress;
                ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                if (progressBar != null) {
                    i = R.id.tv_drawer_active_status;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tv_drawer_active_title;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            return new ItemDrawerDownloadActiveBinding((LinearLayout) rootView, imageButton, imageView, progressBar, textView, textView2);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
