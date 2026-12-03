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
public final class ItemCategorySortBinding implements ViewBinding {
    public final ImageView ivDragHandle;
    private final LinearLayout rootView;
    public final LinearLayout sortItemRoot;
    public final TextView tvCategoryName;

    private ItemCategorySortBinding(LinearLayout rootView, ImageView ivDragHandle, LinearLayout sortItemRoot, TextView tvCategoryName) {
        this.rootView = rootView;
        this.ivDragHandle = ivDragHandle;
        this.sortItemRoot = sortItemRoot;
        this.tvCategoryName = tvCategoryName;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemCategorySortBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemCategorySortBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_category_sort, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemCategorySortBinding bind(View rootView) {
        int i = R.id.iv_drag_handle;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            LinearLayout linearLayout = (LinearLayout) rootView;
            int i2 = R.id.tv_category_name;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i2);
            if (textView != null) {
                return new ItemCategorySortBinding(linearLayout, imageView, linearLayout, textView);
            }
            i = i2;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
