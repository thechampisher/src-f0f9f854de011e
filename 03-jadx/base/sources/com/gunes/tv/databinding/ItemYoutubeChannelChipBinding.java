package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemYoutubeChannelChipBinding implements ViewBinding {
    private final TextView rootView;

    private ItemYoutubeChannelChipBinding(TextView rootView) {
        this.rootView = rootView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public TextView getRoot() {
        return this.rootView;
    }

    public static ItemYoutubeChannelChipBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemYoutubeChannelChipBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_youtube_channel_chip, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemYoutubeChannelChipBinding bind(View rootView) {
        if (rootView == null) {
            throw new NullPointerException("rootView");
        }
        return new ItemYoutubeChannelChipBinding((TextView) rootView);
    }
}
