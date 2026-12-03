package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogBrowserVideoPickerBinding implements ViewBinding {
    public final Button btnCancelVideoPicker;
    public final ImageButton btnCloseVideoPicker;
    public final Button btnRescanVideos;
    private final LinearLayout rootView;
    public final RecyclerView rvDetectedVideos;
    public final TextView tvVideoPickerSubtitle;

    private DialogBrowserVideoPickerBinding(LinearLayout rootView, Button btnCancelVideoPicker, ImageButton btnCloseVideoPicker, Button btnRescanVideos, RecyclerView rvDetectedVideos, TextView tvVideoPickerSubtitle) {
        this.rootView = rootView;
        this.btnCancelVideoPicker = btnCancelVideoPicker;
        this.btnCloseVideoPicker = btnCloseVideoPicker;
        this.btnRescanVideos = btnRescanVideos;
        this.rvDetectedVideos = rvDetectedVideos;
        this.tvVideoPickerSubtitle = tvVideoPickerSubtitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static DialogBrowserVideoPickerBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogBrowserVideoPickerBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_browser_video_picker, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogBrowserVideoPickerBinding bind(View rootView) {
        int i = R.id.btn_cancel_video_picker;
        Button button = (Button) ViewBindings.findChildViewById(rootView, i);
        if (button != null) {
            i = R.id.btn_close_video_picker;
            ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
            if (imageButton != null) {
                i = R.id.btn_rescan_videos;
                Button button2 = (Button) ViewBindings.findChildViewById(rootView, i);
                if (button2 != null) {
                    i = R.id.rv_detected_videos;
                    RecyclerView recyclerView = (RecyclerView) ViewBindings.findChildViewById(rootView, i);
                    if (recyclerView != null) {
                        i = R.id.tv_video_picker_subtitle;
                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                        if (textView != null) {
                            return new DialogBrowserVideoPickerBinding((LinearLayout) rootView, button, imageButton, button2, recyclerView, textView);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
