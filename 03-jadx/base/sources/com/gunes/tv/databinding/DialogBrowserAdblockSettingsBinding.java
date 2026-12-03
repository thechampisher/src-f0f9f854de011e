package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogBrowserAdblockSettingsBinding implements ViewBinding {
    public final ImageButton btnCloseAdblockDialog;
    public final LinearLayout optAdblockLight;
    public final LinearLayout optAdblockOff;
    public final LinearLayout optAdblockStandard;
    private final LinearLayout rootView;
    public final TextView tvTitleLight;
    public final TextView tvTitleOff;
    public final TextView tvTitleStandard;

    private DialogBrowserAdblockSettingsBinding(LinearLayout rootView, ImageButton btnCloseAdblockDialog, LinearLayout optAdblockLight, LinearLayout optAdblockOff, LinearLayout optAdblockStandard, TextView tvTitleLight, TextView tvTitleOff, TextView tvTitleStandard) {
        this.rootView = rootView;
        this.btnCloseAdblockDialog = btnCloseAdblockDialog;
        this.optAdblockLight = optAdblockLight;
        this.optAdblockOff = optAdblockOff;
        this.optAdblockStandard = optAdblockStandard;
        this.tvTitleLight = tvTitleLight;
        this.tvTitleOff = tvTitleOff;
        this.tvTitleStandard = tvTitleStandard;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogBrowserAdblockSettingsBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogBrowserAdblockSettingsBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_browser_adblock_settings, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogBrowserAdblockSettingsBinding bind(View rootView) {
        int i = R.id.btn_close_adblock_dialog;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.opt_adblock_light;
            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
            if (linearLayout != null) {
                i = R.id.opt_adblock_off;
                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                if (linearLayout2 != null) {
                    i = R.id.opt_adblock_standard;
                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                    if (linearLayout3 != null) {
                        i = R.id.tv_title_light;
                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView != null) {
                            i = R.id.tv_title_off;
                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView2 != null) {
                                i = R.id.tv_title_standard;
                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView3 != null) {
                                    return new DialogBrowserAdblockSettingsBinding((LinearLayout) rootView, imageButton, linearLayout, linearLayout2, linearLayout3, textView, textView2, textView3);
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
