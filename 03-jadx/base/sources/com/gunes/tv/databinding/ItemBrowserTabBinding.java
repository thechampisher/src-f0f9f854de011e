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
public final class ItemBrowserTabBinding implements ViewBinding {
    public final LinearLayout layoutTabContent;
    private final LinearLayout rootView;
    public final ImageButton tabBtnClose;
    public final ImageView tabIcon;
    public final LinearLayout tabRoot;
    public final TextView tabTitle;

    private ItemBrowserTabBinding(LinearLayout rootView, LinearLayout layoutTabContent, ImageButton tabBtnClose, ImageView tabIcon, LinearLayout tabRoot, TextView tabTitle) {
        this.rootView = rootView;
        this.layoutTabContent = layoutTabContent;
        this.tabBtnClose = tabBtnClose;
        this.tabIcon = tabIcon;
        this.tabRoot = tabRoot;
        this.tabTitle = tabTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemBrowserTabBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemBrowserTabBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_browser_tab, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemBrowserTabBinding bind(View rootView) {
        int i = R.id.layout_tab_content;
        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
        if (linearLayout != null) {
            i = R.id.tab_btn_close;
            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton != null) {
                i = R.id.tab_icon;
                ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView != null) {
                    LinearLayout linearLayout2 = (LinearLayout) rootView;
                    i = R.id.tab_title;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        return new ItemBrowserTabBinding(linearLayout2, linearLayout, imageButton, imageView, linearLayout2, textView);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
