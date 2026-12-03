package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogBrowserTabsBinding implements ViewBinding {
    public final ImageButton btnCloseTabsDialog;
    public final Button btnDialogCloseAllTabs;
    public final Button btnDialogNewTab;
    public final LinearLayout layoutDialogTabsContainer;
    private final LinearLayout rootView;
    public final TextView tvDialogTabsHeader;

    private DialogBrowserTabsBinding(LinearLayout rootView, ImageButton btnCloseTabsDialog, Button btnDialogCloseAllTabs, Button btnDialogNewTab, LinearLayout layoutDialogTabsContainer, TextView tvDialogTabsHeader) {
        this.rootView = rootView;
        this.btnCloseTabsDialog = btnCloseTabsDialog;
        this.btnDialogCloseAllTabs = btnDialogCloseAllTabs;
        this.btnDialogNewTab = btnDialogNewTab;
        this.layoutDialogTabsContainer = layoutDialogTabsContainer;
        this.tvDialogTabsHeader = tvDialogTabsHeader;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogBrowserTabsBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogBrowserTabsBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_browser_tabs, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogBrowserTabsBinding bind(View rootView) {
        int i = R.id.btn_close_tabs_dialog;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_dialog_close_all_tabs;
            Button button = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button != null) {
                i = R.id.btn_dialog_new_tab;
                Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button2 != null) {
                    i = R.id.layout_dialog_tabs_container;
                    LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                    if (linearLayout != null) {
                        i = R.id.tv_dialog_tabs_header;
                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView != null) {
                            return new DialogBrowserTabsBinding((LinearLayout) rootView, imageButton, button, button2, linearLayout, textView);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
