package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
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
public final class DialogWifiTransferBinding implements ViewBinding {
    public final ImageButton btnDialogClose;
    public final MaterialButton btnModeReceive;
    public final MaterialButton btnModeSend;
    public final MaterialButton btnPickBackup;
    public final MaterialButton btnPickFile;
    public final MaterialButton btnPickM3u;
    public final MaterialButton btnPickUrl;
    public final MaterialButton btnSendManualIp;
    public final MaterialButton btnSendRemoteCode;
    public final LinearLayout containerReceiveMode;
    public final LinearLayout containerSendMode;
    public final LinearLayout containerTransferProgress;
    public final EditText etManualIp;
    public final EditText etRemoteCode;
    public final LinearLayout llDiscoveredDevices;
    public final ProgressBar pbTransfer;
    private final ScrollView rootView;
    public final TextView tvDialogSubtitle;
    public final TextView tvDialogTitle;
    public final TextView tvLocalWebUrl;
    public final TextView tvPairingCode;
    public final TextView tvProgressFilename;
    public final TextView tvProgressPercent;
    public final TextView tvProgressSpeed;
    public final TextView tvReceiveStatus;
    public final TextView tvRemoteWebUrl;
    public final TextView tvSearchingDevices;
    public final TextView tvSelectedFileInfo;

