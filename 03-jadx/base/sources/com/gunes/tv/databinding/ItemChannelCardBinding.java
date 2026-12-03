package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.card.MaterialCardView;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemChannelCardBinding implements ViewBinding {
    public final MaterialCardView channelCard;
    public final ConstraintLayout channelCardContent;
    public final ImageView channelLogo;
    public final TextView channelName;
    public final ProgressBar channelProgressBar;
    public final ImageView favoriteIcon;
    private final LinearLayout rootView;
    public final TextView tvEpgCurrent;

    private ItemChannelCardBinding(LinearLayout rootView, MaterialCardView channelCard, ConstraintLayout channelCardContent, ImageView channelLogo, TextView channelName, ProgressBar channelProgressBar, ImageView favoriteIcon, TextView tvEpgCurrent) {
        this.rootView = rootView;
        this.channelCard = channelCard;
        this.channelCardContent = channelCardContent;
        this.channelLogo = channelLogo;
        this.channelName = channelName;
        this.channelProgressBar = channelProgressBar;
        this.favoriteIcon = favoriteIcon;
        this.tvEpgCurrent = tvEpgCurrent;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemChannelCardBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemChannelCardBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_channel_card, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemChannelCardBinding bind(View rootView) {
        int i = R.id.channel_card;
        MaterialCardView materialCardView = (MaterialCardView) ViewBindings.findChildViewById(rootView, i);
        if (materialCardView != null) {
            i = R.id.channel_card_content;
            ConstraintLayout constraintLayout = (ConstraintLayout) ViewBindings.findChildViewById(rootView, i);
            if (constraintLayout != null) {
                i = R.id.channel_logo;
                ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView != null) {
                    i = R.id.channel_name;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.channel_progress_bar;
                        ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                        if (progressBar != null) {
                            i = R.id.favorite_icon;
                            ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                            if (imageView2 != null) {
                                i = R.id.tv_epg_current;
                                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView2 != null) {
                                    return new ItemChannelCardBinding((LinearLayout) rootView, materialCardView, constraintLayout, imageView, textView, progressBar, imageView2, textView2);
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
