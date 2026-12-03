package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogHomeSectionsConfigBinding implements ViewBinding {
    public final ImageButton btnCloseTop;
    public final MaterialButton btnSectionsCancel;
    public final MaterialButton btnSectionsReset;
    public final MaterialButton btnSectionsSave;
    private final LinearLayout rootView;
    public final RecyclerView rvHomeSections;
    public final TextView tvDialogHint;
    public final TextView tvDialogTitle;

    private DialogHomeSectionsConfigBinding(LinearLayout rootView, ImageButton btnCloseTop, MaterialButton btnSectionsCancel, MaterialButton btnSectionsReset, MaterialButton btnSectionsSave, RecyclerView rvHomeSections, TextView tvDialogHint, TextView tvDialogTitle) {
        this.rootView = rootView;
        this.btnCloseTop = btnCloseTop;
        this.btnSectionsCancel = btnSectionsCancel;
        this.btnSectionsReset = btnSectionsReset;
        this.btnSectionsSave = btnSectionsSave;
        this.rvHomeSections = rvHomeSections;
        this.tvDialogHint = tvDialogHint;
        this.tvDialogTitle = tvDialogTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogHomeSectionsConfigBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogHomeSectionsConfigBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_home_sections_config, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogHomeSectionsConfigBinding bind(View rootView) {
        int i = R.id.btn_close_top;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_sections_cancel;
            MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton != null) {
                i = R.id.btn_sections_reset;
                MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton2 != null) {
                    i = R.id.btn_sections_save;
                    MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                    if (materialButton3 != null) {
                        i = R.id.rv_home_sections;
                        RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                        if (recyclerView != null) {
                            i = R.id.tv_dialog_hint;
                            TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                            if (textView != null) {
                                i = R.id.tv_dialog_title;
                                TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView2 != null) {
                                    return new DialogHomeSectionsConfigBinding((LinearLayout) rootView, imageButton, materialButton, materialButton2, materialButton3, recyclerView, textView, textView2);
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
