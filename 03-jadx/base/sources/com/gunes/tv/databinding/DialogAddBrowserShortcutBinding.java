package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogAddBrowserShortcutBinding implements ViewBinding {
    public final Button btnCancelShortcut;
    public final ImageButton btnCloseShortcutDialog;
    public final Button btnResetShortcutsDefault;
    public final Button btnSaveShortcut;
    public final Button btnUseCurrentPage;
    public final EditText etShortcutTitle;
    public final EditText etShortcutUrl;
    private final LinearLayout rootView;
    public final TextView tvDialogShortcutTitle;

    private DialogAddBrowserShortcutBinding(LinearLayout rootView, Button btnCancelShortcut, ImageButton btnCloseShortcutDialog, Button btnResetShortcutsDefault, Button btnSaveShortcut, Button btnUseCurrentPage, EditText etShortcutTitle, EditText etShortcutUrl, TextView tvDialogShortcutTitle) {
        this.rootView = rootView;
        this.btnCancelShortcut = btnCancelShortcut;
        this.btnCloseShortcutDialog = btnCloseShortcutDialog;
        this.btnResetShortcutsDefault = btnResetShortcutsDefault;
        this.btnSaveShortcut = btnSaveShortcut;
        this.btnUseCurrentPage = btnUseCurrentPage;
        this.etShortcutTitle = etShortcutTitle;
        this.etShortcutUrl = etShortcutUrl;
        this.tvDialogShortcutTitle = tvDialogShortcutTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogAddBrowserShortcutBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogAddBrowserShortcutBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_add_browser_shortcut, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogAddBrowserShortcutBinding bind(View rootView) {
        int i = R.id.btn_cancel_shortcut;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_close_shortcut_dialog;
            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton != null) {
                i = R.id.btn_reset_shortcuts_default;
                Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button2 != null) {
                    i = R.id.btn_save_shortcut;
                    Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button3 != null) {
                        i = R.id.btn_use_current_page;
                        Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                        if (button4 != null) {
                            i = R.id.et_shortcut_title;
                            EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                            if (editText != null) {
                                i = R.id.et_shortcut_url;
                                EditText editText2 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                if (editText2 != null) {
                                    i = R.id.tv_dialog_shortcut_title;
                                    TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView != null) {
                                        return new DialogAddBrowserShortcutBinding((LinearLayout) rootView, button, imageButton, button2, button3, button4, editText, editText2, textView);
                                    }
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
