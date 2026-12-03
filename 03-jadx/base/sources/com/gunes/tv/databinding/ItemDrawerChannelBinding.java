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
public final class ItemDrawerChannelBinding implements ViewBinding {
    public final ImageView ivDrawerChannelLogo;
    private final LinearLayout rootView;
    public final TextView tvDrawerChannelName;

    private ItemDrawerChannelBinding(LinearLayout rootView, ImageView ivDrawerChannelLogo, TextView tvDrawerChannelName) {
        this.rootView = rootView;
        this.ivDrawerChannelLogo = ivDrawerChannelLogo;
        this.tvDrawerChannelName = tvDrawerChannelName;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemDrawerChannelBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemDrawerChannelBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_drawer_channel, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemDrawerChannelBinding bind(View rootView) {
        int i = R.id.iv_drawer_channel_logo;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            i = R.id.tv_drawer_channel_name;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                return new ItemDrawerChannelBinding((LinearLayout) rootView, imageView, textView);
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
