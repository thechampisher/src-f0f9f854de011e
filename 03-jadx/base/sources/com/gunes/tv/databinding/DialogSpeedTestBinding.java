package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.google.android.material.button.MaterialButton;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class DialogSpeedTestBinding implements ViewBinding {
    public final ImageButton btnCloseTop;
    public final MaterialButton btnDialogCloseBottom;
    public final MaterialButton btnFastCom;
    public final MaterialButton btnRestartTest;
    public final LinearLayout containerVerdict;
    public final ProgressBar pbSpeedTest;
    private final ScrollView rootView;
    public final TextView tvDialogSubtitle;
    public final TextView tvDialogTitle;
    public final TextView tvJitterStatus;
    public final TextView tvJitterValue;
    public final TextView tvPeakStatus;
    public final TextView tvPeakValue;
    public final TextView tvPingStatus;
    public final TextView tvPingValue;
    public final TextView tvSpeedMbs;
    public final TextView tvSpeedUnit;
    public final TextView tvSpeedValue;
    public final TextView tvStatusBadge;
    public final TextView tvVerdictDesc;
    public final TextView tvVerdictHeader;
    public final TextView tvVerdictTitle;

    private DialogSpeedTestBinding(ScrollView rootView, ImageButton btnCloseTop, MaterialButton btnDialogCloseBottom, MaterialButton btnFastCom, MaterialButton btnRestartTest, LinearLayout containerVerdict, ProgressBar pbSpeedTest, TextView tvDialogSubtitle, TextView tvDialogTitle, TextView tvJitterStatus, TextView tvJitterValue, TextView tvPeakStatus, TextView tvPeakValue, TextView tvPingStatus, TextView tvPingValue, TextView tvSpeedMbs, TextView tvSpeedUnit, TextView tvSpeedValue, TextView tvStatusBadge, TextView tvVerdictDesc, TextView tvVerdictHeader, TextView tvVerdictTitle) {
        this.rootView = rootView;
        this.btnCloseTop = btnCloseTop;
        this.btnDialogCloseBottom = btnDialogCloseBottom;
        this.btnFastCom = btnFastCom;
        this.btnRestartTest = btnRestartTest;
        this.containerVerdict = containerVerdict;
        this.pbSpeedTest = pbSpeedTest;
        this.tvDialogSubtitle = tvDialogSubtitle;
        this.tvDialogTitle = tvDialogTitle;
        this.tvJitterStatus = tvJitterStatus;
        this.tvJitterValue = tvJitterValue;
        this.tvPeakStatus = tvPeakStatus;
        this.tvPeakValue = tvPeakValue;
        this.tvPingStatus = tvPingStatus;
        this.tvPingValue = tvPingValue;
        this.tvSpeedMbs = tvSpeedMbs;
        this.tvSpeedUnit = tvSpeedUnit;
        this.tvSpeedValue = tvSpeedValue;
        this.tvStatusBadge = tvStatusBadge;
        this.tvVerdictDesc = tvVerdictDesc;
        this.tvVerdictHeader = tvVerdictHeader;
        this.tvVerdictTitle = tvVerdictTitle;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static DialogSpeedTestBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogSpeedTestBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_speed_test, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogSpeedTestBinding bind(View rootView) {
        int i = R.id.btn_close_top;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_dialog_close_bottom;
            MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton != null) {
                i = R.id.btn_fast_com;
                MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton2 != null) {
                    i = R.id.btn_restart_test;
                    MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                    if (materialButton3 != null) {
                        i = R.id.container_verdict;
                        LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                        if (linearLayout != null) {
                            i = R.id.pb_speed_test;
                            ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                            if (progressBar != null) {
                                i = R.id.tv_dialog_subtitle;
                                TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                if (textView != null) {
                                    i = R.id.tv_dialog_title;
                                    TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                    if (textView2 != null) {
                                        i = R.id.tv_jitter_status;
                                        TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                        if (textView3 != null) {
                                            i = R.id.tv_jitter_value;
                                            TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                            if (textView4 != null) {
                                                i = R.id.tv_peak_status;
                                                TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                if (textView5 != null) {
                                                    i = R.id.tv_peak_value;
                                                    TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                    if (textView6 != null) {
                                                        i = R.id.tv_ping_status;
                                                        TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                        if (textView7 != null) {
                                                            i = R.id.tv_ping_value;
                                                            TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                            if (textView8 != null) {
                                                                i = R.id.tv_speed_mbs;
                                                                TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                if (textView9 != null) {
                                                                    i = R.id.tv_speed_unit;
                                                                    TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                    if (textView10 != null) {
                                                                        i = R.id.tv_speed_value;
                                                                        TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (textView11 != null) {
                                                                            i = R.id.tv_status_badge;
                                                                            TextView textView12 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (textView12 != null) {
                                                                                i = R.id.tv_verdict_desc;
                                                                                TextView textView13 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView13 != null) {
                                                                                    i = R.id.tv_verdict_header;
                                                                                    TextView textView14 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView14 != null) {
                                                                                        i = R.id.tv_verdict_title;
                                                                                        TextView textView15 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView15 != null) {
                                                                                            return new DialogSpeedTestBinding((ScrollView) rootView, imageButton, materialButton, materialButton2, materialButton3, linearLayout, progressBar, textView, textView2, textView3, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11, textView12, textView13, textView14, textView15);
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
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
