package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ItemBrowserShortcutChipBinding implements ViewBinding {
    private final TextView rootView;
    public final TextView tvShortcutChip;

    private ItemBrowserShortcutChipBinding(TextView rootView, TextView tvShortcutChip) {
        this.rootView = rootView;
        this.tvShortcutChip = tvShortcutChip;
    }

    @Override // androidx.viewbinding.ViewBinding
    public TextView getRoot() {
        return this.rootView;
    }

    public static ItemBrowserShortcutChipBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ItemBrowserShortcutChipBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.item_browser_shortcut_chip, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemBrowserShortcutChipBinding bind(View rootView) {
        if (rootView == null) {
            throw new NullPointerException("rootView");
        }
        TextView textView = (TextView) rootView;
        return new ItemBrowserShortcutChipBinding(textView, textView);
    }
}
