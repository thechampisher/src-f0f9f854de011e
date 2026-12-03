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
public final class ItemVodProviderBinding implements ViewBinding {
    public final CardView cvProviderPoster;
    public final ImageView ivProviderPoster;
    public final ImageView ivRemoveProvider;
    private final CardView rootView;
    public final TextView tvProviderBadge;
    public final TextView tvProviderMeta;
    public final TextView tvProviderName;

    private ItemVodProviderBinding(CardView rootView, CardView cvProviderPoster, ImageView ivProviderPoster, ImageView ivRemoveProvider, TextView tvProviderBadge, TextView tvProviderMeta, TextView tvProviderName) {
        this.rootView = rootView;
        this.cvProviderPoster = cvProviderPoster;
        this.ivProviderPoster = ivProviderPoster;
        this.ivRemoveProvider = ivRemoveProvider;
        this.tvProviderBadge = tvProviderBadge;
        this.tvProviderMeta = tvProviderMeta;
        this.tvProviderName = tvProviderName;
    }

    @Override // androidx.viewbinding.ViewBinding
    public CardView getRoot() {
        return this.rootView;
    }

    public static ItemVodProviderBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemVodProviderBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_vod_provider, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemVodProviderBinding bind(View rootView) {
        int i = R.id.cv_provider_poster;
        CardView cardView = (CardView) ViewBindings.findChildViewById(rootView, i);
        if (cardView != null) {
            i = R.id.iv_provider_poster;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.iv_remove_provider;
                ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView2 != null) {
                    i = R.id.tv_provider_badge;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tv_provider_meta;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            i = R.id.tv_provider_name;
                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView3 != null) {
                                return new ItemVodProviderBinding((CardView) rootView, cardView, imageView, imageView2, textView, textView2, textView3);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
