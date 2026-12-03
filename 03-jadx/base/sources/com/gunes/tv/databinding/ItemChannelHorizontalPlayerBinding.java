package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemChannelHorizontalPlayerBinding implements ViewBinding {
    public final ImageView channelLogo;
    public final TextView channelName;
    public final TextView channelNumber;
    public final ProgressBar channelProgressBar;
    private final CardView rootView;
    public final TextView tvPlayingBadge;
    public final TextView tvProgramName;

    private ItemChannelHorizontalPlayerBinding(CardView rootView, ImageView channelLogo, TextView channelName, TextView channelNumber, ProgressBar channelProgressBar, TextView tvPlayingBadge, TextView tvProgramName) {
        this.rootView = rootView;
        this.channelLogo = channelLogo;
        this.channelName = channelName;
        this.channelNumber = channelNumber;
        this.channelProgressBar = channelProgressBar;
        this.tvPlayingBadge = tvPlayingBadge;
        this.tvProgramName = tvProgramName;
    }

    @Override // androidx.viewbinding.ViewBinding
    public CardView getRoot() {
        return this.rootView;
    }

    public static ItemChannelHorizontalPlayerBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemChannelHorizontalPlayerBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_channel_horizontal_player, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemChannelHorizontalPlayerBinding bind(View rootView) {
        int i = R.id.channel_logo;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            i = R.id.channel_name;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                i = R.id.channel_number;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView2 != null) {
                    i = R.id.channel_progress_bar;
                    ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                    if (progressBar != null) {
                        i = R.id.tv_playing_badge;
                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView3 != null) {
                            i = R.id.tv_program_name;
                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView4 != null) {
                                return new ItemChannelHorizontalPlayerBinding((CardView) rootView, imageView, textView, textView2, progressBar, textView3, textView4);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
