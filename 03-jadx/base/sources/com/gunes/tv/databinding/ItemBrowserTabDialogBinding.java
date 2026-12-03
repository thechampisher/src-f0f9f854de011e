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
public final class ItemBrowserTabDialogBinding implements ViewBinding {
    public final ImageButton btnDialogTabClose;
    public final LinearLayout itemTabRoot;
    public final ImageView ivDialogTabIcon;
    private final LinearLayout rootView;
    public final TextView tvDialogTabActiveBadge;
    public final TextView tvDialogTabTitle;
    public final TextView tvDialogTabUrl;

    private ItemBrowserTabDialogBinding(LinearLayout rootView, ImageButton btnDialogTabClose, LinearLayout itemTabRoot, ImageView ivDialogTabIcon, TextView tvDialogTabActiveBadge, TextView tvDialogTabTitle, TextView tvDialogTabUrl) {
        this.rootView = rootView;
        this.btnDialogTabClose = btnDialogTabClose;
        this.itemTabRoot = itemTabRoot;
        this.ivDialogTabIcon = ivDialogTabIcon;
        this.tvDialogTabActiveBadge = tvDialogTabActiveBadge;
        this.tvDialogTabTitle = tvDialogTabTitle;
        this.tvDialogTabUrl = tvDialogTabUrl;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemBrowserTabDialogBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemBrowserTabDialogBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_browser_tab_dialog, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemBrowserTabDialogBinding bind(View rootView) {
        int i = R.id.btn_dialog_tab_close;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            LinearLayout linearLayout = (LinearLayout) rootView;
            i = R.id.iv_dialog_tab_icon;
            ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
            if (imageView != null) {
                i = R.id.tv_dialog_tab_active_badge;
                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView != null) {
                    i = R.id.tv_dialog_tab_title;
                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView2 != null) {
                        i = R.id.tv_dialog_tab_url;
                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView3 != null) {
                            return new ItemBrowserTabDialogBinding(linearLayout, imageButton, linearLayout, imageView, textView, textView2, textView3);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
