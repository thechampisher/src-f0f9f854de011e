package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemBrowserVideoStreamBinding implements ViewBinding {
    private final LinearLayout rootView;
    public final TextView tvStreamFormatBadge;
    public final TextView tvStreamRecommendedBadge;
    public final TextView tvStreamTitle;
    public final TextView tvStreamUrlSnippet;

    private ItemBrowserVideoStreamBinding(LinearLayout rootView, TextView tvStreamFormatBadge, TextView tvStreamRecommendedBadge, TextView tvStreamTitle, TextView tvStreamUrlSnippet) {
        this.rootView = rootView;
        this.tvStreamFormatBadge = tvStreamFormatBadge;
        this.tvStreamRecommendedBadge = tvStreamRecommendedBadge;
        this.tvStreamTitle = tvStreamTitle;
        this.tvStreamUrlSnippet = tvStreamUrlSnippet;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemBrowserVideoStreamBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemBrowserVideoStreamBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_browser_video_stream, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemBrowserVideoStreamBinding bind(View rootView) {
        int i = R.id.tv_stream_format_badge;
        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
        if (textView != null) {
            i = R.id.tv_stream_recommended_badge;
            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView2 != null) {
                i = R.id.tv_stream_title;
                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView3 != null) {
                    i = R.id.tv_stream_url_snippet;
                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView4 != null) {
                        return new ItemBrowserVideoStreamBinding((LinearLayout) rootView, textView, textView2, textView3, textView4);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
