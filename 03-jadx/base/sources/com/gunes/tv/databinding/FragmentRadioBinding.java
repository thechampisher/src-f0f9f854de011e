package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class FragmentRadioBinding implements ViewBinding {
    public final Button btnAddChannelList;
    public final Button btnEditChannelList;
    public final ImageButton btnRadioSearch;
    public final Button btnRemoveChannelList;
    public final LinearLayout buttonContainer;
    private final ConstraintLayout rootView;
    public final RecyclerView serviceRecyclerView;
    public final TextView tvRadioTitle;

    private FragmentRadioBinding(ConstraintLayout rootView, Button btnAddChannelList, Button btnEditChannelList, ImageButton btnRadioSearch, Button btnRemoveChannelList, LinearLayout buttonContainer, RecyclerView serviceRecyclerView, TextView tvRadioTitle) {
        this.rootView = rootView;
        this.btnAddChannelList = btnAddChannelList;
        this.btnEditChannelList = btnEditChannelList;
        this.btnRadioSearch = btnRadioSearch;
        this.btnRemoveChannelList = btnRemoveChannelList;
        this.buttonContainer = buttonContainer;
        this.serviceRecyclerView = serviceRecyclerView;
        this.tvRadioTitle = tvRadioTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static FragmentRadioBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static FragmentRadioBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.fragment_radio, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static FragmentRadioBinding bind(View rootView) {
        int i = R.id.btn_add_channel_list;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_edit_channel_list;
            Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
            if (button2 != null) {
                i = R.id.btn_radio_search;
                ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
                if (imageButton != null) {
                    i = R.id.btn_remove_channel_list;
                    Button button3 = (Button) ViewBindings.findChildViewById(rootView, i);
                    if (button3 != null) {
                        i = R.id.button_container;
                        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                        if (linearLayout != null) {
                            i = R.id.serviceRecyclerView;
                            RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                            if (recyclerView != null) {
                                i = R.id.tv_radio_title;
                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView != null) {
                                    return new FragmentRadioBinding((ConstraintLayout) rootView, button, button2, imageButton, button3, linearLayout, recyclerView, textView);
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
