package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemKeyboardKeyBinding implements ViewBinding {
    public final ImageView ivKeyIcon;
    public final ConstraintLayout keyContainer;
    private final ConstraintLayout rootView;
    public final TextView tvKeyAlt;
    public final TextView tvKeyChar;

    private ItemKeyboardKeyBinding(ConstraintLayout rootView, ImageView ivKeyIcon, ConstraintLayout keyContainer, TextView tvKeyAlt, TextView tvKeyChar) {
        this.rootView = rootView;
        this.ivKeyIcon = ivKeyIcon;
        this.keyContainer = keyContainer;
        this.tvKeyAlt = tvKeyAlt;
        this.tvKeyChar = tvKeyChar;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ItemKeyboardKeyBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemKeyboardKeyBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_keyboard_key, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemKeyboardKeyBinding bind(View rootView) {
        int i = R.id.iv_key_icon;
        ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
        if (imageView != null) {
            ConstraintLayout constraintLayout = (ConstraintLayout) rootView;
            i = R.id.tv_key_alt;
            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
            if (textView != null) {
                i = R.id.tv_key_char;
                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView2 != null) {
                    return new ItemKeyboardKeyBinding(constraintLayout, imageView, constraintLayout, textView, textView2);
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
