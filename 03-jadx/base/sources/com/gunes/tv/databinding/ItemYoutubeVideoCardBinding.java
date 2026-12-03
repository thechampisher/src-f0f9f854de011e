package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemYoutubeVideoCardBinding implements ViewBinding {
    public final ImageView ivYtCardThumb;
    public final ProgressBar progressYtCard;
    private final LinearLayout rootView;
    public final TextView tvYtCardBadge;
    public final TextView tvYtCardSubtitle;
    public final TextView tvYtCardTitle;

    private ItemYoutubeVideoCardBinding(LinearLayout rootView, ImageView ivYtCardThumb, ProgressBar progressYtCard, TextView tvYtCardBadge, TextView tvYtCardSubtitle, TextView tvYtCardTitle) {
        this.rootView = rootView;
        this.ivYtCardThumb = ivYtCardThumb;
        this.progressYtCard = progressYtCard;
        this.tvYtCardBadge = tvYtCardBadge;
        this.tvYtCardSubtitle = tvYtCardSubtitle;
        this.tvYtCardTitle = tvYtCardTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemYoutubeVideoCardBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemYoutubeVideoCardBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_youtube_video_card, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemYoutubeVideoCardBinding bind(View rootView) {
        int i = R.id.iv_yt_card_thumb;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            i = R.id.progress_yt_card;
            ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
            if (progressBar != null) {
                i = R.id.tv_yt_card_badge;
                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView != null) {
                    i = R.id.tv_yt_card_subtitle;
                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView2 != null) {
                        i = R.id.tv_yt_card_title;
                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView3 != null) {
                            return new ItemYoutubeVideoCardBinding((LinearLayout) rootView, imageView, progressBar, textView, textView2, textView3);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
