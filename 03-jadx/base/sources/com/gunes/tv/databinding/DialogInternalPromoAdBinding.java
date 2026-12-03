package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogInternalPromoAdBinding implements ViewBinding {
    public final AppCompatButton btnPromoClose;
    public final AppCompatButton btnPromoSubscribe;
    public final AppCompatButton btnPromoSubscribeYearly;
    private final LinearLayout rootView;
    public final TextView tvPromoDesc;
    public final TextView tvPromoPriceInfo;
    public final TextView tvPromoTitle;

    private DialogInternalPromoAdBinding(LinearLayout rootView, AppCompatButton btnPromoClose, AppCompatButton btnPromoSubscribe, AppCompatButton btnPromoSubscribeYearly, TextView tvPromoDesc, TextView tvPromoPriceInfo, TextView tvPromoTitle) {
        this.rootView = rootView;
        this.btnPromoClose = btnPromoClose;
        this.btnPromoSubscribe = btnPromoSubscribe;
        this.btnPromoSubscribeYearly = btnPromoSubscribeYearly;
        this.tvPromoDesc = tvPromoDesc;
        this.tvPromoPriceInfo = tvPromoPriceInfo;
        this.tvPromoTitle = tvPromoTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogInternalPromoAdBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogInternalPromoAdBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_internal_promo_ad, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogInternalPromoAdBinding bind(View rootView) {
        int i = R.id.btn_promo_close;
        AppCompatButton appCompatButton = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
        if (appCompatButton != null) {
            i = R.id.btn_promo_subscribe;
            AppCompatButton appCompatButton2 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
            if (appCompatButton2 != null) {
                i = R.id.btn_promo_subscribe_yearly;
                AppCompatButton appCompatButton3 = (AppCompatButton) ViewBindings.findChildViewById(rootView, i);
                if (appCompatButton3 != null) {
                    i = R.id.tv_promo_desc;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tv_promo_price_info;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            i = R.id.tv_promo_title;
                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView3 != null) {
                                return new DialogInternalPromoAdBinding((LinearLayout) rootView, appCompatButton, appCompatButton2, appCompatButton3, textView, textView2, textView3);
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
