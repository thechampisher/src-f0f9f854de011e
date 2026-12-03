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
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogBrowserBookmarksBinding implements ViewBinding {
    public final ImageButton btnCloseBookmarks;
    private final LinearLayout rootView;
    public final RecyclerView rvBookmarks;
    public final TextView tvBookmarksTitle;
    public final TextView tvEmptyBookmarks;

    private DialogBrowserBookmarksBinding(LinearLayout rootView, ImageButton btnCloseBookmarks, RecyclerView rvBookmarks, TextView tvBookmarksTitle, TextView tvEmptyBookmarks) {
        this.rootView = rootView;
        this.btnCloseBookmarks = btnCloseBookmarks;
        this.rvBookmarks = rvBookmarks;
        this.tvBookmarksTitle = tvBookmarksTitle;
        this.tvEmptyBookmarks = tvEmptyBookmarks;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogBrowserBookmarksBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogBrowserBookmarksBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_browser_bookmarks, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogBrowserBookmarksBinding bind(View rootView) {
        int i = R.id.btnCloseBookmarks;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.rvBookmarks;
            RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
            if (recyclerView != null) {
                i = R.id.tvBookmarksTitle;
                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                if (textView != null) {
                    i = R.id.tvEmptyBookmarks;
                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                    if (textView2 != null) {
                        return new DialogBrowserBookmarksBinding((LinearLayout) rootView, imageButton, recyclerView, textView, textView2);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
