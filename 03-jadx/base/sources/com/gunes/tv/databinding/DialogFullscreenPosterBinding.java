package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ProgressBar;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;
import com.gunes.tv.ZoomableImageView;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogFullscreenPosterBinding implements ViewBinding {
    public final ImageButton btnClose;
    public final ZoomableImageView ivFullscreenPoster;
    public final ProgressBar loadingIndicator;
    public final FrameLayout rootLayout;
    private final FrameLayout rootView;

    private DialogFullscreenPosterBinding(FrameLayout rootView, ImageButton btnClose, ZoomableImageView ivFullscreenPoster, ProgressBar loadingIndicator, FrameLayout rootLayout) {
        this.rootView = rootView;
        this.btnClose = btnClose;
        this.ivFullscreenPoster = ivFullscreenPoster;
        this.loadingIndicator = loadingIndicator;
        this.rootLayout = rootLayout;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static DialogFullscreenPosterBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogFullscreenPosterBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_fullscreen_poster, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogFullscreenPosterBinding bind(View rootView) {
        int i = R.id.btn_close;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.iv_fullscreen_poster;
            ZoomableImageView zoomableImageView = (ZoomableImageView) ViewBindings.findChildViewById(rootView, i);
            if (zoomableImageView != null) {
                i = R.id.loading_indicator;
                ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                if (progressBar != null) {
                    FrameLayout frameLayout = (FrameLayout) rootView;
                    return new DialogFullscreenPosterBinding(frameLayout, imageButton, zoomableImageView, progressBar, frameLayout);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
