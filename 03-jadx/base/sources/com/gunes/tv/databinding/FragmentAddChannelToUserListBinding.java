package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.textfield.TextInputEditText;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentAddChannelToUserListBinding implements ViewBinding {
    public final Button btnCancel;
    public final Button btnSave;
    public final Button btnSelectCategory;
    public final Button btnSelectList;
    public final TextInputEditText etCategoryName;
    public final TextInputEditText etChannelName;
    public final TextInputEditText etListName;
    public final ImageView ivChannelLogo;
    private final ScrollView rootView;
    public final TextView tvChannelMeta;
    public final TextView tvChannelName;

    private FragmentAddChannelToUserListBinding(ScrollView rootView, Button btnCancel, Button btnSave, Button btnSelectCategory, Button btnSelectList, TextInputEditText etCategoryName, TextInputEditText etChannelName, TextInputEditText etListName, ImageView ivChannelLogo, TextView tvChannelMeta, TextView tvChannelName) {
        this.rootView = rootView;
        this.btnCancel = btnCancel;
        this.btnSave = btnSave;
        this.btnSelectCategory = btnSelectCategory;
        this.btnSelectList = btnSelectList;
        this.etCategoryName = etCategoryName;
        this.etChannelName = etChannelName;
        this.etListName = etListName;
        this.ivChannelLogo = ivChannelLogo;
        this.tvChannelMeta = tvChannelMeta;
        this.tvChannelName = tvChannelName;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static FragmentAddChannelToUserListBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentAddChannelToUserListBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_add_channel_to_user_list, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentAddChannelToUserListBinding bind(View rootView) {
        int i = R.id.btn_cancel;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_save;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btn_select_category;
                Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button3 != null) {
                    i = R.id.btn_select_list;
                    Button button4 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button4 != null) {
                        i = R.id.et_category_name;
                        TextInputEditText textInputEditText = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                        if (textInputEditText != null) {
                            i = R.id.et_channel_name;
                            TextInputEditText textInputEditText2 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                            if (textInputEditText2 != null) {
                                i = R.id.et_list_name;
                                TextInputEditText textInputEditText3 = (TextInputEditText) ViewBindings.findChildViewById(rootView, i);
                                if (textInputEditText3 != null) {
                                    i = R.id.iv_channel_logo;
                                    ImageView imageView = (ImageView) ViewBindings.findChildViewById(rootView, i);
                                    if (imageView != null) {
                                        i = R.id.tv_channel_meta;
                                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView != null) {
                                            i = R.id.tv_channel_name;
                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView2 != null) {
                                                return new FragmentAddChannelToUserListBinding((ScrollView) rootView, button, button2, button3, button4, textInputEditText, textInputEditText2, textInputEditText3, imageView, textView, textView2);
                                            }
                                        }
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
