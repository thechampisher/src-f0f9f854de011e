package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogEarlyAccessBinding implements ViewBinding {
    public final MaterialButton btnDialogClose;
    public final MaterialButton btnStepJoinGroup;
    public final MaterialButton btnStepJoinPlaystore;
    private final ScrollView rootView;
    public final TextView tvEarlyAccessDesc;
    public final TextView tvEarlyAccessTitle;

    private DialogEarlyAccessBinding(ScrollView rootView, MaterialButton btnDialogClose, MaterialButton btnStepJoinGroup, MaterialButton btnStepJoinPlaystore, TextView tvEarlyAccessDesc, TextView tvEarlyAccessTitle) {
        this.rootView = rootView;
        this.btnDialogClose = btnDialogClose;
        this.btnStepJoinGroup = btnStepJoinGroup;
        this.btnStepJoinPlaystore = btnStepJoinPlaystore;
        this.tvEarlyAccessDesc = tvEarlyAccessDesc;
        this.tvEarlyAccessTitle = tvEarlyAccessTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static DialogEarlyAccessBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogEarlyAccessBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_early_access, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogEarlyAccessBinding bind(View rootView) {
        int i = R.id.btn_dialog_close;
        MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
        if (materialButton != null) {
            i = R.id.btn_step_join_group;
            MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton2 != null) {
                i = R.id.btn_step_join_playstore;
                MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton3 != null) {
                    i = R.id.tv_early_access_desc;
                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView != null) {
                        i = R.id.tv_early_access_title;
                        TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView2 != null) {
                            return new DialogEarlyAccessBinding((ScrollView) rootView, materialButton, materialButton2, materialButton3, textView, textView2);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
