package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemVodCardHorizontalBinding implements ViewBinding {
    public final ImageView ivPoster;
    private final CardView rootView;
    public final TextView tvTitle;

    private ItemVodCardHorizontalBinding(CardView rootView, ImageView ivPoster, TextView tvTitle) {
        this.rootView = rootView;
        this.ivPoster = ivPoster;
        this.tvTitle = tvTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public CardView getRoot() {
        return this.rootView;
    }

    public static ItemVodCardHorizontalBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemVodCardHorizontalBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_vod_card_horizontal, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemVodCardHorizontalBinding bind(View rootView) {
        int i = R.id.iv_poster;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            i = R.id.tv_title;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                return new ItemVodCardHorizontalBinding((CardView) rootView, imageView, textView);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