    private DialogWifiTransferBinding(ScrollView rootView, ImageButton btnDialogClose, MaterialButton btnModeReceive, MaterialButton btnModeSend, MaterialButton btnPickBackup, MaterialButton btnPickFile, MaterialButton btnPickM3u, MaterialButton btnPickUrl, MaterialButton btnSendManualIp, MaterialButton btnSendRemoteCode, LinearLayout containerReceiveMode, LinearLayout containerSendMode, LinearLayout containerTransferProgress, EditText etManualIp, EditText etRemoteCode, LinearLayout llDiscoveredDevices, ProgressBar pbTransfer, TextView tvDialogSubtitle, TextView tvDialogTitle, TextView tvLocalWebUrl, TextView tvPairingCode, TextView tvProgressFilename, TextView tvProgressPercent, TextView tvProgressSpeed, TextView tvReceiveStatus, TextView tvRemoteWebUrl, TextView tvSearchingDevices, TextView tvSelectedFileInfo) {
        this.rootView = rootView;
        this.btnDialogClose = btnDialogClose;
        this.btnModeReceive = btnModeReceive;
        this.btnModeSend = btnModeSend;
        this.btnPickBackup = btnPickBackup;
        this.btnPickFile = btnPickFile;
        this.btnPickM3u = btnPickM3u;
        this.btnPickUrl = btnPickUrl;
        this.btnSendManualIp = btnSendManualIp;
        this.btnSendRemoteCode = btnSendRemoteCode;
        this.containerReceiveMode = containerReceiveMode;
        this.containerSendMode = containerSendMode;
        this.containerTransferProgress = containerTransferProgress;
        this.etManualIp = etManualIp;
        this.etRemoteCode = etRemoteCode;
        this.llDiscoveredDevices = llDiscoveredDevices;
        this.pbTransfer = pbTransfer;
        this.tvDialogSubtitle = tvDialogSubtitle;
        this.tvDialogTitle = tvDialogTitle;
        this.tvLocalWebUrl = tvLocalWebUrl;
        this.tvPairingCode = tvPairingCode;
        this.tvProgressFilename = tvProgressFilename;
        this.tvProgressPercent = tvProgressPercent;
        this.tvProgressSpeed = tvProgressSpeed;
        this.tvReceiveStatus = tvReceiveStatus;
        this.tvRemoteWebUrl = tvRemoteWebUrl;
        this.tvSearchingDevices = tvSearchingDevices;
        this.tvSelectedFileInfo = tvSelectedFileInfo;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ScrollView getRoot() {
        return this.rootView;
    }

    public static DialogWifiTransferBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static DialogWifiTransferBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.dialog_wifi_transfer, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static DialogWifiTransferBinding bind(View rootView) {
        int i = R.id.btn_dialog_close;
        ImageButton imageButton = (ImageButton) ViewBindings.findChildViewById(rootView, i);
        if (imageButton != null) {
            i = R.id.btn_mode_receive;
            MaterialButton materialButton = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
            if (materialButton != null) {
                i = R.id.btn_mode_send;
                MaterialButton materialButton2 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                if (materialButton2 != null) {
                    i = R.id.btn_pick_backup;
                    MaterialButton materialButton3 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                    if (materialButton3 != null) {
                        i = R.id.btn_pick_file;
                        MaterialButton materialButton4 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                        if (materialButton4 != null) {
                            i = R.id.btn_pick_m3u;
                            MaterialButton materialButton5 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                            if (materialButton5 != null) {
                                i = R.id.btn_pick_url;
                                MaterialButton materialButton6 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                if (materialButton6 != null) {
                                    i = R.id.btn_send_manual_ip;
                                    MaterialButton materialButton7 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                    if (materialButton7 != null) {
                                        i = R.id.btn_send_remote_code;
                                        MaterialButton materialButton8 = (MaterialButton) ViewBindings.findChildViewById(rootView, i);
                                        if (materialButton8 != null) {
                                            i = R.id.container_receive_mode;
                                            LinearLayout linearLayout = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                            if (linearLayout != null) {
                                                i = R.id.container_send_mode;
                                                LinearLayout linearLayout2 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                if (linearLayout2 != null) {
                                                    i = R.id.container_transfer_progress;
                                                    LinearLayout linearLayout3 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                    if (linearLayout3 != null) {
                                                        i = R.id.et_manual_ip;
                                                        EditText editText = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                        if (editText != null) {
                                                            i = R.id.et_remote_code;
                                                            EditText editText2 = (EditText) ViewBindings.findChildViewById(rootView, i);
                                                            if (editText2 != null) {
                                                                i = R.id.ll_discovered_devices;
                                                                LinearLayout linearLayout4 = (LinearLayout) ViewBindings.findChildViewById(rootView, i);
                                                                if (linearLayout4 != null) {
                                                                    i = R.id.pb_transfer;
                                                                    ProgressBar progressBar = (ProgressBar) ViewBindings.findChildViewById(rootView, i);
                                                                    if (progressBar != null) {
                                                                        i = R.id.tv_dialog_subtitle;
                                                                        TextView textView = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                        if (textView != null) {
                                                                            i = R.id.tv_dialog_title;
                                                                            TextView textView2 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                            if (textView2 != null) {
                                                                                i = R.id.tv_local_web_url;
                                                                                TextView textView3 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                if (textView3 != null) {
                                                                                    i = R.id.tv_pairing_code;
                                                                                    TextView textView4 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                    if (textView4 != null) {
                                                                                        i = R.id.tv_progress_filename;
                                                                                        TextView textView5 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                        if (textView5 != null) {
                                                                                            i = R.id.tv_progress_percent;
                                                                                            TextView textView6 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                            if (textView6 != null) {
                                                                                                i = R.id.tv_progress_speed;
                                                                                                TextView textView7 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                if (textView7 != null) {
                                                                                                    i = R.id.tv_receive_status;
                                                                                                    TextView textView8 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                    if (textView8 != null) {
                                                                                                        i = R.id.tv_remote_web_url;
                                                                                                        TextView textView9 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                        if (textView9 != null) {
                                                                                                            i = R.id.tv_searching_devices;
                                                                                                            TextView textView10 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                            if (textView10 != null) {
                                                                                                                i = R.id.tv_selected_file_info;
                                                                                                                TextView textView11 = (TextView) ViewBindings.findChildViewById(rootView, i);
                                                                                                                if (textView11 != null) {
                                                                                                                    return new DialogWifiTransferBinding((ScrollView) rootView, imageButton, materialButton, materialButton2, materialButton3, materialButton4, materialButton5, materialButton6, materialButton7, materialButton8, linearLayout, linearLayout2, linearLayout3, editText, editText2, linearLayout4, progressBar, textView, textView2, textView3, textView4, textView5, textView6, textView7, textView8, textView9, textView10, textView11);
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
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}
