package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.checkbox.MaterialCheckBox;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemHomeSectionSortBinding implements ViewBinding {
    public final MaterialCheckBox cbSectionEnabled;
    public final ImageView ivDragHandle;
    public final ImageView ivSectionIcon;
    private final LinearLayout rootView;
    public final LinearLayout sortItemRoot;
    public final TextView tvSectionTitle;

    private ItemHomeSectionSortBinding(LinearLayout rootView, MaterialCheckBox cbSectionEnabled, ImageView ivDragHandle, ImageView ivSectionIcon, LinearLayout sortItemRoot, TextView tvSectionTitle) {
        this.rootView = rootView;
        this.cbSectionEnabled = cbSectionEnabled;
        this.ivDragHandle = ivDragHandle;
        this.ivSectionIcon = ivSectionIcon;
        this.sortItemRoot = sortItemRoot;
        this.tvSectionTitle = tvSectionTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemHomeSectionSortBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemHomeSectionSortBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_home_section_sort, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemHomeSectionSortBinding bind(View rootView) {
        int i = R.id.cb_section_enabled;
        MaterialCheckBox materialCheckBox = (MaterialCheckBox) ViewBindings.findChildViewById(rootView, i);
        if (materialCheckBox != null) {
            i = R.id.iv_drag_handle;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.iv_section_icon;
                ImageView imageView2 = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView2 != null) {
                    LinearLayout linearLayout = (LinearLayout) rootView;
                    i = R.id.tv_section_title;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        return new ItemHomeSectionSortBinding(linearLayout, materialCheckBox, imageView, imageView2, linearLayout, textView);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
