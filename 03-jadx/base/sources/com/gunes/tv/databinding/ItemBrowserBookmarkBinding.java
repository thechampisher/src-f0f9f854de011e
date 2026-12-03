package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemBrowserBookmarkBinding implements ViewBinding {
    public final ImageButton btnDeleteBookmark;
    public final ImageView ivBookmarkGlobe;
    public final LinearLayout layoutBookmarkItemContent;
    private final LinearLayout rootView;
    public final TextView tvBookmarkTitle;
    public final TextView tvBookmarkUrl;

    private ItemBrowserBookmarkBinding(LinearLayout rootView, ImageButton btnDeleteBookmark, ImageView ivBookmarkGlobe, LinearLayout layoutBookmarkItemContent, TextView tvBookmarkTitle, TextView tvBookmarkUrl) {
        this.rootView = rootView;
        this.btnDeleteBookmark = btnDeleteBookmark;
        this.ivBookmarkGlobe = ivBookmarkGlobe;
        this.layoutBookmarkItemContent = layoutBookmarkItemContent;
        this.tvBookmarkTitle = tvBookmarkTitle;
        this.tvBookmarkUrl = tvBookmarkUrl;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemBrowserBookmarkBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemBrowserBookmarkBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_browser_bookmark, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemBrowserBookmarkBinding bind(View rootView) {
        int i = R.id.btnDeleteBookmark;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.ivBookmarkGlobe;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.layoutBookmarkItemContent;
                LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                if (linearLayout != null) {
                    i = R.id.tvBookmarkTitle;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tvBookmarkUrl;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            return new ItemBrowserBookmarkBinding((LinearLayout) rootView, imageButton, imageView, linearLayout, textView, textView2);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
