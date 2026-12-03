package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemGithubListBinding implements ViewBinding {
    public final CheckBox cbSelect;
    public final CardView flTypeContainer;
    public final ImageView ivTypePoster;
    private final ConstraintLayout rootView;
    public final TextView tvListDescription;
    public final TextView tvListName;
    public final TextView tvStatusBadge;
    public final TextView tvTypeBadge;

    private ItemGithubListBinding(ConstraintLayout rootView, CheckBox cbSelect, CardView flTypeContainer, ImageView ivTypePoster, TextView tvListDescription, TextView tvListName, TextView tvStatusBadge, TextView tvTypeBadge) {
        this.rootView = rootView;
        this.cbSelect = cbSelect;
        this.flTypeContainer = flTypeContainer;
        this.ivTypePoster = ivTypePoster;
        this.tvListDescription = tvListDescription;
        this.tvListName = tvListName;
        this.tvStatusBadge = tvStatusBadge;
        this.tvTypeBadge = tvTypeBadge;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ItemGithubListBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemGithubListBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_github_list, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemGithubListBinding bind(View rootView) {
        int i = R.id.cbSelect;
        CheckBox checkBox = (CheckBox) ViewBindings.findChildViewById(rootView, i);
        if (checkBox != null) {
            i = R.id.flTypeContainer;
            CardView cardView = (CardView) ViewBindings.findChildViewById(rootView, i);
            if (cardView != null) {
                i = R.id.ivTypePoster;
                ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                if (imageView != null) {
                    i = R.id.tvListDescription;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tvListName;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            i = R.id.tvStatusBadge;
                            TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView3 != null) {
                                i = R.id.tvTypeBadge;
                                TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView4 != null) {
                                    return new ItemGithubListBinding((ConstraintLayout) rootView, checkBox, cardView, imageView, textView, textView2, textView3, textView4);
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
